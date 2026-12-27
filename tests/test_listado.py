"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"cargador": 0xD000, "parte_a": 0x0100, "parte_b": 0x0100}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_las_dos_caras_se_montan(self):
        """Con los trozos sale el sha256 de las originales. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            for c in "ab":
                self.assertEqual(hashlib.sha256(monta_cinta.monta(d, c)).hexdigest(), monta_cinta.SHA[c])
        finally:
            shutil.rmtree(d)

    def test_comparten_cargador_y_pantalla(self):
        a, b = monta_cinta.bloques("a"), monta_cinta.bloques("b")
        self.assertEqual((a[5], a[6]), (b[5], b[6]))


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        import subprocess
        for m in ORG:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in ORG:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; CORSARIOS - MSX \(Opera Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["living" + "stone", "last" + " mission", "goo" + "dy", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_los_niveles(self):
        self.assertEqual([(p.columnas, p.filas, len(p.lista())) for p in (F.A, F.B)], [(19, 2, 96), (8, 3, 56)])

    def test_quien_hay(self):
        a, b = ([t for t, _y, _x in p.lista()] for p in (F.A, F.B))
        self.assertEqual((sum(a.count(t) for t in (1, 2, 7, 9, 10, 11, 12, 21)), a.count(19) + a.count(20), a.count(16), a.count(17)), (78, 7, 5, 3))
        self.assertEqual(([b.count(t) for t in (28, 29, 30, 31)], [b.count(t) for t in (20, 25, 26, 27)], b.count(21)), ([1] * 4, [1] * 4, 1))

    def test_los_trucos(self):
        """E y V en la primera parte; C, A, R, L, E y S en la segunda: fila del teclado y bit."""
        from maquina import TECLA
        for p, a, t in ((F.A, 0x67CD, "EV"), (F.B, 0x6A48, "CARLES")):
            n = p.m[a]
            self.assertEqual({(p.m[a + 2 + 2 * k], p.m[a + 1 + 2 * k]) for k in range(n)}, {(TECLA[c][0], 1 << TECLA[c][1]) for c in t})

    def test_restos_del_dos(self):
        for t in (b"Content of destination lost before copy", b"SunMonTueWedThuFriSat", b"COMBAT", b"basic master"):
            self.assertIn(t, crudo("cargador"))


if __name__ == "__main__":
    unittest.main()
