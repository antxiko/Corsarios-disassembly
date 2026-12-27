#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

Para llegar a cada escena se escribe en la memoria la situacion de partida; TOCADO dice que en cada una.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA  # noqa: E402


class Camara:
    def __init__(self, g, borde=0):
        self.g, self.im, self.t, self.k, self.borde = g, [], [], 0, borde   # borde: puntos de borde que se ven alrededor

    def foto(self):
        i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)
        if self.borde:
            i = np.pad(i, self.borde, constant_values=self.g.vr[7] & 15 or 1)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += 1

    def cuadros(self, n):
        for _ in range(n):
            self.g.un_cuadro()
            self.foto()

    def hasta(self, *pcs, tope=20000):
        """Hasta que el juego pase por una de esas direcciones."""
        for _ in range(tope):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            self.foto()
        raise RuntimeError("no llega a " + " ".join("%04X" % p for p in pcs))

    def vueltas(self, n=1):
        for _ in range(n):
            self.hasta(VUELTA)

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-26s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


A, B = P.SITIO["a"][0], P.SITIO["b"][0]                      # la ficha del heroe en cada parte


def _teclas(c, *pasos):
    for t, n in pasos:
        c.g.pulsa(*t)
        c.vueltas(n)
    c.g.pulsa()


def _hasta(c, cond, tope=300, cola=6):
    for _ in range(tope):
        c.vueltas()
        if cond():
            break
    else:
        raise AssertionError("no pasa")
    c.vueltas(cola)


def _ve(c, y, x, *deja, solo=False, **k):
    """Al heroe, a ese sitio. Con solo, alli no hay mas que esos tipos."""
    if solo:
        P.quita_de_la_lista(c.g, *deja)
    P.a_un_sitio(c.g, y, x, **k)
    c.cuadros(3)
    c.im, c.t, c.k = [], [], 0


def _pelea(c, vueltas, otros=(1, 2, 7, 9, 10, 11, 12, 21)):
    """Se vuelve hacia el enemigo mas cercano y pega, apretando y soltando el disparo."""
    g = c.g
    for k in range(vueltas):
        y, x = P.sitio(g, A)
        e = min((P.sitio(g, f) for f in P.fichas(g) if g.mem[f + 0x0B] in otros), key=lambda s: abs(s[1] - x) + abs(s[0] - y), default=None)
        t = []
        if e:
            if abs(e[0] - y) > 7:
                t.append("Q" if e[0] < y else "A")
            if abs(e[1] - x) > 40 or (e[1] < x) != bool(g.mem[A + 1] & 4):
                t.append("O" if e[1] < x else "P")
            if not t and k & 1:
                t = ["espacio"]
        g.pulsa(*t)
        c.vueltas()
    g.pulsa()


def titulo_1(c):
    c.cuadros(50 * 24)


def fuerte(c):
    _pelea(c, 60)


def puno(c):
    _ve(c, 256, 1000)
    _pelea(c, 70)


def sable(c):
    c.g.mem[A + 0x13] = 1
    _ve(c, 256, 2900)
    _pelea(c, 60)


def mosquete(c):
    c.g.mem[A + 0x13] = 2
    c.g.mem[0x96EF] = 0
    _ve(c, 248, 1560)
    _pelea(c, 50)


def barriles(c):
    _ve(c, 216, 2260)
    _pelea(c, 55)


def canon(c):
    _ve(c, 256, 1880, 17, solo=True)
    _teclas(c, (("P",), 3), ((), 40))


def cofre(c):
    c.g.llama(0x183D, a=30)
    _ve(c, 256, 860, 16, solo=True)
    _teclas(c, (("P",), 4), ((), 8))


def chica(c):
    _ve(c, 256, 440, 20, solo=True)
    _teclas(c, (("P",), 7), ((), 10))


def puerta(c):
    _ve(c, 224, 600, solo=True)
    _teclas(c, (("P",), 26))


def agua_1(c):
    _ve(c, 216, 4080, solo=True)
    _teclas(c, (("A",), 8), ((), 25))


def barca(c):
    _ve(c, 256, 4448, 15, solo=True)
    c.vueltas(6)
    c.g.pulsa("P", "Q", "espacio")
    _hasta(c, lambda: c.g.mem[A + 3] == 6, 20, 0)
    c.g.pulsa()
    c.vueltas(58)


def titulo_2(c):
    c.cuadros(50 * 24)


def salto(c):
    _ve(c, 256, 1700, solo=True)
    _teclas(c, (("P",), 3), (("P", "Q", "espacio"), 5), (("P",), 3), (("Q", "espacio"), 5), ((), 3), (("O", "Q", "espacio"), 5), ((), 5))


def cubierta(c):
    _teclas(c, (("P",), 8), (("espacio",), 4), (("P",), 6), (("P", "Q"), 8), (("P",), 6), ((), 5))


def cuerda(c):
    _ve(c, 384, 92)
    _teclas(c, (("P", "Q"), 5), (("Q",), 32), ((), 4))


def bandera(c):
    _ve(c, 200, 110)
    _teclas(c, (("O",), 8), ((), 20))


def gigante(c):
    _ve(c, 392, 306)
    c.vueltas(48)


def colgado(c):
    _ve(c, 440, 500)
    _teclas(c, (("P",), 5), ((), 40))


def toneles(c):
    _ve(c, 484, 840)
    _teclas(c, (("P",), 8), ((), 40))


def agua_2(c):
    _ve(c, 480, 1610)
    _teclas(c, (("P",), 6), ((), 30))


def dama(c):
    c.g.mem[P.BANDERAS] = 4
    _ve(c, 440, 1770)
    _teclas(c, (("P",), 12), ((), 90))


def fin(c):
    c.g.mem[P.VIDAS] = 1
    c.g.llama(0x0E6B)
    _ve(c, 480, 1610)
    _teclas(c, (("P",), 6), ((), 118))


SITIO = "el sitio del heroe"
SOLO = SITIO + ", y se ha quitado a quien estorbaba"
NADA = "nada"


def _a():
    return P.partida("a")


def _b():
    return P.partida("b")


ESCENAS = {
    "titulo_1": (lambda: P.titulo("a"), titulo_1, NADA), "fuerte": (_a, fuerte, NADA), "puno": (_a, puno, SITIO), "sable": (_a, sable, SOLO + ", y lleva un sable"),
    "mosquete": (_a, mosquete, SITIO + ", y lleva un mosquete"), "barriles": (_a, barriles, SITIO), "canon": (_a, canon, SOLO), "cofre": (_a, cofre, SOLO + ", y la energia en 30"),
    "chica": (_a, chica, SOLO), "puerta": (_a, puerta, SOLO), "agua_1": (_a, agua_1, SOLO), "barca": (_a, barca, SOLO), "salto": (_a, salto, SOLO),
    "titulo_2": (lambda: P.titulo("b"), titulo_2, NADA), "cubierta": (_b, cubierta, NADA), "cuerda": (_b, cuerda, SITIO), "bandera": (_b, bandera, SITIO), "gigante": (_b, gigante, SITIO),
    "colgado": (_b, colgado, SITIO), "toneles": (_b, toneles, SITIO), "agua_2": (_b, agua_2, SITIO), "dama": (_b, dama, SITIO + " y las cuatro banderas"),
    "fin": (_b, fin, SITIO + " y una sola vida"),
}
TOCADO = {k: v[2] for k, v in ESCENAS.items()}


def main(d, cuales):
    os.makedirs(d, exist_ok=True)
    for n in cuales or ESCENAS:
        monta, juega, _t = ESCENAS[n]
        c = Camara(monta())
        try:
            juega(c)
        except (AssertionError, RuntimeError, StopIteration) as e:
            print("MAL", n, repr(e))
        if c.im:
            c.guarda(os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])
