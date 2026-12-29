#!/usr/bin/env python3
"""Las dos caras de la cinta (dos TSX), en las dos direcciones. Cada cara es un programa que se carga entero.

  prepara   de cada cara a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              topo.raw        0x9470  la presentacion de Topo Soft, la misma en las dos caras
              ranuras.raw     0xC350  el buscador de RAM, el mismo en las dos caras
              cargador_N.raw  0xDDA0  busca la RAM, abre las paginas, copia el lector y salta a el
              lector_N.raw    0xFA00 en la cara A y 0xFDE8 en la B: lee los cuatro bloques y entra en el juego
              paginas.raw     0xDEAC  pone la RAM en cada pagina, el mismo en las dos caras
              datos_N.raw     0x61A8 en la cara A y 0x639C en la B: tres bloques seguidos, hasta cerca de 0xCC54
              juego_N.raw     0xCD42  el programa de esa cara; se entra por su primer byte
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta_*.json a las dos caras enteras, y mira que su sha256 es el de las originales
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = {"a": "8860cd5599ab918f9bc22e1a0487f13c96e8fde44deba72a0532a62ae7b01150", "b": "b072b37142e5e0a6d72b56c49260fd0595d21a1c3f4e795fa3b0da5f5a45fcd3"}
BINS = {7: (("topo",), struct.pack("<HHH", 0x9470, 0xA50D, 0x9470)), 11: (("cargador_", "lector_", "paginas"), struct.pack("<HHH", 0xDDA0, 0xDEF1, 0xDDA0)), 13: (("ranuras",), struct.pack("<HHH", 0xC350, 0xC44C, 0xC350))}
CORTES = {"cargador_": (0, 26), "lector_": (26, 268), "paginas": (268, None)}
BASIC = {5: "autoejecutable.bas", 9: "carga_%s.bas"}
TROZOS = {"a": (0x1E58, 0x1E58 + 0x0F80, None), "b": (0x1C64, 0x1C64 + 0x0F80, None)}     # donde se parten los datos en tres bloques


def nombres(c):
    n = str("ab".index(c) + 1).encode()
    return {4: b"\xEA" * 10 + b"TITAN" + n, 6: b"\xD0" * 10 + b"LOGOTO", 8: b"\xEA" * 10 + b"LOAD  ", 10: b"\xD0" * 10 + b"LOADF" + n, 12: b"\xD0" * 10 + b"TEST  "}


def modulos(c):
    n = str("ab".index(c) + 1)
    return {b: ([m + n if m[-1] == "_" else m for m in ms], ms, cab) for b, (ms, cab) in BINS.items()}, "datos_" + n, "juego_" + n


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques(c="a"):
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta_" + c, "block%02d.raw" % n) for n in range(4, 18)}


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    sale = {}

    def guarda(m, d):
        assert sale.setdefault(m, d) == d, m                  # lo comun a las dos caras es igual byte a byte
    for c in "ab":
        b = bloques(c)
        for n, x in nombres(c).items():
            assert b[n] == x, n
        bins, datos, juego = modulos(c)
        for n, (ms, claves, cab) in bins.items():
            assert b[n][:6] == cab, ms
            for m, k in zip(ms, claves):
                x, y = CORTES.get(k, (0, None))
                guarda(m, b[n][6:][x:y])
        for n in range(14, 18):
            assert b[n] == cierra(0xFF, b[n][1:-1]), n
        guarda(datos, b"".join(b[n][1:-1] for n in (14, 15, 16)))
        guarda(juego, b[17][1:-1])
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)


def monta(d, c):
    def r(m):
        return lee(d, m + ".bin")
    bins, datos, juego = modulos(c)
    pon = nombres(c)
    pon.update({n: cab + b"".join(r(m) for m in ms) for n, (ms, _k, cab) in bins.items()})
    for n, f in BASIC.items():
        with open(os.path.join(RAIZ, "src", f % ("ab".index(c) + 1) if "%" in f else f), encoding="ascii") as h:
            pon[n] = (h.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n").ljust(256, b"\x1A")
    x = 0
    for n, y in zip((14, 15, 16), TROZOS[c]):
        pon[n] = cierra(0xFF, r(datos)[x:y])
        x = y
    pon[17] = cierra(0xFF, r(juego))
    with open(os.path.join(RAIZ, "src", "cinta_%s.json" % c), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), pon.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    mal = 0
    for c in "ab":
        t = monta(sys.argv[2], c)
        h = hashlib.sha256(t).hexdigest()
        print("  cara %s: %d bytes  %s  %s" % (c.upper(), len(t), h, "IDENTICA a la original" if h == SHA[c] else "DISTINTA"))
        mal += h != SHA[c]
    return mal


if __name__ == "__main__":
    sys.exit(main())
