"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as S  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA  # noqa: E402

A, B = S.A, S.B


def vueltas(g, n):
    for _ in range(n):
        g.hasta_pc(VUELTA)


def hasta(g, cond, tope):
    for k in range(tope):
        if cond():
            return k
        g.hasta_pc(VUELTA)
    raise AssertionError("no pasa")


class Dibujos(unittest.TestCase):
    def test_los_niveles_son_los_del_juego(self):
        """El mapa de losetas que monta el juego, ventana a ventana, contra tools/formatos.py: 0 distintas."""
        for p, monta, mem, v in ((F.A, 0x7775, 0x8EA8, 0x73F5), (F.B, 0x7A58, 0x9107, 0x76D7)):
            g, m, an, al, n = P.partida(p.cara), p.mapa(), (30, 28)[p.cara == "b"], (20, 16)[p.cara == "b"], 0
            for fila in range(0, 32 * p.filas - al, 8):
                for col in range(0, 32 * p.columnas - an, 13):
                    P.pon2(g, v, col)
                    P.pon2(g, v + 2, fila)
                    g.z.iy = v - 5
                    g.llama(monta)
                    n += sum(g.mem[mem + 32 * f + c] != m[fila + f][col + c] for f in range(al) for c in range(an))
            self.assertEqual(n, 0, p.cara)

    def test_los_dibujos_de_las_posturas(self):
        """La direccion de cada postura, igual que la que saca el juego."""
        for p, rut in ((F.A, 0x7B4D), (F.B, 0x7DA5)):
            g = P.partida(p.cara)
            for t in range(p.cuantos):
                for k, z in enumerate(p.posturas(t)):
                    g.z.l, g.z.c = t, k
                    g.llama(rut)
                    self.assertEqual((g.z.h & 0x7F) << 8 | g.z.l, (z & 0x7FFF) + 2, (p.cara, t, k))


class Trucos(unittest.TestCase):
    def test_e_y_v(self):
        g = P.partida("a")
        g.pulsa("E")
        vueltas(g, 3)
        self.assertLess(g.mem[P.ENERGIA], 99)
        g.pulsa("E", "V")
        vueltas(g, 3)
        self.assertEqual(g.mem[P.ENERGIA], 99)

    def test_carles(self):
        """Cae al agua: con el truco no pierde la vida; sin el, si."""
        for truco in (True, False):
            g = P.partida("b")
            if truco:
                g.pulsa(*P.TRUCO["b"])
                vueltas(g, 3)
                g.pulsa()
            self.assertEqual(g.mem[P.INFINITAS], 0xFF if truco else 0)
            P.a_un_sitio(g, 480, 1610)
            g.pulsa("P")
            vueltas(g, 6)
            g.pulsa()
            hasta(g, lambda: g.mem[B + 0x0B] == 1, 40)       # la salpicadura
            vueltas(g, 40)
            self.assertEqual(g.mem[P.VIDAS], 5 if truco else 4)


class Primera(unittest.TestCase):
    def test_la_puerta(self):
        """De la fortaleza no se sale sin pasar por la puerta: 704 es lo mas a la derecha."""
        g = P.partida("a")
        P.quita_de_la_lista(g)
        P.a_un_sitio(g, 256, 600)
        g.pulsa("P")
        vueltas(g, 30)
        self.assertEqual(P.sitio(g, A)[1], 704)
        P.a_un_sitio(g, 224, 600)
        g.pulsa("P")
        vueltas(g, 30)
        self.assertGreater(P.sitio(g, A)[1], 776)
        self.assertEqual(g.mem[A + 0x15] & 1, 1)

    def test_el_cofre(self):
        """Veinte de energia; con 70 o mas, 99."""
        for e, r in ((30, 50), (69, 89), (70, 99)):
            g = P.partida("a")
            P.quita_de_la_lista(g, 16)
            P.a_un_sitio(g, 256, 860)
            g.mem[P.ENERGIA] = e
            g.pulsa("P")
            vueltas(g, 8)
            self.assertEqual(g.mem[P.ENERGIA], r)

    def test_la_barca(self):
        """Hay que saltar a ella desde el embarcadero de abajo; al irse, acaba la parte."""
        g = P.partida("a")
        P.quita_de_la_lista(g, 15)
        P.a_un_sitio(g, 256, 4448)
        vueltas(g, 6)
        g.pulsa("P", "Q", "espacio")
        hasta(g, lambda: g.mem[A + 3] == 6, 20)
        g.pulsa()
        hasta(g, lambda: not g.mem[P.SITIO["a"][5]], 80)

    def test_tres_tiros(self):
        g = P.partida("a")
        P.quita_de_la_lista(g)
        P.a_un_sitio(g, 256, 1200)
        g.mem[A + 0x13], g.mem[0x96EF] = 2, 0
        n = 0
        while g.mem[A + 0x13] and n < 10:
            g.pulsa("espacio")
            vueltas(g, 1)
            g.pulsa()
            vueltas(g, 12)
            n += 1
        self.assertEqual(n, 3)


class Segunda(unittest.TestCase):
    def test_cada_bandera_quita_un_gigante(self):
        for k, (y, x) in enumerate(((380, 280), (440, 600), (470, 1080), (430, 1740))):
            for n in (k, k + 1):
                g = P.partida("b")
                g.mem[P.BANDERAS] = n
                P.a_un_sitio(g, y, x)
                vueltas(g, 3)
                self.assertEqual(bool(P.fichas(g, (20, 25, 26, 27)[k])), n == k, (k, n))

    def test_la_bandera(self):
        g = P.partida("b")
        P.a_un_sitio(g, 200, 110)
        g.pulsa("O")
        hasta(g, lambda: g.mem[P.BANDERAS] == 1, 30)
        self.assertEqual(g.w(0x9799), 100)

    def test_el_beso(self):
        g = P.partida("b")
        g.mem[P.BANDERAS] = 4
        P.a_un_sitio(g, 440, 1770)
        g.pulsa("P")
        hasta(g, lambda: P.fichas(g, 9), 60)
        g.pulsa()
        hasta(g, lambda: not g.mem[P.SITIO["b"][5]], 200)

    def test_el_tiburon(self):
        """Sin vidas: un pirata empuja a la dama y sale el tiburon."""
        g = P.partida("b")
        g.mem[P.VIDAS] = 1
        P.a_un_sitio(g, 480, 1610)
        g.pulsa("P")
        vueltas(g, 6)
        g.pulsa()
        hasta(g, lambda: P.fichas(g, 23), 120)
        hasta(g, lambda: P.fichas(g, 22), 60)


if __name__ == "__main__":
    unittest.main()
