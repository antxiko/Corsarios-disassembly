#!/usr/bin/env python3
"""Las dos caras de la cinta (dos TSX), en las dos direcciones.

  prepara   de cada cara a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              cargador.raw  el BIN, 0xD000-0xD400: busca la RAM y lee lo demas (el mismo en las dos caras)
              pantalla.raw  0x8000-0xAFFF: la pantalla de carga, dibujos y colores (la misma en las dos)
              parte_a.raw   0x0100-0xAFFF: la primera parte, de los dos ultimos bloques de la cara A
              parte_b.raw   lo mismo, la segunda, de la cara B
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta_*.json a las dos caras enteras, y mira que su sha256 es el de las originales
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = {"a": "1b5610220b4a106df749d3019b54a0425b032eb1db67ea1520f3a391251d7ec2", "b": "e0aa6a2fa9573e44a4870a19efdd799786229a73640c24df8b94d2999d8ef522"}
NOMBRE = {c: b"\xD0" * 10 + b"corsa" + n for c, n in (("a", b"1"), ("b", b"2"))}
BIN = struct.pack("<HHH", 0xD000, 0xD400, 0xD000)
CORTE = 0x3F00


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques(cara="a"):
    """{numero de bloque del TSX: datos}"""
    return {n: lee(W, "cinta_" + cara, "block%02d.raw" % n) for n in range(4, 9)}


def prepara():
    for c in "ab":
        b = bloques(c)
        assert b[4] == NOMBRE[c] and b[5][:6] == BIN and [len(b[n]) for n in range(5, 9)] == [1031, 0x3000, CORTE, 0x7000]
        for n, d in (("cargador", b[5][6:]), ("pantalla", b[6]), ("parte_" + c, b[7] + b[8])):
            with open(os.path.join(W, n + ".raw"), "wb") as f:
                f.write(d)


def monta(d, c):
    p = lee(d, "parte_%s.bin" % c)
    datos = {4: NOMBRE[c], 5: BIN + lee(d, "cargador.bin"), 6: lee(W, "pantalla.raw"), 7: p[:CORTE], 8: p[CORTE:]}
    with open(os.path.join(RAIZ, "src", "cinta_%s.json" % c), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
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
