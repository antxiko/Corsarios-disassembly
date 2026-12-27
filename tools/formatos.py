#!/usr/bin/env python3
"""Las pantallas, las losetas y las figuras de las dos partes, leidas de los datos de la cinta (work/parte_?.raw) igual que las lee el codigo."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def _signo(v):
    return -(v & 0x7F) if v & 0x80 else v


def _signo8(v):
    return v - 256 if v & 0x80 else v


class Parte:
    def __init__(self, cara, nivel, tipos, cuantos, colores_tipo, cifras):
        with open(os.path.join(RAIZ, "work", "parte_%s.raw" % cara), "rb") as f:
            self.m = bytes(0x100) + f.read()
        w, self.cara, self.nivel, self.tipos, self.cuantos, self.color_tipo, self.cifras = self.w, cara, nivel, tipos, cuantos, colores_tipo, cifras
        self.columnas, self.filas, self.pantallas, self.losetas, self.colores, self.zonas = (w(nivel + k) for k in (10, 12, 14, 16, 18, 20))
        self.cosas = w(nivel + (28 if w(nivel + 28) > 0x6000 else 26))

    def w(self, a):
        return self.m[a] | self.m[a + 1] << 8

    def pantalla(self, k):
        """32 x 32 losetas de la pantalla k del nivel, como las pone 0x5CCC (parte 1) y 0x6060 (parte 2)."""
        m, p = self.m, self.w(self.pantallas + 2 * k)
        g, a = [[0] * 32 for _ in range(32)], p + 1
        for _ in range(m[p]):
            x, y = m[a], m[a + 1]
            if (x | y) & 0x40:                                # se repite hasta llenar ese ancho y ese alto
                x, y, an, al, z = _signo(x & 0xBF), _signo(y & 0xBF), m[a + 2], m[a + 3], self.w(a + 4)
                a += 6
            else:
                z = self.w(a + 2)
                x, y, an, al = _signo(x), _signo(y), m[z], m[z + 1]
                a += 4
            pw, ph = m[z], m[z + 1]
            for j in range(al):
                for i in range(an):
                    v = m[z + 2 + j % ph * pw + i % pw]
                    if v and 0 <= x + i < 32 and 0 <= y + j < 32:
                        g[y + j][x + i] = v
        return g

    def mapa(self):
        """El nivel entero, en losetas."""
        g = []
        for f in range(self.filas):
            fila = [self.pantalla(f * self.columnas + c) for c in range(self.columnas)]
            g += [sum((p[y] for p in fila), []) for y in range(32)]
        return g

    def loseta(self, n):
        return self.m[self.losetas + 8 * n:self.losetas + 8 * n + 8], self.m[self.colores + n]

    def lista(self, a=None):
        """[(tipo, Y, X)] de las cosas del nivel, o de otra lista."""
        a, r = a or self.cosas, []
        while self.m[a] != 0xFF:
            r.append((self.m[a], self.w(a + 1), self.w(a + 3)))
            a += 5
        return r

    def posturas(self, tipo):
        """Las direcciones de los dibujos de ese tipo; la lista acaba donde empieza otra."""
        ini = {self.w(self.tipos + 8 * t + 6) for t in range(self.cuantos)} | {self.nivel}
        a = p = self.w(self.tipos + 8 * tipo + 6)
        r = []
        while (a == p or a not in ini) and 0x1D00 < self.w(a) & 0x7FFF < 0x58A0:
            r.append(self.w(a))
            a += 2
        return r

    def _simple(self, d, reves, g, y0, x0):
        an, al = self.m[d], self.m[d + 1] & 0x7F
        for y in range(al):
            for x in range(an):
                v = self.m[d + 2 + y * an + x]
                for k in range(4):
                    c = (y0 + y, 4 * x0 + (4 * an - 1 - 4 * x - k if reves else 4 * x + k))
                    if v >> 7 - k & 1:
                        g[c] = 1
                    elif v >> 3 - k & 1:
                        g[c] = 0

    def figura(self, z):
        """{(y, x): 1 tinta o 0 fondo}. El bit 15 le da la vuelta; con el bit 7 del primer byte, son varias partes de cinco bytes."""
        g, rev, d = {}, z >> 15, z & 0x7FFF
        if not self.m[d] & 0x80:
            self._simple(d, rev, g, 0, 0)
            return g
        q = self.w(d + 1)
        for _ in range(self.m[d] & 0x7F):
            p = self.w(q + 3)
            self._simple(p & 0x7FFF, (p >> 15) ^ rev, g, _signo8(self.m[q]), _signo8(self.m[q + 2] if rev else self.m[q + 1]))
            q += 5
        return g

    def zona(self, x):
        """El color de los personajes en esa X del nivel (0x7BE4)."""
        a = self.zonas
        while self.m[a + 1] and self.w(a) < x:
            a += 3
        return self.m[a + 2]


A = Parte("a", 0x73C5, 0x6010, 28, 0x646A, 0x8C15)
B = Parte("b", 0x76A7, 0x64CF, 33, 0x6777, 0x8D7C)
PARTES = {"a": A, "b": B}
