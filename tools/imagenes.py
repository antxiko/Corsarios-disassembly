#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py): los dos niveles, los personajes, las letras y la pantalla de carga.

Uso: imagenes.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from vdp import PALETA  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

P = [tuple(c) for c in PALETA]
FONDO = (70, 70, 110)
# parte, tipo, y que posturas se ensenian (None, todas las distintas)
FIGURAS = {"heroe_1": ("a", 0, None), "soldado": ("a", 1, None), "tira_sables": ("a", 2, None), "fuerte": ("a", 7, None), "bombardero": ("a", 9, None), "mosquetero": ("a", 10, None),
           "duro": ("a", 11, None), "espadachin": ("a", 12, None), "barril": ("a", 3, None), "barca": ("a", 15, None), "cofre": ("a", 16, None), "canon": ("a", 17, None),
           "chica": ("a", 20, None), "bomba": ("a", 22, None), "mosquete": ("a", 14, None), "sable": ("a", 4, None),
           "heroe_2": ("b", 0, range(0, 56)), "marinero": ("b", 3, None), "tonel": ("b", 5, None), "lo_que_cae": ("b", 7, None), "pareja": ("b", 9, None), "colgado": ("b", 11, None),
           "trepador": ("b", 13, None), "pajaro": ("b", 15, None), "pirata": ("b", 19, None), "gigante": ("b", 20, None), "dama": ("b", 21, None), "tiburon": ("b", 22, None), "salpicadura": ("b", 1, None),
           "bandera": ("b", 28, range(1, 3))}
NACE = {"a": {}, "b": {6: 7, 10: 11, 12: 13, 14: 15, 18: 19}}   # de donde salen: se dibuja lo que sale


def color(p, tipo, x):
    c = p.m[p.color_tipo + tipo]
    return p.zona(x) >> 4 if c & 2 else c >> 4


def pinta(im, g, x, y, tinta, s=1):
    for (j, i), v in g.items():
        a, b = x + i * s, y + j * s
        if 0 <= a < im.width and 0 <= b < im.height:
            im.paste(P[tinta] if v else P[1], (a, b, a + s, b + s))


def fondo(p):
    im = Image.new("RGB", (p.columnas * 256, p.filas * 256))
    px = im.load()
    for y, fila in enumerate(p.mapa()):
        for x, n in enumerate(fila):
            pat, c = p.loseta(n)
            for j in range(8):
                for i in range(8):
                    px[x * 8 + i, y * 8 + j] = P[(c >> 4 if pat[j] & 0x80 >> i else c & 15) or 1]
    return im


def nivel(p, gente=True):
    im = fondo(p)
    if gente:
        for t, y, x in p.lista():
            if (p.cara, t) == ("a", 8):                       # la flecha, que va con la ventana
                continue
            q = NACE[p.cara].get(t, t)
            v = p.posturas(q)
            g = p.figura(v[1 if (p.cara, t) in (("b", 28), ("b", 29), ("b", 30), ("b", 31)) else 0])
            pinta(im, g, x, y, color(p, q, x) or 15)
    return im


def en_filas(im, n, titulos):
    """El nivel, que es muy largo, cortado en n filas."""
    an, y = -(-im.width // n), 0
    trozos = [im.crop((k * an, ARRIBA[k], min(im.width, k * an + an), 344)) for k in range(n)]
    out = Image.new("RGB", (an, sum(t.height + 36 for t in trozos)), (24, 24, 32))
    d, f = ImageDraw.Draw(out), ImageFont.load_default(size=22)
    for t, k in zip(trozos, titulos):
        d.text((8, y + 3), k, P[11], font=f)
        out.paste(t, (0, y + 32))
        y += t.height + 36
    return out


def tira(p, tipo, cuales=None, s=3):
    v = p.posturas(tipo)
    v = [v[k] for k in cuales if k < len(v)] if cuales is not None else v
    v = [z for i, z in enumerate(v) if z & 0x7FFF not in {y & 0x7FFF for y in v[:i]}]
    gs = [p.figura(z) for z in v]
    cajas = [(min(x for _y, x in g), min(y for y, _x in g), max(x for _y, x in g) + 1, max(y for y, _x in g) + 1) for g in gs]
    an, al = max(c[2] - c[0] for c in cajas) + 6, max(c[3] - c[1] for c in cajas) + 6
    por = max(1, min(len(v), 960 // (an * s)))
    im = Image.new("RGB", (an * s * por, al * s * -(-len(v) // por)), FONDO)
    for i, (g, c) in enumerate(zip(gs, cajas)):
        pinta(im, g, ((i % por) * an + 3 - c[0]) * s, ((i // por) * al + al - 3 - c[3]) * s, (color(p, tipo, 1) if p.cara == "b" else 0) or 15, s)
    return im


def carga():
    with open(os.path.join(F.RAIZ, "work", "pantalla.raw"), "rb") as f:
        m = f.read()
    im = Image.new("RGB", (256, 192))
    px = im.load()
    for a in range(6144):
        x, y = a >> 3 & 31, (a >> 8) * 8 + (a & 7)
        for i in range(8):
            px[x * 8 + i, y] = P[(m[6144 + a] >> 4 if m[a] & 0x80 >> i else m[6144 + a] & 15) or 1]
    return im


ARRIBA = (0, 136, 136, 136)                                 # la primera linea que se ensenia de cada fila
ZONAS = {"es": ["LA FORTALEZA Y LA SELVA", "LA SELVA Y EL CAMINO DE TABLAS", "LA PLAYA", "EL PUERTO"], "en": ["THE FORTRESS AND THE JUNGLE", "THE JUNGLE AND THE BOARDWALK", "THE BEACH", "THE HARBOUR"]}


def main(c):
    os.makedirs(c, exist_ok=True)

    def g(n, im):
        im.quantize(64, dither=Image.Dither.NONE).save(os.path.join(c, n + ".png"), optimize=True)
    a, b = nivel(F.A).crop((0, 0, 4864, 400)), nivel(F.B).crop((0, 0, 1960, 576))
    g("nivel_1", a)
    g("nivel_2", b)
    for i, suf in (("es", ""), ("en", "_en")):
        x = en_filas(a, 4, ZONAS[i])
        g("mapa_1" + suf, x)
        g("mapa_1%s_peq" % suf, x.resize((x.width * 3 // 4, x.height * 3 // 4), Image.LANCZOS))
    g("mapa_2_peq", b.resize((b.width // 2, b.height // 2), Image.LANCZOS))
    for n, (p, t, q) in FIGURAS.items():
        g("fig_" + n, tira(F.PARTES[p], t, q))
    im = carga()
    im.resize((512, 384), 0).save(os.path.join(c, "pantalla_carga.png"), optimize=True)
    import numpy as np
    import pantalla
    import partida
    for cara, n in (("a", 300), ("b", 420)):
        j = partida.titulo(cara)
        for _ in range(n):
            j.un_cuadro()
        pantalla.a_imagen(np.frombuffer(bytes(j.cuadro), np.uint8).reshape(192, 256), 2).save(os.path.join(c, "titulo_parte_%s.png" % ("1" if cara == "a" else "2")), optimize=True)


if __name__ == "__main__":
    main(sys.argv[1])
