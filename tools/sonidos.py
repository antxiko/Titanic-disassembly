#!/usr/bin/env python3
"""La musica del menu y los cinco sonidos. La musica: se ejecuta el motor del juego (0xF0AC), se apunta lo que escribe en el PSG y se sintetiza a su ritmo, una vez por
interrupcion, 50 por segundo. Los sonidos son una sola tanda de registros (0xEFB2) y suenan lo que dure la envolvente del PSG.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

HZ = 50
MUSICA = [(0, 0xF8E6), (1, 0xF8F9), (2, 0xF912)]
TABLA = 0xEFE4
EFECTOS = {"reloj": 0, "blanco": 1, "disparo": 2, "muerte": 3, "coger": 4}
FICHAS, FIN, PON, TOCA = 0xF58A, 0xF62B, 0xF08D, 0xF0AC


def musica(voces=MUSICA, tope=50 * 900):
    """([escrituras de cada paso], por cual vuelve a empezar)"""
    g = P.menu()
    g.z.iff, g.z.sp = 0, 0x6000
    for v in range(3):
        g.llama(PON, a=v, de=0)
    for v, a in voces:
        g.llama(PON, a=v, de=a)
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        # por donde va cada voz, lo que le queda de nota y por donde volvera tras la frase
        e = b"".join(bytes(g.mem[FICHAS + 46 * v + 2:FICHAS + 46 * v + 6]) for v in range(3)) + bytes(g.mem[0xF622:FIN])
        if e in vistos:
            return out, vistos[e]
        vistos[e] = k
        g.llama(TOCA)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    raise RuntimeError("no se repite")


def efecto(n, c="a"):
    """[(registro, valor)] de ese sonido"""
    import formatos as F
    m, a = F.M[c], F.w(c, {"a": TABLA, "b": 0xF2C8}[c] + 2 * n)
    return [(m[a + 1 + 2 * i], m[a + 2 + 2 * i]) for i in range(m[a])]


def main(d):
    from psg_sintesis import a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)

    def pon(n, cu, v, seg=0):
        todo, fundido = desarrolla(cu, v, hz=HZ, fundido=4.0 if not seg else 0.3)
        w = sintetiza(todo, hz=HZ, psg0={7: 0xB8})
        a_mp3(w, os.path.join(d, n + ".mp3"), fundido, hz=HZ)
        print("%-18s %6.2f s, vuelve a %s, maximo %d" % (n, len(cu) / HZ, v, abs(w).max()))
    pon("musica", *musica())
    for n, k in EFECTOS.items():
        r = efecto(k)
        t = 256 * 16 * dict(r).get(12, 0) * 16 / 1789772.5      # lo que tarda la envolvente en bajar: 16 escalones de 256 ciclos por el periodo
        pon(n, [r] + [[]] * int(HZ * max(1.2, t + 0.4)), None, 1)


if __name__ == "__main__":
    main(sys.argv[1])
