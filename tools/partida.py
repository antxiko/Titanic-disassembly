"""El juego en el emulador: el menu, una partida de cada cara y la mudanza a cualquier sitio del mapa."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import INICIO, VUELTA, Maquina  # noqa: E402

BASE = {}
# en cada cara: el sitio del protagonista, sus variables, la vuelta principal y donde acaba el menu
BUZO = {"a": 0xD9F9, "b": 0xD904}
VISTA = {"a": 0xCF6F, "b": 0xCF85}                       # la columna y la fila del mapa que se ven arriba a la izquierda
EMPIEZA = {"a": 0xCD5B, "b": 0xCD67}


def cuadros(g, n):
    for _ in range(n):
        g.un_cuadro()


def hasta(g, *pcs, tope=4000):
    for _ in range(tope):
        p = g.un_cuadro(*pcs)
        if p in pcs:
            return p
    raise RuntimeError("no llega: %04X" % g.pc)


def _pon(k, c):
    g = BASE["g"].vuelve(BASE[k + c])
    g.cara = c
    g.pulsa()
    return g


def arranca(c="a"):
    if "arranca" + c not in BASE:
        g = Maquina().carga(c)
        BASE["g"] = g
        BASE["arranca" + c] = g.guarda()
    return _pon("arranca", c)


def menu(c="a"):
    if "menu" + c not in BASE:
        g = arranca(c)
        if c == "b":
            clave(g, "SUSIE")
        cuadros(g, 150)
        BASE["menu" + c] = g.guarda()
    return _pon("menu", c)


def clave(g, letras):
    """La cara B pide una clave al arrancar: las letras y RETURN"""
    hasta(g, 0xEFA2)
    cuadros(g, 10)
    for t in list(letras) + ["RETURN"]:
        g.pulsa(t)
        cuadros(g, 8)
        g.pulsa()
        cuadros(g, 8)


def partida(c="a"):
    """Con el 0 en el menu, al empezar la primera vuelta"""
    if "partida" + c not in BASE:
        g = menu(c)
        g.pulsa("0")
        hasta(g, EMPIEZA[c])
        g.pulsa()
        hasta(g, VUELTA[c])
        BASE["partida" + c] = g.guarda()
    return _pon("partida", c)


def vueltas(g, n):
    for _ in range(n):
        for _k in range(400):
            if g.un_cuadro(VUELTA[g.cara]) == VUELTA[g.cara]:
                break
        else:
            raise RuntimeError("se ha parado: %04X" % g.pc)


def lleva(g, x, y, mira=1):
    """Pone al buzo en esa casilla del mapa, mirando a la izquierda (0), a la derecha (1), hacia arriba (2) o hacia abajo (3), y la vista a su alrededor"""
    b, v = BUZO[g.cara], VISTA[g.cara]
    g.mem[b + 1], g.mem[b + 2], g.mem[b + 4], g.mem[b + 7] = x, y, mira, 0
    g.mem[v], g.mem[v + 1] = max(0, min(0xE0, x - 12)), max(0, min(0x50, y - 5))
    g.mem[v - 2] = g.mem[v - 1] = 0


OBJETOS = {"a": (0xDA08, 0xDD04), "b": (0xD913, 0xDC2D)}  # los bichos y las plantas de la partida, sin lo que se recoge


def sin_bichos(g):
    a, b = OBJETOS[g.cara]
    g.mem[a:b] = bytes(b - a)


def nada_por(g, camino, cada=None):
    """Pulsa las teclas de un camino de tools/camino.py; devuelve las vueltas que ha costado. Falla si el buzo no pasa por cada casilla prevista"""
    from camino import TECLAS
    b, n = BUZO[g.cara], 0
    for t, (x, y, d) in camino:
        for _ in range(8):
            g.pulsa(*TECLAS[t])
            vueltas(g, 1)
            n += 1
            if cada:
                cada(g)
            if (g.mem[b + 1], g.mem[b + 2], g.mem[b + 4], g.mem[b + 7]) == (x & 255, y, d, 0):
                break
        else:
            raise RuntimeError("se esperaba %s y esta en %s" % ((x, y, d), tuple(g.mem[b + 1:b + 5])))
    g.pulsa()
    return n
