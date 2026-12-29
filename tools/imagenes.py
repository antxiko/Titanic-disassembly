#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py).

Uso: imagenes.py carpeta
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import camino  # noqa: E402
import edicion_es  # noqa: E402
import formatos as F  # noqa: E402
import pantalla  # noqa: E402

NOMBRE = {"a": "cueva", "b": "barco"}
# el dibujo de cada clase de objeto, el primero de los suyos
DIBUJO = {"a": {3: 0x1B, 4: 0x21, 5: 0x27, 6: 0x2D, 7: 0x33, 8: 0x36, 9: 0x15, 10: 0x14},
          "b": {3: 0x1B, 4: 0x21, 5: 0x27, 6: 0x2D, 7: 0x30, 8: 0x33, 9: 0x15, 10: 0x14, 12: 0x39, 13: 0x3C, 14: 0x3B}}
FUENTE = "C:/Windows/Fonts/arialbd.ttf"
VENTANA = (28, 16)                                            # lo que se ve del mapa, en casillas: caben 9 por 6 justas


def dibuja(i, s=1):
    return pantalla.a_imagen(np.asarray(i, np.uint8), s).convert("RGB")


def capas(c):
    """La tinta y el papel de cada punto del mapa"""
    k = F.casillas(c)
    t = np.zeros((256, 2), np.uint8)
    for v in range(256):
        t[v] = F.color(c, v)
    return [t[k][:, :, i].repeat(8, 0).repeat(8, 1) for i in (0, 1)]


def pega(o, tin, pap, fig, x, y):
    """Las figuras solo cambian puntos: los colores son los de las casillas de debajo"""
    for j in range(fig.shape[0]):
        for i in range(fig.shape[1]):
            if fig[j, i] != 255 and 0 <= y + j < o.shape[0] and 0 <= x + i < o.shape[1]:
                o[y + j, x + i] = (tin if fig[j, i] else pap)[y + j, x + i]


def mapa(c):
    """El mapa con todo en su sitio, como empieza cada vida"""
    o, (tin, pap) = F.mapa(c), capas(c)
    for k, x, y, v in F.objetos(c):
        n = DIBUJO[c][k] | (0x80 if k in (7, 8) and v & 1 else 0)
        pega(o, tin, pap, F.figura(c, n), 8 * x, 8 * y)
    b = F.M[c][F.OBJETOS[c]:]
    pega(o, tin, pap, F.figura(c, {0: 0, 1: 3, 2: 6, 3: 9}[b[4]]), 8 * b[1], 8 * b[2])
    return o


def rotulo(d, x, y, t, tam, color=(255, 255, 255)):
    f = ImageFont.truetype(FUENTE, tam)
    b = d.textbbox((x, y), t, font=f, anchor="mm")
    d.rectangle((b[0] - 7, b[1] - 6, b[2] + 7, b[3] + 6), fill=(0, 0, 0), outline=color, width=2)
    d.text((x, y), t, font=f, fill=color, anchor="mm")


AMARILLO, AZUL, ROSA, BLANCO = (255, 230, 0), (120, 220, 255), (255, 150, 190), (255, 255, 255)


def con_rotulos(c, es, o):
    im = dibuja(o)
    d = ImageDraw.Draw(im)
    caminos, x, y = (camino.cara_a(), 8, 8) if c == "a" else (camino.cara_b(), 0x7D, 2)
    for q, col in zip(caminos, (AMARILLO, (255, 150, 0), (255, 90, 200))):
        p = [(8 * x + 16, 8 * y + 12)] + [(8 * e[0] + 16, 8 * e[1] + 12) for _t, e in q]
        d.line(p, fill=(0, 0, 0), width=9)
        d.line(p, fill=col, width=5)
        x, y = q[-1][1][:2]
    for k, cx, cy, _v in F.objetos(c):
        if k == 10:
            rotulo(d, 8 * cx + 8, 8 * cy - 12, "O2", 18, AZUL)
        elif k == 9:
            rotulo(d, 8 * cx + 8, 8 * cy - 12, "ARPONES" if es else "HARPOONS", 14, ROSA)
    if c == "a":
        S = [(150, 40, "SALIDA" if es else "START"), (1900, 640, "EL TITANIC" if es else "THE TITANIC"), (110, 640, "MORTAL" if es else "DEADLY")]
    else:
        S = [(1130, 40, "SALIDA" if es else "START"), (8 * 0x41 + 8, 8 * 0x59 - 60, "1 INTERRUPTOR" if es else "1 SWITCH"), (8 * 0xB3 + 8, 8 * 0x5E - 60, "2 EXPLOSIVO" if es else "2 EXPLOSIVE"),
             (8 * 0x1C + 12, 8 * 0x4D - 52, "3 CAJA FUERTE" if es else "3 SAFE"), (1436, 580, "MORTAL" if es else "DEADLY"), (640, 480, "PUERTA 1" if es else "DOOR 1"), (1312, 480, "PUERTA 1" if es else "DOOR 1"), (416, 610, "PUERTA 2" if es else "DOOR 2")]
    for x, y, t in S:
        rotulo(d, min(max(x, 90), 1920), y, t, 24, AMARILLO if t not in ("MORTAL", "DEADLY") else (255, 90, 90))
    return im


def tira(figs, s=4, hueco=6, fondo=5):
    al = max(f.shape[0] for f in figs)
    o = np.full((al + 8, sum(f.shape[1] + hueco for f in figs) + hueco), fondo, np.uint8)
    x = hueco
    for f in figs:
        d = o[4:4 + f.shape[0], x:x + f.shape[1]]
        v = np.where(f == 1, 1, np.where(f == 0, 15, 255))
        d[v != 255] = v[v != 255]
        x += f.shape[1] + hueco
    return dibuja(o, s)


def marco(c):
    p, k = F.marco(c)
    b = np.unpackbits(np.frombuffer(p, np.uint8).reshape(768, 8, 1), axis=2)
    o = np.zeros((192, 256), np.uint8)
    for n in range(768):
        t, f = F.color(c, k[n])
        y, x = n // 32 * 8, n % 32 * 8
        o[y:y + 8, x:x + 8] = np.where(b[n], t, f)
    return o


def carga():
    """La pantalla de carga, que solo lleva la edicion espaniola: puntos en el orden del Spectrum"""
    d = edicion_es.pantalla()
    p, k, t = d[0x96:0x96 + 6144], d[0x96 + 6144:0x96 + 6912], d[0x86:0x96]
    o = np.zeros((192, 256), np.uint8)
    for f in range(24):
        for c in range(32):
            v = k[32 * f + c]
            ti, pa = t[v & 7 | v >> 3 & 8], t[v >> 3 & 15]
            for y in range(8):
                b = p[f // 8 * 2048 + y * 256 + f % 8 * 32 + c]
                for x in range(8):
                    o[8 * f + y, 8 * c + x] = ti if b >> (7 - x) & 1 else pa
    return o


def invitacion(es):
    d = dict(edicion_es.programa("b"))[0x639C][0xC8D4 - 0x639C:][:896] if es else bytes(F.M["b"][0xC8D4:0xCC54])
    b = np.unpackbits(np.frombuffer(d, np.uint8).reshape(56, 16), axis=1)
    return np.where(b, 1, 10)


def reloj(c):
    a = 0xC562 if c == "a" else 0xC714
    return [np.unpackbits(np.frombuffer(bytes(F.M[c][a + 32 * i:][:32]), np.uint8).reshape(16, 2), axis=1) for i in range(10)]


TIRAS = {"buzo": ("a", (0, 1, 2)), "buzo_de_pie": ("a", (6, 7, 8, 9, 10, 11)), "buzo_girando": ("a", (0x0C, 0x0D, 0x0E, 0x0F)), "esqueleto": ("a", (0x16, 0x17, 0x18)), "comido": ("a", (0x19, 0x1A)), "tiburon": ("a", (0x1B, 0x1C, 0x1D)),
         "pez_gordo": ("a", (0x21, 0x22, 0x23)), "pez_de_aletas": ("a", (0x27, 0x28, 0x29)), "pez_redondo": ("a", (0x2D, 0x2E, 0x2F)), "algas": ("a", (0x33, 0x34, 0x35)), "planta": ("a", (0x36, 0x37, 0x38)), "burbujas": ("a", (0x39, 0x3A, 0x3B)),
         "botella": ("a", (0x14,)), "caja_de_arpones": ("a", (0x15,)), "congelado": ("b", (0x16, 0x17, 0x18)), "pez_espada": ("b", (0x1B, 0x1C, 0x1D)), "pulpo": ("b", (0x21, 0x22, 0x23)), "calamar": ("b", (0x27, 0x28, 0x29)), "estrella": ("b", (0x2D, 0x2E, 0x2F)),
         "algas_colgantes": ("b", (0x30, 0x31, 0x32)), "anemona": ("b", (0x33, 0x34, 0x35)), "interruptor": ("b", (0x39, 0x3A)), "explosivo": ("b", (0x3C,)), "caja_fuerte": ("b", (0x3B,))}


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-24s %s" % (n, im.size), flush=True)
    pon("pantalla_carga", dibuja(carga(), 2))
    for c in "ab":
        o = mapa(c)
        for es, s in ((1, ""), (0, "_en")):
            im = con_rotulos(c, es, o)
            pon("mapa_%s%s" % (NOMBRE[c], s), im)
        an, al = 8 * VENTANA[0], 8 * VENTANA[1]
        for f in range(6):
            for k in range(9):
                pon("%s_%d_%d" % (NOMBRE[c], f + 1, k + 1), dibuja(o[al * f:al * (f + 1), an * k:an * (k + 1)], 2))
        pie = np.zeros((8 * 38, 8 * 38), np.uint8)
        for n in range(64):
            y, x = n // 8 * 38 + 3, n % 8 * 38 + 3
            pie[y:y + 32, x:x + 32] = F.pieza(c, n)
        pon("piezas_%s" % NOMBRE[c], dibuja(pie, 2))
        pon("marco_%s" % NOMBRE[c], dibuja(marco(c), 2))
    pon("invitacion", dibuja(invitacion(True), 4))
    pon("invitacion_kixx", dibuja(invitacion(False), 4))
    pon("reloj", tira([1 - r for r in reloj("a")], 4, 6))
    for n, (c, L) in TIRAS.items():
        pon(n, tira([F.figura(c, k) for k in L]))


if __name__ == "__main__":
    main(sys.argv[1])
