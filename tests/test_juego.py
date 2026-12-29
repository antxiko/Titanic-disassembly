"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import numpy as np  # noqa: E402
import camino as C  # noqa: E402
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import imagenes as I  # noqa: E402
import partida as P  # noqa: E402

MENU_FIN = {"a": (0xEB55, 0xEB76), "b": (0xEBF9, 0xEC1A)}     # esperando una tecla: ha salido un cartel


def en_un_cartel(g):
    a, b = MENU_FIN[g.cara]
    return a <= g.pc < b


def valor(g, k):
    return g.mem[E.V[g.cara][k]]


def pon(g, **q):
    for k, v in q.items():
        g.mem[E.V[g.cara][k]] = v


class Dibujos(unittest.TestCase):
    def test_el_mapa_es_el_que_pinta_el_juego(self):
        """El bufer de los puntos y el de los colores, contra lo que dibujamos, en diez sitios de cada cara"""
        for c, rut in (("a", 0xCDEA), ("b", 0xCE00)):
            m = F.mapa(c)
            for x in range(0, 224, 24):
                y = x * 80 // 224 & 0xFC
                g = P.partida(c)
                g.mem[P.VISTA[c]], g.mem[P.VISTA[c] + 1] = x & 0xFC, y
                g.llama(rut)
                b = np.unpackbits(np.frombuffer(bytes(g.mem[0x8F80:0xA380]), np.uint8).reshape(160, 32), axis=1)
                k = np.array([[F.color(c, int(v)) for v in z] for z in np.frombuffer(bytes(g.mem[0xA380:0xA600]), np.uint8).reshape(20, 32)]).repeat(8, 0).repeat(8, 1)
                d = np.where(b, k[:, :, 0], k[:, :, 1])[:128, :224]
                x, y = (x & 0xFC) * 8, y * 8
                self.assertEqual(int((d != m[y:y + 128, x:x + 224]).sum()), 0, (c, x, y))

    def test_el_marco(self):
        """La pantalla del menu, contra lo que dibujamos, fuera de la ventana"""
        for c in "ab":
            g = P.menu(c)
            a, b = g.indices().copy(), I.marco(c).copy()
            for q in (a, b):
                q[16:144, 16:240] = 0
            self.assertEqual(int((a != b).sum()), 0, c)


class Reglas(unittest.TestCase):
    def test_cinco_minutos_de_oxigeno(self):
        """Medio minuto por raya, con los bichos moviendose; sin ninguno a la vista va algo mas deprisa"""
        for c in "ab":
            g = P.partida(c)
            t = g.cuadros
            while valor(g, "rayas") == 0:
                P.vueltas(g, 1)
            self.assertAlmostEqual((g.cuadros - t) / 50, 30, delta=1)

    def test_once_arpones(self):
        g = P.partida("a")
        P.sin_bichos(g)
        n = 0
        for _ in range(60):
            q = valor(g, "arpones")
            g.pulsa("espacio")
            P.vueltas(g, 1)
            g.pulsa()
            P.vueltas(g, 12)
            n += q != valor(g, "arpones")
        self.assertEqual((n, valor(g, "arpones")), (11, 2))

    def test_cuatro_vidas(self):
        for c in "ab":
            g, n = P.partida(c), 0
            while not en_un_cartel(g):
                pon(g, rayas=9, reloj=1)
                n += 1
                v = valor(g, "vidas")
                for _ in range(800):
                    g.un_cuadro()
                    if en_un_cartel(g) or valor(g, "vidas") != v:
                        break
                P.cuadros(g, 20)
            self.assertEqual(n, 4, c)

    def test_el_truco(self):
        """2, 3, 5 y 8 a la vez, en plena partida"""
        for c, a in (("a", 0xE771), ("b", 0xE7A2)):
            for t, v in ((("2", "3", (0, 5), (1, 0)), 5), (("2", "3", (0, 5)), 4)):
                g = P.partida(c)
                g.pulsa(*t)
                P.vueltas(g, 2)
                g.pulsa()
                self.assertEqual(g.mem[a], 0 if v == 5 else 0x3D)
                pon(g, rayas=9, reloj=1)
                P.cuadros(g, 700)
                self.assertEqual(valor(g, "vidas"), v, (c, t))

    def test_las_plantas_gastan_una_raya_por_vuelta(self):
        g = P.partida("a")
        x, y = next((x, y) for k, x, y, v in F.objetos("a") if k == 7)
        P.lleva(g, x, y + 1)
        P.vueltas(g, 1)
        r = valor(g, "rayas")
        P.vueltas(g, 4)
        self.assertEqual(valor(g, "rayas") - r, 4)

    def test_el_joystick_va_en_el_puerto_2(self):
        for p, anda in ((0, False), (1, True)):
            g = P.menu("a")
            for t in ("2", "0"):
                g.pulsa(t)
                P.cuadros(g, 10)
                g.pulsa()
                P.cuadros(g, 60)
            P.vueltas(g, 1)
            x = g.mem[P.BUZO["a"] + 1]
            g.palanca[p] = 0xF7
            P.vueltas(g, 6)
            self.assertEqual(g.mem[P.BUZO["a"] + 1] > x, anda, p)


class Solucion(unittest.TestCase):
    """Los caminos del mapa, nadados casilla a casilla con las teclas y sin bichos"""

    def test_la_cueva(self):
        g = P.partida("a")
        P.sin_bichos(g)
        q = C.cara_a()[0]
        P.nada_por(g, q[:-1])
        self.assertFalse(en_un_cartel(g))
        g.pulsa(*C.TECLAS[q[-1][0]])
        P.cuadros(g, 100)
        self.assertTrue(en_un_cartel(g))

    def test_el_barco(self):
        g = P.partida("b")
        P.sin_bichos(g)
        a, b, c = C.cara_b()
        P.nada_por(g, a)
        self.assertEqual((g.mem[0x8D16], g.mem[0x8D2B], g.mem[0x8E0B]), (0x28, 0x28, 0x2A))
        P.nada_por(g, b)
        self.assertEqual((g.mem[0xCF98], g.mem[0x8E0B]), (1, 0x28))
        P.nada_por(g, c[:-1])
        g.pulsa(*C.TECLAS[c[-1][0]])
        self.assertEqual(P.hasta(g, 0xEC5F), 0xEC5F)
        self.assertLess(valor(g, "rayas"), 10)

    def test_hace_falta_cada_paso(self):
        """Sin el interruptor no se llega al explosivo, y sin el explosivo, a la caja fuerte"""
        self.assertIsNone(C.busca(C.paredes("b"), (0x7D, 2, 3), C.toca(0xB3, 0x5E)))
        self.assertIsNone(C.busca(C.paredes("b", 1), (0x7D, 2, 3), lambda x, y, d: x == 0x1D and 0x4D <= y < 0x50))

    def test_la_clave(self):
        g = P.arranca("b")
        P.clave(g, "SUSIE")
        self.assertEqual(P.hasta(g, 0xEA94), 0xEA94)
        g = P.arranca("b")
        P.hasta(g, 0xEFA2)
        P.cuadros(g, 10)
        for _ in range(3):
            for t in list("TITAN") + ["RETURN", "RETURN"]:
                g.pulsa(t)
                P.cuadros(g, 8)
                g.pulsa()
                P.cuadros(g, 20)
        self.assertNotEqual(bytes(g.mem[0xCD42:0xCD62]), bytes(F.M["b"][0xCD42:0xCD62]))


if __name__ == "__main__":
    unittest.main()
