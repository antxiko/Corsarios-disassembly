# Under the hood

## The figures

| | |
|---|---|
| Dump of side A | sha1 `f710f42a0ec0c109c87c5bc76bd5f17468a3617e` |
| Dump of side B | sha1 `ae32cfffa0f1d858d8859f0dc614476c2bf88ff6` |
| Bytes in the listings | 90,625 |
| Code | 24,815 bytes |
| Data, all of it named | 65,810 bytes |
| Instructions | 11,747, 10,830 of them commented: 92.2% |

Reassembled, the three listings give **both sides of the tape, byte for byte**.

The names of the routines, the variables and the data are written by hand, and so are some two hundred comments. The rest is written by a program of ours from those names. The listings are in Spanish.

## The two sides

- `cargador.asm`: what `BLOAD"CAS:",R` loads. It looks for the slot with memory and reads three pieces: the picture, 16 KB and 28 KB. It is the same on both sides.
- `parte_a.asm` and `parte_b.asm`: each part, from 0x0100 to 0xB000. They are **two different programs** with the same engine underneath: two out of three instructions in the second are also in the first.

Each part takes up almost all the memory, so the BIOS is left out and the game brings its own screen routines.

## How it is built

**It uses no sprites.** Everything is put together in a block of memory and copied to the screen in one go: 160 lines in part one and 128 in part two. A figure is a list of pieces, and that is how bodies and legs are combined.

The price is speed. Measured with enemies on screen, each step costs between **10 and 13 screen refreshes**: four to five pictures per second.

The levels are repeated pieces. The 38 screens of part one take up 4 KB.

In part one the enemies **share out the flanks**: there are four places around you, and each one waits for a free one (0x18A4).

| In `parte_a.asm` | |
|---|---|
| `un_cuadro` (0x11D3) | the main loop |
| `h_anda` (0x12D2) | the hero, walking |
| `h_salto` (0x146F) | the jump |
| `h_entra` (0x163F) | going through the gate |
| `limites` (0x16B6) | how far you can go |
| `elige_flanco` (0x18A4) | sharing out the flanks |
| `golpe_entra` (0x1AEC) | whether a blow lands |
| `e_piensa` (0x1D8B) | what an enemy thinks |
| `chica_se_va` (0x232D) | the girl, set free |
| `pon_piezas` (0x5CCC) | building a screen from pieces |
| `ordena_por_y` (0x7915) | who is in front of whom |
| `pinta_parte` (0x7A9E) | drawing a figure |
| `truco` (0x8C31) | the cheat |

| In `parte_b.asm` | |
|---|---|
| `un_cuadro` (0x0DA4) | the main loop |
| `truco` (0x0E79) | the cheat |
| `h_anda` (0x0F5C) | walking and climbing steps |
| `h_en_la_cuerda` (0x1012) | on the rope |
| `quita_vida` (0x116A) | losing a life |
| `tonel_rueda` (0x16E9) | the barrels |
| `gigante` (0x1A11) | the giant |
| `dama` (0x1AF7) | the lady |
| `tiburon` (0x1B8A) | the shark |
| `bandera` (0x1C16) | the flags |
| `recorre_obstaculos` (0x62FB) | what you bump into |


## Checked

- Both levels, drawn from the data, against the map the game builds: **0 tiles different**.
- The address of every picture of the 61 kinds of character, the same as the one the game works out.
- Both cheats, the gate, the chest, the three shots, the boat, the four flags with their giants and both endings, by running them.

**Not checked:** we have not played it from beginning to end, nor on a real MSX.

## Rebuilding it

Put your two sides in the root as `corsarios_a.tsx` and `corsarios_b.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
