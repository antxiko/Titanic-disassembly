"""Los formatos del juego, leidos de los binarios de work/: piezas del mapa, figuras, letras, objetos y tablas. Todo lleva delante la cara: "a" o "b"."""
import os

try:
    import numpy as np
except ImportError:                                           # los tests del listado solo leen tablas
    np = None

W = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work")
M = {}                                                        # la memoria de cada cara, como queda al cargar
for _c, _n, _d in (("a", "1", 0x61A8), ("b", "2", 0x639C)):
    M[_c] = bytearray(65536)
    for _m, _o in (("datos_", _d), ("juego_", 0xCD42)):
        with open(os.path.join(W, _m + _n + ".raw"), "rb") as _f:
            _x = _f.read()
        M[_c][_o:_o + len(_x)] = _x
LETRAS, PIEZAS, MAPA, MARCO, COLORES_MARCO = 0x629C, 0x6590, 0x8990, 0x8FCB, {"a": 0xA0E5, "b": 0xA0C7}
ANCHO, ALTO = 63, 24                                          # el mapa, en piezas de 32 por 32 puntos
COLORES = {"a": 0xD792, "b": 0xD69C}                          # los ocho del Spectrum, apagados y con brillo, en colores del MSX
FIGURAS = {"a": 0xD290, "b": 0xD196}                          # direccion, alto y ancho en casillas de cada figura
CUANTAS = {"a": 0x3C, "b": 0x3D}
OBJETOS = {"a": 0xDD31, "b": 0xDC64}                          # como empieza la partida: el buzo, el arpon y los objetos
# cuantos hay de cada clase seguidos, y cuanto ocupa cada uno
LISTAS = {"a": ((3, 9, 8), (4, 9, 8), (5, 20, 8), (6, 20, 8), (7, 30, 5), (8, 30, 5), (10, 5, 3), (9, 10, 3)),
          "b": ((3, 9, 8), (4, 9, 8), (5, 25, 8), (6, 25, 8), (7, 25, 5), (8, 25, 5), (10, 5, 3), (9, 10, 3), (12, 1, 4), (13, 1, 3), (14, 1, 3))}


def w(c, a):
    return M[c][a] | M[c][a + 1] << 8


def color(c, v):
    """Tinta y papel en el MSX: 0xD196"""
    return M[c][COLORES[c] + (v & 7 | v >> 3 & 8)], M[c][COLORES[c] + (v >> 3 & 15)]


def objetos(c):
    """[(clase, columna, fila, variante)], en casillas de ocho puntos"""
    a, o = OBJETOS[c] + 15, []
    for k, n, t in LISTAS[c]:
        for _ in range(n):
            f = M[c][a:a + t]
            if f[0]:
                o.append((f[0], f[1], f[2], f[4] if t > 4 else 0))
            a += t
    return o


def celda(c, x, y):
    return M[c][MAPA + ANCHO * y + x]


def pieza(c, n):
    """32 por 32 en colores del MSX; con el bit 7, del reves de arriba abajo"""
    a = PIEZAS + 144 * (n & 127)
    p = np.unpackbits(np.frombuffer(bytes(M[c][a:a + 128]), np.uint8).reshape(32, 4), axis=1)
    o, at = np.zeros((32, 32), np.uint8), M[c][a + 128:a + 144]
    for i, v in enumerate(at):
        t, f = color(c, v)
        y, x = i // 4 * 8, i % 4 * 8
        o[y:y + 8, x:x + 8] = np.where(p[y:y + 8, x:x + 8], t, f)
    return o


def atributos(c, n):
    a = np.array(list(M[c][PIEZAS + 144 * (n & 127) + 128:][:16]), np.uint8).reshape(4, 4)
    return a[::-1] if n & 128 else a


def mapa(c):
    """El mapa entero, 2016 por 768: 0xCDEA"""
    return np.vstack([np.hstack([pieza(c, v)[::-1] if v & 128 else pieza(c, v) for v in (celda(c, x, y) for x in range(ANCHO))]) for y in range(ALTO)])


def casillas(c):
    """El color del Spectrum de cada casilla del mapa, 252 por 96: contra eso se choca"""
    return np.vstack([np.hstack([atributos(c, celda(c, x, y)) for x in range(ANCHO)]) for y in range(ALTO)])


def figura(c, n):
    """1 dibujo, 0 fondo, 255 transparente; con el bit 7, del reves de arriba abajo. Cada linea: las mascaras y luego los puntos (0xD63A)"""
    a = FIGURAS[c] + 4 * (n & 127)
    d, al, an = w(c, a), M[c][a + 2], M[c][a + 3]
    x = np.frombuffer(bytes(M[c][d:d + 2 * an * al]), np.uint8).reshape(al, 2, an)
    m, p = np.unpackbits(x[:, 0], axis=1), np.unpackbits(x[:, 1], axis=1)
    o = np.where(p, 1, np.where(m, 255, 0)).astype(np.uint8)
    return o[::-1] if n & 128 else o


def letra(c, n):
    a = LETRAS + 8 * n
    return np.unpackbits(np.frombuffer(bytes(M[c][a:a + 8]), np.uint8).reshape(8, 1), axis=1)


def texto(c, a):
    """Cuantas letras, el color y las letras; un codigo por debajo de 0x20 son huecos"""
    n = M[c][a]
    return "".join(chr(v) if v >= 32 else " " * v for v in M[c][a + 2:a + 2 + n])


def marco(c):
    """La pantalla del principio: puntos en parejas de valor y cuantas veces, y 768 colores (0x8F80)"""
    a, o = MARCO, bytearray()
    while a < COLORES_MARCO[c]:
        o += bytes([M[c][a]]) * M[c][a + 1]
        a += 2
    return bytes(o), bytes(M[c][COLORES_MARCO[c]:][:768])
