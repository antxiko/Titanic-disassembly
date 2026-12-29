"""La edicion espaniola, para lo que la inglesa no lleva o lleva cambiado: la pantalla de carga y la invitacion en espaniol.

Se saca de titanic_es.tsx, la cinta del recopilatorio ERBE 88, con las dos caras seguidas. Solo la usan tools/imagenes.py y sus pruebas; los listados son de la inglesa."""
import hashlib
import os
import struct

RUTA = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "titanic_es.tsx")
SHA256 = "c49f2f014d67842caec11ee27a2df741bc4a57e8d7e5e233a744f297c9e881c7"


def bloques():
    with open(RUTA, "rb") as f:
        d = f.read()
    assert hashlib.sha256(d).hexdigest() == SHA256, "no es la cinta de ERBE 88"
    o, r = 10, []
    while o < len(d):
        b = d[o]
        o += 1
        if b == 0x4B:
            n = struct.unpack_from("<I", d, o)[0]
            r.append(d[o + 16:o + 4 + n])
            o += 4 + n
        elif b == 0x10:
            n = struct.unpack_from("<H", d, o + 2)[0]
            r.append(d[o + 4:o + 4 + n])
            o += 4 + n
        elif b == 0x32:
            o += 2 + struct.unpack_from("<H", d, o)[0]
        elif b in (0x21, 0x30):
            o += 1 + d[o]
        elif b == 0x22:
            pass
        elif b == 0x35:
            o += 20 + struct.unpack_from("<I", d, o + 16)[0]
        else:
            raise ValueError(hex(b))
    return r


def pantalla():
    """La pantalla de carga: el codigo que la pinta, los 6144 bytes de puntos como los del Spectrum y los 768 colores. Se ejecuta en 0xAFC8"""
    return bloques()[10][1:-1]


def programa(cara):
    """Los datos y el programa de esa cara, como van en la memoria: [(direccion, bytes)]"""
    b = bloques()[15 * "ab".index(cara):]
    return [({"a": 0x61A8, "b": 0x639C}[cara], b"".join(x[1:-1] for x in b[11:14])), (0xCD42, b[14][1:-1])]
