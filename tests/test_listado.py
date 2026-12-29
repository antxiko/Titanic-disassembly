"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"topo": 0x9470, "cargador_1": 0xDDA0, "lector_1": 0xFA00, "cargador_2": 0xDDA0, "lector_2": 0xFDE8, "paginas": 0xDEAC, "ranuras": 0xC350, "datos_1": 0x61A8, "juego_1": 0xCD42, "datos_2": 0x639C, "juego_2": 0xCD42}
CODIGO = list(ORG)


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            for c in "ab":
                self.assertEqual(hashlib.sha256(monta_cinta.monta(d, c)).hexdigest(), monta_cinta.SHA[c], c)
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        for m in CODIGO:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in CODIGO[1:]:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; TITANIC - MSX \(Topo Soft\) - ")

    def test_nada_de_mas(self):
        """En el repositorio, ni un listado de mas"""
        t = subprocess.run(["git", "-C", RAIZ, "ls-files", "src/*.asm"], capture_output=True, text=True, check=True).stdout.split()
        self.assertEqual({os.path.basename(x)[:-4] for x in t}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola", "score" + " 3020", "metal" + " kid"]
        for f in [os.path.join(RAIZ, x) for x in subprocess.run(["git", "-C", RAIZ, "ls-files", "src", "tools", "Makefile"], capture_output=True, text=True, check=True).stdout.split()]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_el_mapa_son_54_ventanas(self):
        """63 por 24 piezas de cuatro casillas: nueve por seis ventanas de 28 por 16, justas"""
        self.assertEqual((F.ANCHO * 4 / 28, F.ALTO * 4 / 16), (9, 6))

    def test_cuantos_hay_de_cada_clase(self):
        for c, q in (("a", {3: 9, 4: 9, 5: 20, 6: 20, 7: 30, 8: 30, 9: 10, 10: 5}), ("b", {3: 9, 4: 9, 5: 25, 6: 25, 7: 25, 8: 25, 9: 10, 10: 5, 12: 1, 13: 1, 14: 1})):
            n = {}
            for o in F.objetos(c):
                n[o[0]] = n.get(o[0], 0) + 1
            self.assertEqual(n, q, c)

    def test_todas_las_piezas_se_usan(self):
        for c in "ab":
            self.assertEqual({v & 127 for v in F.M[c][F.MAPA:F.MAPA + F.ANCHO * F.ALTO]}, set(range(64)), c)

    def test_la_clave_es_la_misma_en_las_dos_caras(self):
        self.assertEqual((F.texto("a", 0xEC1D), bytes(F.M["b"][0xF240:0xF245])), ("SUSIE", b"SUSIE"))

    def test_los_creditos(self):
        t = [F.texto("a", a).strip() for a in (0xEEE8, 0xEEF9, 0xEF0A, 0xEF19, 0xEF29, 0xEF36, 0xEF51)]
        self.assertEqual(t, ["PROGRAM BY:", "EMILIO MARTINEZ", "GRAPHICS BY:", "RICARDO CANCHO", "MUSIC BY:", "GOMINOLAS", "/ 1988"])

    def test_el_ensamblador_que_se_quedo(self):
        t = bytes(v & 127 for v in F.M["a"][0xA5D0:0xA600]).decode()
        self.assertTrue(t.startswith("AssembleByeCurrent StateDeleteEditFindGet textHe"), t)

    def test_teclas(self):
        """Espacio, Q, A, O y P; ESC para la pausa; y el truco, 2, 3, 5 y 8. Fila del teclado y bit"""
        self.assertEqual(bytes(F.M["a"][0xCF30:0xCF3C]), bytes([0xF8, 1, 0xF4, 0x40, 0xF2, 0x40, 0xF4, 0x10, 0xF4, 0x20, 0xF7, 4]))
        for c, a in (("a", 0xEAE7), ("b", 0xEB8B)):
            self.assertEqual(bytes(F.M[c][a:a + 8]), bytes([0xF0, 4, 0xF0, 8, 0xF0, 0x20, 0xF1, 1]))

    def test_nadie_lee_los_nombres_del_spectrum(self):
        """S.SHIFT, C.SHIFT y sus companieros: ni una direccion del listado apunta dentro"""
        for m, a, b in (("juego_1", 0xED3A, 0xED5A), ("juego_2", 0xEEEF, 0xEF0F)):
            v = [int(x, 16) for x in re.findall(r"\b0([0-9a-f]{4})h\b", "\n".join(ln.split(";")[0] for ln in lee("src", m + ".asm").splitlines() if not ln.lstrip().startswith("def")))]
            self.assertEqual([hex(x) for x in v if a <= x <= b], [], m)


if __name__ == "__main__":
    unittest.main()
