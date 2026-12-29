"""El camino mas corto por el mapa, con las reglas del programa: que casillas mira al nadar en cada una de las ocho direcciones y al girarse (0xD224, 0xD380 y 0xD7A2-0xD8F8).

Estado: columna, fila y hacia donde mira (0 izquierda, 1 derecha, 2 arriba, 3 abajo). No cuenta a los bichos."""
import os
import sys
from collections import deque

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

TECLAS = {1: ("P",), 2: ("O",), 4: ("A",), 8: ("Q",), 9: ("Q", "P"), 5: ("A", "P"), 10: ("Q", "O"), 6: ("A", "O")}
PIDE = {1: 1, 2: 0, 4: 3, 8: 2, 9: 1, 5: 1, 10: 0, 6: 0}
PASO = {1: (1, 0), 2: (-1, 0), 4: (0, 1), 8: (0, -1), 9: (1, -1), 5: (1, 1), 10: (-1, -1), 6: (-1, 1)}
# (tecla, hacia donde mira): columna y fila de la primera casilla que mira, filas y columnas
MIRA = {(1, 1): (5, 1, 1, 1), (2, 0): (-1, 1, 1, 1), (4, 3): (0, 5, 1, 2), (8, 2): (0, -1, 1, 2),
        (9, 1): (1, -1, 2, 5), (9, 2): (1, -1, 5, 2), (5, 1): (1, 2, 1, 5), (5, 3): (1, 1, 5, 2),
        (10, 0): (-1, -1, 2, 5), (10, 2): (-1, -1, 5, 2), (6, 0): (-1, 2, 1, 5), (6, 3): (-1, 1, 5, 2)}


def paredes(c, abiertas=0):
    """True donde no se pasa. abiertas: 1, las dos del interruptor; 2, ademas la del explosivo"""
    m = F.M[c]
    guarda = bytes(m)
    if c == "b" and abiertas:
        for a, v in ((0x8D16, 0x28), (0x8D2B, 0x28), (0x8D55, 0x27), (0x8D6A, 0x27)) + (((0x8E0B, 0x28), (0x8E4A, 0x27)) if abiertas > 1 else ()):
            m[a] = v
    k = F.casillas(c)
    m[:] = guarda
    return k == 0x42 if c == "a" else (k & 0x40) == 0


def siguientes(p, e):
    x, y, d = e
    al, an = p.shape

    def hay(c, f, h, w):
        c, f = x + c, y + f
        return 0 <= c and c + w <= an and 0 <= f and f + h <= al and not p[f:f + h, c:c + w].any()
    for t in TECLAS:
        if (t, d) in MIRA:
            if hay(*MIRA[t, d]):
                yield t, 1, (x + PASO[t][0], y + PASO[t][1], d)
        elif d < 2:                                           # tumbado: al reves gira sin mirar; para ponerse de pie, sitio
            if PIDE[t] < 2:
                yield t, 3, (x, y, PIDE[t])
            elif hay(2, 0, 5, 2):
                yield t, 3, (x + 2, y, PIDE[t])
        elif PIDE[t] < 2:
            yield t, 3, (x - 2, y, PIDE[t])
        else:
            yield t, 3, (x, y, PIDE[t])


def busca(p, desde, llega):
    """[(teclas, estado)] hasta el primer estado que cumpla llega"""
    de, cola = {desde: None}, deque([desde])
    while cola:
        e = cola.popleft()
        if llega(*e):
            o = []
            while de[e]:
                t, a = de[e]
                o.append((t, e))
                e = a
            return o[::-1]
        for t, _n, s in siguientes(p, e):
            if s not in de and -3 < s[0] < 0xF8:
                de[s] = (t, e)
                cola.append(s)
    return None


def toca(x, y):
    """Las cosas se cogen a menos de cuatro casillas, por la derecha y por abajo (0xE4F0)"""
    return lambda c, f, _d: 0 <= y - f < 4 and 0 <= x - c < 4


def cara_a():
    return [busca(paredes("a"), (8, 8, 1), lambda x, y, d: y >= 0x5A and x >= 0xED)]


def cara_b():
    o = [busca(paredes("b"), (0x7D, 2, 3), toca(0x41, 0x59))]
    o.append(o[0] and busca(paredes("b", 1), o[0][-1][1], toca(0xB3, 0x5E)))
    o.append(o[1] and busca(paredes("b", 2), o[1][-1][1], lambda x, y, d: x == 0x1D and 0x4D <= y < 0x50))
    return o


if __name__ == "__main__":
    for c, q in (("a", cara_a()), ("b", cara_b())):
        for t in q:
            print(c, t and (len(t), t[-1]))
