#!/usr/bin/env python3
"""Lo que hace falta para llevar la partida a una escena: variables, fichas y sitios (los nombres, en src/variables_?.txt)."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import VUELTA, Maquina  # noqa: E402

# por parte: la ficha del heroe, lo que mide cada ficha, cuantas hay, la ventana (columna; dos bytes, y otros dos la fila), monta entera, y si se juega o es el titulo
SITIO = {"a": (0x8D65, 0x17, 14, 0x73F5, 0x8C91, 0x96C9), "b": (0x8EB4, 0x12, 33, 0x76D7, 0x8DE5, 0x97C2)}
ENERGIA, PUNTOS = 0x96F2, 0x96F0                             # de la primera parte
VIDAS, BANDERAS, INFINITAS = 0x979B, 0x97BB, 0x97BE          # de la segunda
TRUCO = {"a": ("E", "V"), "b": ("C", "A", "R", "L", "E", "S")}
BASE = {}


def titulo(cara="a"):
    """La parte recien cargada, en su titulo."""
    k = "titulo" + cara
    if k not in BASE:
        BASE["g"] = BASE.get("g") or Maquina()
        BASE["g"].__init__()
        g = BASE["g"].carga(cara)
        g.hasta_pc(VUELTA)
        BASE[k] = g.guarda()
    g = BASE["g"].vuelve(BASE[k])
    g.pulsa()
    g.cara = cara
    return g


def partida(cara="a"):
    """El principio de la partida: se aprieta el disparo en el titulo."""
    k = "partida" + cara
    if k not in BASE:
        g = titulo(cara)
        for _ in range(60):
            g.un_cuadro()
        g.pulsa("espacio")
        for _ in range(400):
            g.hasta_pc(VUELTA)
            if g.mem[SITIO[cara][5]]:
                break
        else:
            raise RuntimeError("no empieza")
        g.pulsa()
        for _ in range(4):
            g.hasta_pc(VUELTA)
        BASE[k] = g.guarda()
    g = BASE["g"].vuelve(BASE[k])
    g.pulsa()
    g.cara = cara
    return g


def fichas(g, tipo=None):
    h, n, c = SITIO[g.cara][:3]
    r = [h + n * k for k in range(c) if g.mem[h + n * k] & 0x80 and g.mem[h + n * k] != 0xFF]
    return [f for f in r if tipo is None or g.mem[f + 0x0B] == tipo]


def quita_de_la_lista(g, *deja):
    """Que no vuelvan a nacer los del nivel que no sean de esos tipos."""
    a = g.w(0x73E3 if g.cara == "a" else 0x76C5)
    while g.mem[a] != 0xFF:
        if g.mem[a + 3] not in deja:
            g.mem[a] = 0
        a += 8


def pon2(g, a, v):
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8


def pon(g, f, y=None, x=None):
    if y is not None:
        pon2(g, f + 0x0C, y)
    if x is not None:
        pon2(g, f + 0x0E, x)


def sitio(g, f):
    return g.w(f + 0x0C), g.w(f + 0x0E)


def a_un_sitio(g, y, x, columna=None, fila=None):
    """Pone al heroe en esa Y y esa X del nivel, y la ventana alrededor; el juego la vuelve a montar entera."""
    h, _n, _c, v, monta, _t = SITIO[g.cara]
    if g.cara == "a":                                        # fuera los que estaban y el paso que cierran
        for f in fichas(g):
            if g.mem[f + 0x0B] not in (0, 8):
                g.mem[f] = 0
        g.mem[0x96DE] = g.mem[0x96E9] = g.mem[0x96EC] = 0
        g.mem[h + 0x15] = x > 704                            # la puerta de la muralla, pasada o no
    pon(g, h, y, x)
    pon2(g, v, max(0, x // 8 - 14) if columna is None else columna)
    pon2(g, v + 2, max(0, y // 8 - 12) if fila is None else fila)
    g.mem[monta] = 0xFF
    for _ in range(3):
        g.hasta_pc(VUELTA)
