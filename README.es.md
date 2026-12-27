# Corsarios - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Corsarios** (Opera Soft, 1989) para MSX, una cinta con una parte en cada cara.

- **100 %** del binario explicado: 24.815 bytes de código y 65.810 de datos con nombre; ni un byte sin asignar.
- **92,2 %** de las instrucciones comentadas, 1.341 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los dos niveles enteros en un mapa: [LOS MAPAS](docs/es/LOS-MAPAS.md).
- Los dos trucos, los dos finales y el MSX-DOS que se quedó dentro del cargador: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/Corsarios-disassembly/es/>
(en inglés: <https://antxiko.github.io/Corsarios-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `corsarios_a.tsx`, `corsarios_b.tsx` (sha1 `f710f42a...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
