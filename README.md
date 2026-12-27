# Corsarios - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Corsarios** (Opera Soft, 1989) for the MSX, a tape with one part on each side.

- **100 %** of the binary explained: 24,815 bytes of code and 65,810 of named data; not one byte unassigned.
- **92.2 %** of the instructions commented, 1,341 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- Both whole levels on one map: [THE MAPS](docs/THE-MAPS.md).
- The two cheats, the two endings and the MSX-DOS left inside the loader: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/Corsarios-disassembly/>
(in Spanish: <https://antxiko.github.io/Corsarios-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `corsarios_a.tsx`, `corsarios_b.tsx` (sha1 `f710f42a...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
