#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402

TOCADO = {}


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


def anda(c, *pasos):
    """pasos: (teclas, cuadros)"""
    for t, n in pasos:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()


V = {"a": dict(reloj=0xCF7E, rayas=0xCF7F, vidas=0xCF7C, arpones=0xCF7A), "b": dict(reloj=0xCF94, rayas=0xCF95, vidas=0xCF92, arpones=0xCF90)}


def estado(g):
    b = P.BUZO[g.cara]
    return {k: g.mem[a] for k, a in V[g.cara].items()} | dict(sitio=(g.mem[b + 1], g.mem[b + 2]))


def corre(nombre, tocado, cara, sitio, *pasos, antes=None, cada=1, cola=1.0):
    """Una partida, con el buzo en ese sitio (columna, fila, hacia donde mira), y las teclas"""
    @graba(nombre, tocado)
    def f(r):
        g = P.partida(cara)
        if sitio:
            P.lleva(g, *sitio)
        if antes:
            antes(g)
        P.vueltas(g, 2)
        c = Camara(g, cada=cada)
        anda(c, *pasos)
        print("  ", estado(g))
        c.guarda(r, cola=cola)


@graba("presentacion")
def presentacion(r):
    P.BASE.clear()
    g = P.Maquina()
    g.carga("a", 0x9470)
    c = Camara(g, cada=2)
    c.cuadros(3000, 0xDDA0, 0xE1)
    c.guarda(r)
    P.BASE.clear()


@graba("menu")
def menu(r):
    g = P.menu()
    c = Camara(g, cada=2)
    c.cuadros(60)
    g.pulsa("2")
    c.cuadros(10)
    g.pulsa()
    c.cuadros(50)
    g.pulsa("1")
    c.cuadros(10)
    g.pulsa()
    c.cuadros(80)
    c.guarda(r)


@graba("redefinir", "nada: se pulsa el 3 en el men\u00fa y luego una tecla para cada cosa")
def redefinir(r):
    g = P.menu()
    c = Camara(g, cada=2)
    anda(c, ((), 40), (("3",), 10), ((), 40))
    for t in ("SHIFT", "arriba", "abajo", "izquierda", "derecha", "F1"):
        anda(c, ((t,), 10), ((), 40))
    c.cuadros(30)
    c.guarda(r)


@graba("creditos", "nada: se deja el men\u00fa quieto")
def creditos(r):
    g = P.menu()
    for _ in range(20000):
        if g.un_cuadro(0xE9D6) == 0xE9D6:
            break
    c = Camara(g, cada=2)
    c.cuadros(450)
    c.guarda(r)


SITIO = "se pone al buzo cerca"
corre("empieza_cueva", None, "a", None, ((), 30), (("P",), 260), (("P", "A"), 80), (("P",), 160), cada=2)
corre("girar", None, "a", None, ((), 20), (("Q",), 60), ((), 40), (("O",), 60), ((), 40), (("A",), 100), ((), 40), (("P",), 60), ((), 40))
corre("tiburon_reventado", SITIO, "a", (0x90 - 13, 0x14, 1), ((), 10), (("espacio",), 10), ((), 110))
corre("tiburon_come", SITIO, "a", (0x90 - 13, 0x14, 1), ((), 440))
corre("pez_gordo_come", SITIO, "a", (0xDD - 14, 0x24, 1), ((), 460))
corre("recoge_oxigeno", SITIO + ", con medio reloj gastado", "a", (0x87 - 9, 7, 1), ((), 10), (("P",), 90), ((), 60), antes=lambda g: g.pon(V["a"]["rayas"], [6]))
corre("recoge_arpones", SITIO + ", con tres arpones", "a", (0x73 + 9, 0x35, 0), ((), 10), (("O",), 130), ((), 60), antes=lambda g: g.pon(V["a"]["arpones"], [5]))
corre("plantas_quitan_oxigeno", SITIO, "a", (0x20, 0xB, 1), ((), 10), (("P", "A"), 60), (("P",), 80), ((), 10))
corre("barriles", SITIO, "a", (0x1E, 0x55, 0), ((), 10), (("O",), 110), ((), 460), cada=2)
corre("se_ahoga", "se gasta casi todo el reloj", "a", None, ((), 40), ((), 560), antes=lambda g: g.pon(V["a"]["reloj"], [4, 9]))


def sin_vidas(c):
    return lambda g: g.pon(V[c]["vidas"], [2, 3])


def al_menu(nombre, tocado, cara, sitio, antes, *pasos):
    corre(nombre, tocado, cara, sitio, *pasos, antes=antes, cada=2, cola=2.0)


def ultimo_aire(c):
    def f(g):
        sin_vidas(c)(g)
        g.pon(V[c]["reloj"], [8, 9])
    return f


al_menu("fin_cueva", "se deja con la \u00faltima vida y casi sin ox\u00edgeno", "a", None, ultimo_aire("a"), ((), 680))
al_menu("fin_barco", "se deja con la \u00faltima vida y casi sin ox\u00edgeno", "b", None, ultimo_aire("b"), ((), 760))


def camina(nombre, cara, cual, pasos, espera, puertas=0):
    """Los ultimos pasos de uno de los caminos de tools/camino.py"""
    @graba(nombre, "se pone al buzo cerca y sin bichos")
    def f(r):
        import camino
        q = (camino.cara_a if cara == "a" else camino.cara_b)()[cual]
        g = P.partida(cara)
        P.sin_bichos(g)
        P.lleva(g, *q[-pasos - 1][1])
        if puertas:
            g.llama(0xEA3E)
        P.vueltas(g, 2)
        c = Camara(g, cada=2)
        c.cuadros(20)
        b = P.BUZO[cara]
        for t, (x, y, d) in q[-pasos:]:
            for _ in range(8):
                g.pulsa(*camino.TECLAS[t])
                c.cuadros(60, P.VUELTA[cara])
                if (g.mem[b + 1], g.mem[b + 2], g.mem[b + 4], g.mem[b + 7]) == (x & 255, y, d, 0):
                    break
        g.pulsa()
        c.cuadros(espera)
        print("  ", estado(g), hex(g.pc))
        c.guarda(r, cola=2.0)


camina("llega_al_titanic", "a", 0, 34, 90)
camina("interruptor", "b", 0, 22, 70)
camina("explosivo", "b", 1, 22, 70, puertas=1)


@graba("clave", "nada: se teclea SUSIE al arrancar la cara B")
def clave(r):
    g = P.arranca("b")
    P.hasta(g, 0xEFA2)
    c = Camara(g, cada=2)
    c.cuadros(60)
    for t in "SUSIE":
        anda(c, ((t,), 8), ((), 20))
    anda(c, (("RETURN",), 8), ((), 120))
    c.guarda(r)


@graba("clave_equivocada", "nada: se teclea mal tres veces")
def clave_equivocada(r):
    g = P.arranca("b")
    P.hasta(g, 0xEFA2)
    c = Camara(g, cada=2)
    c.cuadros(30)
    for _ in range(3):
        for t in "TITAN":
            anda(c, ((t,), 8), ((), 12))
        anda(c, (("RETURN",), 8), ((), 50), (("RETURN",), 8), ((), 20))
    c.cuadros(120)
    c.guarda(r, cola=2.0)


corre("empieza_barco", None, "b", None, ((), 30), (("A",), 160), (("O",), 260), cada=2)
corre("puerta_cerrada", SITIO + " y sin bichos", "b", (0x60, 0x3B, 0), ((), 10), (("O",), 160), ((), 20), antes=P.sin_bichos)
corre("puerta_abierta", SITIO + " y sin bichos, y se abre con la rutina del interruptor (0xEA3E)", "b", (0x60, 0x3B, 0), ((), 10), (("O",), 200), ((), 20), antes=lambda g: (P.sin_bichos(g), g.llama(0xEA3E)))
corre("camara_frigorifica", SITIO + " y sin bichos", "b", (0xB6, 0x3D, 3), ((), 10), (("A",), 80), ((), 500), antes=P.sin_bichos, cada=2)
corre("pulpo_come", SITIO, "b", (0xDC - 14, 8, 1), ((), 460))
corre("pez_espada_come", SITIO, "b", (0x70 - 14, 0x2C, 1), ((), 460))
corre("algas_y_anemonas", SITIO, "b", (0x86, 7, 1), ((), 200))


@graba("caja_fuerte", SITIO + " y se le da el explosivo con la rutina del juego (0xEA4F)")
def caja_fuerte(r):
    g = P.partida("b")
    P.sin_bichos(g)
    P.lleva(g, 0x2A, 0x4D, 0)
    g.llama(0xEA4F)
    P.vueltas(g, 2)
    c = Camara(g, cada=2)
    anda(c, ((), 20), (("O",), 150), ((), 1000))
    print("  ", hex(g.pc))
    c.guarda(r, cola=3.0)


@graba("truco", "nada en las vidas: se pulsan 2, 3, 5 y 8 a la vez; luego se gasta el reloj para que se ahogue")
def truco(r):
    g = P.partida("a")
    P.vueltas(g, 2)
    c = Camara(g, cada=2)
    c.cuadros(20)
    g.pulsa("2", "3", (0, 5), (1, 0))
    c.cuadros(30)
    g.pulsa()
    g.pon(V["a"]["reloj"], [2, 9])
    c.cuadros(520)
    print("  ", estado(g))
    c.guarda(r)


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for e in sys.argv[2:] or ESCENAS:
        ESCENAS[e](os.path.join(sys.argv[1], e + ".gif"))
