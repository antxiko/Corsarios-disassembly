#!/usr/bin/env python3
"""La musica y los efectos de las dos partes: se ejecuta el motor de sonido del juego (0x84D5 en la primera, 0x8763 en la segunda) una vez
por interrupcion, a 50 Hz, se apunta lo que escribe en el PSG y se sintetiza. Cada musica es una vuelta entera: hasta que el estado de los
tres canales se repite, o hasta que acaba.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

# fichero: la parte y su partitura; la musica son tres, y la pide esa rutina
SONIDOS = {"musica_1": ("a", 0x126C), "disparo": ("a", 0x8345), "golpe_recibido": ("a", 0x835F), "cofre": ("a", 0x836A), "al_agua": ("a", 0x837F), "go": ("a", 0x839C), "al_suelo": ("a", 0x83B9),
           "lanza": ("a", 0x83C4), "explosion": ("a", 0x83D4), "coge_arma": ("a", 0x83EE),
           "musica_2": ("b", 0x0E4D), "le_dan": ("b", 0x85ED), "bandera": ("b", 0x85F8), "agua_2": ("b", 0x860D), "letrero": ("b", 0x862A), "se_rompe": ("b", 0x8647), "sable": ("b", 0x8652),
           "cae": ("b", 0x8662), "cae_enemigo": ("b", 0x867C)}
# por parte: los tres canales con sus pilas, donde acaban, la rutina de cada interrupcion, la que pone una partitura en un canal, y las tres calladas
MOTOR = {"a": (0x8CC1, 0x8D4E, 0x84D5, 0x847F, 0x1260), "b": (0x8E15, 0x8EA2, 0x8763, 0x870D, 0x0E41)}


def graba(nombre, tope=50 * 600):
    """([escrituras de cada interrupcion], por cual vuelve a empezar o None)"""
    cara, que = SONIDOS[nombre]
    ini, fin, toca, pon, calla = MOTOR[cara]
    g = P.partida(cara)
    g.llama(calla)
    for _ in range(5):
        g.llama(toca)
    if nombre.startswith("musica"):
        g.llama(que)
    else:
        g.llama(pon, a=0, hl=que)
    g.z.iff = 0
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        e = bytes(g.mem[ini:fin])
        if e in vistos:
            n, a = k - vistos[e], vistos[e]
            while a and out[a - 1] == out[a - 1 + n]:         # lo que suena ya se repetia antes que el estado entero
                a -= 1
            return out[:a + n], a
        vistos[e] = k
        g.llama(toca)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
        if not any(g.mem[ini + 26 * c] & 0x80 for c in range(3)):
            return out, None
    raise RuntimeError("no acaba: " + nombre)


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)
    for n in SONIDOS:
        cu, v = graba(n)
        todo, fundido = desarrolla(cu, v, hz=50, fundido=4.0)
        w = sintetiza(todo, hz=50, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fundido, hz=50)
        print("%-16s %6.2f s, vuelve a %s, %d bytes" % (n, len(cu) / 50, v, os.path.getsize(os.path.join(d, n + ".mp3"))))


if __name__ == "__main__":
    main(sys.argv[1])
