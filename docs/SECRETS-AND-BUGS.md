# Secrets and bugs

## E and V: full energy

In part one, while playing, press **E and V together**. The energy goes to 99. It works as many times as you like. The number on screen does not change until the next blow.

## CARLES: endless lives

In part two, press **C, A, R, L, E and S** all at once. No more lives are lost for the rest of the game. There is no message.

Both cheats were checked by running them. Carles is a man's name, the Catalan for Charles. We do not know who he is, or what E and V stand for: the tape does not say.

## The two endings

![the lady, and the good ending](imagenes/dama.gif)

![the bad one](imagenes/fin.gif)

The bad ending is more than a sign. When the lives run out, the game **sets the flag count to four** so that there are no giants, takes the view to the bow and creates a pirate next to the lady.

Both finish with the same GAME OVER.

## MSX-DOS in the loader

The loader takes 605 bytes, but 1,025 were recorded on the tape. The rest is what was in memory: **messages from the MSX-DOS command interpreter**.

> Content of destination lost before copy · File creation error · Write error · Insufficient disk space · Current date is · Enter new date: · SunMonTueWedThuFriSat · COMBAT · basic master

`COMBAT` is two file extensions stuck together: COM and BAT.

It is on both sides.

## What nobody uses

- The loader has the beginning of **another way of loading, without a picture** and with a 16 KB piece instead of 28.
- In part two there is a routine for something to **chase you, flying at your height** (0x5EA7 in `parte_b.asm`). No character uses it.
- Both parts have text, music and drawing routines that nobody calls.

## What you do not notice

The last zero of the energy and of the score are painted on the status bar. A blow is worth 1 point, and on screen that is 10.

## The editions

The two TSX tapes we used, their `.cas` copies, two disks and two ROMs made later hold the same game, byte for byte.
