; ==========================================================================
; CORSARIOS - MSX (Opera Soft) - la segunda parte
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l8b64h:	equ 0x08b64

; ----------------------------------------------------------------------
; DATOS jp_viejo: Tres bytes que se cargan y no se usan: el juego entra en
;   0x0103
;   0x0100..0x0103  (3 bytes)
DATA_jp_viejo:
	defb 0c3h,000h,0c0h	; 0100

; ======================================================================
; CODIGO 0x0103..0x0119  (22 bytes)
; ======================================================================


arranque:		; Pone la pila, prepara la pantalla y entra en la partida
	di			;0103   ; sin interrupciones mientras: los dibujos y colores del marcador
	ld sp,098c3h		;0104   ; los dibujos y colores del marcador
	call prepara		;0107   ; variables, pantalla y marcador
otra_partida:		; Aqui se vuelve al acabar: titulo o partida, segun 0x96C9
	ld sp,098c3h		;010a   ; los dibujos y colores del marcador
	call empieza		;010d   ; todo a cero, el nivel o el titulo, y la primera pantalla
vuelta:		; Llama una y otra vez al estado del juego
	call salta_al_estado		;0110   ; salta a la rutina que diga 0x0119
	jr vuelta		;0113   ; llama una y otra vez al estado del juego
salta_al_estado:		; Salta a la rutina que diga 0x0119
	ld hl,(00119h)		;0115   ; la rutina de cada vuelta
	jp (hl)			;0118   ; salta a la rutina de cada vuelta

; ----------------------------------------------------------------------
; DATOS estado: La rutina que se llama en cada vuelta
;   0x0119..0x011b  (2 bytes)
DATA_estado:
	defb 0a4h,00dh	; 0119

; ----------------------------------------------------------------------
; DATOS pantallas: Donde empieza cada pantalla del nivel: 8 a lo ancho y 3 a
;   lo alto
;   0x011b..0x014b  (48 bytes)
DATA_pantallas:
	defb 04bh,001h,076h,001h,077h,001h,0b4h,001h,0d1h,001h,028h,002h,02dh,002h,090h,002h	; 011b  K.v.w.....(.-...
	defb 091h,002h,036h,003h,087h,003h,01eh,004h,049h,004h,098h,004h,0cbh,004h,070h,005h	; 012b  ..6.....I.....p.
	defb 095h,005h,0cah,005h,00bh,006h,038h,006h,04fh,006h,070h,006h,097h,006h,0b2h,006h	; 013b  ......8.O.p.....

; ----------------------------------------------------------------------
; DATOS piezas: Las pantallas y las piezas: cuantas, y por cada una columna,
;   fila, a veces cuantas veces se repite, y la pieza con su ancho, su alto y
;   sus losetas
;   0x014b..0x0aef  (2468 bytes)
DATA_piezas:
	defb 008h,00eh,00fh,0d1h,00ah,04eh,05bh,003h,001h,0deh,008h,04eh,01fh,002h,001h,00dh	; 014b  .....N[....N....
	defb 009h,00bh,01ah,0deh,008h,010h,017h,0b5h,00ah,010h,05fh,003h,001h,091h,008h,00bh	; 015b  .........._.....
	defb 05fh,003h,001h,030h,008h,00fh,053h,001h,004h,0bah,00ah,000h,00bh,007h,05dh,002h	; 016b  _..0..S.......].
	defb 003h,0abh,008h,009h,053h,001h,005h,08bh,008h,007h,009h,0d1h,00ah,007h,05ah,002h	; 017b  ....S.........Z.
	defb 003h,0abh,008h,047h,01fh,002h,001h,00dh,009h,047h,059h,003h,001h,0deh,008h,004h	; 018b  ...G.....GY.....
	defb 018h,0deh,008h,009h,011h,0b5h,00ah,004h,05dh,003h,003h,030h,008h,009h,05dh,003h	; 019b  ........]..0..].
	defb 003h,091h,008h,008h,04dh,001h,004h,0bah,00ah,006h,05fh,00fh,001h,008h,030h,008h	; 01ab  ....M....._...0.
	defb 01eh,009h,045h,00ah,01fh,00dh,0deh,008h,017h,017h,045h,00ah,05ch,017h,004h,003h	; 01bb  ..E.......E.\...
	defb 056h,00ah,01fh,01ah,030h,008h,012h,005h,00ch,051h,009h,005h,00fh,091h,008h,0c1h	; 01cb  V...0....Q......
	defb 00fh,006h,008h,030h,008h,001h,00ch,041h,009h,004h,040h,001h,00dh,08bh,008h,002h	; 01db  ...0...A..@.....
	defb 052h,002h,00eh,0abh,008h,043h,003h,003h,001h,08eh,008h,004h,008h,00dh,009h,042h	; 01eb  R....C.........B
	defb 016h,002h,001h,00dh,009h,042h,04dh,003h,001h,0deh,008h,082h,009h,045h,00ah,008h	; 01fb  .....BM......E..
	defb 009h,071h,00ah,081h,00dh,0deh,008h,003h,009h,056h,00ah,0c4h,017h,00fh,003h,056h	; 020b  .q.......V.....V
	defb 00ah,00bh,017h,071h,00ah,004h,01ah,091h,008h,081h,01ah,030h,008h,001h,01dh,01ch	; 021b  ...q.......0....
	defb 045h,00ah,014h,043h,05bh,009h,001h,04bh,009h,002h,05fh,003h,001h,030h,008h,007h	; 022b  E..C[..K.._..0..
	defb 01fh,091h,008h,045h,013h,006h,008h,091h,008h,003h,013h,030h,008h,005h,059h,002h	; 023b  ...E.......0..Y.
	defb 007h,0abh,008h,006h,000h,0d1h,00ah,007h,049h,001h,00dh,08bh,008h,046h,00ch,003h	; 024b  ........I....F..
	defb 001h,08eh,008h,007h,00fh,00dh,009h,045h,055h,003h,001h,0deh,008h,007h,007h,0b5h	; 025b  .......EU.......
	defb 00ah,00bh,010h,071h,00ah,006h,010h,056h,00ah,001h,010h,045h,00ah,083h,01ch,045h	; 026b  ...q...V...E...E
	defb 00ah,042h,01ch,00ah,003h,056h,00ah,00ch,01ch,071h,00ah,002h,014h,0deh,008h,007h	; 027b  .B...V...q......
	defb 044h,001h,003h,0bah,00ah,000h,021h,057h,019h,009h,002h,0d3h,006h,049h,012h,013h	; 028b  D.....!W.....I..
	defb 002h,0d9h,006h,00bh,007h,030h,008h,04bh,04fh,008h,003h,04bh,009h,010h,007h,091h	; 029b  .....0.KO..K....
	defb 008h,00bh,009h,00ah,00ah,00eh,040h,002h,013h,0abh,008h,004h,01fh,0b3h,006h,049h	; 02ab  ......@........I
	defb 01dh,017h,005h,0e7h,007h,003h,012h,0b3h,006h,043h,015h,013h,002h,0d3h,006h,049h	; 02bb  .........C.....I
	defb 014h,011h,001h,03eh,007h,002h,012h,0dfh,007h,008h,00fh,0d7h,007h,057h,01bh,009h	; 02cb  ...>.........W..
	defb 001h,02dh,008h,016h,012h,0dfh,006h,043h,017h,013h,001h,0b7h,007h,044h,01ch,01ch	; 02db  .-.....C.....D..
	defb 001h,0b7h,007h,014h,010h,0c0h,00ah,004h,00bh,0d1h,00ah,00eh,013h,0b2h,008h,012h	; 02eb  ................
	defb 00fh,01dh,008h,008h,006h,0efh,009h,011h,00fh,03dh,00ah,006h,004h,045h,00ah,04bh	; 02fb  .........=...E.K
	defb 004h,00ah,003h,056h,00ah,015h,004h,071h,00ah,047h,018h,010h,004h,0beh,007h,043h	; 030b  ...V...q.G.....C
	defb 018h,014h,004h,0a5h,007h,010h,0c1h,003h,005h,091h,008h,00bh,0c1h,003h,005h,030h	; 031b  ...............0
	defb 008h,005h,04fh,001h,004h,0bah,00ah,016h,018h,041h,007h,00fh,0c1h,019h,01ch,002h	; 032b  ..O......A......
	defb 0d3h,006h,05bh,01fh,005h,002h,0d3h,006h,01bh,018h,044h,007h,0c5h,01dh,008h,005h	; 033b  ..[.......D.....
	defb 0e7h,007h,0c0h,01bh,01ah,001h,02dh,008h,040h,016h,020h,002h,0d9h,006h,0c3h,01ch	; 034b  ......-.@. .....
	defb 01dh,001h,0b7h,007h,003h,01dh,0a5h,007h,00eh,01dh,0a5h,007h,040h,018h,01bh,001h	; 035b  ............@...
	defb 03eh,007h,008h,01dh,007h,008h,01ch,010h,045h,00ah,052h,05dh,008h,003h,0e7h,007h	; 036b  >.......E.R]....
	defb 01ah,059h,001h,007h,0d3h,007h,01ah,05bh,001h,005h,03eh,009h,01fh,0c1h,01fh,015h	; 037b  .Y.....[..>.....
	defb 002h,0d3h,006h,085h,018h,044h,007h,014h,01ch,0dfh,006h,00ch,014h,091h,008h,00bh	; 038b  .....D..........
	defb 04dh,002h,007h,051h,009h,004h,045h,003h,00fh,030h,008h,045h,054h,007h,008h,04bh	; 039b  M..Q..E..0.ET..K
	defb 009h,009h,013h,00ah,00ah,045h,04dh,006h,003h,04bh,009h,004h,00eh,00ah,00ah,05eh	; 03ab  .....EM..K.....^
	defb 01fh,002h,003h,030h,009h,042h,01ch,018h,002h,0d9h,006h,007h,0c0h,002h,01dh,0abh	; 03bb  ...0.B..........
	defb 008h,0c0h,016h,001h,002h,0d9h,006h,042h,01eh,016h,001h,03eh,007h,007h,01dh,0b2h	; 03cb  .......B...>....
	defb 008h,00fh,019h,03dh,00ah,00bh,002h,071h,00ah,006h,002h,056h,00ah,001h,002h,045h	; 03db  ...=...q...V...E
	defb 00ah,084h,010h,045h,00ah,010h,010h,071h,00ah,006h,019h,067h,00ah,001h,016h,0d3h	; 03eb  ...E...q...g....
	defb 007h,01dh,01fh,0ech,009h,001h,00bh,0efh,009h,041h,010h,00fh,003h,056h,00ah,004h	; 03fb  .........A...V..
	defb 0c3h,003h,005h,030h,008h,009h,0c3h,003h,005h,091h,008h,009h,005h,091h,008h,002h	; 040b  ...0............
	defb 014h,030h,008h,009h,01fh,00fh,030h,008h,01dh,004h,030h,008h,05fh,042h,001h,00ah	; 041b  .0....0...0._B..
	defb 04bh,009h,0c2h,01fh,022h,003h,030h,009h,01dh,007h,0b8h,008h,014h,00ch,045h,00ah	; 042b  K...".0.......E.
	defb 059h,00ch,007h,003h,056h,00ah,01fh,086h,030h,008h,01dh,017h,030h,008h,010h,081h	; 043b  Y...V...0...0...
	defb 00fh,030h,008h,004h,00fh,091h,008h,040h,057h,006h,008h,04bh,009h,006h,004h,091h	; 044b  .0.....@W..K....
	defb 008h,0c1h,042h,008h,00ah,04bh,009h,0c2h,01fh,022h,003h,030h,009h,002h,0c0h,002h	; 045b  ..B..K...".0....
	defb 020h,0abh,008h,042h,00bh,002h,001h,00dh,009h,041h,003h,004h,001h,08eh,008h,083h	; 046b   ..B.....A......
	defb 007h,0b8h,008h,0c2h,00ch,00fh,003h,056h,00ah,00dh,00ch,071h,00ah,001h,01ch,067h	; 047b  .......V...q...g
	defb 00ah,004h,086h,091h,008h,081h,086h,030h,008h,006h,017h,091h,008h,009h,0c2h,01fh	; 048b  .......0........
	defb 018h,003h,030h,009h,057h,01ah,009h,002h,0d9h,006h,05bh,01dh,005h,002h,0d3h,006h	; 049b  ..0.W.....[.....
	defb 016h,01ch,04ah,008h,05bh,01ch,005h,001h,03eh,007h,01ah,00ch,045h,00ah,05fh,00ch	; 04ab  ..J.[...>...E._.
	defb 001h,003h,056h,00ah,05fh,01fh,001h,004h,0beh,007h,05bh,01fh,005h,004h,0a5h,007h	; 04bb  ..V._.....[.....
	defb 022h,018h,015h,045h,00ah,01dh,015h,056h,00ah,00eh,01dh,0c0h,009h,042h,057h,003h	; 04cb  "..E...V.....BW.
	defb 003h,04bh,009h,043h,049h,006h,003h,04bh,009h,002h,0c1h,003h,007h,030h,008h,007h	; 04db  .K.CI..K.....0..
	defb 081h,091h,008h,006h,013h,051h,009h,0c1h,01ah,009h,002h,0d9h,006h,005h,0c0h,002h	; 04eb  .....Q..........
	defb 01bh,0abh,008h,0c1h,01dh,00fh,002h,0d3h,006h,008h,01ah,085h,007h,0c0h,01ch,008h	; 04fb  ................
	defb 001h,03eh,007h,00dh,01ah,0d7h,007h,044h,003h,004h,001h,08eh,008h,005h,01bh,0b2h	; 050b  .>.....D........
	defb 008h,045h,00bh,002h,001h,00dh,009h,007h,017h,0d7h,007h,012h,01bh,0c0h,009h,01eh	; 051b  .E..............
	defb 014h,0d2h,009h,000h,006h,0b8h,008h,0c1h,00ch,00fh,003h,056h,00ah,00eh,00ch,071h	; 052b  ...........V...q
	defb 00ah,004h,017h,067h,00ah,0c1h,01fh,00ch,004h,0beh,007h,0c1h,01fh,010h,004h,0a5h	; 053b  ...g............
	defb 007h,009h,049h,002h,003h,051h,009h,001h,049h,002h,003h,041h,009h,002h,00fh,030h	; 054b  ..I..Q..I..A...0
	defb 008h,01eh,014h,095h,00ah,016h,019h,0c0h,009h,01ah,017h,0c0h,009h,00eh,01ch,05bh	; 055b  ...............[
	defb 009h,018h,01ch,079h,00ah,009h,002h,015h,056h,00ah,083h,015h,056h,00ah,082h,014h	; 056b  ...y....V...V...
	defb 0d2h,009h,082h,014h,095h,00ah,00ch,015h,071h,00ah,007h,015h,056h,00ah,004h,011h	; 057b  ........q...V...
	defb 0d2h,009h,00ah,00eh,0d2h,009h,088h,01ch,079h,00ah,00ah,044h,002h,012h,002h,0d3h	; 058b  ........y..D....
	defb 006h,058h,003h,008h,002h,010h,009h,004h,081h,0b3h,006h,011h,001h,0b7h,007h,00bh	; 059b  .X..............
	defb 001h,0b7h,007h,049h,083h,017h,005h,0e7h,007h,058h,002h,008h,001h,02dh,008h,058h	; 05ab  ...I.....X...-.X
	defb 001h,008h,001h,0b7h,007h,016h,001h,023h,008h,044h,044h,012h,001h,010h,009h,00ch	; 05bb  .......#.DD.....
	defb 05bh,081h,005h,002h,0d3h,006h,01bh,088h,044h,007h,0c8h,003h,028h,002h,010h,009h	; 05cb  [.......D...(...
	defb 0c5h,083h,008h,005h,0e7h,007h,0c0h,002h,020h,001h,02dh,008h,0c3h,001h,023h,001h	; 05db  ........ .-...#.
	defb 0b7h,007h,003h,083h,0a5h,007h,00eh,083h,0a5h,007h,008h,083h,007h,008h,052h,0c3h	; 05eb  ..............R.
	defb 008h,004h,0e7h,007h,01ah,0c1h,001h,002h,0d3h,007h,01ah,0c0h,001h,001h,03eh,009h	; 05fb  ..............>.
	defb 008h,0c1h,081h,015h,002h,0d3h,006h,085h,088h,044h,007h,014h,084h,0dfh,006h,0cah	; 060b  .........D......
	defb 003h,02ah,002h,010h,009h,05eh,081h,002h,003h,030h,009h,0c0h,002h,014h,001h,02dh	; 061b  .*...^...0.....-
	defb 008h,0c0h,001h,014h,001h,0b7h,007h,05eh,002h,002h,001h,03eh,007h,004h,0cch,003h	; 062b  .......^...>....
	defb 02ch,002h,010h,009h,0c2h,081h,022h,003h,030h,009h,0c0h,002h,020h,001h,03eh,007h	; 063b  ,.....".0... .>.
	defb 011h,001h,06fh,008h,006h,0ceh,003h,02eh,002h,010h,009h,0c2h,081h,022h,003h,030h	; 064b  ..o..........".0
	defb 009h,002h,0c0h,002h,001h,0abh,008h,0c0h,002h,020h,001h,03eh,007h,016h,001h,06fh	; 065b  ......... .>...o
	defb 008h,002h,001h,0b2h,008h,007h,0c1h,003h,021h,002h,010h,009h,0c2h,081h,018h,003h	; 066b  ........!.......
	defb 030h,009h,016h,084h,04ah,008h,0c0h,002h,016h,001h,03eh,007h,08ah,001h,06fh,008h	; 067b  0...J.....>...o.
	defb 05fh,081h,001h,004h,0beh,007h,05bh,081h,005h,004h,0a5h,007h,005h,0c3h,003h,011h	; 068b  _.....[.........
	defb 002h,010h,009h,00eh,083h,0c0h,009h,0c1h,081h,00ch,004h,0beh,007h,0c1h,081h,010h	; 069b  ................
	defb 004h,0a5h,007h,00eh,084h,05bh,009h,000h,006h,005h,000h,000h,000h,000h,059h,058h	; 06ab  .....[........YX
	defb 000h,000h,059h,058h,05ah,05ah,059h,058h,05ah,05ah,05ch,05bh,000h,000h,000h,000h	; 06bb  ..YXZZYXZZ\[....
	defb 000h,000h,000h,05bh,000h,000h,000h,000h,002h,002h,001h,003h,002h,004h,002h,002h	; 06cb  ...[............
	defb 056h,05fh,057h,000h,00ah,009h,000h,000h,000h,000h,000h,000h,065h,000h,000h,000h	; 06db  V_W.........e...
	defb 000h,000h,000h,000h,000h,000h,01ch,065h,000h,000h,000h,000h,000h,000h,009h,008h	; 06eb  .......e........
	defb 0a2h,01ch,065h,000h,05dh,004h,009h,008h,014h,012h,013h,0a2h,01ch,065h,05eh,05dh	; 06fb  ..e.]........e^]
	defb 014h,012h,013h,014h,012h,013h,0a2h,01ch,010h,05eh,05dh,014h,012h,013h,014h,012h	; 070b  .........^].....
	defb 013h,0a2h,019h,010h,05eh,05dh,014h,012h,013h,014h,012h,007h,000h,000h,000h,000h	; 071b  ....^]..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,000h,000h,000h	; 072b  ................
	defb 001h,001h,000h,001h,001h,004h,001h,001h,081h,007h,009h,004h,004h,004h,004h,004h	; 073b  ................
	defb 021h,04ah,004h,004h,004h,021h,04ah,012h,006h,004h,021h,020h,022h,04ah,012h,006h	; 074b  !J...!J...! "J..
	defb 020h,055h,0cch,022h,04ah,012h,006h,022h,0cbh,0d6h,022h,04ah,012h,006h,022h,0cdh	; 075b   U."J..".."J..".
	defb 0d6h,022h,04ah,012h,006h,022h,0ceh,0cfh,022h,04ah,012h,007h,000h,000h,000h,000h	; 076b  ."J..".."J......
	defb 000h,000h,000h,000h,017h,000h,000h,000h,000h,000h,006h,005h,028h,029h,000h,000h	; 077b  ............()..
	defb 000h,000h,02ah,02bh,028h,029h,000h,000h,01ah,01bh,02ah,02bh,028h,029h,000h,000h	; 078b  ..*+()....*+()..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01ah,000h,004h,004h,030h,031h,032h,033h	; 079b  ............0123
	defb 034h,035h,036h,037h,038h,0ebh,03ah,03bh,03ch,03dh,03eh,03fh,005h,001h,040h,041h	; 07ab  45678.:;<=>?..@A
	defb 042h,043h,044h,004h,004h,046h,047h,047h,048h,04ah,04ch,04ch,049h,04ah,04ch,04ch	; 07bb  BCD..FGGHJLLIJLL
	defb 049h,04bh,04bh,04bh,04bh,001h,001h,000h,001h,002h,044h,0d2h,002h,003h,00ch,00dh	; 07cb  IKKKK.....D.....
	defb 00eh,00fh,00ah,00bh,002h,003h,00ch,00dh,00eh,00fh,00ah,005h,006h,005h,0a6h,0a7h	; 07db  ................
	defb 046h,047h,047h,048h,0b1h,0b2h,04ah,04ch,04ch,049h,0b1h,0b2h,04ah,04ch,04ch,049h	; 07eb  FGGH..JLLI..JLLI
	defb 0b1h,0b2h,04bh,04bh,04bh,04bh,0b1h,0b2h,000h,000h,000h,000h,005h,004h,04fh,04fh	; 07fb  ..KKKK........OO
	defb 04fh,04fh,04fh,0f0h,0f1h,0f2h,0f3h,0f4h,0f5h,0f6h,0f2h,0f2h,0f7h,054h,054h,054h	; 080b  OOO..........TTT
	defb 054h,054h,001h,001h,000h,001h,001h,000h,002h,004h,0f8h,0f9h,0fah,000h,0fbh,0fch	; 081b  TT..............
	defb 0fdh,01eh,001h,001h,0aah,003h,008h,000h,000h,067h,000h,06eh,067h,000h,06ch,067h	; 082b  .........g.ng.lg
	defb 000h,06dh,067h,000h,067h,067h,06eh,067h,067h,06ch,067h,067h,06dh,067h,067h,005h	; 083b  .mg.ggngglggmgg.
	defb 007h,04ah,025h,004h,004h,004h,04eh,04dh,04ah,025h,004h,04eh,04dh,04ah,022h,024h	; 084b  .J%...NMJ%.NMJ"$
	defb 04eh,04dh,04ah,022h,022h,04eh,04dh,04ah,022h,022h,04eh,04dh,04ah,022h,022h,018h	; 085b  NMJ""NMJ""NMJ"".
	defb 04dh,04ah,022h,022h,00dh,002h,050h,051h,053h,053h,053h,053h,053h,053h,053h,053h	; 086b  MJ""..PQSSSSSSSS
	defb 053h,062h,063h,052h,052h,052h,052h,052h,052h,052h,052h,052h,052h,052h,064h,004h	; 087b  SbcRRRRRRRRRRRd.
	defb 001h,001h,077h,001h,001h,079h,003h,008h,067h,068h,000h,067h,069h,000h,067h,06ah	; 088b  ..w..y..gh.gi.gj
	defb 000h,067h,06bh,000h,067h,067h,068h,067h,067h,069h,067h,067h,06ah,067h,067h,06bh	; 089b  .gk.gghggiggjggk
	defb 002h,001h,060h,077h,001h,001h,000h,002h,002h,07ch,07dh,07ah,07bh,00ch,003h,000h	; 08ab  ..`w.....|}z{...
	defb 01eh,072h,072h,072h,060h,077h,072h,072h,072h,01eh,000h,000h,01eh,075h,075h,075h	; 08bb  .rrr`wrrr....uuu
	defb 060h,077h,075h,075h,075h,01eh,000h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 08cb  `wuuu..qqqqqqqqq
	defb 071h,071h,071h,009h,005h,000h,000h,000h,070h,070h,070h,000h,000h,000h,000h,000h	; 08db  qqq.....ppp.....
	defb 000h,060h,077h,077h,000h,000h,000h,01eh,072h,072h,060h,077h,077h,072h,072h,01eh	; 08eb  .`ww....rr`wwrr.
	defb 01eh,075h,075h,060h,077h,077h,075h,075h,01eh,071h,071h,071h,071h,071h,071h,071h	; 08fb  .uu`wwuu.qqqqqqq
	defb 071h,071h,001h,001h,07eh,00fh,002h,01fh,01fh,0ech,01fh,01fh,01fh,01fh,0ech,01fh	; 090b  qq..~...........
	defb 01fh,01fh,01fh,0ech,01fh,01fh,01dh,01dh,01eh,01dh,01dh,01dh,01dh,01eh,01dh,01dh	; 091b  ................
	defb 01dh,01dh,01eh,01dh,01dh,004h,003h,0b3h,0e9h,0e9h,0e9h,0d2h,0d9h,0d9h,0edh,0d9h	; 092b  ................
	defb 0d9h,0d9h,0d9h,001h,001h,000h,002h,004h,000h,067h,06eh,067h,06ch,067h,06dh,067h	; 093b  .........gnglgmg
	defb 002h,002h,067h,067h,067h,067h,002h,004h,067h,068h,067h,069h,067h,06ah,067h,06bh	; 094b  ..gggg..ghgigjgk
	defb 00bh,009h,000h,000h,000h,000h,000h,000h,000h,000h,066h,0eah,000h,000h,000h,000h	; 095b  ..........f.....
	defb 000h,000h,000h,000h,000h,015h,02fh,000h,000h,000h,000h,000h,000h,000h,000h,039h	; 096b  ....../........9
	defb 0b4h,0b5h,000h,000h,000h,000h,000h,000h,000h,000h,0b6h,0b7h,0b8h,0b9h,000h,000h	; 097b  ................
	defb 000h,000h,000h,000h,000h,0bah,0bbh,0bch,000h,000h,0beh,0bfh,0c0h,0c5h,0c6h,0c7h	; 098b  ................
	defb 0c8h,0b4h,0c9h,000h,000h,0cah,0d0h,0d1h,0d3h,0d5h,0d7h,0d8h,0dah,000h,000h,01eh	; 099b  ................
	defb 01eh,01eh,0dch,0e0h,0e1h,0e2h,0e3h,0b4h,000h,000h,01eh,01eh,01eh,01eh,0e4h,0e5h	; 09ab  ................
	defb 0e6h,0e7h,0e8h,000h,000h,004h,004h,000h,000h,000h,07fh,000h,07fh,080h,082h,080h	; 09bb  ................
	defb 082h,084h,000h,084h,000h,000h,000h,006h,004h,000h,000h,000h,000h,000h,085h,000h	; 09cb  ................
	defb 000h,000h,085h,083h,084h,000h,085h,083h,084h,000h,000h,083h,084h,000h,000h,000h	; 09db  ................
	defb 000h,001h,001h,000h,005h,005h,000h,061h,000h,000h,000h,092h,087h,088h,000h,000h	; 09eb  .......a........
	defb 091h,089h,087h,088h,000h,000h,08bh,08ch,087h,08eh,000h,08fh,090h,08dh,08ah,007h	; 09fb  ................
	defb 007h,000h,000h,000h,000h,000h,000h,000h,092h,087h,088h,000h,000h,000h,000h,091h	; 0a0b  ................
	defb 089h,087h,088h,000h,000h,000h,000h,08bh,089h,087h,088h,000h,000h,000h,08fh,08bh	; 0a1b  ................
	defb 089h,087h,088h,000h,000h,000h,08fh,08bh,08ch,087h,08eh,000h,000h,000h,08fh,090h	; 0a2b  ................
	defb 08dh,08ah,003h,002h,000h,088h,000h,090h,087h,06fh,005h,003h,073h,076h,076h,076h	; 0a3b  .........o..svvv
	defb 076h,000h,093h,094h,095h,096h,000h,000h,000h,09ch,09dh,005h,003h,076h,076h,076h	; 0a4b  v............vvv
	defb 076h,076h,097h,095h,095h,095h,09bh,09eh,09fh,099h,09ah,09dh,004h,002h,079h,079h	; 0a5b  vv............yy
	defb 079h,079h,000h,07eh,07eh,000h,003h,002h,076h,076h,074h,0a1h,0a0h,000h,00dh,002h	; 0a6b  yy.~~...vvt.....
	defb 0eah,0eah,0eah,0eah,0eah,0eah,0eah,0eah,0eah,0eah,0eah,0eah,0eah,05fh,05fh,05fh	; 0a7b  .............___
	defb 05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,006h,005h,000h,000h,000h,000h	; 0a8b  __________......
	defb 000h,07fh,000h,000h,000h,086h,080h,082h,000h,0adh,080h,082h,0afh,000h,0aeh,082h	; 0a9b  ................
	defb 084h,000h,000h,000h,084h,000h,000h,000h,000h,000h,001h,003h,078h,07eh,077h,001h	; 0aab  ............x~w.
	defb 001h,06eh,001h,001h,000h,003h,005h,0a3h,0a4h,0a5h,0a8h,0a9h,0abh,0ach,0b0h,0bdh	; 0abb  .n..............
	defb 0c3h,0c4h,0d4h,000h,0ddh,0deh,002h,004h,000h,0dfh,000h,0eeh,0efh,0feh,0ffh,06eh	; 0acb  ...............n
	defb 004h,003h,016h,023h,000h,000h,026h,027h,02ch,02dh,02eh,045h,000h,000h,001h,001h	; 0adb  ...#..&',-.E....
	defb 000h,001h,001h,000h	; 0aeb

; ----------------------------------------------------------------------
; DATOS suelos_de_pantalla: Por cada pantalla, su lista de suelos y paredes
;   0x0aef..0x0b1f  (48 bytes)
DATA_suelos_de_pantalla:
	defb 01fh,00bh,026h,00bh,029h,00bh,02eh,00bh,035h,00bh,03ch,00bh,041h,00bh,046h,00bh	; 0aef  ..&.)...5.<.A.F.
	defb 049h,00bh,05ch,00bh,069h,00bh,078h,00bh,07dh,00bh,082h,00bh,089h,00bh,096h,00bh	; 0aff  I.\.i.x.}.......
	defb 09dh,00bh,0a2h,00bh,0a7h,00bh,0b2h,00bh,0b5h,00bh,0b8h,00bh,0bdh,00bh,0c4h,00bh	; 0b0f  ................

; ----------------------------------------------------------------------
; DATOS listas_de_suelos: Las listas: cuantos, y cuales
;   0x0b1f..0x0bc7  (168 bytes)
DATA_listas_de_suelos:
	defb 003h,03ch,00ch,04eh,00ch,057h,00ch,001h,069h,00ch,002h,069h,00ch,072h,00ch,003h	; 0b1f  .<.N.W..i..i.r..
	defb 084h,00ch,08dh,00ch,096h,00ch,003h,084h,00ch,08dh,00ch,096h,00ch,002h,0a8h,00ch	; 0b2f  ................
	defb 0b1h,00ch,002h,0a8h,00ch,0b1h,00ch,001h,0cch,00ch,009h,0c7h,00bh,0d0h,00bh,0d9h	; 0b3f  ................
	defb 00bh,0e2h,00bh,0ebh,00bh,0f4h,00bh,03ch,00ch,045h,00ch,04eh,00ch,006h,0f4h,00bh	; 0b4f  .......<.E.N....
	defb 0fdh,00bh,060h,00ch,069h,00ch,0d5h,00ch,0deh,00ch,007h,0fdh,00bh,006h,00ch,00fh	; 0b5f  ..`.i...........
	defb 00ch,018h,00ch,021h,00ch,060h,00ch,069h,00ch,002h,021h,00ch,07bh,00ch,002h,021h	; 0b6f  ...!.`.i..!.{..!
	defb 00ch,07bh,00ch,003h,021h,00ch,02ah,00ch,09fh,00ch,006h,021h,00ch,02ah,00ch,033h	; 0b7f  .{..!.*....!.*.3
	defb 00ch,09fh,00ch,0bah,00ch,0c3h,00ch,003h,0bah,00ch,0c3h,00ch,0cch,00ch,002h,0f4h	; 0b8f  ................
	defb 00bh,03ch,00ch,002h,0f4h,00bh,0fdh,00bh,005h,0fdh,00bh,006h,00ch,00fh,00ch,018h	; 0b9f  .<..............
	defb 00ch,021h,00ch,001h,021h,00ch,001h,021h,00ch,002h,021h,00ch,02ah,00ch,003h,021h	; 0baf  .!..!..!..!.*..!
	defb 00ch,02ah,00ch,033h,00ch,001h,0cch,00ch	; 0bbf  .*.3....

; ----------------------------------------------------------------------
; DATOS suelos: Suelos y paredes, 9 bytes: X izquierda y derecha, Y de arriba
;   y de abajo, y por que lados no estorba
;   0x0bc7..0x0ce7  (288 bytes)
DATA_suelos:
	defb 040h,000h,0cdh,000h,0a4h,001h,0d2h,001h,008h,0c0h,000h,0d8h,000h,0ach,001h,0c9h	; 0bc7  @...............
	defb 001h,008h,0d7h,000h,0d8h,000h,0b4h,001h,0b5h,001h,000h,0d3h,000h,0e0h,000h,0b4h	; 0bd7  ................
	defb 001h,0cah,001h,008h,0d8h,000h,0e9h,000h,0bch,001h,0c9h,001h,008h,0e0h,000h,0f8h	; 0be7  ................
	defb 001h,0c4h,001h,028h,002h,008h,0f0h,001h,0bfh,002h,0f4h,001h,028h,002h,008h,0b0h	; 0bf7  ...(........(...
	defb 002h,0c8h,002h,0fch,001h,028h,002h,008h,0b8h,002h,0d0h,002h,004h,002h,028h,002h	; 0c07  .....(........(.
	defb 008h,0c0h,002h,0d9h,002h,00ch,002h,028h,002h,008h,0c8h,002h,011h,006h,014h,002h	; 0c17  .......(........
	defb 028h,002h,008h,0bch,005h,04ah,006h,0e4h,001h,028h,002h,008h,046h,006h,05ch,006h	; 0c27  (....J...(..F.\.
	defb 0dch,001h,028h,002h,008h,000h,000h,008h,000h,000h,000h,031h,002h,000h,028h,000h	; 0c37  ..(........1..(.
	defb 049h,000h,09ch,001h,0b4h,001h,000h,038h,000h,0b8h,000h,020h,001h,028h,001h,00bh	; 0c47  I......8... .(..
	defb 060h,000h,098h,000h,0f0h,000h,0f8h,000h,00bh,0e8h,001h,090h,002h,080h,001h,088h	; 0c57  `...............
	defb 001h,00bh,010h,002h,068h,002h,010h,001h,018h,001h,00bh,028h,002h,060h,002h,0e0h	; 0c67  ....h......(.`..
	defb 000h,0e8h,000h,00bh,0a8h,003h,078h,004h,060h,001h,068h,001h,00bh,0c0h,003h,068h	; 0c77  ......x.`.h....h
	defb 004h,0b8h,000h,0c0h,000h,00bh,0f8h,003h,050h,004h,048h,000h,050h,000h,00bh,0ffh	; 0c87  ........P.H.P...
	defb 003h,038h,004h,087h,000h,090h,000h,00bh,0d8h,005h,080h,006h,060h,001h,068h,001h	; 0c97  .8..........`.h.
	defb 00bh,0f0h,005h,070h,006h,0e0h,000h,0e8h,000h,00bh,010h,006h,068h,006h,080h,000h	; 0ca7  ...p........h...
	defb 088h,000h,00bh,0c8h,006h,070h,007h,0a8h,001h,0b0h,001h,00bh,0b0h,006h,028h,007h	; 0cb7  .....p........(.
	defb 0e8h,001h,0f0h,001h,00bh,088h,007h,090h,007h,000h,000h,030h,003h,000h,0a0h,001h	; 0cc7  ...........0....
	defb 0b8h,001h,0a0h,001h,0d8h,001h,000h,090h,001h,0c8h,001h,0b0h,001h,0e0h,001h,000h	; 0cd7  ................

; ----------------------------------------------------------------------
; DATOS cuerdas_de_pantalla: Por cada pantalla, sus cuerdas
;   0x0ce7..0x0d17  (48 bytes)
DATA_cuerdas_de_pantalla:
	defb 017h,00dh,01ah,00dh,01dh,00dh,020h,00dh,023h,00dh,026h,00dh,029h,00dh,02ch,00dh	; 0ce7  ...... .#.&.).,.
	defb 02dh,00dh,030h,00dh,033h,00dh,036h,00dh,039h,00dh,03ch,00dh,03fh,00dh,042h,00dh	; 0cf7  -.0.3.6.9.<.?.B.
	defb 043h,00dh,044h,00dh,045h,00dh,046h,00dh,049h,00dh,04ch,00dh,04dh,00dh,04eh,00dh	; 0d07  C.D.E.F.I.L.M.N.

; ----------------------------------------------------------------------
; DATOS listas_de_cuerdas: Las listas de cuerdas
;   0x0d17..0x0d4f  (56 bytes)
DATA_listas_de_cuerdas:
	defb 001h,04fh,00dh,001h,067h,00dh,001h,067h,00dh,001h,05bh,00dh,001h,05bh,00dh,001h	; 0d17  .O..g..g..[..[..
	defb 073h,00dh,001h,073h,00dh,000h,001h,04fh,00dh,001h,067h,00dh,001h,067h,00dh,001h	; 0d27  s..s...O..g..g..
	defb 05bh,00dh,001h,05bh,00dh,001h,073h,00dh,001h,073h,00dh,000h,000h,000h,000h,001h	; 0d37  [..[..s..s......
	defb 05bh,00dh,001h,05bh,00dh,000h,000h,000h	; 0d47  [..[....

; ----------------------------------------------------------------------
; DATOS cuerdas: Las cuatro cuerdas, 12 bytes: como los suelos, y su rutina
;   0x0d4f..0x0d7f  (48 bytes)
DATA_cuerdas:
	defb 070h,000h,080h,000h,0c8h,000h,0a0h,001h,000h,000h,00ch,012h,010h,004h,020h,004h	; 0d4f  p............. .
	defb 020h,000h,010h,002h,000h,000h,00ch,012h,038h,002h,048h,002h,0b8h,000h,0f0h,001h	; 0d5f   .......8.H.....
	defb 000h,000h,00ch,012h,028h,006h,038h,006h,058h,000h,0e0h,001h,000h,000h,00ch,012h	; 0d6f  ....(.8.X.......

; ======================================================================
; CODIGO 0x0d7f..0x1cc8  (3913 bytes)
; ======================================================================


empieza:		; Todo a cero, el nivel o el titulo, y la primera pantalla
	call variables_a_cero		;0d7f   ; las variables de la partida, y cinco vidas
	call calla		;0d82   ; los tres canales, en silencio
	call musica_del_titulo		;0d85   ; la musica del titulo, en tres canales
	call elige_nivel		;0d88   ; el nivel, o el titulo si aun no se juega
	call borra_fichas		;0d8b   ; las fichas de los personajes, a cero
	call prepara_cuadro		;0d8e   ; las direcciones del cuadro y las rutinas de borrar
	xor a			;0d91   ; A a cero, para mira que cosas del nivel caen en la ventana
	call pon_en_juego		;0d92   ; mira que cosas del nivel caen en la ventana y crea sus fichas
	ld a,0ffh		;0d95   ; 0xFF, para se monta la ventana entera
	ld (08de5h),a		;0d97   ; guarda se monta la ventana entera
	ld de,00000h		;0d9a   ; los puntos: 0
	call suma_puntos		;0d9d   ; suma DE a los puntos y los escribe
	call escribe_vidas		;0da0   ; las vidas que quedan, en el marcador
	ret			;0da3   ; fin de empieza
un_cuadro:		; Una vuelta: teclas, abandonar, el truco, y esperar dos cuadros
	ld a,(08da4h)		;0da4
	ld (08da5h),a		;0da7
	ld a,(08da2h)		;0daa   ; las teclas de ahora
	ld (08da3h),a		;0dad
	call lee_mando		;0db0   ; teclas y mandos, en 0x8C4E
	call mira_pausa		;0db3   ; mira si se abandona o se para la partida
	call truco		;0db6   ; C, A, R, L, E y S a la vez
	call dibuja_todo		;0db9   ; un cuadro entero
	ld e,000h		;0dbc   ; cuantos cuadros: 0
	jr espera_cuadros		;0dbe   ; espera a que pasen los cuadros de E
espera_cuadros:		; Espera a que pasen los cuadros de E
	ld a,(08dbah)		;0dc0   ; cuadros que han pasado
	cp e			;0dc3   ; cuadros que han pasado, contra cuantos cuadros: 0
	jr c,espera_cuadros		;0dc4   ; si: espera a que pasen los cuadros de E
	xor a			;0dc6   ; A a cero, para cuadros que han pasado
	ld (08dbah),a		;0dc7   ; guarda cuadros que han pasado
	ret			;0dca   ; fin de espera_cuadros
variables_a_cero:		; Las variables de la partida, y cinco vidas
	ld a,010h		;0dcb   ; 0x10, para hacia donde no corre la ventana
	ld (076d2h),a		;0dcd   ; guarda hacia donde no corre la ventana
	ld hl,00000h		;0dd0
	ld (076d7h),hl		;0dd3   ; guarda columna de la ventana en el nivel
	ld hl,00000h		;0dd6
	ld (076d9h),hl		;0dd9   ; guarda fila de la ventana en el nivel
	ld a,032h		;0ddc   ; 0x32, para cuenta atras que nadie mira
	ld (09798h),a		;0dde   ; guarda cuenta atras que nadie mira
	ld hl,00000h		;0de1
	ld (09799h),hl		;0de4   ; guarda los puntos
	ld hl,00005h		;0de7
	ld (0979bh),hl		;0dea   ; guarda las vidas
	xor a			;0ded   ; A a cero, para cuadros que lleva en el aire
	ld (097a5h),a		;0dee   ; guarda cuadros que lleva en el aire
	ld (097bbh),a		;0df1   ; guarda banderas cogidas
	ld (097beh),a		;0df4   ; guarda vidas infinitas
	ld (097bah),a		;0df7   ; guarda cuadros de respiro
	ld (01cc8h),a		;0dfa   ; guarda la ventana tiembla hacia arriba o hacia abajo
	ret			;0dfd   ; fin de variables_a_cero
borra_fichas:		; Las fichas de los personajes, a cero
	ld hl,08ea2h		;0dfe   ; las fichas, desde antes de la primera
	ld de,08ea3h		;0e01   ; las fichas a cero
	ld (hl),000h		;0e04   ; 0, en las fichas, desde antes de la primera
	ld bc,00264h		;0e06   ; 612 bytes
	ldir		;0e09   ; copia las fichas, desde antes de la primera en: las fichas a cero
	ld a,0ffh		;0e0b   ; 0xFF, para las fichas, desde antes de la primera
	ld (08ea2h),a		;0e0d   ; guarda las fichas, desde antes de la primera
	ld (09106h),a		;0e10   ; guarda fin de las fichas
	ret			;0e13   ; fin de borra_fichas
mira_pausa:		; Mira si se abandona o se para la partida
	ld a,(08da2h)		;0e14   ; las teclas de ahora
	bit 7,a		;0e17   ; abandonar?
	jr z,al_titulo_1		;0e19   ; no: adelante, a 0x0E28: espera a que suelten la pausa
	xor a			;0e1b   ; A a cero, para si se juega, o el titulo
	ld (097c2h),a		;0e1c   ; guarda si se juega, o el titulo
al_titulo:		; Deja la partida y vuelve al titulo
	ld hl,08eb4h		;0e1f   ; la ficha del heroe
	ld (076dbh),hl		;0e22
	jp otra_partida		;0e25   ; aqui se vuelve al acabar
al_titulo_1:
	bit 6,a		;0e28   ; parar?
	ret z			;0e2a   ; sale de al_titulo si es cero
	call espera_soltar		;0e2b   ; espera a que suelten la pausa
	call espera_pulsar		;0e2e   ; espera a que la pulsen
espera_soltar:		; Espera a que suelten la pausa
	call lee_mando		;0e31   ; teclas y mandos, en 0x8C4E
	bit 6,a		;0e34   ; bit 6 de A?
	jr nz,espera_soltar		;0e36   ; si: espera a que suelten la pausa
	ret			;0e38   ; fin de espera_soltar
espera_pulsar:		; Espera a que la pulsen
	call lee_mando		;0e39   ; teclas y mandos, en 0x8C4E
	bit 6,a		;0e3c   ; bit 6 de A?
	jr z,espera_pulsar		;0e3e   ; no: espera a que la pulsen
	ret			;0e40   ; fin de espera_pulsar
calla:		; Los tres canales, en silencio
	ld hl,085d2h		;0e41   ; una partitura callada
	ld de,085d2h		;0e44   ; una partitura callada
	ld bc,085d2h		;0e47
	jp pon_musica		;0e4a   ; HL, DE y BC, las tres partituras
musica_del_titulo:		; La musica del titulo, en tres canales
	ld hl,0850eh		;0e4d   ; la del canal A
	ld de,08412h		;0e50   ; la del canal C
	ld bc,083aah		;0e53
	jp pon_musica		;0e56   ; HL, DE y BC, las tres partituras
suma_puntos:		; Suma DE a los puntos y los escribe
	ld hl,(09799h)		;0e59   ; los puntos
	add hl,de			;0e5c   ; los puntos + DE
	ld (09799h),hl		;0e5d   ; guarda los puntos
	ld de,00000h		;0e60   ; desde que cifra: 0
	ld b,0a0h		;0e63   ; linea: 0xA0
	ld c,028h		;0e65   ; columna: 0x28
	call escribe_numero		;0e67   ; HL, con las cifras que siguen a la E
	ret			;0e6a   ; fin de suma_puntos
escribe_vidas:		; Las vidas que quedan, en el marcador
	ld hl,(0979bh)		;0e6b   ; las vidas
	ld de,00004h		;0e6e   ; desde que cifra: 4
	ld b,0a0h		;0e71   ; linea: 0xA0
	ld c,00ch		;0e73   ; columna: 0x0C
	call escribe_numero		;0e75   ; HL, con las cifras que siguen a la E
	ret			;0e78   ; fin de escribe_vidas
truco:		; C, A, R, L, E y S a la vez: vidas infinitas
	ld hl,06a48h		;0e79   ; el truco
	call lee_teclas		;0e7c   ; C, las teclas de la lista HL
	cp 03fh		;0e7f   ; las seis teclas a la vez
	ret nz			;0e81   ; sale de truco si no es igual (las seis teclas a la vez)
	ld a,0ffh		;0e82   ; vidas infinitas
	ld (097beh),a		;0e84   ; guarda vidas infinitas
	ret			;0e87   ; fin de truco
elige_nivel:		; El nivel, o el titulo si aun no se juega
	call musica_del_titulo		;0e88   ; la musica del titulo, en tres canales
	ld c,0c0h		;0e8b
	ld hl,00074h		;0e8d
	push hl			;0e90   ; guarda HL: hace falta para otra cosa (lo mismo, para el titulo)
	ld hl,00025h		;0e91
	push hl			;0e94   ; guarda HL: hace falta para otra cosa (lo mismo, para el titulo)
	ld hl,06904h		;0e95   ; lo mismo, para el titulo
	ld a,(097c2h)		;0e98   ; si se juega, o el titulo
	or a			;0e9b   ; si se juega, o el titulo: es cero?
	jr z,elige_nivel_1		;0e9c   ; si: adelante, a 0x0EAD: hacia donde no corre la ventana
	pop hl			;0e9e   ; HL otra vez: los tres canales, en silencio
	pop hl			;0e9f   ; HL otra vez: los tres canales, en silencio
	call calla		;0ea0   ; los tres canales, en silencio
	ld hl,00000h		;0ea3
	push hl			;0ea6   ; guarda HL: hace falta para otra cosa (lo que hay en el nivel)
	push hl			;0ea7   ; guarda HL: hace falta para otra cosa (lo que hay en el nivel)
	ld hl,067ebh		;0ea8   ; lo que hay en el nivel
	ld c,010h		;0eab
elige_nivel_1:
	ld a,c			;0ead
	ld (076d2h),a		;0eae   ; guarda hacia donde no corre la ventana
	ld (076c3h),hl		;0eb1   ; guarda la lista de cosas del nivel
	pop hl			;0eb4   ; HL otra vez: fila de la ventana en el nivel
	ld (076d9h),hl		;0eb5   ; guarda fila de la ventana en el nivel
	pop hl			;0eb8   ; HL otra vez: columna de la ventana en el nivel
	ld (076d7h),hl		;0eb9   ; guarda columna de la ventana en el nivel
	ret			;0ebc   ; fin de elige_nivel
h_quieto:		; El heroe quieto: decide que hacer segun el mando
	res 1,(ix+001h)		;0ebd   ; quita la marca: no mira los obstaculos
	xor a			;0ec1   ; A a cero, para cuadros que lleva en el aire
	ld (097a5h),a		;0ec2   ; guarda cuadros que lleva en el aire
	res 3,(ix+001h)		;0ec5   ; quita la marca: ya ha empezado
	ld l,(ix+00ch)		;0ec9   ; Y
	ld h,(ix+00dh)		;0ecc   ; Y, byte alto
	ld (0979dh),hl		;0ecf   ; guarda Y donde estaba quieto
	ld l,(ix+00eh)		;0ed2   ; X
	ld a,l			;0ed5   ; X, a A
	and 0f8h		;0ed6   ; X: solo los bits de 0xF8
	ld l,a			;0ed8   ; X, a L
	ld (ix+00eh),a		;0ed9   ; guarda X
	ld h,(ix+00fh)		;0edc   ; X, byte alto
	ld (0979fh),hl		;0edf   ; guarda X donde estaba quieto
	ld hl,(08dd4h)		;0ee2   ; X de la ventana, en losetas
	ld (097a1h),hl		;0ee5   ; guarda columna de la ventana cuando estaba quieto
	ld a,(08da2h)		;0ee8   ; las teclas de ahora
	or a			;0eeb   ; las teclas de ahora: es cero?
	jp z,quieto_y_ya		;0eec   ; si: la postura de estar quieto
	bit 0,a		;0eef   ; arriba?
	jr z,quieto_y_ya_1		;0ef1   ; no: adelante, a 0x0F49: estado: 2
	ld a,00bh		;0ef3   ; 0x0B, para posturas del salto hacia la derecha, subiendo
	ld (0696fh),a		;0ef5   ; guarda posturas del salto hacia la derecha, subiendo
	ld (06970h),a		;0ef8   ; guarda posturas del salto hacia la derecha, bajando
	ld a,00dh		;0efb   ; 0x0D, para posturas del salto hacia la izquierda, subiendo
	ld (06971h),a		;0efd   ; guarda posturas del salto hacia la izquierda, subiendo
	ld (06972h),a		;0f00   ; guarda posturas del salto hacia la izquierda, bajando
	ld (ix+003h),003h		;0f03   ; estado: 3
	ld a,(08da2h)		;0f07   ; las teclas de ahora
	bit 3,a		;0f0a   ; derecha?
	jr z,h_quieto_1		;0f0c   ; no: adelante, a 0x0F17: pone la marca: mira a la izquierda
	res 2,(ix+001h)		;0f0e   ; quita la marca: mira a la izquierda
	ld a,008h		;0f12
	jp pon_impulso		;0f14   ; lo que avanza en el salto
h_quieto_1:
	bit 2,a		;0f17   ; izquierda?
	jr z,h_quieto_2		;0f19   ; no: adelante, a 0x0F24: posturas del salto hacia la derecha
	set 2,(ix+001h)		;0f1b   ; pone la marca: mira a la izquierda
	ld a,008h		;0f1f
	jp pon_impulso		;0f21   ; lo que avanza en el salto
h_quieto_2:
	ld a,00ah		;0f24   ; 0x0A, para posturas del salto hacia la derecha, subiendo
	ld (0696fh),a		;0f26   ; guarda posturas del salto hacia la derecha, subiendo
	ld (06970h),a		;0f29   ; guarda posturas del salto hacia la derecha, bajando
	ld a,00ch		;0f2c   ; 0x0C, para posturas del salto hacia la izquierda, subiendo
	ld (06971h),a		;0f2e   ; guarda posturas del salto hacia la izquierda, subiendo
	ld (06972h),a		;0f31   ; guarda posturas del salto hacia la izquierda, bajando
	xor a			;0f34   ; A a cero, para lo que avanza el salto
pon_impulso:		; Lo que avanza en el salto
	ld (06974h),a		;0f35   ; guarda lo que avanza el salto
	jp h_salta		;0f38   ; el salto
quieto_y_ya:		; La postura de estar quieto
	ld (ix+00ah),002h		;0f3b   ; postura: 2
	bit 2,(ix+001h)		;0f3f   ; mira a la izquierda?
	ret z			;0f43   ; no: sale de quieto_y_ya
	ld (ix+00ah),006h		;0f44   ; postura: 6
	ret			;0f48   ; fin de quieto_y_ya
quieto_y_ya_1:
	bit 1,a		;0f49   ; abajo?
	jr z,quieto_y_ya_2		;0f4b   ; no: adelante, a 0x0F54: quita la marca: mira a la izquierda
	ld (ix+003h),002h		;0f4d   ; estado: 2
	jp h_agachado		;0f51   ; agachado mientras se aprieta abajo
quieto_y_ya_2:
	bit 3,a		;0f54   ; derecha?
	jr z,h_a_la_izquierda		;0f56   ; no: lo mismo, hacia la izquierda
	res 2,(ix+001h)		;0f58   ; quita la marca: mira a la izquierda
h_anda:		; Un paso; si topa, mira si es un escalon
	ld iy,0695fh		;0f5c   ; las posturas de andar
	call anda_o_sube		;0f60   ; un paso, o el que sigue si no hay suelo
	jp c,sube_escalon		;0f63   ; si: si el obstaculo acaba menos de 12 puntos por encima, lo sube
	bit 6,(ix+001h)		;0f66   ; pisa suelo?
	ret nz			;0f6a   ; si: sale de h_anda
	ld (ix+008h),000h		;0f6b   ; velocidad en X, a cero
	ld (ix+009h),008h		;0f6f   ; velocidad en Y: 8
	call suma_velocidad		;0f73   ; suma la velocidad a la posicion
	call mira_losetas		;0f76   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;0f79   ; pisa suelo?
	ret nz			;0f7d   ; si: sale de h_anda
	ld (ix+003h),001h		;0f7e   ; estado: 1
	ret			;0f82   ; fin de h_anda
sube_escalon:		; Si el obstaculo acaba menos de 12 puntos por encima, lo sube
	ld iy,(08db5h)		;0f83   ; el suelo o la cuerda con que ha topado
	ld l,(iy+004h)		;0f87   ; Y de arriba
	ld h,(iy+005h)		;0f8a   ; Y de arriba, byte alto
	ld iy,(08db7h)		;0f8d   ; la pared con que ha topado
	ld e,(iy+004h)		;0f91   ; Y de arriba
	ld d,(iy+005h)		;0f94   ; Y de arriba, byte alto
	or a			;0f97   ; sin acarreo, para restar bien
	sbc hl,de		;0f98   ; HL - DE
	ld a,l			;0f9a   ; Y de arriba, a A
	cp 00ch		;0f9b   ; hasta 11 puntos es un escalon
	ret nc			;0f9d   ; sale de sube_escalon si es mayor o igual (hasta 11 puntos es un escalon)
	ld (ix+008h),008h		;0f9e   ; velocidad en X: 8
	bit 2,(ix+001h)		;0fa2   ; mira a la izquierda?
	jr z,sube_escalon_1		;0fa6   ; no: adelante, a 0x0FAC: velocidad en Y:
	ld (ix+008h),0f8h		;0fa8   ; velocidad en X: 0xF8
sube_escalon_1:
	ld (ix+009h),0f0h		;0fac   ; velocidad en Y: 0xF0
	call suma_velocidad		;0fb0   ; suma la velocidad a la posicion
	ret			;0fb3   ; fin de sube_escalon
h_a_la_izquierda:		; Lo mismo, hacia la izquierda
	bit 2,a		;0fb4   ; izquierda?
	ret z			;0fb6   ; sale de h_a_la_izquierda si es cero
	set 2,(ix+001h)		;0fb7   ; pone la marca: mira a la izquierda
	jp h_anda		;0fbb   ; un paso
h_cae:		; El heroe cae hasta tocar suelo
	ld iy,06975h		;0fbe   ; la caida del heroe, a un lado y a otro
	bit 2,(ix+001h)		;0fc2   ; mira a la izquierda?
	jr z,h_cae_1		;0fc6   ; no: adelante, a 0x0FCC: anima, cae y mira las losetas
	ld iy,0697ah		;0fc8
h_cae_1:
	call cae_y_choca		;0fcc   ; anima, cae y mira las losetas
	ret nc			;0fcf   ; sale de h_cae si cae_y_choca vuelve con NC
	bit 6,(ix+001h)		;0fd0   ; pisa suelo?
	ret z			;0fd4   ; no: sale de h_cae
	ld (ix+003h),000h		;0fd5   ; estado, a cero
	ret			;0fd9   ; fin de h_cae
h_agachado:		; Agachado mientras se aprieta abajo
	ld a,(08da2h)		;0fda   ; las teclas de ahora
	bit 3,a		;0fdd   ; derecha?
	jr z,h_agachado_1		;0fdf   ; no: adelante, a 0x0FE5: pone la marca: mira a la izquierda
	res 2,(ix+001h)		;0fe1   ; quita la marca: mira a la izquierda
h_agachado_1:
	bit 2,a		;0fe5   ; izquierda?
	jr z,h_agachado_2		;0fe7   ; no: adelante, a 0x0FED: postura: 8
	set 2,(ix+001h)		;0fe9   ; pone la marca: mira a la izquierda
h_agachado_2:
	ld (ix+00ah),008h		;0fed   ; postura: 8
	bit 2,(ix+001h)		;0ff1   ; mira a la izquierda?
	jr z,h_agachado_3		;0ff5   ; no: adelante, a 0x0FFB: estado, a cero
	ld (ix+00ah),009h		;0ff7   ; postura: 9
h_agachado_3:
	bit 1,a		;0ffb   ; abajo?
	ret nz			;0ffd   ; sale de h_agachado si no es cero
	ld (ix+003h),000h		;0ffe   ; estado, a cero
	ret			;1002   ; fin de h_agachado
h_salta:		; El salto; al caer, vuelve a estar quieto
	ld iy,0696ah		;1003   ; el salto del heroe
	ld c,006h		;1007   ; cuadros que sube: 6
	call salto		;1009   ; el salto
	ret nc			;100c   ; sale de h_salta si salto vuelve con NC
	ld (ix+003h),000h		;100d   ; estado, a cero
	ret			;1011   ; fin de h_salta
h_en_la_cuerda:		; En una cuerda: sube, baja o cambia de lado
	ld iy,(097a3h)		;1012   ; la cuerda que tiene
	ld (ix+008h),000h		;1016   ; velocidad en X, a cero
	ld (ix+009h),000h		;101a   ; velocidad en Y, a cero
	ld a,(08da2h)		;101e   ; las teclas de ahora
	or a			;1021   ; las teclas de ahora: es cero?
	ret z			;1022   ; sale de h_en_la_cuerda si es cero: las teclas de ahora
	bit 1,a		;1023   ; abajo?
	jr z,h_en_la_cuerda_2		;1025   ; no: adelante, a 0x102E: velocidad en Y:
	ld (ix+009h),008h		;1027   ; velocidad en Y: 8
	jp h_en_la_cuerda_1		;102b   ; mira si cambia de lado
h_en_la_cuerda_2:
	bit 0,a		;102e   ; arriba?
	jr z,h_en_la_cuerda_1		;1030   ; no: mira si cambia de lado
	ld (ix+009h),0f8h		;1032   ; velocidad en Y: 0xF8
h_en_la_cuerda_1:		; Mira si cambia de lado
	bit 3,a		;1036   ; derecha?
	jr z,h_en_la_cuerda_1_1		;1038   ; no: adelante, a 0x1050: mira a la izquierda
	bit 2,(ix+001h)		;103a   ; mira a la izquierda?
	jr nz,h_en_la_cuerda_1_2		;103e   ; si: adelante, a 0x1070: las posturas de la cuerda
	set 2,(ix+001h)		;1040   ; pone la marca: mira a la izquierda
	ld l,(iy+002h)		;1044   ; X de la derecha
	ld h,(iy+003h)		;1047   ; X de la derecha, byte alto
	ld (ix+00eh),l		;104a   ; guarda X
	ld (ix+00fh),h		;104d   ; guarda X, byte alto
h_en_la_cuerda_1_1:
	bit 2,a		;1050   ; izquierda?
	jr z,h_en_la_cuerda_1_2		;1052   ; no: adelante, a 0x1070: las posturas de la cuerda
	bit 2,(ix+001h)		;1054   ; mira a la izquierda?
	jr z,h_en_la_cuerda_1_2		;1058   ; no: adelante, a 0x1070: las posturas de la cuerda
	res 2,(ix+001h)		;105a   ; quita la marca: mira a la izquierda
	ld l,(iy+000h)		;105e   ; X de la izquierda
	ld h,(iy+001h)		;1061   ; X de la izquierda, byte alto
	ld de,00018h		;1064   ; 24: para restarlo
	or a			;1067   ; sin acarreo, para restar bien
	sbc hl,de		;1068   ; HL - 24: para restarlo
	ld (ix+00eh),l		;106a   ; guarda X
	ld (ix+00fh),h		;106d   ; guarda X, byte alto
h_en_la_cuerda_1_2:
	ld iy,0697fh		;1070   ; las posturas de la cuerda
	call anima_con_lado		;1074   ; la animacion, segun hacia donde mira
	ret nc			;1077   ; sale de h_en_la_cuerda_1 si anima_con_lado vuelve con NC
	call suma_velocidad		;1078   ; suma la velocidad a la posicion
	call mira_losetas		;107b   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;107e   ; pisa suelo?
	jr z,tope_de_la_cuerda		;1082   ; no: no pasa del final de la cuerda
	ld (ix+003h),000h		;1084   ; estado, a cero
	ret			;1088   ; fin de h_en_la_cuerda_1
tope_de_la_cuerda:		; No pasa del final de la cuerda
	ld iy,(097a3h)		;1089   ; la cuerda que tiene
	ld e,(ix+00ch)		;108d   ; Y
	ld d,(ix+00dh)		;1090   ; Y, byte alto
	ld l,(iy+004h)		;1093   ; Y de arriba
	ld h,(iy+005h)		;1096   ; Y de arriba, byte alto
	push hl			;1099   ; guarda HL: hace falta para otra cosa (Y)
	or a			;109a   ; sin acarreo, para restar bien
	sbc hl,de		;109b   ; HL - DE
	pop hl			;109d   ; HL otra vez: Y
	ret m			;109e   ; sale de tope_de_la_cuerda si negativo
	ld (ix+00ch),l		;109f   ; guarda Y
	ld (ix+00dh),h		;10a2   ; guarda Y, byte alto
	ret			;10a5   ; fin de tope_de_la_cuerda
h_le_dan:		; Le han dado: sale despedido y cae
	ld a,004h		;10a6   ; 4, para cuadros que le quedan al temblor
	ld (097c0h),a		;10a8   ; guarda cuadros que le quedan al temblor
	ld (ix+006h),00ah		;10ab   ; cuenta de caer: 0x0A
	ld (ix+003h),007h		;10af   ; estado: 7
	ld (ix+00ah),012h		;10b3   ; postura: 0x12
	bit 2,(ix+001h)		;10b7   ; mira a la izquierda?
	jp z,h_cae_muerto		;10bb   ; no: cae dando un temblor a la pantalla
	ld (ix+00ah),013h		;10be   ; postura: 0x13
	jp h_cae_muerto		;10c2   ; cae dando un temblor a la pantalla
h_se_hunde:		; Cae al agua: se convierte en la salpicadura
	ld (ix+009h),008h		;10c5   ; velocidad en Y: 8
	call suma_velocidad		;10c9   ; suma la velocidad a la posicion
	ld l,(ix+00ch)		;10cc   ; Y
	ld h,(ix+00dh)		;10cf   ; Y, byte alto
	ld de,0fdf8h		;10d2
	adc hl,de		;10d5   ; HL + DE
	ret m			;10d7   ; sale de h_se_hunde si negativo
	ld (ix+003h),000h		;10d8   ; estado, a cero
	ld (ix+00bh),001h		;10dc   ; tipo: 1
	ld (ix+00ah),000h		;10e0   ; postura, a cero
	ret			;10e4   ; fin de h_se_hunde
h_cae_muerto:		; Cae dando un temblor a la pantalla; luego pierde una vida
	ld (ix+00ah),02eh		;10e5   ; postura: 0x2E
	bit 2,(ix+001h)		;10e9   ; mira a la izquierda?
	jr z,h_cae_muerto_2		;10ed   ; no: adelante, a 0x10F3: cuadros que le quedan al temblor
	ld (ix+00ah),02fh		;10ef   ; postura: 0x2F
h_cae_muerto_2:
	ld a,(097c0h)		;10f3   ; cuadros que le quedan al temblor
	or a			;10f6   ; cuadros que le quedan al temblor: es cero?
	call nz,tiembla		;10f7   ; la ventana entera sube o baja un punto, por turnos
	bit 6,(ix+000h)		;10fa   ; nacida aqui, sin mirar la ventana?
	jp nz,h_cae_muerto_1		;10fe   ; si: cuando acaba de caer, vuelve donde estaba
	ld (ix+009h),008h		;1101   ; velocidad en Y: 8
	ld (ix+008h),000h		;1105   ; velocidad en X, a cero
	call suma_velocidad		;1109   ; suma la velocidad a la posicion
	call mira_losetas		;110c   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;110f   ; pisa suelo?
	ret z			;1113   ; no: sale de h_cae_muerto
	xor a			;1114   ; A a cero, y sin acarreo
	cp (ix+007h)		;1115   ; cuenta propia
	jr nz,h_cae_muerto_1		;1118   ; no: cuando acaba de caer, vuelve donde estaba
	ld a,(097bfh)		;111a   ; murio en el agua
	or a			;111d   ; murio en el agua: es cero?
	jr nz,h_cae_muerto_1		;111e   ; no: cuando acaba de caer, vuelve donde estaba
	ld a,001h		;1120   ; en que canal: 1
	ld hl,08662h		;1122   ; el sonido: 0x8662
	call pon_canal		;1125   ; la partitura HL en el canal A
	ld (ix+007h),001h		;1128   ; cuenta propia: 1
h_cae_muerto_1:		; Cuando acaba de caer, vuelve donde estaba
	res 5,(ix+000h)		;112c   ; quita la marca: no se pinta
	dec (ix+006h)		;1130   ; cuenta de caer, uno menos
	ret nz			;1133   ; sale de h_cae_muerto_1 si no es cero: cuenta de caer, uno menos
	ld a,00ah		;1134   ; 0x0A, para cuadros de respiro
	ld (097bah),a		;1136   ; guarda cuadros de respiro
	ld (ix+003h),000h		;1139   ; estado, a cero
	ld a,(097bch)		;113d   ; murio al caer de alto
	dec a			;1140   ; murio al caer de alto - 1
	jr z,quita_vida		;1141   ; si: una vida menos, si no estan puestas las infinitas
	xor a			;1143   ; A a cero, para postura antes del golpe
	ld (097a8h),a		;1144   ; guarda postura antes del golpe
	ld (097a7h),a		;1147   ; guarda estado antes del golpe
	ld (ix+003h),a		;114a   ; guarda estado
	ld (ix+00ah),a		;114d   ; guarda postura
	set 6,a		;1150   ; pone el bit 6 de A
	ld (ix+001h),a		;1152   ; guarda marcas de lado y suelo
	ld hl,(0979dh)		;1155   ; Y donde estaba quieto
	ld (ix+00ch),l		;1158   ; guarda Y
	ld (ix+00dh),h		;115b   ; guarda Y, byte alto
	ld hl,(0979fh)		;115e   ; X donde estaba quieto
	ld (ix+00eh),l		;1161   ; guarda X
	ld (ix+00fh),h		;1164   ; guarda X, byte alto
	ld hl,(097a1h)		;1167   ; columna de la ventana cuando estaba quieto
quita_vida:		; Una vida menos, si no estan puestas las infinitas; a cero, el final
	ld (ix+007h),000h		;116a   ; cuenta propia, a cero
	xor a			;116e   ; A a cero, para murio al caer de alto
	ld (097bch),a		;116f   ; guarda murio al caer de alto
	ld (097bfh),a		;1172   ; guarda murio en el agua
	ld a,(097beh)		;1175   ; vidas infinitas?
	or a			;1178   ; vidas infinitas: es cero?
	ret nz			;1179   ; sale de quita_vida si no es cero: vidas infinitas
	ld a,(0979bh)		;117a   ; las vidas
	dec a			;117d   ; las vidas - 1
	push af			;117e   ; guarda A y banderas mientras llama a escribe_vidas
	ld (0979bh),a		;117f   ; guarda las vidas
	call escribe_vidas		;1182   ; las vidas que quedan, en el marcador
	pop af			;1185   ; A y banderas otra vez: sin vidas
	ret nz			;1186   ; sale de quita_vida si no es cero: las vidas que quedan, en el marcador
	ld hl,06a27h		;1187   ; sin vidas: sale el pirata que empuja a la dama
	ld iy,08f20h		;118a   ; las fichas de los que nacen
	ld b,018h		;118e   ; cuantas se miran: 0x18
	call suelta_algo		;1190   ; crea una ficha en un hueco de los que hay desde IY
	ld hl,001bfh		;1193
	ld (iy+00ch),l		;1196   ; guarda Y
	ld (iy+00dh),h		;1199   ; guarda Y, byte alto
	ld hl,006aah		;119c
	ld (iy+00eh),l		;119f   ; guarda X
	ld (iy+00fh),h		;11a2   ; guarda X, byte alto
	ld hl,00092h		;11a5
	ld (076d7h),hl		;11a8   ; guarda columna de la ventana en el nivel
	ld hl,08ec6h		;11ab   ; la ficha de la dama
	ld (076dbh),hl		;11ae
	ld a,0ffh		;11b1   ; 0xFF, para se monta la ventana entera
	ld (08de5h),a		;11b3   ; guarda se monta la ventana entera
	ld (ix+003h),0ffh		;11b6   ; estado: 0xFF
	ld a,004h		;11ba   ; como si tuviera las cuatro banderas: los gigantes se van
	ld (097bbh),a		;11bc   ; guarda banderas cogidas
	ret			;11bf   ; fin de quita_vida
h_pega_con_el_sable:		; Da un tajo
	ld iy,06984h		;11c0   ; las posturas del tajo
h_pega:		; Espera a que acabe el golpe, y vuelve a lo que hacia
	call anima_con_lado		;11c4   ; la animacion, segun hacia donde mira
	ret nc			;11c7   ; sale de h_pega si anima_con_lado vuelve con NC
	or a			;11c8   ; A es cero?
	ret z			;11c9   ; sale de h_pega si es cero
	ld a,001h		;11ca   ; en que canal: 1
	ld hl,08652h		;11cc   ; el sonido: 0x8652
	call pon_canal		;11cf   ; la partitura HL en el canal A
	ld a,(097a7h)		;11d2   ; estado antes del golpe
	ld (08eb7h),a		;11d5   ; guarda estado del heroe
	ld a,(097a8h)		;11d8   ; postura antes del golpe
	ld (08ebeh),a		;11db   ; guarda postura del heroe
	ret			;11de   ; fin de h_pega
h_pega_en_la_cuerda:		; Una patada, colgado de la cuerda
	ld iy,06989h		;11df   ; las de la patada en la cuerda
	jp h_pega		;11e3   ; espera a que acabe el golpe, y vuelve a lo que hacia
h_patada:		; Una patada
	ld iy,0698eh		;11e6   ; las de la patada
	jp h_pega		;11ea   ; espera a que acabe el golpe, y vuelve a lo que hacia
h_cae_de_alto:		; Demasiado tiempo en el aire: al tocar suelo, muere
	ld iy,06998h		;11ed   ; la caida que acaba mal
	ld c,006h		;11f1   ; cuadros que sube: 6
	call salto		;11f3   ; el salto
	ret nc			;11f6   ; sale de h_cae_de_alto si salto vuelve con NC
	ld (ix+003h),007h		;11f7   ; estado: 7
	ld a,001h		;11fb   ; 1, para murio al caer de alto
	ld (097bch),a		;11fd   ; guarda murio al caer de alto
	ld (ix+006h),014h		;1200   ; cuenta de caer: 0x14
	ld a,004h		;1204   ; 4, para cuadros que le quedan al temblor
	ld (097c0h),a		;1206   ; guarda cuadros que le quedan al temblor
	jp h_cae_muerto		;1209   ; cae dando un temblor a la pantalla
coge_la_cuerda:		; La rutina de las cuerdas: si llega con la mano, se cuelga
	call llega_a_la_cuerda		;120c   ; sale de la rutina si la cuerda queda lejos
	ld (097a3h),iy		;120f   ; guarda la cuerda que tiene
	ld d,000h		;1213
	ld e,018h		;1215
	ld l,(iy+002h)		;1217   ; X de la derecha
	ld h,(iy+003h)		;121a   ; X de la derecha, byte alto
	bit 2,(ix+001h)		;121d   ; mira a la izquierda?
	jr nz,coge_la_cuerda_1		;1221   ; si: adelante, a 0x122C: la X del heroe
	ld l,(iy+000h)		;1223   ; X de la izquierda
	ld h,(iy+001h)		;1226   ; X de la izquierda, byte alto
	or a			;1229   ; sin acarreo, para restar bien
	sbc hl,de		;122a   ; HL - DE
coge_la_cuerda_1:
	ld (08ec2h),hl		;122c   ; guarda la X del heroe
	ld (ix+003h),004h		;122f   ; estado: 4
	ld (ix+00ah),00eh		;1233   ; postura: 0x0E
	bit 2,(ix+001h)		;1237   ; mira a la izquierda?
	jp z,h_en_la_cuerda		;123b   ; no: en una cuerda
	ld (ix+00ah),010h		;123e   ; postura: 0x10
	jp h_en_la_cuerda		;1242   ; en una cuerda
llega_a_la_cuerda:		; Sale de la rutina si la cuerda queda lejos
	bit 2,(ix+001h)		;1245   ; mira a la izquierda?
	jr nz,llega_a_la_cuerda_1		;1249   ; si: adelante, a 0x1264: X de la derecha
	ld l,(iy+000h)		;124b   ; X de la izquierda
	ld h,(iy+001h)		;124e   ; X de la izquierda, byte alto
	ld e,(ix+00eh)		;1251   ; X
	ld d,(ix+00fh)		;1254   ; X, byte alto
	or a			;1257   ; sin acarreo, para restar bien
	sbc hl,de		;1258   ; HL - DE
	ld a,l			;125a   ; X de la izquierda, a A
	cp 010h		;125b   ; X de la izquierda: 0x10?
	jr c,llega_a_la_cuerda_2		;125d   ; si: adelante, a 0x127D
	cp 018h		;125f   ; X de la izquierda: 0x18?
	jr nc,llega_a_la_cuerda_2		;1261   ; no: adelante, a 0x127D
	ret			;1263   ; fin de llega_a_la_cuerda
llega_a_la_cuerda_1:
	ld l,(iy+002h)		;1264   ; X de la derecha
	ld h,(iy+003h)		;1267   ; X de la derecha, byte alto
	ld e,(ix+00eh)		;126a   ; X
	ld d,(ix+00fh)		;126d   ; X, byte alto
	or a			;1270   ; sin acarreo, para restar bien
	sbc hl,de		;1271   ; HL - DE
	ld a,l			;1273   ; X de la derecha, a A
	cp 008h		;1274   ; X de la derecha: 8?
	jr c,llega_a_la_cuerda_2		;1276   ; si: adelante, a 0x127D
	cp 010h		;1278   ; X de la derecha: 0x10?
	jr nc,llega_a_la_cuerda_2		;127a   ; no: adelante, a 0x127D
	ret			;127c   ; fin de llega_a_la_cuerda
llega_a_la_cuerda_2:
	pop hl			;127d   ; saca HL, que se guardo antes de llegar aqui
	ret			;127e   ; fin de llega_a_la_cuerda
t_heroe:		; Lo que hace siempre: parpadear, mirar cuerdas y pegar
	xor a			;127f   ; A a cero, para el heroe esta pegando
	ld (097b9h),a		;1280   ; guarda el heroe esta pegando
	ld a,007h		;1283
	cp (ix+003h)		;1285   ; estado
	ret z			;1288   ; sale de t_heroe si es igual (estado)
	ld a,0ffh		;1289
	cp (ix+003h)		;128b   ; estado
	ret z			;128e   ; sale de t_heroe si es igual (estado)
	bit 6,(ix+000h)		;128f   ; nacida aqui, sin mirar la ventana?
	jp nz,cambia_a_salpicadura		;1293   ; si: al agua
	ld a,003h		;1296
	cp (ix+003h)		;1298   ; estado
	jr z,t_heroe_1		;129b   ; si: adelante, a 0x12A8: cuadros de respiro
	ld a,00bh		;129d
	cp (ix+003h)		;129f   ; estado
	jr z,t_heroe_1		;12a2   ; si: adelante, a 0x12A8: cuadros de respiro
	res 3,(ix+001h)		;12a4   ; quita la marca: ya ha empezado
t_heroe_1:
	ld a,(097bah)		;12a8   ; cuadros de respiro
	or a			;12ab   ; cuadros de respiro: es cero?
	jr z,t_heroe_2		;12ac   ; si: adelante, a 0x12BE: quita la marca: no se pinta
	dec a			;12ae   ; cuadros de respiro - 1
	ld (097bah),a		;12af   ; guarda cuadros de respiro
	bit 5,(ix+000h)		;12b2   ; no se pinta?
	jr nz,t_heroe_2		;12b6   ; si: adelante, a 0x12BE: quita la marca: no se pinta
	set 5,(ix+000h)		;12b8   ; pone la marca: no se pinta
	jr t_heroe_3		;12bc   ; adelante, a 0x12C2: cuadros que lleva en el aire
t_heroe_2:
	res 5,(ix+000h)		;12be   ; quita la marca: no se pinta
t_heroe_3:
	ld a,(097a5h)		;12c2   ; cuadros que lleva en el aire
	or a			;12c5   ; cuadros que lleva en el aire: es cero?
	jr nz,t_heroe_4		;12c6   ; no: adelante, a 0x12D0: las teclas de ahora
	ld a,(08eb7h)		;12c8   ; estado del heroe
	cp 003h		;12cb   ; estado del heroe: saltando?
	call z,toca_algo_especial		;12cd   ; si toca una cuerda, llama a su rutina
t_heroe_4:
	ld a,(08da2h)		;12d0   ; las teclas de ahora
	bit 4,a		;12d3   ; disparo?
	ret z			;12d5   ; sale de t_heroe si es cero: las teclas de ahora
	ld a,(08eb7h)		;12d6   ; estado del heroe
	cp 005h		;12d9   ; estado del heroe: le dan?
	ret nc			;12db   ; sale de t_heroe si es mayor o igual (estado del heroe)
	bit 0,a		;12dc   ; bit 0 de estado del heroe?
	ret nz			;12de   ; sale de t_heroe si no es cero
	ld (097a7h),a		;12df   ; guarda estado antes del golpe
	ld a,001h		;12e2   ; 1, para el heroe esta pegando
	ld (097b9h),a		;12e4   ; guarda el heroe esta pegando
	ld a,(08ebeh)		;12e7   ; postura del heroe
	ld (097a8h),a		;12ea   ; guarda postura antes del golpe
	ld a,(08eb7h)		;12ed   ; estado del heroe
	ld (ix+003h),009h		;12f0   ; estado: 9
	cp 004h		;12f4   ; estado del heroe: en la cuerda?
	ret z			;12f6   ; sale de t_heroe si es igual (estado del heroe)
	call azar		;12f7   ; de cuatro veces, dos una patada y dos un tajo
	and 003h		;12fa   ; numero al azar: solo los bits de 3
	ld (ix+003h),00ah		;12fc   ; estado: 0x0A
	cp 002h		;1300   ; numero al azar: 2?
	ret c			;1302   ; sale de t_heroe si es menor
	ld (ix+003h),008h		;1303   ; estado: 8
	ret			;1307   ; fin de t_heroe
cambia_a_salpicadura:		; Al agua: el heroe pasa a ser la salpicadura
	ld hl,0020fh		;1308
	ld (ix+00ch),l		;130b   ; guarda Y
	ld (ix+00dh),h		;130e   ; guarda Y, byte alto
	ld (ix+003h),000h		;1311   ; estado, a cero
	ld (ix+00bh),001h		;1315   ; tipo: 1
	ld (ix+00ah),000h		;1319   ; postura, a cero
	res 3,(ix+001h)		;131d   ; quita la marca: ya ha empezado
	ret			;1321   ; fin de cambia_a_salpicadura
t_salpicadura:		; La salpicadura del agua; al acabar, el heroe muere
	bit 3,(ix+001h)		;1322   ; ya ha empezado?
	jr nz,t_salpicadura_1		;1326   ; si: adelante, a 0x1334: postura
	set 3,(ix+001h)		;1328   ; pone la marca: ya ha empezado
	ld a,002h		;132c   ; en que canal: 2
	ld hl,0860dh		;132e   ; el sonido: 0x860D
	call pon_canal		;1331   ; la partitura HL en el canal A
t_salpicadura_1:
	ld hl,0020fh		;1334
	ld a,(ix+00ah)		;1337   ; postura
	bit 0,a		;133a   ; bit 0 de postura?
	jr z,t_salpicadura_2		;133c   ; no: adelante, a 0x1341: Y
	ld hl,0020dh		;133e
t_salpicadura_2:
	ld (ix+00ch),l		;1341   ; guarda Y
	ld (ix+00dh),h		;1344   ; guarda Y, byte alto
	res 5,(ix+000h)		;1347   ; quita la marca: no se pinta
	ld iy,069a3h		;134b   ; las posturas de la salpicadura
	call anima_a		;134f   ; la animacion que no mira hacia donde va
	ret nc			;1352   ; sale de t_salpicadura si anima_a vuelve con NC
	res 3,(ix+001h)		;1353   ; quita la marca: ya ha empezado
	ld (ix+00bh),000h		;1357   ; tipo, a cero
	ld (ix+003h),007h		;135b   ; estado: 7
	ld (ix+006h),006h		;135f   ; cuenta de caer: 6
	set 5,(ix+000h)		;1363   ; pone la marca: no se pinta
	ld a,001h		;1367   ; 1, para murio en el agua
	ld (097bfh),a		;1369   ; guarda murio en el agua
	jp h_cae_muerto		;136c   ; cae dando un temblor a la pantalla
alcance_del_golpe:		; BC, lo que alcanza el golpe del heroe, si esta pegando
	ld bc,00000h		;136f
	ld a,(097b9h)		;1372   ; el heroe esta pegando
	or a			;1375   ; el heroe esta pegando: es cero?
	ret z			;1376   ; sale de alcance_del_golpe si es cero: el heroe esta pegando
	ld bc,01b00h		;1377
	ret			;137a   ; fin de alcance_del_golpe
le_da_el_heroe:		; Sin acarreo si el golpe del heroe le ha dado
	call lado_del_heroe		;137b   ; acarreo segun a que lado esta el heroe
	jr c,le_da_el_heroe_1		;137e   ; si: adelante, a 0x1388: mira a la izquierda
	bit 2,(iy+001h)		;1380   ; mira a la izquierda?
	jr nz,le_da_el_heroe_2		;1384   ; si: adelante, a 0x1390: el heroe esta pegando
	scf			;1386   ; acarreo: le_da_el_heroe dice que no
	ret			;1387   ; sale con acarreo de le_da_el_heroe
le_da_el_heroe_1:
	bit 2,(iy+001h)		;1388   ; mira a la izquierda?
	jr z,le_da_el_heroe_2		;138c   ; no: adelante, a 0x1390: el heroe esta pegando
	scf			;138e   ; acarreo: le_da_el_heroe dice que no
	ret			;138f   ; sale con acarreo de le_da_el_heroe
le_da_el_heroe_2:
	ld a,(097b9h)		;1390   ; el heroe esta pegando
	or a			;1393   ; el heroe esta pegando: es cero?
	ret nz			;1394   ; sale de le_da_el_heroe si no es cero: el heroe esta pegando
	scf			;1395   ; acarreo: le_da_el_heroe dice que no
	ret			;1396   ; sale con acarreo de le_da_el_heroe
mira_si_toca:		; Prepara los dos y mira si se tocan a lo alto
	or a			;1397   ; sin acarreo
	bit 7,(iy+000h)		;1398   ; viva?
	ret z			;139c   ; no: sale de mira_si_toca
	ld hl,08eb7h		;139d   ; estado del heroe
	bit 7,(hl)		;13a0   ; bit 7 de estado del heroe?
	ret nz			;13a2   ; sale de mira_si_toca si no es cero: estado del heroe
	ld a,(ix+00bh)		;13a3   ; tipo
	call medidas		;13a6   ; BC, las medidas para chocar del tipo A
	ld (097afh),bc		;13a9   ; guarda alto del primero
	ld a,(iy+00bh)		;13ad   ; tipo
	call medidas		;13b0   ; BC, las medidas para chocar del tipo A
	ld (097b1h),bc		;13b3   ; guarda alto del segundo
	ld a,(097afh)		;13b7   ; alto del primero
	jp se_solapan		;13ba   ; acarreo si se cortan dos tramos de un byte
se_tocan_a_lo_ancho:		; Acarreo si se tocan a lo ancho, contando el golpe
	ld a,(097b0h)		;13bd   ; ancho del primero
	add a,c			;13c0   ; ancho del primero + C
	ld (097b3h),a		;13c1   ; guarda ancho del primero, con su golpe
	ld l,(ix+00eh)		;13c4   ; X
	ld h,(ix+00fh)		;13c7   ; X, byte alto
	bit 2,(ix+001h)		;13ca   ; mira a la izquierda?
	jr z,se_tocan_a_lo_ancho_1		;13ce   ; no: adelante, a 0x13D6: X del primero
	ld e,c			;13d0
	ld d,000h		;13d1
	or a			;13d3   ; sin acarreo, para restar bien
	sbc hl,de		;13d4   ; HL - DE
se_tocan_a_lo_ancho_1:
	ld (097b5h),hl		;13d6   ; guarda X del primero
	ld a,(097b2h)		;13d9   ; ancho del segundo
	add a,b			;13dc   ; ancho del segundo + B
	ld (097b4h),a		;13dd   ; guarda ancho del segundo, con su golpe
	ld l,(iy+00eh)		;13e0   ; X
	ld h,(iy+00fh)		;13e3   ; X, byte alto
	bit 2,(iy+001h)		;13e6   ; mira a la izquierda?
	jr z,se_tocan_a_lo_ancho_2		;13ea   ; no: adelante, a 0x13F2: X del segundo
	ld e,b			;13ec
	ld d,000h		;13ed
	or a			;13ef   ; sin acarreo, para restar bien
	sbc hl,de		;13f0   ; HL - DE
se_tocan_a_lo_ancho_2:
	ld (097b7h),hl		;13f2   ; guarda X del segundo
	ld a,(097b4h)		;13f5   ; ancho del segundo, con su golpe
	ld c,a			;13f8   ; ancho del segundo, con su golpe, a C
	ld a,(097b3h)		;13f9   ; ancho del primero, con su golpe
	ld hl,(097b5h)		;13fc   ; X del primero
	ld e,a			;13ff   ; ancho del primero, con su golpe, a E
	ld d,000h		;1400   ; D a cero: solo cuenta E
	add hl,de			;1402   ; X del primero + DE
	ld de,(097b7h)		;1403   ; X del segundo
	sbc hl,de		;1407   ; X del primero - X del segundo
	jr c,se_tocan_a_lo_ancho_3		;1409   ; si: adelante, a 0x1415
	ld l,c			;140b   ; ancho del segundo, con su golpe, a L
	ld h,000h		;140c
	add hl,de			;140e   ; HL + X del segundo
	ld de,(097b5h)		;140f   ; X del primero
	sbc hl,de		;1413   ; X del segundo - X del primero
se_tocan_a_lo_ancho_3:
	ccf			;1415   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;1416   ; sale con el acarreo del reves de se_tocan_a_lo_ancho
medidas:		; BC, las medidas para chocar del tipo A
	ld l,a			;1417
	ld h,000h		;1418   ; H a cero, para multiplicar solo L
	add hl,hl			;141a   ; HL x 2, y ya esta
	ld bc,067abh		;141b
	add hl,bc			;141e   ; HL + alto y ancho para chocar de cada tipo
	ld c,(hl)			;141f   ; C, byte bajo de la direccion leida
	inc hl			;1420   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;1421   ; B, byte alto de la direccion leida
	ret			;1422   ; fin de medidas
choca_y_pega:		; Si toca al heroe, a uno de los dos le toca caer
	ld iy,08eb4h		;1423   ; la ficha del heroe
	call mira_si_toca		;1427   ; prepara los dos y mira si se tocan a lo alto
	ret nc			;142a   ; sale de choca_y_pega si mira_si_toca vuelve con NC
	call alcance_del_golpe		;142b   ; BC, lo que alcanza el golpe del heroe, si esta pegando
	call se_tocan_a_lo_ancho		;142e   ; acarreo si se tocan a lo ancho, contando el golpe
	ret nc			;1431   ; sale de choca_y_pega si se_tocan_a_lo_ancho vuelve con NC
	jp a_quien_le_da		;1432   ; cae el enemigo si el heroe estaba pegando
crea_en_el_borde:		; Crea a uno en el borde de la ventana, y mira que tenga suelo
	ld (097a9h),hl		;1435   ; guarda el que manda crear
	ld (097abh),bc		;1438   ; guarda lo que nace por la izquierda
	ld (097adh),de		;143c   ; guarda lo que nace por la derecha
	set 5,(ix+000h)		;1440   ; pone la marca: no se pinta
	call crea_a_un_lado		;1444   ; si no hay ya uno, crea uno a la izquierda o a la derecha de la ventana
	ret c			;1447   ; sale de crea_en_el_borde si crea_a_un_lado vuelve con C
	push iy		;1448   ; IY pasa a IX
	pop ix		;144a   ; y ya esta en IX
	call mira_losetas		;144c   ; con que ha topado, en los bits altos de +1
	and 0f0h		;144f   ; con que ha topado: solo los bits de 0xF0
	cp 040h		;1451   ; con que ha topado: 0x40?
	jr nz,crea_en_el_borde_2		;1453   ; no: adelante, a 0x1485: quita la marca: viva
	ld a,(ix+00ch)		;1455   ; Y
	ld (ix+006h),a		;1458   ; guarda cuenta de caer
	ld c,(ix+009h)		;145b   ; velocidad en Y
	ld (ix+009h),006h		;145e   ; velocidad en Y: 6
	ld b,004h		;1462   ; 4 vueltas
crea_en_el_borde_1:
	push bc			;1464   ; guarda BC mientras llama a mira_losetas
	ld a,(ix+00ch)		;1465   ; Y
	sub 00ah		;1468   ; Y - 0x0A
	ld (ix+00ch),a		;146a   ; guarda Y
	call mira_losetas		;146d   ; con que ha topado, en los bits altos de +1
	pop bc			;1470   ; BC otra vez: cuenta de caer
	and 0f0h		;1471   ; con que ha topado: solo los bits de 0xF0
	jr nz,crea_en_el_borde_2		;1473   ; no: adelante, a 0x1485: quita la marca: viva
	djnz crea_en_el_borde_1		;1475   ; repite desde 0x1464, 4 vueltas: Y
	ld a,(ix+006h)		;1477   ; cuenta de caer
	ld (ix+006h),000h		;147a   ; cuenta de caer, a cero
	ld (ix+00ch),a		;147e   ; guarda Y
	ld (ix+009h),c		;1481   ; guarda velocidad en Y
	ret			;1484   ; fin de crea_en_el_borde
crea_en_el_borde_2:
	res 7,(ix+000h)		;1485   ; quita la marca: viva
	ret			;1489   ; fin de crea_en_el_borde
crea_a_un_lado:		; Si no hay ya uno, crea uno a la izquierda o a la derecha de la ventana
	ld iy,08f20h		;148a   ; las fichas de los que nacen
	ld b,018h		;148e   ; cuantas se miran: 0x18
	call hay_uno_asi		;1490   ; acarreo si no hay ninguno de ese tipo
	jr c,crea_a_un_lado_1		;1493   ; si: adelante, a 0x1497: un numero al azar en A
	scf			;1495   ; acarreo: crea_a_un_lado dice que no
	ret			;1496   ; sale con acarreo de crea_a_un_lado
crea_a_un_lado_1:
	call azar		;1497   ; un numero al azar en A
	ld ix,(097a9h)		;149a   ; el que manda crear
	ld hl,(097abh)		;149e   ; lo que nace por la izquierda
	and 004h		;14a1   ; numero al azar: solo los bits de 4
	ld e,a			;14a3   ; numero al azar, a E
	jr z,crea_a_un_lado_2		;14a4   ; si: adelante, a 0x14A9: las fichas de los que nacen
	ld hl,(097adh)		;14a6   ; lo que nace por la derecha
crea_a_un_lado_2:
	ld iy,08f20h		;14a9   ; las fichas de los que nacen
	ld b,018h		;14ad   ; cuantas se miran: 0x18
	push de			;14af   ; guarda DE mientras llama a suelta_algo
	call suelta_algo		;14b0   ; crea una ficha en un hueco de los que hay desde IY
	pop de			;14b3   ; DE otra vez: pone la marca: no se guarda al salir
	ret c			;14b4   ; sale de crea_a_un_lado si hay acarreo: crea una ficha en un hueco de los que hay
	set 1,(iy+000h)		;14b5   ; pone la marca: no se guarda al salir
	ld (iy+001h),e		;14b9   ; guarda marcas de lado y suelo
	ld hl,(076d7h)		;14bc   ; columna de la ventana en el nivel
	add hl,hl			;14bf   ; x 8: columna de la ventana en el nivel
	add hl,hl			;14c0   ; x 8: columna de la ventana en el nivel
	add hl,hl			;14c1   ; x 8: columna de la ventana en el nivel
	bit 2,(iy+001h)		;14c2   ; mira a la izquierda?
	jr z,crea_a_un_lado_3		;14c6   ; no: adelante, a 0x14CC: X
	ld de,000f8h		;14c8   ; 248: para sumarlo
	add hl,de			;14cb   ; columna de la ventana en el nivel + 248: para sumarlo
crea_a_un_lado_3:
	ld (iy+00eh),l		;14cc   ; guarda X
	ld (iy+00fh),h		;14cf   ; guarda X, byte alto
	ret			;14d2   ; fin de crea_a_un_lado
arriba_del_todo:		; Lo pone en lo alto de la ventana
	ld hl,(076d9h)		;14d3   ; fila de la ventana en el nivel
	add hl,hl			;14d6   ; x 8: fila de la ventana en el nivel
	add hl,hl			;14d7   ; x 8: fila de la ventana en el nivel
	add hl,hl			;14d8   ; x 8: fila de la ventana en el nivel
	ld (iy+00ch),l		;14d9   ; guarda Y
	ld (iy+00dh),h		;14dc   ; guarda Y, byte alto
	ret			;14df   ; fin de arriba_del_todo
crea_uno:		; Si no hay ya uno, crea uno donde diga su lista
	ld iy,08f20h		;14e0   ; las fichas de los que nacen
	ld b,018h		;14e4   ; cuantas se miran: 0x18
	call hay_uno_asi		;14e6   ; acarreo si no hay ninguno de ese tipo
	jr c,crea_uno_1		;14e9   ; si: adelante, a 0x14ED: un numero al azar en A
	scf			;14eb   ; acarreo: crea_uno dice que no
	ret			;14ec   ; sale con acarreo de crea_uno
crea_uno_1:
	call azar		;14ed   ; un numero al azar en A
	ld hl,(097abh)		;14f0   ; lo que nace por la izquierda
	and 004h		;14f3   ; numero al azar: solo los bits de 4
	ld e,a			;14f5   ; numero al azar, a E
	jr z,crea_uno_2		;14f6   ; si: adelante, a 0x14FB: las fichas de los que nacen
	ld hl,(097adh)		;14f8   ; lo que nace por la derecha
crea_uno_2:
	ld iy,08f20h		;14fb   ; las fichas de los que nacen
	ld b,018h		;14ff   ; cuantas se miran: 0x18
	push de			;1501   ; guarda DE mientras llama a suelta_algo
	call suelta_algo		;1502   ; crea una ficha en un hueco de los que hay desde IY
	pop de			;1505   ; DE otra vez: pone la marca: no se guarda al salir
	ret c			;1506   ; sale de crea_uno si hay acarreo: crea una ficha en un hueco de los que hay
	set 1,(iy+000h)		;1507   ; pone la marca: no se guarda al salir
	ld (iy+001h),e		;150b   ; guarda marcas de lado y suelo
	ret			;150e   ; fin de crea_uno
crea_volando:		; Lo mismo, sin mirar el suelo
	ld (097a9h),hl		;150f   ; guarda el que manda crear
	ld (097abh),bc		;1512   ; guarda lo que nace por la izquierda
	ld (097adh),de		;1516   ; guarda lo que nace por la derecha
	set 5,(ix+000h)		;151a   ; pone la marca: no se pinta
	call crea_a_un_lado		;151e   ; si no hay ya uno, crea uno a la izquierda o a la derecha de la ventana
	ret			;1521   ; fin de crea_volando
crea_cerca:		; Lo mismo, donde diga su lista
	ld (097abh),bc		;1522   ; guarda lo que nace por la izquierda
	ld (097adh),de		;1526   ; guarda lo que nace por la derecha
	set 5,(ix+000h)		;152a   ; pone la marca: no se pinta
	call crea_uno		;152e   ; si no hay ya uno, crea uno donde diga su lista
	ret			;1531   ; fin de crea_cerca
patrulla:		; Anda, y se da la vuelta si topa o si se acaba el suelo
	call anima_con_lado		;1532   ; la animacion, segun hacia donde mira
	ret nc			;1535   ; sale de patrulla si anima_con_lado vuelve con NC
	call suma_velocidad		;1536   ; suma la velocidad a la posicion
	call mira_losetas		;1539   ; con que ha topado, en los bits altos de +1
	bit 6,a		;153c   ; bit 6 de con que ha topado?
	jr z,da_la_vuelta		;153e   ; no: mira al otro lado y cambia la velocidad
	and 030h		;1540   ; con que ha topado: solo los bits de 0x30
	jr nz,da_la_vuelta		;1542   ; no: mira al otro lado y cambia la velocidad
	ld a,008h		;1544   ; el margen: 8
	ld iy,(08db5h)		;1546   ; el suelo o la cuerda con que ha topado
	call borde_del_suelo		;154a   ; acarreo si llega al final de lo que pisa
	ret nc			;154d   ; sale de patrulla si borde_del_suelo vuelve con NC
da_la_vuelta:		; Mira al otro lado y cambia la velocidad
	ld a,(ix+001h)		;154e   ; marcas de lado y suelo
	xor 004h		;1551   ; marcas de lado y suelo, con los bits de 4 del reves
	ld (ix+001h),a		;1553   ; guarda marcas de lado y suelo
	ld a,(ix+008h)		;1556   ; velocidad en X
	neg		;1559   ; velocidad en X, con el signo cambiado
	ld (ix+008h),a		;155b   ; guarda velocidad en X
	ret			;155e   ; fin de da_la_vuelta
borde_del_suelo:		; Acarreo si llega al final de lo que pisa
	bit 2,(ix+001h)		;155f   ; mira a la izquierda?
	jr z,borde_del_suelo_1		;1563   ; no: adelante, a 0x1578: tipo
	ld l,(iy+000h)		;1565   ; X de la izquierda
	ld h,(iy+001h)		;1568   ; X de la izquierda, byte alto
	ld e,(ix+00eh)		;156b   ; X
	ld d,(ix+00fh)		;156e   ; X, byte alto
	or a			;1571   ; sin acarreo, para restar bien
	sbc hl,de		;1572   ; HL - DE
	jr c,borde_del_suelo_2		;1574   ; si: adelante, a 0x1597
	cp l			;1576   ; A, contra X de la izquierda
	ret			;1577   ; sale con las banderas de esa comparacion de borde_del_suelo
borde_del_suelo_1:
	push af			;1578   ; guarda A y banderas mientras llama a medidas
	ld a,(ix+00bh)		;1579   ; tipo
	call medidas		;157c   ; BC, las medidas para chocar del tipo A
	pop af			;157f   ; A y banderas otra vez: X
	ld l,(ix+00eh)		;1580   ; X
	ld h,(ix+00fh)		;1583   ; X, byte alto
	ld c,b			;1586   ; alto y ancho, byte alto, a C
	ld b,000h		;1587   ; B a cero: solo cuenta C
	add hl,bc			;1589   ; HL + BC
	ld e,(iy+002h)		;158a   ; X de la derecha
	ld d,(iy+003h)		;158d   ; X de la derecha, byte alto
	or a			;1590   ; sin acarreo, para restar bien
	sbc hl,de		;1591   ; HL - DE
	jr c,borde_del_suelo_2		;1593   ; si: adelante, a 0x1597
	cp l			;1595
	ret			;1596   ; sale con las banderas de esa comparacion de borde_del_suelo
borde_del_suelo_2:
	or a			;1597   ; sin acarreo; Z si A es cero
	ret			;1598   ; fin de borde_del_suelo
c_marinero:		; El sitio de donde salen los marineros
	ld b,01eh		;1599   ; cuanto de raro: 0x1E
	call a_veces		;159b   ; vuelve a quien llamo, y sigue solo una de cada muchas
	ld hl,08eb4h		;159e   ; la ficha del heroe
	ld bc,069abh		;15a1
	ld de,069b1h		;15a4   ; lo que nace a la derecha: 0x69B1
	ld a,003h		;15a7   ; tipo: marinero
	jp crea_en_el_borde		;15a9   ; crea a uno en el borde de la ventana, y mira que tenga suelo
c_tonel:		; El sitio de donde salen los toneles que ruedan
	call a_veces		;15ac   ; vuelve a quien llamo, y sigue solo una de cada muchas
	ld hl,08eb4h		;15af   ; la ficha del heroe
	ld bc,069b7h		;15b2
	ld de,069bdh		;15b5   ; lo que nace a la derecha: 0x69BD
	ld a,005h		;15b8   ; tipo: tonel que rueda
	jp crea_en_el_borde		;15ba   ; crea a uno en el borde de la ventana, y mira que tenga suelo
c_lo_que_cae:		; El sitio de donde caen palos y cuchillos
	ld b,04bh		;15bd   ; cuanto de raro: 0x4B
	call a_veces		;15bf   ; vuelve a quien llamo, y sigue solo una de cada muchas
	ld hl,08eb4h		;15c2   ; la ficha del heroe
	ld bc,069c8h		;15c5
	ld de,069c8h		;15c8   ; lo que cae
	ld a,007h		;15cb   ; tipo: lo que cae
	call crea_volando		;15cd   ; lo mismo, sin mirar el suelo
	ret c			;15d0   ; sale de c_lo_que_cae si crea_volando vuelve con C
	call arriba_del_todo		;15d1   ; lo pone en lo alto de la ventana
	ld l,(ix+00eh)		;15d4   ; X
	ld h,(ix+00fh)		;15d7   ; X, byte alto
	ld a,004h		;15da
	cp (ix+003h)		;15dc   ; estado
	ld de,00008h		;15df   ; 8: para sumarlo
	jr z,c_lo_que_cae_1		;15e2   ; si: adelante, a 0x15E7: X
	ld de,00020h		;15e4   ; 32: una fila del mapa mas abajo
c_lo_que_cae_1:
	add hl,de			;15e7   ; HL + 32: una fila del mapa mas abajo
	ld (iy+00eh),l		;15e8   ; guarda X
	ld (iy+00fh),h		;15eb   ; guarda X, byte alto
	set 5,(iy+000h)		;15ee   ; pone la marca: no se pinta
	ret			;15f2   ; fin de c_lo_que_cae
c_de_la_cuerda:		; El sitio de los que bajan por las cuerdas
	ld b,032h		;15f3   ; cuanto de raro: 0x32
	call a_veces		;15f5   ; vuelve a quien llamo, y sigue solo una de cada muchas
	set 5,(ix+000h)		;15f8   ; pone la marca: no se pinta
	ld a,(08eb7h)		;15fc   ; estado del heroe
	cp 004h		;15ff   ; estado del heroe: en la cuerda?
	ret nz			;1601   ; sale de c_de_la_cuerda si no es igual (estado del heroe)
	ld bc,069dfh		;1602
	ld de,069e5h		;1605   ; lo que nace a la derecha: 0x69E5
	ld a,00dh		;1608   ; tipo: el que baja por la cuerda
	call crea_cerca		;160a   ; lo mismo, donde diga su lista
	ret c			;160d   ; sale de c_de_la_cuerda si crea_cerca vuelve con C
	set 2,(iy+000h)		;160e   ; pone la marca: hay que quitarla
	ld a,(08eb5h)		;1612   ; hacia donde mira el heroe
	xor (iy+001h)		;1615   ; marcas de lado y suelo
	bit 2,a		;1618   ; mira a la izquierda?
	ret z			;161a   ; sale de c_de_la_cuerda si es cero: marcas de lado y suelo
	res 2,(iy+000h)		;161b   ; quita la marca: hay que quitarla
	jp arriba_del_todo		;161f   ; lo pone en lo alto de la ventana
c_pajaro:		; El sitio de donde salen los pajaros
	ld b,032h		;1622   ; cuanto de raro: 0x32
	call a_veces		;1624   ; vuelve a quien llamo, y sigue solo una de cada muchas
	ld hl,08eb4h		;1627   ; la ficha del heroe
	ld bc,069f0h		;162a
	ld de,069f6h		;162d   ; lo que nace a la derecha: 0x69F6
	ld a,00fh		;1630   ; tipo: pajaro
	call crea_volando		;1632   ; lo mismo, sin mirar el suelo
	ret c			;1635   ; sale de c_pajaro si crea_volando vuelve con C
	ld l,(iy+00ch)		;1636   ; Y
	ld h,(iy+00dh)		;1639   ; Y, byte alto
	ld de,0fff0h		;163c   ; 16 menos, al sumarlo
	add hl,de			;163f   ; HL + 16 menos, al sumarlo
	ld (iy+00ch),l		;1640   ; guarda Y
	ld (iy+00dh),h		;1643   ; guarda Y, byte alto
	ret			;1646   ; fin de c_pajaro
c_pirata:		; El sitio de donde salen los piratas del sable
	ld b,02dh		;1647   ; cuanto de raro: 0x2D
	call a_veces		;1649   ; vuelve a quien llamo, y sigue solo una de cada muchas
	ld hl,08eb4h		;164c   ; la ficha del heroe
	ld bc,06a0dh		;164f
	ld de,06a13h		;1652   ; lo que nace a la derecha: 0x6A13
	ld a,013h		;1655   ; tipo: pirata del sable
	jp crea_en_el_borde		;1657   ; crea a uno en el borde de la ventana, y mira que tenga suelo
a_veces:		; Vuelve a quien llamo, y sigue solo una de cada muchas
	set 5,(ix+000h)		;165a   ; pone la marca: no se pinta
	call azar		;165e   ; un numero al azar en A
	cp b			;1661   ; numero al azar, contra B
	ret c			;1662   ; sale de a_veces si es menor (un numero al azar en A)
	pop hl			;1663   ; saca HL, que se guardo antes de llegar aqui
	ret			;1664   ; fin de a_veces
e_patrulla:		; El enemigo va y viene, y mata al que toca
	xor a			;1665   ; A a cero, y sin acarreo
	cp (ix+008h)		;1666   ; velocidad en X
	jr nz,e_patrulla_1		;1669   ; no: adelante, a 0x1677: el andar de los que patrullan
	ld (ix+008h),0f8h		;166b   ; velocidad en X: 0xF8
	ld (ix+00ah),004h		;166f   ; postura: 4
	set 2,(ix+001h)		;1673   ; pone la marca: mira a la izquierda
e_patrulla_1:
	ld iy,069a6h		;1677   ; el andar de los que patrullan
	call patrulla		;167b   ; anda, y se da la vuelta si topa o si se acaba el suelo
	ld iy,08eb4h		;167e   ; la ficha del heroe
	call mira_si_toca		;1682   ; prepara los dos y mira si se tocan a lo alto
	ret nc			;1685   ; sale de e_patrulla si mira_si_toca vuelve con NC
	call alcance_del_golpe		;1686   ; BC, lo que alcanza el golpe del heroe, si esta pegando
	call se_tocan_a_lo_ancho		;1689   ; acarreo si se tocan a lo ancho, contando el golpe
	ret nc			;168c   ; sale de e_patrulla si se_tocan_a_lo_ancho vuelve con NC
	call le_da_el_heroe		;168d   ; sin acarreo si el golpe del heroe le ha dado
	jp c,golpe_al_heroe		;1690   ; si: el sonido segun quien le da, y el heroe cae
	ld (ix+005h),006h		;1693   ; cuenta: 6
	ld (ix+003h),001h		;1697   ; estado: 1
	ret			;169b   ; fin de e_patrulla
e_muere:		; Parpadea seis cuadros, desaparece y da 15 puntos
	bit 5,(ix+000h)		;169c   ; no se pinta?
	jr z,e_muere_1		;16a0   ; no: adelante, a 0x16A8: pone la marca: no se pinta
	res 5,(ix+000h)		;16a2   ; quita la marca: no se pinta
	jr e_muere_2		;16a6   ; adelante, a 0x16AC: cuenta
e_muere_1:
	set 5,(ix+000h)		;16a8   ; pone la marca: no se pinta
e_muere_2:
	ld a,(ix+005h)		;16ac   ; cuenta
	dec a			;16af   ; cuenta - 1
	ld (ix+005h),a		;16b0   ; guarda cuenta
	ret nz			;16b3   ; sale de e_muere si no es cero: cuenta
	ld a,003h		;16b4   ; en que canal: 3
	ld hl,0867ch		;16b6   ; el sonido: 0x867C
	call pon_canal		;16b9   ; la partitura HL en el canal A
	set 2,(ix+000h)		;16bc   ; pone la marca: hay que quitarla
	res 7,(ix+000h)		;16c0   ; quita la marca: viva
	ld de,0000fh		;16c4   ; 15 puntos
	jp suma_puntos		;16c7   ; suma DE a los puntos y los escribe
tonel_arranca:		; Echa a rodar hacia donde esta el heroe
	set 3,(ix+000h)		;16ca   ; pone la marca: se queda donde estaba
	ld l,(ix+010h)		;16ce   ; su sitio en la lista del nivel
	ld h,(ix+011h)		;16d1   ; su sitio en la lista, byte alto
	set 5,(hl)		;16d4   ; pone el bit 5 de lo que hay en HL
	ld (ix+008h),0f8h		;16d6   ; velocidad en X: 0xF8
	ld (ix+003h),001h		;16da   ; estado: 1
	ld a,(08eb5h)		;16de   ; hacia donde mira el heroe
	bit 2,a		;16e1   ; mira a la izquierda?
	ret z			;16e3   ; sale de tonel_arranca si es cero: hacia donde mira el heroe
	ld (ix+008h),008h		;16e4   ; velocidad en X: 8
	ret			;16e8   ; fin de tonel_arranca
tonel_rueda:		; Rueda; si el heroe esta saltando, no le da
	ld iy,069c3h		;16e9   ; como ruedan
	call patrulla		;16ed   ; anda, y se da la vuelta si topa o si se acaba el suelo
	ld a,(08eb7h)		;16f0   ; estado del heroe
	cp 003h		;16f3   ; estado del heroe: saltando?
	ret z			;16f5   ; sale de tonel_rueda si es igual (estado del heroe)
	ld iy,08eb4h		;16f6   ; la ficha del heroe
	call mira_si_toca		;16fa   ; prepara los dos y mira si se tocan a lo alto
	ret nc			;16fd   ; sale de tonel_rueda si mira_si_toca vuelve con NC
	ld bc,00000h		;16fe   ; lo que alcanza el segundo 0, lo que alcanza el primero 0
	call se_tocan_a_lo_ancho		;1701   ; acarreo si se tocan a lo ancho, contando el golpe
	ret nc			;1704   ; sale de tonel_rueda si se_tocan_a_lo_ancho vuelve con NC
	jp golpe_al_heroe		;1705   ; el sonido segun quien le da, y el heroe cae
nada:		; Un ret: no hace nada
	ret			;1708   ; nada que hacer aqui
cosa_que_cae:		; Cae hasta el suelo, y se rompe
	bit 3,(ix+001h)		;1709   ; ya ha empezado?
	jp nz,cosa_que_cae_1		;170d   ; si: anima, cae, y mira si le da al heroe
	set 3,(ix+001h)		;1710   ; pone la marca: ya ha empezado
	call azar		;1714   ; un numero al azar en A
	ld (ix+007h),000h		;1717   ; cuenta propia, a cero
	bit 5,a		;171b   ; bit 5 de numero al azar?
	ret z			;171d   ; sale de cosa_que_cae si es cero: un numero al azar en A
	ld (ix+007h),004h		;171e   ; cuenta propia: 4
	ret			;1722   ; fin de cosa_que_cae
cosa_que_cae_1:		; Anima, cae, y mira si le da al heroe
	ld a,(ix+00ah)		;1723   ; postura
	sub (ix+007h)		;1726   ; cuenta propia
	ld (ix+00ah),a		;1729   ; guarda postura
	ld iy,069ceh		;172c   ; como cae
	call anima_con_lado		;1730   ; la animacion, segun hacia donde mira
	ld a,(ix+00ah)		;1733   ; postura
	add a,(ix+007h)		;1736   ; cuenta propia
	ld (ix+00ah),a		;1739   ; guarda postura
	call suma_velocidad		;173c   ; suma la velocidad a la posicion
	res 5,(ix+000h)		;173f   ; quita la marca: no se pinta
	call choca_y_pega		;1743   ; si toca al heroe, a uno de los dos le toca caer
	call mira_losetas		;1746   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;1749   ; pisa suelo?
	ret z			;174d   ; no: sale de cosa_que_cae_1
	ld a,002h		;174e   ; en que canal: 2
	ld hl,08647h		;1750   ; el sonido: 0x8647
	call pon_canal		;1753   ; la partitura HL en el canal A
	ld (ix+003h),001h		;1756   ; estado: 1
	ld a,001h		;175a   ; 1, para postura
	add a,(ix+007h)		;175c   ; cuenta propia
	ld (ix+00ah),a		;175f   ; guarda postura
	ld a,004h		;1762
	cp (ix+007h)		;1764   ; cuenta propia
	ret nz			;1767   ; sale de cosa_que_cae_1 si no es igual (cuenta propia)
	ld l,(ix+00ch)		;1768   ; Y
	ld h,(ix+00dh)		;176b   ; Y, byte alto
	ld de,0fff8h		;176e   ; 8 menos, al sumarlo
	add hl,de			;1771   ; HL + 8 menos, al sumarlo
	ld (ix+00ch),l		;1772   ; guarda Y
	ld (ix+00dh),h		;1775   ; guarda Y, byte alto
	ret			;1778   ; fin de cosa_que_cae_1
toca_al_heroe:		; Si toca al heroe, o muere el o muere el heroe
	ld iy,08eb4h		;1779   ; la ficha del heroe
	call mira_si_toca		;177d   ; prepara los dos y mira si se tocan a lo alto
	ret nc			;1780   ; sale de toca_al_heroe si mira_si_toca vuelve con NC
	call alcance_del_golpe		;1781   ; BC, lo que alcanza el golpe del heroe, si esta pegando
	call se_tocan_a_lo_ancho		;1784   ; acarreo si se tocan a lo ancho, contando el golpe
	ret nc			;1787   ; sale de toca_al_heroe si se_tocan_a_lo_ancho vuelve con NC
	call le_da_el_heroe		;1788   ; sin acarreo si el golpe del heroe le ha dado
	jp c,golpe_al_heroe		;178b   ; si: el sonido segun quien le da, y el heroe cae
	ld (ix+005h),006h		;178e   ; cuenta: 6
	ld (ix+003h),001h		;1792   ; estado: 1
	ret			;1796   ; fin de toca_al_heroe
cuelga:		; Lanza al que cuelga de la cuerda
	ld a,008h		;1797   ; 8, para la cuerda baja o sube
	ld (069deh),a		;1799   ; guarda la cuerda baja o sube
	ld iy,08f20h		;179c   ; las fichas de los que nacen
	ld b,019h		;17a0   ; cuantas se miran: 0x19
	ld hl,069d3h		;17a2   ; el que cuelga de la cuerda
	call suelta_algo		;17a5   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;17a8   ; sale de cuelga si suelta_algo vuelve con C
	ld (ix+003h),001h		;17a9   ; estado: 1
	ld a,(ix+00ch)		;17ad   ; Y
	ld (iy+007h),a		;17b0   ; guarda cuenta propia
	ret			;17b3   ; fin de cuelga
cuerda_baja:		; La cuerda se alarga ocho pasos
	call busca_al_colgado		;17b4   ; IY, el que cuelga de esta cuerda
	ret c			;17b7   ; sale de cuerda_baja si busca_al_colgado vuelve con C
	bit 3,(ix+001h)		;17b8   ; ya ha empezado?
	jr z,cuerda_baja_1		;17bc   ; no: adelante, a 0x17C1: pone la marca: ya ha empezado
	inc (ix+005h)		;17be   ; cuenta, uno mas
cuerda_baja_1:
	set 3,(ix+001h)		;17c1   ; pone la marca: ya ha empezado
	ld a,(ix+005h)		;17c5   ; cuenta
	cp 008h		;17c8   ; cuenta: 8?
	jr c,cuerda_baja_2		;17ca   ; si: adelante, a 0x17D6: cuenta propia, uno mas
	ld (ix+003h),002h		;17cc   ; estado: 2
	ld a,0f8h		;17d0   ; 0xF8, para la cuerda baja o sube
	ld (069deh),a		;17d2   ; guarda la cuerda baja o sube
	ret			;17d5   ; fin de cuerda_baja
cuerda_baja_2:
	inc (ix+007h)		;17d6   ; cuenta propia, uno mas
	ld a,008h		;17d9   ; 8, para la cuerda baja o sube
	ld (069deh),a		;17db   ; guarda la cuerda baja o sube
	ret			;17de   ; fin de cuerda_baja
cuerda_sube:		; La cuerda se acorta
	call busca_al_colgado		;17df   ; IY, el que cuelga de esta cuerda
	ret c			;17e2   ; sale de cuerda_sube si busca_al_colgado vuelve con C
	dec (ix+005h)		;17e3   ; cuenta, uno menos
	ld a,(ix+005h)		;17e6   ; cuenta
	or a			;17e9   ; cuenta: es cero?
	jr nz,cuerda_sube_1		;17ea   ; no: adelante, a 0x17F6: cuenta propia, uno menos
	ld (ix+003h),001h		;17ec   ; estado: 1
	ld a,008h		;17f0   ; 8, para la cuerda baja o sube
	ld (069deh),a		;17f2   ; guarda la cuerda baja o sube
	ret			;17f5   ; fin de cuerda_sube
cuerda_sube_1:
	dec (ix+007h)		;17f6   ; cuenta propia, uno menos
	ld a,0f8h		;17f9   ; 0xF8, para la cuerda baja o sube
	ld (069deh),a		;17fb   ; guarda la cuerda baja o sube
	ret			;17fe   ; fin de cuerda_sube
busca_al_colgado:		; IY, el que cuelga de esta cuerda
	ld a,00bh		;17ff   ; tipo: el que cuelga
	ld iy,08f20h		;1801   ; las fichas de los que nacen
	ld b,018h		;1805   ; cuantas se miran: 0x18
busca_al_colgado_1:
	call hay_uno_asi		;1807   ; acarreo si no hay ninguno de ese tipo
	ld a,b			;180a
	or a			;180b   ; A es cero?
	jr z,busca_al_colgado_2		;180c   ; si: adelante, a 0x1818
	ld a,(iy+007h)		;180e   ; cuenta propia
	cp (ix+00ch)		;1811   ; Y
	jr z,busca_al_colgado_3		;1814   ; si: adelante, a 0x181A: la cuerda baja o sube
	jr busca_al_colgado_1		;1816   ; atras, a 0x1807: acarreo si no hay ninguno de ese tipo
busca_al_colgado_2:
	scf			;1818   ; acarreo: busca_al_colgado dice que no
	ret			;1819   ; sale con acarreo de busca_al_colgado
busca_al_colgado_3:
	ld a,(069deh)		;181a   ; la cuerda baja o sube
	ld (iy+009h),a		;181d   ; guarda velocidad en Y
	or a			;1820   ; sin acarreo; Z si A es cero
	ret			;1821   ; fin de busca_al_colgado
colgado:		; El que cuelga: sube y baja con la cuerda
	ld iy,069d9h		;1822   ; sus posturas
	call anima_con_lado		;1826   ; la animacion, segun hacia donde mira
	call suma_velocidad		;1829   ; suma la velocidad a la posicion
	ld iy,08eb4h		;182c   ; la ficha del heroe
	call mira_si_toca		;1830   ; prepara los dos y mira si se tocan a lo alto
	ret nc			;1833   ; sale de colgado si mira_si_toca vuelve con NC
	call alcance_del_golpe		;1834   ; BC, lo que alcanza el golpe del heroe, si esta pegando
	call se_tocan_a_lo_ancho		;1837   ; acarreo si se tocan a lo ancho, contando el golpe
	ret nc			;183a   ; sale de colgado si se_tocan_a_lo_ancho vuelve con NC
	call le_da_el_heroe		;183b   ; sin acarreo si el golpe del heroe le ha dado
	jp c,golpe_al_heroe		;183e   ; si: el sonido segun quien le da, y el heroe cae
	ld (ix+005h),006h		;1841   ; cuenta: 6
	ld (ix+003h),001h		;1845   ; estado: 1
	ret			;1849   ; fin de colgado
golpe_al_heroe:		; El sonido segun quien le da, y el heroe cae
	ld hl,085edh		;184a
	ld a,00dh		;184d
	cp (ix+00bh)		;184f   ; tipo
	jr nz,tumba_al_heroe		;1852   ; no: el heroe sale despedido, si no lo esta ya
	ld hl,08652h		;1854
	ld a,002h		;1857
	cp (ix+00ah)		;1859   ; postura
	jr z,tumba_al_heroe		;185c   ; si: el heroe sale despedido, si no lo esta ya
	ld hl,08652h		;185e
	ld a,005h		;1861
	cp (ix+00ah)		;1863   ; postura
	jr z,tumba_al_heroe		;1866   ; si: el heroe sale despedido, si no lo esta ya
	ret			;1868   ; fin de golpe_al_heroe
a_quien_le_da:		; Cae el enemigo si el heroe estaba pegando; si no, el heroe
	call le_da_el_heroe		;1869   ; sin acarreo si el golpe del heroe le ha dado
	ld hl,085edh		;186c
	jr c,tumba_al_heroe		;186f   ; si: el heroe sale despedido, si no lo esta ya
	ld a,007h		;1871
	cp (ix+00bh)		;1873   ; tipo
	ret z			;1876   ; sale de a_quien_le_da si es igual (tipo)
	ld (ix+005h),006h		;1877   ; cuenta: 6
	ld (ix+003h),001h		;187b   ; estado: 1
	ret			;187f   ; fin de a_quien_le_da
pega_al_heroe:		; El enemigo pega, con su postura
	ld hl,08652h		;1880
	ld (ix+00ah),008h		;1883   ; postura: 8
	bit 2,(ix+001h)		;1887   ; mira a la izquierda?
	jr z,tumba_al_heroe		;188b   ; no: el heroe sale despedido, si no lo esta ya
	ld (ix+00ah),009h		;188d   ; postura: 9
tumba_al_heroe:		; El heroe sale despedido, si no lo esta ya
	ld iy,08eb4h		;1891   ; la ficha del heroe
	ld a,007h		;1895
	cp (iy+003h)		;1897   ; estado
	ret z			;189a   ; sale de tumba_al_heroe si es igual (estado)
	ld a,00bh		;189b
	cp (iy+003h)		;189d   ; estado
	ret z			;18a0   ; sale de tumba_al_heroe si es igual (estado)
	ld a,(097bah)		;18a1   ; cuadros de respiro
	or a			;18a4   ; cuadros de respiro: es cero?
	ret nz			;18a5   ; sale de tumba_al_heroe si no es cero: cuadros de respiro
	ld a,002h		;18a6   ; en que canal: 2
	call pon_canal		;18a8   ; la partitura HL en el canal A
	ld (iy+003h),007h		;18ab   ; estado: 7
	ld (iy+006h),014h		;18af   ; cuenta de caer: 0x14
	ld (iy+00ah),012h		;18b3   ; postura: 0x12
	bit 2,(iy+001h)		;18b7   ; mira a la izquierda?
	ret z			;18bb   ; no: sale de tumba_al_heroe
	ld (iy+00ah),013h		;18bc   ; postura: 0x13
	ret			;18c0   ; fin de tumba_al_heroe
trepa_baja:		; Baja por la cuerda detras del heroe
	ld iy,069ebh		;18c1   ; sus posturas
	call anima_con_lado		;18c5   ; la animacion, segun hacia donde mira
	call suma_velocidad		;18c8   ; suma la velocidad a la posicion
	call toca_al_heroe		;18cb   ; si toca al heroe, o muere el o muere el heroe
	ld iy,(097a3h)		;18ce   ; la cuerda que tiene
	ld l,(ix+00ch)		;18d2   ; Y
	ld h,(ix+00dh)		;18d5   ; Y, byte alto
	ld de,00020h		;18d8   ; 32: una fila del mapa mas abajo
	add hl,de			;18db   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;18dc   ; HL pasa a DE, y al reves
	ld l,(iy+006h)		;18dd   ; Y de abajo
	ld h,(iy+007h)		;18e0   ; Y de abajo, byte alto
	or a			;18e3   ; sin acarreo, para restar bien
	sbc hl,de		;18e4   ; HL - 32: una fila del mapa mas abajo
	ret p			;18e6   ; sale de trepa_baja si positivo
	ld (ix+009h),0f8h		;18e7   ; velocidad en Y: 0xF8
	ld (ix+003h),002h		;18eb   ; estado: 2
	ret			;18ef   ; fin de trepa_baja
trepa_sube:		; Y vuelve a subir
	ld iy,069ebh		;18f0   ; sus posturas
	call anima_con_lado		;18f4   ; la animacion, segun hacia donde mira
	call suma_velocidad		;18f7   ; suma la velocidad a la posicion
	call toca_al_heroe		;18fa   ; si toca al heroe, o muere el o muere el heroe
	call tope_de_la_cuerda		;18fd   ; no pasa del final de la cuerda
	ret m			;1900   ; sale de trepa_sube si tope_de_la_cuerda vuelve con eso
	ld (ix+009h),008h		;1901   ; velocidad en Y: 8
	ld (ix+003h),000h		;1905   ; estado, a cero
	ret			;1909   ; fin de trepa_sube
pajaro:		; Cruza volando; agachado no toca
	ld iy,069fch		;190a   ; su vuelo
	call anima_con_lado		;190e   ; la animacion, segun hacia donde mira
	call suma_velocidad		;1911   ; suma la velocidad a la posicion
	ld a,(08eb7h)		;1914   ; estado del heroe
	cp 002h		;1917   ; estado del heroe: agachado?
	ret z			;1919   ; sale de pajaro si es igual (estado del heroe)
	jp choca_y_pega		;191a   ; si toca al heroe, a uno de los dos le toca caer
x_de_ventana:		; HL, la X del mundo que cae en DE dentro de la ventana
	ld hl,(076d7h)		;191d   ; columna de la ventana en el nivel
por_ocho_mas_de:		; HL x 8 + DE
	add hl,hl			;1920   ; HL x 2, y quedan 2
	add hl,hl			;1921   ; HL x 2, y quedan 1
	add hl,hl			;1922   ; HL x 2, y ya esta
	add hl,de			;1923   ; HL + DE
	ret			;1924   ; fin de por_ocho_mas_de
y_de_ventana:		; HL, la Y del mundo que cae en DE dentro de la ventana
	ld hl,(076d9h)		;1925   ; fila de la ventana en el nivel
	jp por_ocho_mas_de		;1928   ; HL x 8 + DE
fin_aparece:		; GAME OVER: se coloca y suena
	ld de,00060h		;192b   ; puntos desde el borde de la ventana: 0x0060
	call x_de_ventana		;192e   ; HL, la X del mundo que cae en DE dentro de la ventana
	ld (090f0h),hl		;1931   ; guarda X del letrero
	ld de,00028h		;1934   ; puntos desde el borde de la ventana: 0x0028
	call y_de_ventana		;1937   ; HL, la Y del mundo que cae en DE dentro de la ventana
	ld (090eeh),hl		;193a   ; guarda Y del letrero
	ld (ix+003h),001h		;193d   ; estado: 1
	ld iy,090f4h		;1941   ; la ficha del letrero
	ld hl,06a07h		;1945   ; el letrero de GAME OVER
	call crea_ficha		;1948   ; llena la ficha IY con los datos de HL
	ld hl,(09100h)		;194b   ; Y del letrero, al empezar
	ld de,0000ch		;194e   ; 12: para restarlo
	or a			;1951   ; sin acarreo, para restar bien
	sbc hl,de		;1952   ; Y del letrero, al empezar - 12: para restarlo
	ld (09100h),hl		;1954   ; guarda Y del letrero, al empezar
	ld a,003h		;1957   ; en que canal: 3
	ld hl,0862ah		;1959   ; el sonido: 0x862A
	jp pon_canal		;195c   ; la partitura HL en el canal A
fin_baja:		; Baja siete pasos
	ld a,(ix+005h)		;195f   ; cuenta
	cp 007h		;1962   ; cuenta: 7?
	jr c,fin_baja_1		;1964   ; si: adelante, a 0x196F: cuenta, uno mas
	ld (ix+003h),002h		;1966   ; estado: 2
	ld (ix+009h),0f8h		;196a   ; velocidad en Y: 0xF8
	ret			;196e   ; fin de fin_baja
fin_baja_1:
	inc (ix+005h)		;196f   ; cuenta, uno mas
	inc (ix+007h)		;1972   ; cuenta propia, uno mas
	ld (ix+009h),008h		;1975   ; velocidad en Y: 8
	jp suma_velocidad		;1979   ; suma la velocidad a la posicion
fin_se_va:		; Sube, y vuelta al titulo
	inc (ix+005h)		;197c   ; cuenta, uno mas
	ld a,(ix+005h)		;197f   ; cuenta
	cp 014h		;1982   ; cuenta: 0x14?
	ret c			;1984   ; sale de fin_se_va si es menor (cuenta)
	dec (ix+007h)		;1985   ; cuenta propia, uno menos
	jp nz,suma_velocidad		;1988   ; no: suma la velocidad a la posicion
	xor a			;198b   ; A a cero, para si se juega, o el titulo
	ld (097c2h),a		;198c   ; guarda si se juega, o el titulo
	jp al_titulo		;198f   ; deja la partida y vuelve al titulo
pirata_del_sable:		; Va y viene con el sable, y da un tajo al que toca
	ld (ix+003h),002h		;1992   ; estado: 2
	ld iy,08eb4h		;1996   ; la ficha del heroe
	ld a,0ffh		;199a
	cp (iy+003h)		;199c   ; estado
	ret z			;199f   ; sale de pirata_del_sable si es igual (estado)
	ld (ix+003h),000h		;19a0   ; estado, a cero
	xor a			;19a4   ; A a cero, y sin acarreo
	cp (ix+008h)		;19a5   ; velocidad en X
	jr nz,pirata_del_sable_1		;19a8   ; no: adelante, a 0x19B6: su andar
	ld (ix+008h),0f8h		;19aa   ; velocidad en X: 0xF8
	ld (ix+00ah),004h		;19ae   ; postura: 4
	set 2,(ix+001h)		;19b2   ; pone la marca: mira a la izquierda
pirata_del_sable_1:
	ld iy,06a19h		;19b6   ; su andar
	call patrulla		;19ba   ; anda, y se da la vuelta si topa o si se acaba el suelo
	ld iy,08eb4h		;19bd   ; la ficha del heroe
	ld a,007h		;19c1
	cp (iy+003h)		;19c3   ; estado
	ret z			;19c6   ; sale de pirata_del_sable si es igual (estado)
	call mira_si_toca		;19c7   ; prepara los dos y mira si se tocan a lo alto
	ret nc			;19ca   ; sale de pirata_del_sable si mira_si_toca vuelve con NC
	call alcance_del_golpe		;19cb   ; BC, lo que alcanza el golpe del heroe, si esta pegando
	ld c,00ah		;19ce   ; lo que alcanza el primero: 0x0A
	call se_tocan_a_lo_ancho		;19d0   ; acarreo si se tocan a lo ancho, contando el golpe
	ret nc			;19d3   ; sale de pirata_del_sable si se_tocan_a_lo_ancho vuelve con NC
	call le_da_el_heroe		;19d4   ; sin acarreo si el golpe del heroe le ha dado
	jp c,pega_al_heroe		;19d7   ; si: el enemigo pega, con su postura
	ld (ix+005h),006h		;19da   ; cuenta: 6
	ld (ix+003h),001h		;19de   ; estado: 1
	ret			;19e2   ; fin de pirata_del_sable
empuja_a_la_dama:		; En el final malo, un pirata avanza hacia la dama
	ld a,(08ecdh)		;19e3   ; cuenta propia de la dama
	cp 0ffh		;19e6   ; es 0xFF? (cuenta propia de la dama)
	jr z,empuja_a_la_dama_1		;19e8   ; si: Y se queda quieto
	ld (ix+008h),008h		;19ea   ; velocidad en X: 8
	ld iy,06a2dh		;19ee   ; su andar
	call anima_a		;19f2   ; la animacion que no mira hacia donde va
	call suma_velocidad		;19f5   ; suma la velocidad a la posicion
	ld a,007h		;19f8   ; 7, para cuenta de la dama
	inc (ix+005h)		;19fa   ; cuenta, uno mas
	cp (ix+005h)		;19fd   ; cuenta
	ret nz			;1a00   ; sale de empuja_a_la_dama si no es igual (cuenta)
	ld a,0ffh		;1a01   ; 0xFF, para cuenta de la dama
	ld (08ecbh),a		;1a03   ; guarda cuenta de la dama
	ret			;1a06   ; fin de empuja_a_la_dama
empuja_a_la_dama_1:		; Y se queda quieto
	ld (ix+003h),003h		;1a07   ; estado: 3
	ld (ix+00ah),000h		;1a0b   ; postura, a cero
	ret			;1a0f   ; fin de empuja_a_la_dama_1
nada_2:		; Un ret: no hace nada
	ret			;1a10   ; nada que hacer aqui
gigante:		; Se balancea; si coge al heroe, lo levanta
	set 3,(ix+000h)		;1a11   ; pone la marca: se queda donde estaba
	ld iy,06a1eh		;1a15   ; las posturas del gigante
	call anima_a		;1a19   ; la animacion que no mira hacia donde va
	call suma_velocidad		;1a1c   ; suma la velocidad a la posicion
	call coge_al_heroe		;1a1f   ; mira si lo toca
	ld hl,06a21h		;1a22   ; cuanto falta para que el gigante cambie de lado
	dec (hl)			;1a25   ; cuanto falta para que el gigante cambie de lado - 1
	ret nz			;1a26   ; sale de gigante si no es cero: mira si lo toca
	ld a,002h		;1a27   ; 2, para guardarloa en cuanto falta para que el gigante
	ld (hl),a			;1a29   ; lo guarda en cuanto falta para que el gigante cambie de lado
	inc hl			;1a2a   ; HL al byte siguiente de cuanto falta para que el gigante cambie
	ld a,(hl)			;1a2b   ; lee cuanto falta para que el gigante cambie de lado
	neg		;1a2c   ; cuanto falta para que el gigante cambie de lado, con el signo cambiado
	ld (hl),a			;1a2e   ; lo guarda en cuanto falta para que el gigante cambie de lado
	ld (ix+008h),a		;1a2f   ; guarda velocidad en X
	call suma_velocidad		;1a32   ; suma la velocidad a la posicion
	ret			;1a35   ; fin de gigante
coge_al_heroe:		; Mira si lo toca
	ld iy,08eb4h		;1a36   ; la ficha del heroe
	ld a,007h		;1a3a
	cp (iy+003h)		;1a3c   ; estado
	ret z			;1a3f   ; sale de coge_al_heroe si es igual (estado)
	ld a,00bh		;1a40
	cp (iy+003h)		;1a42   ; estado
	ret z			;1a45   ; sale de coge_al_heroe si es igual (estado)
	call mira_si_toca		;1a46   ; prepara los dos y mira si se tocan a lo alto
	ret nc			;1a49   ; sale de coge_al_heroe si mira_si_toca vuelve con NC
	ld bc,00000h		;1a4a   ; lo que alcanza el segundo 0, lo que alcanza el primero 0
	call se_tocan_a_lo_ancho		;1a4d   ; acarreo si se tocan a lo ancho, contando el golpe
	ret nc			;1a50   ; sale de coge_al_heroe si se_tocan_a_lo_ancho vuelve con NC
	ld (ix+003h),001h		;1a51   ; estado: 1
	ld a,(076d2h)		;1a55   ; hacia donde no corre la ventana
	ld (097bdh),a		;1a58   ; guarda hacia donde no corria la ventana, antes del gigante
	ret			;1a5b   ; fin de coge_al_heroe
gigante_levanta:		; Lo tiene cogido y le da golpes; a los veinte lo tira
	ld hl,06a26h		;1a5c   ; veinte golpes
	dec (hl)			;1a5f   ; golpes que faltan para que lo tire - 1
	jr z,gigante_tira		;1a60   ; si: lo lanza lejos
	ld a,0c0h		;1a62   ; 0xC0, para hacia donde no corre la ventana
	ld (076d2h),a		;1a64   ; guarda hacia donde no corre la ventana
	ld iy,06a23h		;1a67   ; las posturas de levantar al heroe
	call anima_a		;1a6b   ; la animacion que no mira hacia donde va
	ld iy,08eb4h		;1a6e   ; la ficha del heroe
	ld (iy+00ah),00bh		;1a72   ; postura: 0x0B
	ld l,(ix+00eh)		;1a76   ; X
	ld h,(ix+00fh)		;1a79   ; X, byte alto
	ld de,0fff0h		;1a7c   ; 16 menos, al sumarlo
	add hl,de			;1a7f   ; HL + 16 menos, al sumarlo
	ld (iy+00eh),l		;1a80   ; guarda X
	ld (iy+00fh),h		;1a83   ; guarda X, byte alto
	ld l,(ix+00ch)		;1a86   ; Y
	ld h,(ix+00dh)		;1a89   ; Y, byte alto
	ld bc,00010h		;1a8c
	ld de,08662h		;1a8f
	ld a,(ix+00ah)		;1a92   ; postura
	cp 004h		;1a95   ; postura: 4?
	jr z,gigante_levanta_1		;1a97   ; si: adelante, a 0x1A9F: Y
	ld bc,0fff8h		;1a99   ; 8 menos, al sumarlo
	ld de,00000h		;1a9c
gigante_levanta_1:
	add hl,bc			;1a9f   ; HL + 8 menos, al sumarlo
	ld (iy+00ch),l		;1aa0   ; guarda Y
	ld (iy+00dh),h		;1aa3   ; guarda Y, byte alto
	ld a,e			;1aa6   ; DE es cero? (Y, byte alto)
	or d			;1aa7   ; cero si los dos bytes de DE lo son
	ret z			;1aa8   ; sale de gigante_levanta si es cero
	ex de,hl			;1aa9   ; HL pasa a DE, y al reves
	ld a,003h		;1aaa   ; en que canal: 3
	call pon_canal		;1aac   ; la partitura HL en el canal A
	ret			;1aaf   ; fin de gigante_levanta
gigante_tira:		; Lo lanza lejos
	ld (ix+003h),000h		;1ab0   ; estado, a cero
	ld (hl),014h		;1ab4   ; 0x14, en golpes que faltan para que lo tire
	ld a,(097bdh)		;1ab6   ; hacia donde no corria la ventana, antes del gigante
	ld (076d2h),a		;1ab9   ; guarda hacia donde no corre la ventana
	ld iy,08eb4h		;1abc   ; la ficha del heroe
	ld (iy+003h),00bh		;1ac0   ; estado: 0x0B
	ld (iy+00ah),00bh		;1ac4   ; postura: 0x0B
	res 3,(iy+001h)		;1ac8   ; quita la marca: ya ha empezado
	set 2,(iy+001h)		;1acc   ; pone la marca: mira a la izquierda
	ld ix,08eb4h		;1ad0   ; la ficha del heroe
	ld (ix+008h),0f0h		;1ad4   ; velocidad en X: 0xF0
	ld (ix+009h),0f0h		;1ad8   ; velocidad en Y: 0xF0
	jp suma_velocidad		;1adc   ; suma la velocidad a la posicion
t_gigante_1:		; Se va con la primera bandera
	ld b,001h		;1adf
	jr t_gigante		;1ae1   ; desaparece cuando ya hay B banderas
t_gigante_2:		; Con la segunda
	ld b,002h		;1ae3
	jr t_gigante		;1ae5   ; desaparece cuando ya hay B banderas
t_gigante_3:		; Con la tercera
	ld b,003h		;1ae7
	jr t_gigante		;1ae9   ; desaparece cuando ya hay B banderas
t_gigante_4:		; Con la cuarta
	ld b,004h		;1aeb
t_gigante:		; Desaparece cuando ya hay B banderas
	ld a,(097bbh)		;1aed   ; banderas cogidas
	cp b			;1af0   ; banderas cogidas, contra B
	ret nz			;1af1   ; sale de t_gigante si no es igual (banderas cogidas)
	set 2,(ix+000h)		;1af2   ; pone la marca: hay que quitarla
	ret			;1af6   ; fin de t_gigante
dama:		; La dama: si el heroe la toca se besan; si no quedan vidas, un pirata la empuja
	ld a,0ffh		;1af7
	cp (ix+005h)		;1af9   ; cuenta
	jr z,dama_empujada		;1afc   ; si: el empujon la saca de la cubierta
	ld iy,08eb4h		;1afe   ; la ficha del heroe
	call mira_si_toca		;1b02   ; prepara los dos y mira si se tocan a lo alto
	ret nc			;1b05   ; sale de dama si mira_si_toca vuelve con NC
	ld bc,00000h		;1b06   ; lo que alcanza el segundo 0, lo que alcanza el primero 0
	call se_tocan_a_lo_ancho		;1b09   ; acarreo si se tocan a lo ancho, contando el golpe
	ret nc			;1b0c   ; sale de dama si se_tocan_a_lo_ancho vuelve con NC
	call musica_del_titulo		;1b0d   ; la musica del titulo, en tres canales
	ld (ix+00bh),009h		;1b10   ; tipo: 9
	ld (ix+00ah),000h		;1b14   ; postura, a cero
	ld (ix+003h),000h		;1b18   ; estado, a cero
	ld l,(ix+00ch)		;1b1c   ; Y
	ld h,(ix+00dh)		;1b1f   ; Y, byte alto
	ld de,0fffch		;1b22   ; 4 menos, al sumarlo
	add hl,de			;1b25   ; HL + 4 menos, al sumarlo
	ld (ix+00ch),l		;1b26   ; guarda Y
	ld (ix+00dh),h		;1b29   ; guarda Y, byte alto
	ld iy,08eb4h		;1b2c   ; la ficha del heroe
	ld (iy+003h),0ffh		;1b30   ; estado: 0xFF
	set 5,(iy+000h)		;1b34   ; pone la marca: no se pinta
	ret			;1b38   ; fin de dama
dama_empujada:		; El empujon la saca de la cubierta
	ld (ix+008h),008h		;1b39   ; velocidad en X: 8
	call suma_velocidad		;1b3d   ; suma la velocidad a la posicion
	ld a,003h		;1b40
	inc (ix+007h)		;1b42   ; cuenta propia, uno mas
	cp (ix+007h)		;1b45   ; cuenta propia
	ret nz			;1b48   ; sale de dama_empujada si no es igual (cuenta propia)
	ld (ix+003h),001h		;1b49   ; estado: 1
	ld (ix+007h),0ffh		;1b4d   ; cuenta propia: 0xFF
	ld (ix+008h),000h		;1b51   ; velocidad en X, a cero
	ld (ix+009h),004h		;1b55   ; velocidad en Y: 4
	ld (ix+005h),000h		;1b59   ; cuenta, a cero
	ret			;1b5d   ; fin de dama_empujada
dama_cae:		; Cae al agua
	ld a,018h		;1b5e
	cp (ix+005h)		;1b60   ; cuenta
	jr z,dama_salpica		;1b63   ; si: llega al agua
	call suma_velocidad		;1b65   ; suma la velocidad a la posicion
	inc (ix+005h)		;1b68   ; cuenta, uno mas
	ret			;1b6b   ; fin de dama_cae
dama_salpica:		; Llega al agua: se convierte en la salpicadura
	set 5,(ix+000h)		;1b6c   ; pone la marca: no se pinta
	inc (ix+006h)		;1b70   ; cuenta de caer, uno mas
	ld a,00ah		;1b73
	cp (ix+006h)		;1b75   ; cuenta de caer
	ret nz			;1b78   ; sale de dama_salpica si no es igual (cuenta de caer)
	ld (ix+00bh),017h		;1b79   ; tipo: 0x17
	ld (ix+003h),000h		;1b7d   ; estado, a cero
	ld (ix+00ah),000h		;1b81   ; postura, a cero
	ld (ix+009h),000h		;1b85   ; velocidad en Y, a cero
	ret			;1b89   ; fin de dama_salpica
tiburon:		; El tiburon salta donde ha caido la dama
	ld iy,08eb4h		;1b8a   ; la ficha del heroe
	ld b,018h		;1b8e   ; cuantas se miran: 0x18
	ld a,017h		;1b90   ; tipo: la salpicadura de la dama
	call hay_uno_asi		;1b92   ; acarreo si no hay ninguno de ese tipo
	ret nc			;1b95   ; sale de tiburon si hay_uno_asi vuelve con NC
	res 5,(ix+000h)		;1b96   ; quita la marca: no se pinta
	ld a,014h		;1b9a
	cp (ix+005h)		;1b9c   ; cuenta
	jr z,tiburon_acaba		;1b9f   ; si: Y pone el letrero del final
	ld (ix+009h),0fch		;1ba1   ; velocidad en Y: 0xFC
	ld iy,06a36h		;1ba5   ; sus posturas
	call anima_a		;1ba9   ; la animacion que no mira hacia donde va
	call suma_velocidad		;1bac   ; suma la velocidad a la posicion
	inc (ix+005h)		;1baf   ; cuenta, uno mas
	ret			;1bb2   ; fin de tiburon
tiburon_acaba:		; Y pone el letrero del final
	ld (ix+003h),001h		;1bb3   ; estado: 1
	ld hl,06a01h		;1bb7   ; el letrero del final
	ld iy,090e2h		;1bba   ; la ficha del letrero del final
	jp crea_ficha		;1bbe   ; llena la ficha IY con los datos de HL
tiburon_se_va:		; Se hunde
	ld (ix+009h),008h		;1bc1   ; velocidad en Y: 8
	ld iy,06a36h		;1bc5   ; sus posturas
	call anima_a		;1bc9   ; la animacion que no mira hacia donde va
	call suma_velocidad		;1bcc   ; suma la velocidad a la posicion
	ret			;1bcf   ; fin de tiburon_se_va
salpicadura_fin:		; La salpicadura de la dama, y detras el tiburon
	bit 3,(ix+001h)		;1bd0   ; ya ha empezado?
	jr nz,salpicadura_fin_1		;1bd4   ; si: adelante, a 0x1BF2: postura
	ld a,002h		;1bd6   ; en que canal: 2
	ld hl,0860dh		;1bd8   ; el sonido: 0x860D
	call pon_canal		;1bdb   ; la partitura HL en el canal A
	ld hl,06a30h		;1bde   ; el tiburon
	ld b,018h		;1be1   ; cuantas se miran: 0x18
	ld iy,08f20h		;1be3   ; las fichas de los que nacen
	call suelta_algo		;1be7   ; crea una ficha en un hueco de los que hay desde IY
	set 5,(iy+000h)		;1bea   ; pone la marca: no se pinta
	set 3,(ix+001h)		;1bee   ; pone la marca: ya ha empezado
salpicadura_fin_1:
	ld hl,0020fh		;1bf2
	ld a,(ix+00ah)		;1bf5   ; postura
	bit 0,a		;1bf8   ; bit 0 de postura?
	jr z,salpicadura_fin_2		;1bfa   ; no: adelante, a 0x1BFF: Y
	ld hl,0020dh		;1bfc
salpicadura_fin_2:
	ld (ix+00ch),l		;1bff   ; guarda Y
	ld (ix+00dh),h		;1c02   ; guarda Y, byte alto
	res 5,(ix+000h)		;1c05   ; quita la marca: no se pinta
	ld iy,069a3h		;1c09   ; las posturas de la salpicadura
	call anima_a		;1c0d   ; la animacion que no mira hacia donde va
	ret nc			;1c10   ; sale de salpicadura_fin si anima_a vuelve con NC
	set 2,(ix+000h)		;1c11   ; pone la marca: hay que quitarla
	ret			;1c15   ; fin de salpicadura_fin
bandera:		; Una de las cuatro banderas: al tocarla cuenta una mas, y da 100 puntos
	ld iy,06a3fh		;1c16   ; la bandera al viento
	call anima_a		;1c1a   ; la animacion que no mira hacia donde va
	ld a,(ix+007h)		;1c1d   ; cuenta propia
	or a			;1c20   ; cuenta propia: es cero?
	ret nz			;1c21   ; sale de bandera si no es cero: cuenta propia
	ld iy,08eb4h		;1c22   ; la ficha del heroe
	call mira_si_toca		;1c26   ; prepara los dos y mira si se tocan a lo alto
	ret nc			;1c29   ; sale de bandera si mira_si_toca vuelve con NC
	ld bc,00000h		;1c2a   ; lo que alcanza el segundo 0, lo que alcanza el primero 0
	call se_tocan_a_lo_ancho		;1c2d   ; acarreo si se tocan a lo ancho, contando el golpe
	ret nc			;1c30   ; sale de bandera si se_tocan_a_lo_ancho vuelve con NC
	ld (ix+003h),001h		;1c31   ; estado: 1
	ld (ix+009h),002h		;1c35   ; velocidad en Y: 2
	ld a,(097bbh)		;1c39   ; una bandera mas
	inc a			;1c3c   ; banderas cogidas + 1
	ld (097bbh),a		;1c3d   ; guarda banderas cogidas
	ld a,003h		;1c40   ; en que canal: 3
	ld hl,085f8h		;1c42   ; el sonido: 0x85F8
	call pon_canal		;1c45   ; la partitura HL en el canal A
	ld de,00064h		;1c48   ; 100 puntos
	jp suma_puntos		;1c4b   ; suma DE a los puntos y los escribe
bandera_baja:		; La bandera baja por el mastil
	ld a,00ah		;1c4e
	cp (ix+005h)		;1c50   ; cuenta
	jr nz,bandera_baja_1		;1c53   ; no: adelante, a 0x1C5E: suma la velocidad a la posicion
	ld (ix+003h),000h		;1c55   ; estado, a cero
	ld (ix+007h),0ffh		;1c59   ; cuenta propia: 0xFF
	ret			;1c5d   ; fin de bandera_baja
bandera_baja_1:
	call suma_velocidad		;1c5e   ; suma la velocidad a la posicion
	inc (ix+005h)		;1c61   ; cuenta, uno mas
	ret			;1c64   ; fin de bandera_baja
beso_a:		; El beso
	ld a,014h		;1c65
	cp (ix+005h)		;1c67   ; cuenta
	jr nz,beso_a_1		;1c6a   ; no: adelante, a 0x1C79: las posturas de la pareja
	ld (ix+003h),001h		;1c6c   ; estado: 1
	ld (ix+005h),000h		;1c70   ; cuenta, a cero
	ld (ix+00ah),002h		;1c74   ; postura: 2
	ret			;1c78   ; fin de beso_a
beso_a_1:
	ld iy,06a42h		;1c79   ; las posturas de la pareja
	call anima_a		;1c7d   ; la animacion que no mira hacia donde va
	inc (ix+005h)		;1c80   ; cuenta, uno mas
	ret			;1c83   ; fin de beso_a
beso_b:		; Espera un poco
	ld a,004h		;1c84
	cp (ix+005h)		;1c86   ; cuenta
	jr nz,beso_b_1		;1c89   ; no: adelante, a 0x1C9C: cuenta, uno mas
	ld (ix+003h),002h		;1c8b   ; estado: 2
	ld (ix+005h),000h		;1c8f   ; cuenta, a cero
	ld (ix+00ah),003h		;1c93   ; postura: 3
	ld (ix+008h),0f8h		;1c97   ; velocidad en X: 0xF8
	ret			;1c9b   ; fin de beso_b
beso_b_1:
	inc (ix+005h)		;1c9c   ; cuenta, uno mas
	ret			;1c9f   ; fin de beso_b
beso_c:		; Se la lleva en brazos, y sale el letrero
	ld a,00ah		;1ca0
	cp (ix+005h)		;1ca2   ; cuenta
	jr nz,beso_c_1		;1ca5   ; no: adelante, a 0x1CB5: la animacion que no mira hacia donde va
	ld (ix+003h),003h		;1ca7   ; estado: 3
	ld hl,06a01h		;1cab   ; el letrero del final
	ld iy,090e2h		;1cae   ; la ficha del letrero del final
	jp crea_ficha		;1cb2   ; llena la ficha IY con los datos de HL
beso_c_1:
	ld iy,06a45h		;1cb5
	call anima_a		;1cb9   ; la animacion que no mira hacia donde va
	call suma_velocidad		;1cbc   ; suma la velocidad a la posicion
	inc (ix+005h)		;1cbf   ; cuenta, uno mas
deja_ff:		; Deja 0xFF en 0x1CC8
	ld a,0ffh		;1cc2   ; 0xFF, para la ventana tiembla hacia arriba o hacia abajo
	ld (01cc8h),a		;1cc4   ; guarda la ventana tiembla hacia arriba o hacia abajo
	ret			;1cc7   ; fin de deja_ff

; ----------------------------------------------------------------------
; DATOS al_reves: La ventana tiembla hacia arriba o hacia abajo
;   0x1cc8..0x1cc9  (1 bytes)
DATA_al_reves:
	defb 000h	; 1cc8

; ======================================================================
; CODIGO 0x1cc9..0x1d93  (202 bytes)
; ======================================================================


tiembla:		; La ventana entera sube o baja un punto, por turnos
	ld iy,(076abh)		;1cc9   ; las ventanas del nivel
	inc iy		;1ccd   ; IY al byte siguiente: fila de la ventana
	ld de,0ffffh		;1ccf   ; 1 menos, al sumarlo
	bit 0,a		;1cd2   ; bit 0 de A?
	jr z,tiembla_1		;1cd4   ; no: adelante, a 0x1CD9: fila de la ventana
	ld de,00001h		;1cd6   ; 1: para sumarlo
tiembla_1:
	ld l,(iy+007h)		;1cd9   ; fila de la ventana
	ld h,(iy+008h)		;1cdc   ; fila, byte alto
	add hl,de			;1cdf   ; HL + 1: para sumarlo
	ld (iy+007h),l		;1ce0   ; guarda fila de la ventana
	ld (iy+008h),h		;1ce3   ; guarda fila, byte alto
	push ix		;1ce6   ; guarda IX mientras llama a monta_ventana
	call monta_ventana		;1ce8   ; monta la ventana entera
	pop ix		;1ceb   ; IX otra vez: cuadros que le quedan al temblor
	ld hl,097c0h		;1ced   ; cuadros que le quedan al temblor
	dec (hl)			;1cf0   ; cuadros que le quedan al temblor - 1
	ret			;1cf1   ; fin de tiembla
t_letra:		; Las letras del titulo, y espera el fuego
	ld a,(08da2h)		;1cf2   ; las teclas de ahora
	bit 4,a		;1cf5   ; disparo?
	jr z,t_letra_1		;1cf7   ; no: adelante, a 0x1D01: ya ha empezado
	ld a,001h		;1cf9   ; 1, para si se juega, o el titulo
	ld (097c2h),a		;1cfb   ; guarda si se juega, o el titulo
	jp otra_partida		;1cfe   ; aqui se vuelve al acabar
t_letra_1:
	bit 3,(ix+001h)		;1d01   ; ya ha empezado?
	jr nz,letra_vuela		;1d05   ; si: sigue la curva
	set 3,(ix+001h)		;1d07   ; pone la marca: ya ha empezado
	ld iy,06a55h		;1d0b   ; por donde empieza la curva cada letra del titulo, y su dibujo
	call busca_su_letra		;1d0f   ; que letra es, segun donde nacio
letra_vuela:		; Sigue la curva
	ld iy,06ac2h		;1d12   ; la curva de las letras
	jp sigue_la_curva		;1d16   ; un paso de la tabla IY
sigue_la_curva:		; Un paso de la tabla IY
	ld c,(iy+000h)		;1d19   ; de la curva: velocidad en Y
	inc iy		;1d1c   ; IY al byte siguiente: cuenta
	ld b,(ix+005h)		;1d1e   ; cuenta
	xor a			;1d21   ; A a cero, y sin acarreo
	or b			;1d22   ; A, junto con cuenta
	jr z,sigue_la_curva_2		;1d23   ; si: adelante, a 0x1D2C: cuenta, uno mas
	ld de,00003h		;1d25   ; 3: para sumarlo
sigue_la_curva_1:
	add iy,de		;1d28   ; IY, 3 mas: a lo que sigue
	djnz sigue_la_curva_1		;1d2a   ; repite desde 0x1D28, B vueltas: cuenta, uno mas
sigue_la_curva_2:
	inc (ix+005h)		;1d2c   ; cuenta, uno mas
	ld a,c			;1d2f   ; de la curva: velocidad en Y, a A
	cp (ix+005h)		;1d30   ; cuenta
	jr nc,sigue_la_curva_3		;1d33   ; no: adelante, a 0x1D39: de la curva: velocidad en Y
	ld (ix+005h),000h		;1d35   ; cuenta, a cero
sigue_la_curva_3:
	ld a,(iy+000h)		;1d39   ; de la curva: velocidad en Y
	ld (ix+009h),a		;1d3c   ; guarda velocidad en Y
	ld a,(iy+001h)		;1d3f   ; de la curva: velocidad en X
	ld (ix+008h),a		;1d42   ; guarda velocidad en X
	res 4,(ix+000h)		;1d45   ; quita la marca: se pinta sin mascara
	ld a,(iy+002h)		;1d49   ; de la curva: altura
	or a			;1d4c   ; de la curva: altura: es cero?
	jp nz,suma_velocidad		;1d4d   ; no: suma la velocidad a la posicion
	set 4,(ix+000h)		;1d50   ; pone la marca: se pinta sin mascara
	jp suma_velocidad		;1d54   ; suma la velocidad a la posicion
busca_su_letra:		; Que letra es, segun donde nacio
	ld a,0ffh		;1d57
	cp (iy+000h)		;1d59   ; por donde empieza
	ret z			;1d5c   ; sale de busca_su_letra si es igual (por donde empieza)
	ld l,(iy+001h)		;1d5d   ; la Y de esta letra
	ld h,(iy+002h)		;1d60   ; la Y, byte alto
	ld e,(ix+00ch)		;1d63   ; Y
	ld d,(ix+00dh)		;1d66   ; Y, byte alto
	or a			;1d69   ; sin acarreo, para restar bien
	sbc hl,de		;1d6a   ; HL - DE
	jr nz,busca_su_letra_1		;1d6c   ; no: adelante, a 0x1D8C
	ld l,(iy+003h)		;1d6e   ; la X de esta letra
	ld h,(iy+004h)		;1d71   ; la X, byte alto
	ld e,(ix+00eh)		;1d74   ; X
	ld d,(ix+00fh)		;1d77   ; X, byte alto
	or a			;1d7a   ; sin acarreo, para restar bien
	sbc hl,de		;1d7b   ; HL - DE
	jr nz,busca_su_letra_1		;1d7d   ; no: adelante, a 0x1D8C
	ld a,(iy+000h)		;1d7f   ; por donde empieza
	ld (ix+005h),a		;1d82   ; guarda cuenta
	ld a,(iy+005h)		;1d85   ; su dibujo
	ld (ix+00ah),a		;1d88   ; guarda postura
	ret			;1d8b   ; fin de busca_su_letra
busca_su_letra_1:
	ld de,00006h		;1d8c   ; 6: para sumarlo
	add iy,de		;1d8f   ; IY, 6 mas: a lo que sigue
	jr busca_su_letra		;1d91   ; que letra es, segun donde nacio

; ----------------------------------------------------------------------
; DATOS dibujos: Los dibujos de los personajes: cuatro puntos por byte, tinta
;   en los bits altos y mascara en los bajos; y las partes de las figuras
;   compuestas
;   0x1d93..0x589c  (15113 bytes)
DATA_dibujos:
	defb 081h,096h,01dh,000h,0feh,0feh,048h,01eh,081h,09eh,01dh,0feh,000h,0feh,03ah,01fh	; 1d93  ......H.......:.
	defb 081h,0a6h,01dh,000h,0feh,0fch,03eh,020h,081h,0aeh,01dh,000h,0feh,000h,0d0h,021h	; 1da3  ......> .......!
	defb 081h,0b6h,01dh,000h,0fdh,0fbh,0c2h,022h,081h,0beh,01dh,000h,0fah,000h,0a4h,024h	; 1db3  .......".......$
	defb 081h,0c6h,01dh,018h,000h,000h,036h,026h,081h,0ceh,01dh,008h,0fdh,0fch,058h,027h	; 1dc3  ......6&......X'
	defb 081h,0d6h,01dh,000h,000h,0f8h,0bah,028h,081h,0deh,01dh,000h,000h,0fch,09ch,02ah	; 1dd3  .......(.......*
	defb 081h,0e6h,01dh,000h,000h,0fch,022h,02eh,081h,0eeh,01dh,000h,000h,0fch,004h,030h	; 1de3  ......"........0
	defb 081h,0f6h,01dh,0f8h,000h,0fch,086h,031h,081h,0feh,01dh,0f8h,000h,000h,068h,033h	; 1df3  .......1......h3
	defb 081h,006h,01eh,0f8h,000h,0fch,08ah,034h,080h,046h,03ch,010h,01eh,008h,000h,000h	; 1e03  .......4.F<.....
	defb 046h,03ch,010h,000h,000h,046h,03ch,018h,000h,000h,046h,03ch,020h,000h,000h,046h	; 1e13  F<...F<...F< ..F
	defb 03ch,028h,000h,000h,046h,03ch,030h,000h,000h,046h,03ch,038h,000h,000h,046h,03ch	; 1e23  <(..F<0..F<8..F<
	defb 040h,000h,000h,046h,03ch,081h,03bh,01eh,000h,000h,0feh,05ch,03eh,081h,043h,01eh	; 1e33  @..F<.;....\>.C.
	defb 008h,000h,0feh,060h,040h,006h,028h,000h,000h,000h,003h,0e1h,084h,000h,000h,000h	; 1e43  ...`@.(.........
	defb 034h,078h,084h,000h,000h,000h,05ah,0f0h,04ah,000h,000h,000h,078h,0c3h,000h,000h	; 1e53  4x....Z.J...x...
	defb 000h,00fh,0f0h,0b4h,008h,000h,005h,0e1h,0e1h,04bh,008h,000h,05ah,0c3h,01eh,0f0h	; 1e63  .........K..Z...
	defb 084h,000h,025h,03ch,01eh,0f0h,008h,000h,003h,0e1h,0e1h,0e1h,000h,000h,001h,0d2h	; 1e73  ..%<............
	defb 0f0h,078h,008h,000h,012h,0f0h,0f0h,00fh,000h,000h,012h,0c3h,0f0h,008h,000h,000h	; 1e83  .x..............
	defb 012h,0e1h,069h,008h,000h,000h,016h,0c3h,0f0h,084h,000h,000h,05ah,0a5h,0b4h,084h	; 1e93  ..i.........Z...
	defb 000h,001h,0d2h,0e1h,078h,00ch,000h,001h,0e1h,0f0h,03ch,0c2h,000h,001h,0c2h,069h	; 1ea3  ....x.....<....i
	defb 0a5h,0e1h,000h,003h,084h,00fh,01eh,0f0h,00fh,034h,009h,0f0h,0c3h,03ch,0f0h,03ch	; 1eb3  .........4...<.<
	defb 01eh,0f0h,0c2h,003h,0f0h,0c3h,05ah,0f0h,0e1h,001h,0f0h,01eh,085h,0f0h,03ch,008h	; 1ec3  ......Z.......<.
	defb 03ch,025h,00dh,0f0h,078h,084h,003h,04bh,0c3h,0f0h,078h,0c2h,000h,005h,0e1h,0f0h	; 1ed3  <%..x..K..x.....
	defb 078h,0c2h,000h,000h,069h,0f0h,038h,0e1h,000h,000h,034h,078h,01ah,0f0h,008h,000h	; 1ee3  x...i.8...4x....
	defb 003h,0b4h,009h,03ch,008h,000h,034h,0f0h,009h,0f0h,008h,000h,034h,0e1h,009h,0f0h	; 1ef3  ...<..4.....4...
	defb 008h,000h,05ah,0d2h,085h,0c3h,008h,001h,0e1h,0b4h,0c2h,03ch,008h,003h,0b4h,00bh	; 1f03  ..Z........<....
	defb 0e1h,0f0h,008h,03ch,0c3h,000h,00fh,0d2h,008h,0d2h,00ch,000h,000h,078h,008h,0f0h	; 1f13  ...<.........x..
	defb 008h,000h,000h,034h,008h,078h,008h,000h,000h,034h,008h,034h,086h,000h,000h,05ah	; 1f23  ...4.x...4.4...Z
	defb 0c3h,034h,0e1h,000h,000h,078h,0f0h,006h,02bh,000h,000h,000h,000h,000h,000h,000h	; 1f33  .4...x..+.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0b4h,0a5h,000h	; 1f43  ................
	defb 000h,000h,012h,078h,0d2h,008h,000h,000h,034h,0f0h,086h,000h,000h,000h,02dh,0e1h	; 1f53  ...x....4.....-.
	defb 04ah,000h,000h,000h,01eh,0d2h,00fh,000h,000h,001h,0c3h,0b4h,0e1h,000h,000h,012h	; 1f63  J...............
	defb 087h,078h,0c2h,000h,000h,034h,00fh,03ch,086h,000h,000h,003h,03ch,096h,0c2h,000h	; 1f73  .x...4.<....<...
	defb 000h,000h,078h,0c3h,00ch,000h,000h,000h,078h,0d2h,00ch,000h,000h,000h,0b4h,0b4h	; 1f83  ..x.....x.......
	defb 084h,000h,000h,000h,096h,078h,084h,000h,000h,000h,069h,03ch,008h,000h,000h,000h	; 1f93  .....x....i<....
	defb 03ch,087h,008h,000h,000h,001h,078h,0b4h,008h,000h,000h,001h,0f0h,078h,008h,000h	; 1fa3  <.....x......x..
	defb 000h,000h,078h,0a5h,000h,000h,000h,000h,03ch,0c3h,000h,000h,000h,001h,04bh,0e1h	; 1fb3  ..x.....<.....K.
	defb 008h,000h,000h,001h,0f0h,01eh,084h,000h,000h,001h,0f0h,0b4h,0c2h,000h,000h,000h	; 1fc3  ................
	defb 078h,0d2h,0c2h,000h,000h,000h,034h,0c3h,00fh,008h,000h,000h,034h,0d2h,03ch,00ch	; 1fd3  x.....4.....4.<.
	defb 000h,000h,034h,0d2h,03ch,0c3h,000h,000h,034h,0d2h,01eh,0f0h,00ch,000h,034h,0c3h	; 1fe3  ..4.<...4.....4.
	defb 084h,03ch,0c2h,000h,034h,087h,084h,003h,0e1h,000h,05ah,0b4h,008h,000h,00eh,001h	; 1ff3  .<..4.....Z.....
	defb 0f0h,02dh,000h,000h,000h,001h,0f0h,04ah,000h,000h,000h,000h,00fh,04ah,000h,000h	; 2003  .-.....J.....J..
	defb 000h,001h,0f0h,04ah,000h,000h,000h,000h,078h,02dh,000h,000h,000h,000h,078h,078h	; 2013  ...J....x-....xx
	defb 00ch,000h,000h,000h,034h,03ch,0c2h,000h,000h,000h,034h,00fh,00ch,000h,000h,000h	; 2023  ....4<....4.....
	defb 05ah,0c3h,000h,000h,000h,000h,078h,0f0h,008h,000h,000h,00ah,028h,000h,000h,000h	; 2033  Z.....x.....(...
	defb 003h,0e1h,084h,000h,000h,000h,000h,000h,000h,000h,034h,078h,0c2h,000h,000h,000h	; 2043  ..........4x....
	defb 000h,000h,000h,000h,078h,0f0h,0a5h,000h,000h,000h,000h,000h,000h,001h,0b4h,0c3h	; 2053  ....x...........
	defb 008h,000h,000h,000h,000h,000h,000h,005h,0f0h,0b4h,008h,000h,000h,000h,000h,000h	; 2063  ................
	defb 002h,04bh,0e1h,04bh,008h,000h,000h,000h,000h,000h,025h,0e1h,0d2h,0f0h,084h,000h	; 2073  .K.K......%.....
	defb 000h,000h,000h,000h,012h,087h,01eh,0f0h,008h,000h,000h,000h,000h,000h,034h,0c3h	; 2083  ..............4.
	defb 0c3h,0e1h,000h,000h,000h,000h,000h,000h,078h,0f0h,03ch,078h,008h,000h,000h,000h	; 2093  ........x.<x....
	defb 000h,003h,0f0h,0f0h,0c3h,00fh,000h,000h,000h,000h,002h,034h,087h,0f0h,0e1h,0e1h	; 20a3  ...........4....
	defb 000h,000h,000h,000h,02dh,078h,0f0h,03ch,0e1h,0f0h,008h,000h,000h,003h,0e1h,069h	; 20b3  ....-x.<.......i
	defb 0e1h,0d2h,0e1h,0f0h,008h,000h,000h,03ch,0c2h,078h,096h,069h,0d2h,0e1h,000h,000h	; 20c3  .......<.x.i....
	defb 003h,0f0h,084h,025h,0d2h,0b4h,02dh,0c2h,000h,000h,034h,0f0h,008h,012h,0c3h,0f0h	; 20d3  ...%..-...4.....
	defb 0f0h,02dh,000h,001h,0f0h,0c3h,000h,001h,0b4h,03ch,069h,0f0h,00ah,012h,0f0h,00ch	; 20e3  .-.......<i.....
	defb 000h,000h,078h,0a5h,0c2h,078h,02dh,034h,0c3h,000h,000h,000h,078h,087h,00ch,007h	; 20f3  ..x..x-4....x...
	defb 0d2h,03ch,00ch,000h,000h,000h,034h,078h,00ch,001h,0e1h,087h,000h,000h,000h,000h	; 2103  .<....4x........
	defb 003h,0f0h,0c2h,000h,02dh,04ah,000h,000h,000h,000h,001h,0f0h,0e1h,000h,04ah,025h	; 2113  ....-J........J%
	defb 000h,000h,000h,000h,001h,0f0h,0f0h,009h,084h,002h,000h,000h,000h,000h,000h,03ch	; 2123  ...............<
	defb 0f0h,084h,008h,000h,000h,000h,000h,000h,001h,0c3h,0f0h,0c2h,000h,000h,000h,000h	; 2133  ................
	defb 000h,000h,001h,0e1h,078h,0e1h,000h,000h,000h,000h,000h,000h,003h,0f0h,01eh,0f0h	; 2143  ....x...........
	defb 008h,000h,000h,000h,000h,000h,034h,03ch,009h,03ch,008h,000h,000h,000h,000h,000h	; 2153  ......4<.<......
	defb 078h,0e1h,001h,0f0h,008h,000h,000h,000h,000h,001h,0b4h,0c2h,001h,0f0h,008h,000h	; 2163  x...............
	defb 000h,000h,000h,012h,0d2h,00ch,001h,0c3h,008h,000h,000h,000h,000h,012h,0e1h,000h	; 2173  ................
	defb 000h,03ch,008h,000h,000h,000h,000h,012h,04ah,000h,001h,0f0h,008h,000h,000h,000h	; 2183  .<......J.......
	defb 000h,034h,084h,000h,001h,0f0h,008h,000h,000h,000h,000h,03ch,008h,000h,000h,078h	; 2193  .4.........<...x
	defb 008h,000h,000h,000h,000h,0d2h,008h,000h,000h,034h,008h,000h,000h,000h,000h,0f0h	; 21a3  .........4......
	defb 00ch,000h,000h,034h,00ch,000h,000h,000h,000h,03ch,0c2h,000h,000h,05ah,0c3h,000h	; 21b3  ...4.....<...Z..
	defb 000h,000h,000h,003h,0c2h,000h,000h,078h,0f0h,008h,000h,000h,000h,006h,028h,0c2h	; 21c3  .......x......(.
	defb 000h,000h,003h,0e1h,084h,069h,000h,000h,034h,078h,0c2h,078h,008h,000h,078h,0f0h	; 21d3  .....i..4x.x..x.
	defb 0a4h,034h,084h,001h,0b4h,0c3h,008h,034h,0c2h,003h,0f0h,0b4h,008h,012h,0e1h,03ch	; 21e3  .4.....4.......<
	defb 069h,04bh,008h,001h,0f0h,078h,05ah,0f0h,084h,000h,078h,069h,01eh,0f0h,008h,000h	; 21f3  iK...xZ...xi....
	defb 007h,096h,0c3h,0e1h,000h,000h,069h,0b4h,03ch,078h,008h,001h,0d2h,078h,0f0h,0c3h	; 2203  ......i.<x...x..
	defb 000h,001h,069h,0f0h,0f0h,0e1h,000h,012h,0a5h,0f0h,0f0h,0f0h,008h,034h,02dh,0f0h	; 2213  ..i..........4-.
	defb 0f0h,0f0h,008h,034h,0a5h,0f0h,0c3h,0f0h,00ch,003h,01ah,069h,03ch,00fh,0c2h,000h	; 2223  ...4.......i<...
	defb 001h,0b4h,0f0h,03ch,0c2h,000h,001h,0b4h,0c3h,012h,0e1h,000h,000h,03ch,084h,001h	; 2233  ...<.........<..
	defb 0c2h,000h,000h,00fh,00ch,000h,00ch,000h,001h,0f0h,00ch,000h,000h,000h,012h,0f0h	; 2243  ................
	defb 0c2h,000h,000h,000h,001h,0f0h,0e1h,000h,000h,000h,001h,0f0h,0f0h,008h,000h,000h	; 2253  ................
	defb 000h,03ch,0f0h,084h,000h,000h,001h,0c3h,0f0h,0c2h,000h,000h,001h,0e1h,078h,0e1h	; 2263  .<............x.
	defb 000h,000h,003h,0f0h,01eh,0f0h,008h,000h,034h,03ch,009h,03ch,008h,000h,078h,0e1h	; 2273  ........4<.<..x.
	defb 001h,0f0h,008h,001h,0b4h,0c2h,001h,0f0h,008h,012h,0d2h,00ch,001h,0c3h,008h,012h	; 2283  ................
	defb 0e1h,000h,000h,03ch,008h,012h,04ah,000h,001h,0f0h,008h,034h,084h,000h,001h,0f0h	; 2293  ...<..J....4....
	defb 008h,03ch,008h,000h,000h,078h,008h,0d2h,008h,000h,000h,034h,008h,0f0h,00ch,000h	; 22a3  .<...x.....4....
	defb 000h,034h,00ch,03ch,0c2h,000h,000h,05ah,0c3h,003h,0c2h,000h,000h,078h,0f0h,00ch	; 22b3  .4.<...Z.....x..
	defb 028h,000h,000h,016h,0d2h,008h,000h,000h,000h,000h,000h,000h,012h,000h,000h,069h	; 22c3  (..............i
	defb 0f0h,084h,000h,000h,000h,000h,000h,000h,03ch,000h,001h,0f0h,0f0h,04ah,000h,000h	; 22d3  ........<....J..
	defb 000h,000h,000h,003h,0e1h,000h,012h,078h,087h,004h,000h,000h,000h,000h,000h,03ch	; 22e3  .......x.......<
	defb 0c2h,000h,012h,0f0h,069h,000h,000h,000h,000h,000h,003h,0f0h,084h,000h,012h,0c3h	; 22f3  ....i...........
	defb 087h,008h,000h,000h,000h,000h,03ch,0f0h,008h,000h,00bh,0b4h,0f0h,084h,000h,000h	; 2303  ......<.........
	defb 004h,001h,0f0h,0c3h,000h,001h,0a5h,03ch,0f0h,008h,000h,000h,04bh,012h,0f0h,084h	; 2313  .......<....K...
	defb 000h,012h,096h,0d2h,0c3h,00eh,000h,000h,03ch,03ch,0c3h,008h,000h,034h,03ch,0e1h	; 2323  ........<<...4<.
	defb 069h,0c3h,00dh,009h,00fh,0b4h,00ch,000h,000h,003h,034h,0f0h,00fh,03ch,0d2h,096h	; 2333  i.........4..<..
	defb 087h,0c3h,000h,000h,000h,000h,034h,0f0h,078h,0c3h,00fh,03ch,0c2h,069h,000h,000h	; 2343  ......4.x..<.i..
	defb 000h,000h,012h,0e1h,0f0h,0f0h,0f0h,03ch,0c2h,025h,000h,000h,000h,000h,012h,01eh	; 2353  .......<.%......
	defb 0d2h,0b4h,0f0h,087h,00ch,002h,000h,000h,000h,000h,012h,0e1h,00fh,0d2h,0e1h,008h	; 2363  ................
	defb 000h,000h,000h,000h,000h,000h,012h,0c3h,0d2h,00fh,00eh,000h,000h,000h,000h,000h	; 2373  ................
	defb 000h,000h,001h,0d2h,096h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h	; 2383  ...............x
	defb 078h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,034h,0e1h,000h,000h,000h	; 2393  x..........4....
	defb 000h,000h,000h,000h,000h,000h,000h,003h,00fh,008h,000h,000h,000h,000h,000h,000h	; 23a3  ................
	defb 000h,000h,000h,012h,0e1h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,034h	; 23b3  ...............4
	defb 0f0h,084h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,0f0h,0c2h,000h,000h	; 23c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,012h,0f0h,0e1h,000h,000h,000h,000h,000h,000h	; 23d3  ................
	defb 000h,000h,000h,001h,078h,0f0h,008h,000h,000h,000h,000h,000h,000h,000h,000h,012h	; 23e3  ....x...........
	defb 096h,0f0h,084h,000h,000h,000h,000h,000h,000h,000h,000h,012h,0c3h,0f0h,0c2h,000h	; 23f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,016h,0e1h,03ch,0e1h,000h,000h,000h,000h,000h	; 2403  .........<......
	defb 000h,000h,000h,069h,069h,003h,069h,000h,000h,000h,000h,000h,000h,000h,001h,0f0h	; 2413  ...ii.i.........
	defb 0c2h,012h,0e1h,000h,000h,000h,000h,000h,000h,000h,012h,078h,084h,012h,0e1h,000h	; 2423  ...........x....
	defb 000h,000h,000h,000h,000h,000h,034h,0a5h,008h,012h,087h,000h,000h,000h,000h,000h	; 2433  ......4.........
	defb 000h,000h,034h,0c2h,000h,001h,069h,000h,000h,000h,000h,000h,000h,000h,025h,084h	; 2443  ..4...i.......%.
	defb 000h,012h,0e1h,000h,000h,000h,000h,000h,000h,000h,078h,008h,000h,012h,0e1h,000h	; 2453  ..........x.....
	defb 000h,000h,000h,000h,000h,001h,069h,000h,000h,001h,0e1h,000h,000h,000h,000h,000h	; 2463  ......i.........
	defb 000h,010h,0a5h,000h,000h,000h,069h,000h,000h,000h,000h,000h,000h,010h,0e1h,008h	; 2473  ......i.........
	defb 000h,000h,069h,008h,000h,000h,000h,000h,000h,001h,078h,084h,000h,001h,0b4h,086h	; 2483  ..i.......x.....
	defb 000h,000h,000h,000h,000h,000h,016h,084h,000h,001h,0f0h,0e0h,000h,000h,000h,000h	; 2493  ................
	defb 000h,00ah,028h,000h,00fh,00fh,00fh,001h,085h,00eh,008h,000h,000h,003h,0f0h,0f0h	; 24a3  ..(.............
	defb 0f0h,00fh,096h,0c3h,0c2h,000h,000h,03ch,0f0h,0f0h,0f0h,087h,0b4h,0c3h,069h,000h	; 24b3  .......<......i.
	defb 000h,0f0h,0f0h,0f0h,0f0h,0c3h,096h,096h,0b4h,008h,000h,00fh,00fh,00fh,00fh,00fh	; 24c3  ................
	defb 04bh,03ch,0d2h,008h,000h,000h,000h,000h,000h,003h,0d2h,0d2h,0e1h,000h,000h,000h	; 24d3  K<..............
	defb 000h,000h,000h,03ch,069h,0c3h,0f0h,008h,000h,000h,000h,000h,001h,0f0h,00fh,03ch	; 24e3  ...<i..........<
	defb 0f0h,008h,000h,000h,000h,000h,012h,0c3h,0f0h,078h,0e1h,000h,000h,000h,000h,000h	; 24f3  .........x......
	defb 001h,03ch,0f0h,069h,0c2h,000h,000h,000h,000h,000h,000h,034h,0f0h,078h,00ch,000h	; 2503  .<.i.......4.x..
	defb 000h,000h,000h,000h,000h,034h,0e1h,0c3h,000h,000h,000h,000h,000h,000h,000h,003h	; 2513  .....4..........
	defb 0c3h,03ch,008h,000h,000h,000h,000h,000h,000h,012h,03ch,078h,008h,000h,000h,000h	; 2523  .<........<x....
	defb 000h,000h,000h,012h,0e1h,087h,000h,000h,000h,000h,000h,000h,000h,012h,0d2h,0f0h	; 2533  ................
	defb 008h,000h,000h,000h,000h,000h,000h,001h,0f0h,0f0h,008h,000h,000h,000h,000h,000h	; 2543  ................
	defb 000h,000h,078h,0c3h,000h,000h,000h,000h,000h,000h,000h,000h,016h,00fh,000h,000h	; 2553  ..x.............
	defb 000h,000h,000h,000h,000h,000h,001h,00fh,000h,000h,000h,000h,000h,000h,000h,000h	; 2563  ................
	defb 001h,0f0h,00ch,000h,000h,000h,000h,000h,000h,000h,012h,0f0h,0c2h,000h,000h,000h	; 2573  ................
	defb 000h,000h,000h,000h,001h,0f0h,0e1h,000h,000h,000h,000h,000h,000h,000h,001h,0f0h	; 2583  ................
	defb 0f0h,008h,000h,000h,000h,000h,000h,000h,000h,03ch,0f0h,084h,000h,000h,000h,000h	; 2593  .........<......
	defb 000h,000h,001h,0c3h,0f0h,0c2h,000h,000h,000h,000h,000h,000h,001h,0e1h,078h,0e1h	; 25a3  ..............x.
	defb 000h,000h,000h,000h,000h,000h,003h,0f0h,01eh,0f0h,008h,000h,000h,000h,000h,000h	; 25b3  ................
	defb 034h,03ch,009h,03ch,008h,000h,000h,000h,000h,000h,078h,0e1h,001h,0f0h,008h,000h	; 25c3  4<.<......x.....
	defb 000h,000h,000h,001h,0b4h,0c2h,001h,0f0h,008h,000h,000h,000h,000h,012h,0d2h,00ch	; 25d3  ................
	defb 001h,0c3h,008h,000h,000h,000h,000h,012h,0e1h,000h,000h,03ch,008h,000h,000h,000h	; 25e3  ...........<....
	defb 000h,012h,04ah,000h,001h,0f0h,008h,000h,000h,000h,000h,034h,084h,000h,001h,0f0h	; 25f3  ..J........4....
	defb 008h,000h,000h,000h,000h,03ch,008h,000h,000h,078h,008h,000h,000h,000h,000h,0d2h	; 2603  .....<...x......
	defb 008h,000h,000h,034h,008h,000h,000h,000h,000h,0f0h,00ch,000h,000h,034h,00ch,000h	; 2613  ...4.........4..
	defb 000h,000h,000h,03ch,0c2h,000h,000h,05ah,0c3h,000h,000h,000h,000h,003h,0c2h,000h	; 2623  ...<...Z........
	defb 000h,078h,0f0h,00ch,018h,000h,034h,0f0h,00ch,000h,000h,000h,000h,000h,000h,000h	; 2633  .x....4.........
	defb 000h,000h,078h,03ch,0c2h,000h,000h,007h,000h,000h,000h,000h,000h,001h,0d2h,0c3h	; 2643  ..x<............
	defb 0c2h,000h,000h,078h,008h,007h,008h,000h,000h,001h,0b4h,0b4h,02dh,000h,001h,0c3h	; 2653  ...x........-...
	defb 000h,078h,084h,000h,000h,001h,0f0h,04bh,00ah,000h,003h,0f0h,009h,0f0h,0c2h,000h	; 2663  .x.....K........
	defb 000h,00fh,0c3h,0f0h,084h,000h,03ch,00fh,012h,0f0h,0e1h,000h,000h,0e1h,03ch,0f0h	; 2673  ......<.......<.
	defb 00fh,003h,0d2h,00bh,03ch,0d2h,0f0h,008h,000h,0c3h,01eh,0e1h,078h,038h,0e1h,03ch	; 2683  ....<.......x8.<
	defb 096h,0d2h,0c3h,008h,000h,03ch,00fh,0f0h,03ch,087h,0c3h,0f0h,0c3h,096h,0b4h,084h	; 2693  .....<..<.......
	defb 000h,0f0h,0c3h,00fh,0c3h,00fh,01eh,0f0h,0e1h,009h,078h,0c2h,000h,0f0h,0d2h,0f0h	; 26a3  ..........x.....
	defb 0d2h,0e1h,03ch,0f0h,0c3h,000h,034h,0c3h,000h,0f0h,087h,0f0h,0b4h,0f0h,078h,0d2h	; 26b3  ..<...4.......x.
	defb 0b4h,008h,003h,03ch,00ch,078h,00fh,00fh,069h,0e1h,0f0h,0d2h,078h,008h,001h,0b4h	; 26c3  ...<.x..i...x...
	defb 0c2h,087h,01eh,0f0h,0e1h,04bh,0f0h,0c3h,0f0h,084h,001h,0f0h,0e1h,0f0h,085h,069h	; 26d3  .....K.........i
	defb 0f0h,0d2h,0f0h,0c2h,03ch,0c3h,001h,00fh,0f0h,0f0h,084h,01eh,0f0h,03ch,0f0h,084h	; 26e3  ....<........<..
	defb 003h,0f0h,00ch,000h,00fh,05ah,00eh,001h,00fh,030h,0f0h,008h,001h,0f0h,0c3h,000h	; 26f3  .....Z...0......
	defb 000h,078h,0c2h,000h,000h,012h,0e1h,000h,001h,0f0h,0f0h,008h,000h,034h,0a5h,006h	; 2703  .x...........4..
	defb 000h,001h,0c2h,000h,000h,03ch,0d2h,008h,000h,003h,0f0h,069h,00ch,000h,00ch,000h	; 2713  .....<.....i....
	defb 000h,003h,00fh,008h,000h,000h,02dh,0f0h,084h,000h,000h,000h,000h,000h,000h,000h	; 2723  ......-.........
	defb 000h,000h,003h,0e1h,04ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01eh	; 2733  ....J...........
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,008h,000h,000h,000h	; 2743  ................
	defb 000h,000h,000h,000h,000h,00bh,020h,000h,000h,000h,003h,0e1h,084h,000h,000h,000h	; 2753  ...... .........
	defb 000h,000h,000h,000h,000h,034h,078h,0c2h,000h,000h,000h,000h,000h,000h,000h,000h	; 2763  .....4x.........
	defb 078h,0f0h,0a5h,000h,000h,000h,000h,000h,000h,000h,001h,0b4h,0c3h,008h,000h,000h	; 2773  x...............
	defb 000h,000h,000h,000h,000h,005h,0f0h,0b4h,008h,000h,000h,000h,000h,000h,000h,002h	; 2783  ................
	defb 04bh,0e1h,04bh,008h,000h,000h,000h,000h,000h,000h,025h,0e1h,0d2h,0f0h,084h,000h	; 2793  K.K.......%.....
	defb 000h,000h,000h,000h,000h,012h,087h,01eh,0f0h,008h,000h,000h,000h,000h,000h,000h	; 27a3  ................
	defb 034h,0c3h,0c3h,0e1h,000h,000h,000h,000h,000h,002h,000h,078h,0f0h,03ch,078h,008h	; 27b3  4..........x.<x.
	defb 000h,000h,000h,000h,02dh,003h,0f0h,0f0h,0c3h,00fh,000h,000h,000h,000h,003h,0e1h	; 27c3  ....-...........
	defb 034h,087h,0f0h,0e1h,0e1h,000h,000h,000h,000h,03ch,0c2h,078h,0f0h,03ch,0e1h,0f0h	; 27d3  4........<.x.<..
	defb 008h,000h,000h,003h,0f0h,084h,069h,0e1h,0d2h,0e1h,0f0h,008h,000h,000h,03ch,0f0h	; 27e3  ......i.......<.
	defb 008h,078h,096h,069h,0d2h,0e1h,000h,000h,003h,0f0h,0c3h,000h,025h,0d2h,0b4h,02dh	; 27f3  .x.i........%..-
	defb 0c2h,001h,000h,034h,0f0h,00ch,000h,003h,0c3h,0f0h,0f0h,02dh,012h,009h,0f0h,0c3h	; 2803  ...4.......-....
	defb 000h,000h,000h,02dh,0f0h,0c3h,00fh,009h,096h,0f0h,00ch,000h,000h,000h,069h,00fh	; 2813  ...-..........i.
	defb 03ch,0f0h,087h,05ah,0c3h,000h,000h,000h,000h,078h,03ch,0d2h,0f0h,0e1h,04bh,00ch	; 2823  <..Z.....x<...K.
	defb 000h,000h,000h,000h,078h,078h,0e1h,0f0h,0f0h,0a5h,000h,000h,000h,000h,000h,007h	; 2833  ....xx..........
	defb 0f0h,0f0h,03ch,0f0h,0d2h,008h,000h,000h,000h,000h,001h,0f0h,0f0h,0c3h,0d2h,0c3h	; 2843  ..<.............
	defb 000h,000h,000h,000h,000h,000h,03ch,0f0h,0f0h,03ch,0c2h,000h,000h,000h,000h,000h	; 2853  ......<..<......
	defb 000h,003h,0f0h,078h,0b4h,084h,000h,000h,000h,000h,000h,000h,00ch,01eh,0f0h,087h	; 2863  ...x............
	defb 008h,000h,000h,000h,000h,000h,001h,0c3h,069h,0f0h,0b4h,008h,000h,000h,000h,000h	; 2873  ........i.......
	defb 000h,001h,0b4h,0f0h,0e1h,078h,008h,000h,000h,000h,000h,000h,012h,0f0h,0f0h,04ah	; 2883  .....x.........J
	defb 034h,008h,000h,000h,000h,000h,000h,034h,0c3h,00fh,00ch,034h,086h,000h,000h,000h	; 2893  4......4...4....
	defb 000h,000h,034h,084h,000h,000h,05ah,0e1h,000h,000h,000h,000h,000h,034h,008h,000h	; 28a3  ..4...Z......4..
	defb 000h,078h,0f0h,008h,000h,000h,000h,00ch,028h,000h,000h,000h,000h,016h,0d2h,008h	; 28b3  .x......(.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,069h,0f0h,084h,000h,000h,000h,000h	; 28c3  .........i......
	defb 000h,000h,001h,000h,001h,0f0h,0f0h,048h,000h,000h,000h,000h,000h,000h,012h,00eh	; 28d3  .......H........
	defb 012h,078h,087h,000h,000h,000h,000h,000h,000h,000h,001h,0e1h,016h,0f0h,069h,000h	; 28e3  .x............i.
	defb 000h,000h,000h,000h,000h,000h,000h,078h,05ah,0c3h,087h,000h,000h,000h,000h,000h	; 28f3  .......xZ.......
	defb 000h,000h,000h,025h,00fh,0b4h,0f0h,008h,000h,000h,000h,000h,000h,000h,000h,003h	; 2903  ...%............
	defb 0e1h,03ch,0e1h,000h,000h,000h,000h,000h,000h,000h,000h,012h,0e1h,01eh,0c2h,000h	; 2913  .<..............
	defb 000h,000h,000h,000h,000h,000h,000h,03ch,0f0h,00fh,0e1h,000h,000h,000h,000h,000h	; 2923  .......<........
	defb 000h,000h,001h,0d2h,0f0h,00fh,00eh,000h,000h,000h,000h,000h,003h,000h,012h,0e1h	; 2933  ................
	defb 0c3h,0c3h,00ch,000h,000h,000h,000h,001h,03ch,000h,034h,00fh,03ch,0e1h,0c2h,000h	; 2943  ........<.4.<...
	defb 000h,000h,000h,003h,0e1h,000h,034h,0f0h,01eh,0e1h,0c2h,000h,000h,000h,000h,03ch	; 2953  ......4........<
	defb 0c2h,000h,012h,0f0h,0c3h,02dh,0c3h,000h,000h,000h,001h,0f0h,084h,000h,001h,0f0h	; 2963  .....-..........
	defb 0b4h,0d2h,03ch,008h,000h,000h,012h,0f0h,008h,000h,000h,00fh,03ch,0d2h,078h,084h	; 2973  ..<.........<.x.
	defb 000h,000h,03ch,0c3h,000h,000h,000h,001h,0c3h,0c3h,034h,00eh,000h,001h,0f0h,084h	; 2983  ..<.......4.....
	defb 000h,000h,000h,000h,00fh,00ch,003h,0e1h,00bh,012h,0e1h,008h,000h,000h,000h,001h	; 2993  ................
	defb 0f0h,086h,001h,0f0h,03ch,03ch,086h,000h,000h,000h,000h,012h,0f0h,0e1h,000h,03ch	; 29a3  ....<<.........<
	defb 00fh,0c3h,008h,000h,000h,000h,000h,012h,0f0h,0f0h,00ch,003h,0d2h,00fh,000h,000h	; 29b3  ................
	defb 000h,000h,000h,001h,0f0h,0f0h,0c3h,000h,0c3h,03ch,008h,000h,000h,000h,000h,000h	; 29c3  .........<......
	defb 078h,0f0h,0f0h,008h,02dh,003h,000h,000h,000h,000h,000h,000h,00fh,078h,078h,084h	; 29d3  x...-........xx.
	defb 002h,000h,000h,000h,000h,000h,000h,001h,0f0h,00fh,0f0h,084h,000h,000h,000h,000h	; 29e3  ................
	defb 000h,000h,000h,001h,0f0h,01eh,0f0h,008h,000h,000h,000h,000h,000h,000h,000h,012h	; 29f3  ................
	defb 0f0h,069h,0e1h,000h,000h,000h,000h,000h,000h,000h,000h,012h,0e1h,078h,04ah,000h	; 2a03  .i...........xJ.
	defb 000h,000h,000h,000h,000h,000h,000h,01eh,0c3h,0f0h,00ch,000h,000h,000h,000h,000h	; 2a13  ................
	defb 000h,000h,001h,0f0h,00fh,0c3h,000h,000h,000h,000h,000h,000h,000h,000h,016h,0e1h	; 2a23  ................
	defb 0f0h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,069h,0e1h,0f0h,008h,000h,000h	; 2a33  ..........i.....
	defb 000h,000h,000h,000h,000h,001h,0f0h,069h,03ch,008h,000h,000h,000h,000h,000h,000h	; 2a43  .......i<.......
	defb 000h,00fh,0f0h,00eh,034h,084h,000h,000h,000h,000h,000h,000h,000h,0f0h,0c3h,008h	; 2a53  ....4...........
	defb 003h,0c2h,000h,000h,000h,000h,000h,000h,000h,0d2h,00ch,000h,000h,00ch,000h,000h	; 2a63  ................
	defb 000h,000h,000h,000h,000h,078h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a73  .....x..........
	defb 000h,034h,0c2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0c2h,000h	; 2a83  .4..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,028h,000h,000h,03ch,0a5h,000h	; 2a93  ..........(..<..
	defb 000h,04ah,000h,000h,001h,0d2h,0f0h,008h,000h,069h,000h,000h,012h,0f0h,0e1h,080h	; 2aa3  .J.......i......
	defb 000h,069h,000h,000h,025h,0f0h,00eh,000h,000h,078h,008h,000h,034h,0e1h,0c2h,000h	; 2ab3  .i..%....x..4...
	defb 000h,078h,008h,000h,034h,096h,00eh,000h,000h,078h,008h,000h,034h,078h,0e1h,000h	; 2ac3  .x..4....x..4x..
	defb 000h,078h,008h,007h,003h,078h,0c2h,000h,000h,078h,008h,078h,00fh,03ch,087h,00fh	; 2ad3  .x...x...x.x.<..
	defb 000h,078h,008h,0d2h,0b4h,0c3h,03ch,03ch,008h,078h,008h,00dh,078h,0b4h,0d2h,0d2h	; 2ae3  .x....<<.x..x...
	defb 00ch,078h,008h,003h,0f0h,0f0h,0e1h,0e1h,0c2h,078h,008h,034h,00fh,078h,0e1h,00fh	; 2af3  .x.......x.4.x..
	defb 069h,069h,000h,034h,0e1h,03ch,0d2h,0e1h,078h,069h,008h,078h,0d2h,0c3h,03ch,069h	; 2b03  ii.4.<..xi.x..<i
	defb 025h,0f0h,084h,00fh,00fh,00fh,0f0h,0a5h,003h,00fh,008h,0f0h,0b4h,078h,03ch,0c3h	; 2b13  %............x<.
	defb 00ch,0f0h,008h,0f0h,0b4h,078h,0c3h,03ch,0c3h,078h,008h,078h,0c3h,070h,0d2h,0f0h	; 2b23  .....x.<.x.x.p..
	defb 0f0h,03ch,008h,007h,00ch,034h,01eh,0f0h,0f0h,087h,000h,000h,000h,003h,034h,0f0h	; 2b33  .<...4........4.
	defb 0f0h,0c3h,000h,000h,000h,000h,034h,0e1h,0b4h,0f0h,008h,000h,000h,000h,012h,0f0h	; 2b43  ......4.........
	defb 0b4h,0f0h,086h,000h,000h,000h,001h,0f0h,096h,0f0h,0c2h,000h,000h,000h,001h,0f0h	; 2b53  ................
	defb 085h,03ch,0e1h,000h,000h,000h,001h,0f0h,084h,078h,0e1h,000h,000h,000h,000h,078h	; 2b63  .<.......x.....x
	defb 085h,0b4h,0c2h,000h,000h,000h,000h,078h,085h,0d2h,084h,000h,000h,000h,000h,078h	; 2b73  .......x.......x
	defb 096h,0e1h,008h,000h,000h,000h,001h,0b4h,0b4h,0c2h,000h,000h,000h,000h,012h,0f0h	; 2b83  ................
	defb 0b4h,00ch,000h,000h,000h,000h,025h,0f0h,078h,00ch,000h,000h,000h,000h,034h,069h	; 2b93  ......%.x.....4i
	defb 034h,0c2h,000h,000h,000h,000h,078h,086h,034h,0e1h,000h,000h,000h,001h,0f0h,008h	; 2ba3  4.....x.4.......
	defb 003h,0c2h,000h,000h,000h,012h,04bh,000h,000h,00ch,000h,000h,000h,034h,0c2h,000h	; 2bb3  ......K......4..
	defb 000h,000h,000h,000h,000h,034h,0c2h,000h,000h,000h,000h,000h,000h,003h,0e1h,000h	; 2bc3  .....4..........
	defb 000h,000h,000h,000h,000h,000h,078h,008h,000h,000h,000h,006h,030h,000h,001h,00fh	; 2bd3  ......x.....0...
	defb 078h,008h,000h,000h,016h,0d2h,04bh,000h,000h,000h,069h,0f0h,0b4h,008h,000h,001h	; 2be3  x.....K...i.....
	defb 0f0h,0f0h,04bh,000h,000h,012h,078h,087h,00ch,000h,000h,012h,0f0h,069h,000h,000h	; 2bf3  ..K...x......i..
	defb 000h,012h,0c3h,087h,000h,000h,000h,012h,0b4h,0f0h,008h,000h,000h,016h,03ch,0e1h	; 2c03  ..............<.
	defb 000h,000h,000h,04bh,00fh,0c2h,000h,000h,000h,04bh,0e1h,0c2h,000h,000h,000h,096h	; 2c13  ...K.....K......
	defb 0f0h,00eh,000h,000h,000h,096h,0f0h,04ah,000h,000h,008h,02dh,0f0h,0a4h,000h,001h	; 2c23  .......J...-....
	defb 086h,034h,01eh,0c3h,00fh,01eh,0e1h,034h,0b4h,0b4h,0e1h,0d2h,086h,034h,096h,0f0h	; 2c33  .4.....4.....4..
	defb 0e1h,0d2h,0e1h,012h,0a5h,069h,0c3h,00fh,00eh,001h,0f0h,00fh,01eh,086h,000h,000h	; 2c43  .....i..........
	defb 078h,0c3h,078h,0e1h,000h,000h,034h,0c3h,0f0h,0e1h,000h,000h,012h,01eh,0f0h,0f0h	; 2c53  x.x...4.........
	defb 008h,000h,003h,0f0h,0f0h,03ch,008h,000h,012h,0f0h,0e1h,0f0h,008h,000h,012h,0f0h	; 2c63  .....<..........
	defb 0c3h,0f0h,008h,000h,001h,0f0h,00ch,00fh,008h,000h,000h,00fh,009h,0f0h,008h,000h	; 2c73  ................
	defb 001h,0f0h,008h,078h,008h,000h,001h,0f0h,008h,034h,008h,000h,001h,0f0h,008h,034h	; 2c83  ...x.....4.....4
	defb 008h,000h,000h,078h,008h,05ah,00ch,000h,000h,078h,008h,078h,0c3h,000h,000h,034h	; 2c93  ...x.Z...x.x...4
	defb 008h,007h,0f0h,000h,000h,025h,084h,000h,00fh,000h,000h,007h,084h,000h,000h,000h	; 2ca3  .....%..........
	defb 000h,034h,00ch,000h,000h,000h,000h,078h,008h,000h,000h,000h,000h,078h,008h,000h	; 2cb3  .4.....x.....x..
	defb 000h,000h,000h,007h,008h,000h,000h,000h,000h,078h,008h,000h,000h,000h,000h,078h	; 2cc3  .........x.....x
	defb 008h,000h,000h,000h,000h,034h,008h,000h,000h,000h,000h,03ch,008h,000h,000h,000h	; 2cd3  .....4.....<....
	defb 001h,0d2h,008h,000h,000h,000h,001h,0f0h,008h,000h,000h,000h,000h,03ch,008h,000h	; 2ce3  .............<..
	defb 000h,000h,000h,034h,00ch,000h,000h,000h,000h,003h,0c2h,000h,000h,006h,030h,000h	; 2cf3  ...4..........0.
	defb 000h,000h,000h,012h,0e1h,000h,007h,008h,000h,012h,0f0h,001h,078h,086h,000h,016h	; 2d03  ............x...
	defb 0e1h,016h,096h,0e1h,001h,078h,00eh,078h,0f0h,0e1h,016h,0e1h,000h,078h,0e1h,00eh	; 2d13  .....x.x.....x..
	defb 03ch,0e1h,000h,078h,096h,085h,078h,086h,000h,078h,069h,01eh,096h,084h,000h,0e1h	; 2d23  <..x..x..xi.....
	defb 096h,0f0h,0e1h,008h,000h,087h,078h,0f0h,086h,000h,000h,096h,0f0h,0f0h,084h,000h	; 2d33  ......x.........
	defb 000h,078h,0d2h,0e1h,008h,000h,000h,0f0h,0f0h,086h,000h,000h,000h,0f0h,0e1h,069h	; 2d43  .x.............i
	defb 000h,000h,000h,0f0h,0e1h,0e1h,000h,000h,000h,0f0h,0e1h,0c2h,000h,000h,000h,078h	; 2d53  ...............x
	defb 0d2h,0c2h,000h,000h,000h,078h,0b4h,084h,000h,000h,000h,0b4h,0f0h,008h,000h,000h	; 2d63  .....x..........
	defb 000h,0d2h,069h,084h,000h,000h,000h,069h,0e1h,084h,000h,000h,000h,007h,069h,00eh	; 2d73  ..i....i......i.
	defb 000h,000h,000h,000h,016h,0e1h,000h,000h,000h,001h,078h,0f0h,008h,000h,000h,001h	; 2d83  ..........x.....
	defb 078h,0f0h,084h,000h,000h,001h,078h,0f0h,0c2h,000h,000h,000h,016h,0f0h,0e1h,000h	; 2d93  x.....x.........
	defb 000h,000h,003h,078h,0f0h,008h,000h,000h,03ch,03ch,0f0h,084h,000h,000h,03ch,01eh	; 2da3  ...x....<<....<.
	defb 0f0h,0c2h,000h,000h,016h,085h,078h,0e1h,000h,000h,016h,086h,016h,0c2h,000h,000h	; 2db3  ......x.........
	defb 001h,069h,016h,00ch,000h,000h,000h,006h,03ch,084h,000h,000h,000h,001h,078h,084h	; 2dc3  .i......<.....x.
	defb 000h,000h,000h,000h,007h,008h,000h,000h,000h,001h,078h,084h,000h,000h,000h,001h	; 2dd3  ..........x.....
	defb 078h,084h,000h,000h,000h,000h,03ch,084h,000h,000h,000h,000h,016h,084h,000h,000h	; 2de3  x.....<.........
	defb 000h,000h,016h,084h,000h,000h,000h,000h,016h,084h,000h,000h,000h,001h,069h,084h	; 2df3  ..............i.
	defb 000h,000h,000h,001h,078h,084h,000h,000h,000h,000h,016h,084h,000h,000h,000h,000h	; 2e03  ....x...........
	defb 016h,086h,000h,000h,000h,000h,001h,069h,000h,000h,000h,000h,000h,006h,000h,00ah	; 2e13  .......i........
	defb 030h,000h,003h,00fh,0e1h,000h,000h,000h,000h,003h,084h,000h,03ch,0a5h,086h,000h	; 2e23  0...........<...
	defb 000h,000h,000h,034h,084h,001h,0d2h,0f0h,069h,000h,000h,000h,000h,078h,008h,012h	; 2e33  ...4....i....x..
	defb 0f0h,0e1h,086h,000h,000h,000h,003h,0f0h,008h,025h,0f0h,00eh,008h,000h,000h,000h	; 2e43  .........%......
	defb 03ch,0e1h,000h,034h,0e1h,0c2h,000h,000h,000h,001h,0f0h,086h,000h,034h,096h,00eh	; 2e53  <..4.........4..
	defb 000h,000h,007h,01ah,0f0h,008h,000h,034h,078h,0e1h,000h,000h,034h,03ch,0c3h,000h	; 2e63  .......4x...4<..
	defb 000h,001h,078h,0c2h,000h,000h,007h,0b4h,00ch,000h,000h,001h,01eh,084h,000h,000h	; 2e73  ..x.............
	defb 04bh,0c3h,000h,000h,000h,012h,0e1h,00fh,003h,00bh,0f0h,04bh,000h,000h,000h,034h	; 2e83  K..........K...4
	defb 0f0h,0f0h,03ch,0b4h,078h,03ch,008h,000h,000h,078h,0c3h,0f0h,0f0h,0b4h,069h,003h	; 2e93  ..<.x<...x....i.
	defb 000h,000h,000h,078h,03ch,0d2h,0d2h,0c3h,006h,000h,000h,000h,000h,078h,0d2h,0b4h	; 2ea3  ...x<........x..
	defb 0b4h,00ch,000h,000h,000h,000h,000h,078h,0e1h,04bh,00bh,000h,000h,000h,000h,000h	; 2eb3  .......x.K......
	defb 000h,078h,0a5h,0c2h,000h,000h,000h,000h,000h,000h,000h,034h,078h,00eh,000h,000h	; 2ec3  .x.........4x...
	defb 000h,000h,000h,000h,000h,012h,0f0h,0c2h,003h,00ch,000h,000h,000h,000h,000h,001h	; 2ed3  ................
	defb 0f0h,0c2h,03ch,0c3h,000h,000h,000h,000h,000h,000h,078h,0c3h,0f0h,0f0h,008h,000h	; 2ee3  ..<.......x.....
	defb 000h,000h,000h,000h,034h,03ch,0f0h,0f0h,008h,000h,000h,000h,000h,000h,003h,0f0h	; 2ef3  ....4<..........
	defb 0f0h,0c3h,008h,000h,000h,000h,000h,000h,034h,0f0h,0f0h,03ch,008h,000h,000h,000h	; 2f03  ........4..<....
	defb 000h,000h,012h,0f0h,0c3h,0f0h,008h,000h,000h,000h,000h,000h,001h,0f0h,00ch,00fh	; 2f13  ................
	defb 008h,000h,000h,000h,000h,000h,000h,00fh,009h,0f0h,008h,000h,000h,000h,000h,000h	; 2f23  ................
	defb 001h,0f0h,008h,078h,008h,000h,000h,000h,000h,000h,001h,0f0h,008h,034h,008h,000h	; 2f33  ...x.........4..
	defb 000h,000h,000h,000h,001h,0f0h,008h,034h,008h,000h,000h,000h,000h,000h,000h,078h	; 2f43  .......4.......x
	defb 008h,05ah,00ch,000h,000h,000h,000h,000h,000h,078h,008h,078h,0c3h,000h,000h,000h	; 2f53  .Z.......x.x....
	defb 000h,000h,000h,034h,008h,007h,0f0h,000h,000h,000h,000h,000h,000h,025h,084h,000h	; 2f63  ...4.........%..
	defb 00fh,000h,000h,000h,000h,000h,000h,007h,084h,000h,000h,000h,000h,000h,000h,000h	; 2f73  ................
	defb 000h,034h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,078h,008h,000h,000h,000h	; 2f83  .4.........x....
	defb 000h,000h,000h,000h,000h,078h,008h,000h,000h,000h,000h,000h,000h,000h,000h,007h	; 2f93  .....x..........
	defb 008h,000h,000h,000h,000h,000h,000h,000h,000h,078h,008h,000h,000h,000h,000h,000h	; 2fa3  .........x......
	defb 000h,000h,000h,078h,008h,000h,000h,000h,000h,000h,000h,000h,000h,034h,008h,000h	; 2fb3  ...x.........4..
	defb 000h,000h,000h,000h,000h,000h,000h,03ch,008h,000h,000h,000h,000h,000h,000h,000h	; 2fc3  .......<........
	defb 001h,0d2h,008h,000h,000h,000h,000h,000h,000h,000h,001h,0f0h,008h,000h,000h,000h	; 2fd3  ................
	defb 000h,000h,000h,000h,000h,03ch,008h,000h,000h,000h,000h,000h,000h,000h,000h,034h	; 2fe3  .....<.........4
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,000h,003h,0c2h,000h,000h,000h,000h,000h	; 2ff3  ................
	defb 000h,008h,030h,000h,000h,000h,000h,000h,000h,034h,008h,000h,000h,000h,000h,000h	; 3003  ..0......4......
	defb 000h,016h,008h,000h,000h,000h,000h,000h,000h,003h,0c2h,000h,000h,000h,000h,000h	; 3013  ................
	defb 000h,001h,0c3h,000h,000h,000h,000h,000h,000h,001h,0f0h,000h,000h,000h,007h,00ch	; 3023  ................
	defb 000h,007h,0f0h,000h,000h,000h,034h,0c3h,000h,03ch,00fh,000h,000h,000h,007h,0f0h	; 3033  ......4..<......
	defb 009h,078h,008h,000h,000h,000h,001h,0f0h,00fh,0f0h,008h,000h,000h,000h,001h,03ch	; 3043  .x.............<
	defb 0d2h,069h,000h,000h,000h,000h,000h,034h,0d2h,0a5h,000h,000h,000h,000h,000h,03ch	; 3053  .i.....4.......<
	defb 03ch,0c2h,000h,000h,000h,000h,001h,069h,078h,084h,000h,000h,000h,000h,003h,0c3h	; 3063  <......ix.......
	defb 0e1h,000h,000h,000h,000h,000h,016h,0c3h,078h,008h,000h,000h,000h,000h,03ch,0c2h	; 3073  ........x.....<.
	defb 078h,084h,000h,000h,000h,000h,04bh,008h,078h,0c2h,000h,000h,000h,001h,078h,084h	; 3083  x.....K.x.....x.
	defb 078h,0c2h,000h,000h,000h,001h,0c3h,00eh,078h,0c2h,000h,000h,000h,001h,0f0h,0f0h	; 3093  x.......x.......
	defb 03ch,0c2h,000h,000h,000h,001h,0f0h,0f0h,0d2h,0c2h,000h,000h,000h,001h,078h,0f0h	; 30a3  <.............x.
	defb 0e1h,04ah,000h,000h,000h,000h,03ch,0f0h,0f0h,086h,000h,000h,000h,000h,007h,0f0h	; 30b3  .J....<.........
	defb 0f0h,0f0h,008h,000h,007h,00eh,001h,03ch,0f0h,0f0h,084h,000h,034h,0f0h,008h,007h	; 30c3  .......<....4...
	defb 0f0h,0f0h,084h,000h,007h,0f0h,0c2h,001h,078h,0f0h,084h,000h,001h,03ch,0f0h,008h	; 30d3  ........x....<..
	defb 00fh,0f0h,008h,000h,001h,00fh,0f0h,0c3h,03ch,00eh,000h,000h,003h,0c3h,03ch,0c3h	; 30e3  ........<.....<.
	defb 0f0h,0c2h,000h,000h,016h,0e1h,007h,03ch,0f0h,0c2h,000h,000h,034h,078h,00fh,0c3h	; 30f3  .......<....4x..
	defb 03ch,0d2h,008h,001h,02dh,0c3h,03ch,03ch,0f0h,0b4h,008h,007h,0c3h,0b4h,0f0h,0f0h	; 3103  <...-.<<........
	defb 0f0h,02dh,000h,034h,0e1h,034h,0f0h,0f0h,0e1h,025h,000h,034h,0c2h,034h,078h,0b4h	; 3113  .-.4.4...%.4.4x.
	defb 0c3h,0a5h,000h,007h,008h,016h,0f0h,0f0h,03ch,04ah,000h,000h,000h,003h,03ch,0e1h	; 3123  ........<J....<.
	defb 0c3h,084h,000h,000h,000h,003h,0c3h,00fh,0c3h,008h,000h,000h,000h,016h,0f0h,0f0h	; 3133  ................
	defb 00ch,000h,000h,000h,000h,03ch,0f0h,0f0h,0c2h,000h,000h,000h,000h,078h,0f0h,0d2h	; 3143  .....<.......x..
	defb 084h,000h,000h,000h,000h,078h,0f0h,03ch,008h,000h,000h,000h,000h,03ch,0d2h,0c3h	; 3153  .....x.<.....<..
	defb 000h,000h,000h,000h,000h,007h,0f0h,008h,000h,000h,000h,000h,000h,001h,00fh,000h	; 3163  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3173  ................
	defb 000h,000h,000h,00ah,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3183  ....0...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00ch,000h,000h	; 3193  ................
	defb 000h,000h,000h,000h,004h,000h,03ch,0c3h,000h,000h,000h,000h,000h,000h,04bh,001h	; 31a3  ......<.......K.
	defb 0f0h,0f0h,008h,000h,000h,000h,000h,000h,078h,00fh,0f0h,00fh,000h,000h,000h,000h	; 31b3  ........x.......
	defb 000h,000h,034h,03ch,0c3h,0f0h,008h,000h,000h,000h,000h,000h,003h,0c3h,03ch,0c3h	; 31c3  ..4<..........<.
	defb 008h,000h,000h,000h,000h,000h,02dh,03ch,03ch,03ch,008h,000h,000h,000h,000h,001h	; 31d3  ......-<<<......
	defb 0d2h,03ch,00fh,0f0h,008h,000h,000h,000h,000h,000h,00fh,00fh,03ch,03ch,00fh,000h	; 31e3  .<..........<<..
	defb 000h,000h,000h,001h,0f0h,00fh,0c3h,0c3h,078h,00ch,000h,000h,000h,012h,0f0h,087h	; 31f3  ........x.......
	defb 03ch,0f0h,078h,0c3h,00ch,000h,000h,034h,0f0h,0d2h,0b4h,0f0h,04bh,0f0h,0c2h,000h	; 3203  <.x....4....K...
	defb 000h,034h,0f0h,03ch,0c3h,0e1h,0f0h,0f0h,0a5h,003h,000h,05ah,0e1h,0f0h,0e1h,00fh	; 3213  .4.<.......Z....
	defb 0b4h,0b4h,078h,03ch,00ch,078h,00fh,0f0h,0e1h,0f0h,00bh,00bh,0e1h,0f0h,0c2h,0f0h	; 3223  ..x<.x..........
	defb 0c3h,078h,0e1h,0f0h,008h,000h,00fh,0f0h,0c2h,0d2h,087h,03ch,0c3h,0c3h,000h,000h	; 3233  .x.........<....
	defb 000h,069h,0c2h,0e1h,01eh,00fh,02dh,00ch,000h,000h,000h,034h,00ch,0d2h,087h,01eh	; 3243  .i....-....4....
	defb 0f0h,008h,000h,000h,000h,003h,000h,0b4h,0d2h,0e1h,0f0h,008h,000h,000h,000h,000h	; 3253  ................
	defb 000h,01ah,0b4h,0f0h,069h,000h,000h,000h,000h,000h,000h,001h,01eh,0f0h,04ah,000h	; 3263  ....i.........J.
	defb 000h,000h,000h,000h,000h,000h,001h,0c3h,00ch,000h,000h,000h,000h,000h,000h,000h	; 3273  ................
	defb 016h,03ch,00ch,000h,000h,000h,000h,000h,000h,000h,034h,0f0h,04ah,000h,000h,000h	; 3283  .<........4.J...
	defb 000h,000h,000h,000h,034h,078h,069h,000h,000h,000h,000h,000h,000h,000h,034h,0f0h	; 3293  ....4xi.......4.
	defb 069h,000h,000h,000h,000h,000h,000h,000h,012h,0f0h,078h,008h,000h,000h,000h,000h	; 32a3  i.........x.....
	defb 000h,000h,001h,0f0h,078h,084h,000h,000h,000h,000h,000h,000h,001h,0f0h,078h,084h	; 32b3  ....x.........x.
	defb 000h,000h,000h,000h,000h,000h,001h,0f0h,078h,0c2h,000h,000h,000h,000h,000h,000h	; 32c3  ........x.......
	defb 001h,0f0h,03ch,0e1h,000h,000h,000h,000h,000h,000h,001h,0f0h,01ah,0e1h,000h,000h	; 32d3  ..<.............
	defb 000h,000h,000h,000h,001h,078h,009h,0c2h,000h,000h,000h,000h,000h,000h,012h,0b4h	; 32e3  .....x..........
	defb 01ah,0c2h,000h,000h,000h,000h,000h,000h,034h,0e1h,034h,0c2h,000h,000h,000h,000h	; 32f3  ........4.4.....
	defb 000h,000h,05ah,0c2h,007h,00eh,000h,000h,000h,000h,000h,001h,0a5h,084h,025h,0c2h	; 3303  ..Z...........%.
	defb 000h,000h,000h,000h,000h,003h,0f0h,008h,034h,0c2h,000h,000h,000h,000h,000h,03ch	; 3313  ........4......<
	defb 0c3h,000h,012h,0c2h,000h,000h,000h,000h,000h,0d2h,00ch,000h,003h,0c2h,000h,000h	; 3323  ................
	defb 000h,000h,000h,0f0h,008h,000h,007h,0c3h,000h,000h,000h,000h,000h,03ch,084h,000h	; 3333  .............<..
	defb 034h,03ch,008h,000h,000h,000h,000h,034h,0c2h,000h,034h,0f0h,086h,000h,000h,000h	; 3343  4<.....4..4.....
	defb 000h,003h,0d2h,008h,003h,03ch,0e1h,000h,000h,000h,000h,001h,00dh,000h,000h,007h	; 3353  .....<..........
	defb 00eh,000h,000h,000h,000h,006h,030h,000h,000h,000h,03ch,0c3h,008h,000h,002h,001h	; 3363  ......0...<.....
	defb 0f0h,0f0h,008h,000h,025h,001h,0f0h,00fh,008h,000h,012h,01ah,0e1h,0f0h,008h,000h	; 3373  ....%...........
	defb 001h,087h,00fh,0c3h,008h,000h,003h,0b4h,03ch,03ch,008h,000h,034h,03ch,00fh,0f0h	; 3383  ........<<..4<..
	defb 008h,000h,003h,00fh,03ch,03ch,008h,000h,007h,0c3h,0c3h,0c3h,008h,000h,034h,0f0h	; 3393  ....<<........4.
	defb 03ch,0f0h,008h,000h,078h,0f0h,096h,0f0h,008h,001h,0f0h,0f0h,0c3h,0e1h,000h,001h	; 33a3  <...x...........
	defb 0f0h,0f0h,0c2h,00eh,000h,001h,0e1h,0f0h,0c2h,000h,000h,001h,0f0h,03ch,086h,000h	; 33b3  .............<..
	defb 000h,001h,0e1h,0d2h,00ch,007h,000h,001h,0e1h,0f0h,0c2h,03ch,00eh,001h,0e1h,0e1h	; 33c3  ...........<....
	defb 0c3h,0a5h,069h,000h,069h,069h,0c3h,00fh,0f0h,000h,034h,078h,02dh,0e1h,0f0h,000h	; 33d3  ..i.ii....4x-...
	defb 034h,02dh,0e1h,0e1h,0f0h,000h,012h,03ch,0f0h,04ah,00fh,000h,001h,0d2h,0f0h,00ch	; 33e3  4-.....<.J......
	defb 000h,000h,001h,02dh,0c3h,000h,000h,000h,012h,0f0h,00ch,000h,000h,000h,034h,0f0h	; 33f3  ...-..........4.
	defb 008h,000h,000h,000h,034h,03ch,084h,000h,000h,000h,012h,0f0h,084h,000h,000h,000h	; 3403  ....4<..........
	defb 001h,0f0h,0c3h,000h,000h,000h,001h,0f0h,0d2h,008h,000h,000h,000h,078h,0d2h,008h	; 3413  .............x..
	defb 000h,000h,000h,034h,0d2h,084h,000h,000h,000h,034h,0c3h,086h,000h,000h,000h,034h	; 3423  ...4.....4.....4
	defb 0c3h,0c2h,000h,000h,000h,003h,0c3h,0c2h,000h,000h,000h,034h,087h,0c2h,000h,000h	; 3433  ...........4....
	defb 000h,070h,01eh,00ch,000h,000h,000h,078h,00fh,000h,000h,000h,001h,096h,00eh,000h	; 3443  .p.....x........
	defb 000h,000h,012h,0e1h,00eh,000h,000h,000h,012h,0c3h,00ch,000h,000h,000h,012h,0c3h	; 3453  ................
	defb 0c3h,000h,000h,000h,001h,0c3h,0e1h,000h,000h,000h,001h,0c3h,03ch,00ch,000h,000h	; 3463  ............<...
	defb 001h,078h,00fh,0c2h,000h,000h,012h,0b4h,0c3h,00ch,000h,000h,012h,0f0h,0f0h,008h	; 3473  .x..............
	defb 000h,000h,001h,00fh,00fh,000h,000h,00ah,030h,000h,000h,000h,000h,000h,000h,000h	; 3483  ........0.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3493  ................
	defb 003h,004h,000h,000h,000h,000h,000h,000h,000h,000h,03ch,04bh,000h,000h,000h,000h	; 34a3  ..........<K....
	defb 000h,000h,000h,003h,0d2h,0b4h,008h,000h,000h,000h,000h,000h,000h,012h,078h,0f0h	; 34b3  ..............x.
	defb 008h,000h,000h,000h,000h,000h,008h,034h,0f0h,0c3h,000h,000h,000h,000h,000h,001h	; 34c3  .......4........
	defb 086h,025h,0f0h,0b4h,008h,000h,000h,000h,000h,001h,0e1h,03ch,0e1h,02dh,000h,000h	; 34d3  .%.........<.-..
	defb 000h,00eh,000h,000h,03ch,0d2h,01eh,078h,008h,000h,003h,0e1h,008h,000h,003h,0c3h	; 34e3  ....<..x........
	defb 0a5h,00fh,000h,000h,012h,0f0h,008h,000h,000h,00fh,00fh,0f0h,00fh,00eh,00fh,0f0h	; 34f3  ................
	defb 008h,000h,003h,0d2h,0f0h,0f0h,0d2h,0c3h,0f0h,0e1h,000h,000h,034h,03ch,0f0h,078h	; 3503  ............4<.x
	defb 0e1h,0f0h,0f0h,086h,000h,000h,034h,078h,0f0h,0f0h,0e1h,0b4h,0f0h,008h,000h,001h	; 3513  ......4x........
	defb 04bh,0f0h,0f0h,03ch,0d2h,0d2h,0c3h,000h,000h,012h,05ah,0f0h,0c3h,0f0h,03ch,0b4h	; 3523  K..<......Z...<.
	defb 00ch,000h,000h,025h,0d2h,0f0h,0f0h,0c3h,007h,00fh,000h,000h,000h,069h,0b4h,0f0h	; 3533  ...%.........i..
	defb 0e1h,00ch,000h,000h,000h,000h,000h,0e1h,0b4h,0f0h,0c3h,084h,000h,000h,000h,000h	; 3543  ................
	defb 000h,0e1h,0b4h,0c3h,03ch,008h,000h,000h,000h,000h,000h,02dh,0b4h,0f0h,0c3h,000h	; 3553  ....<......-....
	defb 000h,000h,000h,000h,000h,003h,0b4h,0f0h,084h,000h,000h,000h,000h,000h,000h,000h	; 3563  ................
	defb 01eh,0f0h,008h,000h,000h,000h,000h,000h,000h,000h,069h,00fh,008h,000h,000h,000h	; 3573  ..........i.....
	defb 000h,000h,000h,000h,078h,0f0h,00ch,000h,000h,000h,000h,000h,000h,001h,0f0h,0f0h	; 3583  ....x...........
	defb 0c2h,000h,000h,000h,000h,000h,000h,001h,0f0h,0f0h,0e1h,000h,000h,000h,000h,000h	; 3593  ................
	defb 000h,001h,0f0h,0f0h,0f0h,008h,000h,000h,000h,000h,000h,000h,078h,0f0h,0f0h,084h	; 35a3  ............x...
	defb 000h,000h,000h,000h,000h,000h,007h,078h,0f0h,084h,000h,000h,000h,000h,000h,000h	; 35b3  .......x........
	defb 034h,096h,0f0h,0c2h,000h,000h,000h,000h,000h,000h,012h,0c3h,078h,0e1h,000h,000h	; 35c3  4...........x...
	defb 000h,000h,000h,000h,012h,0f0h,03ch,0f0h,008h,000h,000h,000h,000h,000h,001h,0f0h	; 35d3  ......<.........
	defb 01ah,078h,008h,000h,000h,000h,000h,000h,000h,078h,009h,0e1h,000h,000h,000h,000h	; 35e3  .x.......x......
	defb 000h,000h,003h,0b4h,01ah,0e1h,000h,000h,000h,000h,000h,000h,034h,0f0h,034h,0e1h	; 35f3  ............4.4.
	defb 000h,000h,000h,000h,000h,000h,05ah,0e1h,034h,0c2h,000h,000h,000h,000h,000h,001h	; 3603  ......Z.4.......
	defb 0e1h,0c2h,007h,00eh,000h,000h,000h,000h,000h,001h,0f0h,00ch,034h,0c2h,000h,000h	; 3613  ............4...
	defb 000h,000h,000h,01eh,0c3h,008h,012h,0c2h,000h,000h,000h,000h,000h,0d2h,00ch,000h	; 3623  ................
	defb 001h,0c2h,000h,000h,000h,000h,000h,0f0h,008h,000h,003h,0c3h,000h,000h,000h,000h	; 3633  ................
	defb 000h,078h,00ch,000h,034h,078h,008h,000h,000h,000h,000h,034h,0c3h,000h,034h,0f0h	; 3643  .x..4x.....4..4.
	defb 084h,000h,000h,000h,000h,003h,0f0h,008h,003h,03ch,0d2h,008h,000h,000h,000h,000h	; 3653  .........<......
	defb 00fh,000h,000h,003h,00fh,000h,000h,000h,000h,008h,020h,000h,000h,00fh,008h,001h	; 3663  .......... .....
	defb 078h,084h,000h,000h,003h,0f0h,086h,016h,0e1h,04ah,000h,000h,034h,0f0h,0e1h,078h	; 3673  x........J..4..x
	defb 0c3h,00ch,000h,000h,04bh,01eh,0f0h,0f0h,0f0h,0c2h,000h,000h,00ch,034h,0c3h,00fh	; 3683  ....K........4..
	defb 0f0h,0e1h,000h,001h,084h,078h,0f0h,03ch,0e1h,078h,008h,001h,085h,0f0h,0f0h,0f0h	; 3693  .....x.<.x......
	defb 0f0h,01eh,084h,000h,01ah,0e1h,0f0h,0f0h,078h,087h,084h,000h,016h,0d2h,0f0h,0f0h	; 36a3  ........x.......
	defb 0b4h,085h,084h,000h,078h,01eh,0f0h,078h,0c3h,0c2h,00ch,001h,0c3h,03ch,0c3h,03ch	; 36b3  ....x..x.....<.<
	defb 0c3h,087h,000h,001h,084h,069h,03ch,01eh,0e1h,069h,004h,000h,008h,069h,0f0h,0c3h	; 36c3  .....i<..i...i..
	defb 069h,02dh,04ah,000h,000h,069h,0e1h,0f0h,03ch,02dh,004h,003h,000h,04ah,03ch,0f0h	; 36d3  i-J..i..<-...J<.
	defb 01eh,00bh,000h,016h,009h,004h,078h,0e1h,016h,008h,000h,001h,012h,008h,034h,086h	; 36e3  ......x.......4.
	defb 000h,004h,000h,003h,001h,000h,034h,0a5h,000h,04bh,000h,012h,00bh,000h,034h,0c2h	; 36f3  ......4..K....4.
	defb 000h,004h,001h,001h,034h,008h,034h,0c2h,000h,000h,016h,000h,007h,000h,034h,0a5h	; 3703  ....4.4.......4.
	defb 000h,002h,001h,000h,000h,000h,034h,02dh,000h,025h,000h,000h,000h,000h,034h,0a5h	; 3713  ......4-.%....4.
	defb 000h,003h,000h,000h,000h,000h,034h,0e1h,000h,000h,000h,000h,000h,000h,078h,0d2h	; 3723  ......4.......x.
	defb 00ch,000h,000h,000h,000h,000h,078h,0f0h,084h,000h,000h,000h,000h,001h,0f0h,087h	; 3733  ......x.........
	defb 084h,000h,000h,000h,000h,012h,078h,0f0h,0c3h,000h,000h,008h,001h,03ch,0f0h,0f0h	; 3743  ......x......<..
	defb 0b4h,00ch,003h,084h,01eh,0a5h,03ch,0b4h,0c3h,0c2h,03ch,0c3h,0a5h,078h,0f0h,0f0h	; 3753  ......<...<..x..
	defb 0f0h,0c3h,0e1h,0f0h,0a5h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,008h,018h,000h,002h,034h	; 3763  ...............4
	defb 008h,000h,001h,000h,000h,000h,02dh,003h,000h,002h,012h,008h,002h,000h,002h,000h	; 3773  ......-.........
	defb 008h,025h,001h,000h,025h,004h,003h,003h,084h,002h,004h,003h,002h,04ah,034h,02dh	; 3783  .%..%........J4-
	defb 00ch,000h,04ah,034h,00ch,004h,04bh,003h,04bh,000h,025h,003h,0c2h,001h,084h,012h	; 3793  ..J4..K.K.%.....
	defb 03ch,008h,034h,008h,069h,012h,008h,034h,00bh,084h,034h,008h,03ch,034h,008h,034h	; 37a3  <.4.i..4..4.<4.4
	defb 009h,0c2h,078h,086h,03ch,034h,008h,078h,009h,0c3h,0d2h,04ah,025h,078h,009h,0f0h	; 37b3  ..x.<4.x...J%x..
	defb 009h,0e1h,0f0h,0c2h,034h,0b4h,01eh,0d2h,085h,0e1h,0e1h,0e1h,078h,0f0h,03ch,0e1h	; 37c3  ....4.......x.<.
	defb 0d2h,0f0h,03ch,0b4h,069h,0b4h,078h,078h,04bh,0f0h,00fh,00fh,0f0h,0f0h,03ch,0e1h	; 37d3  ..<.i.xxK.....<.
	defb 087h,0b4h,0c3h,03ch,0f0h,0f0h,0b4h,078h,0b4h,0f0h,0f0h,0b4h,0b4h,0e1h,0c3h,0d2h	; 37e3  ...<...x........
	defb 03ch,0f0h,0b4h,0f0h,0f0h,0f0h,0f0h,00fh,078h,0f0h,0f0h,03ch,0e1h,078h,096h,0c3h	; 37f3  <.......x..<.x..
	defb 0f0h,0e1h,0f0h,0e1h,0e1h,034h,0d2h,03ch,0a5h,0f0h,0e1h,0f0h,0c2h,034h,0f0h,0f0h	; 3803  .....4.<.....4..
	defb 0e1h,0f0h,0f0h,01ch,0c2h,012h,0b4h,0f0h,04bh,0d2h,0e1h,078h,084h,001h,0f0h,0f0h	; 3813  ........K..x....
	defb 0f0h,0f0h,0f0h,0f0h,008h,000h,03ch,0d2h,0f0h,0f0h,0a5h,0c3h,000h,006h,018h,000h	; 3823  ......<.........
	defb 000h,000h,000h,000h,000h,000h,003h,007h,00ch,000h,000h,000h,03ch,078h,0c3h,004h	; 3833  ............<x..
	defb 000h,003h,0f0h,0b4h,0f0h,04ah,000h,034h,0f0h,0c3h,0f0h,04bh,000h,007h,0f0h,0c3h	; 3843  .....J.4...K....
	defb 00fh,03ch,008h,078h,03ch,087h,0c3h,0c3h,00ch,0f0h,096h,03ch,03ch,03ch,04ah,0f0h	; 3853  .<.x<......<<<J.
	defb 0c3h,0c3h,0f0h,0f0h,086h,0f0h,0c3h,03ch,0f0h,0f0h,0c3h,03ch,087h,0f0h,0f0h,0f0h	; 3863  .......<...<....
	defb 0d2h,0c3h,03ch,03ch,0f0h,0f0h,0c3h,0f0h,00fh,0f0h,0f0h,0f0h,0d2h,0f0h,02dh,0f0h	; 3873  ..<<..........-.
	defb 0f0h,0f0h,0d2h,03ch,00fh,078h,0f0h,0f0h,0d2h,00fh,02dh,0f0h,0f0h,0f0h,0d2h,078h	; 3883  ...<.x....-....x
	defb 087h,0f0h,0f0h,0f0h,0c3h,034h,0c3h,078h,0f0h,0f0h,0c2h,003h,00fh,0f0h,0f0h,0f0h	; 3893  .....4.x........
	defb 0c2h,001h,0c3h,0f0h,0f0h,0f0h,084h,000h,03ch,078h,0f0h,0f0h,008h,000h,003h,03ch	; 38a3  ........<x.....<
	defb 0f0h,0c3h,000h,000h,000h,003h,00fh,00ch,000h,000h,000h,000h,000h,000h,000h,006h	; 38b3  ................
	defb 018h,000h,000h,000h,000h,000h,000h,000h,003h,00fh,000h,000h,000h,001h,01eh,0f0h	; 38c3  ................
	defb 00bh,00ch,000h,012h,087h,0f0h,0b4h,0c2h,000h,034h,0c3h,078h,0d2h,0e1h,000h,078h	; 38d3  .........4.x...x
	defb 0e1h,00fh,00fh,03ch,008h,078h,0f0h,00fh,0e1h,0c3h,008h,03ch,0f0h,03ch,03ch,03ch	; 38e3  ...<.x.....<.<<<
	defb 084h,087h,0c3h,0c3h,0f0h,0f0h,0c2h,0c3h,00fh,01eh,0f0h,0f0h,0e1h,0e1h,00fh,0a5h	; 38f3  ................
	defb 0f0h,0f0h,0e1h,0f0h,05ah,03ch,0f0h,0f0h,0f0h,0f0h,00fh,0b4h,0f0h,0f0h,0f0h,078h	; 3903  ....Z<.........x
	defb 03ch,05ah,0f0h,0f0h,0f0h,034h,00fh,0f0h,0f0h,0f0h,0f0h,04bh,03ch,078h,0f0h,0f0h	; 3913  <Z...4.....K<x..
	defb 0f0h,078h,069h,0b4h,0f0h,0f0h,0e1h,03ch,01eh,0d2h,0f0h,0f0h,0e0h,016h,0c3h,078h	; 3923  .xi....<.......x
	defb 0f0h,0f0h,0c2h,003h,0e1h,0b4h,0f0h,0f0h,084h,000h,02dh,05ah,0f0h,0f0h,008h,000h	; 3933  ..........-Z....
	defb 003h,02dh,0b4h,0c3h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3943  .-..............
	defb 000h,002h,010h,000h,00fh,00fh,0e1h,078h,0e1h,078h,0e1h,078h,0e1h,078h,0e1h,078h	; 3953  .......x.x.x.x.x
	defb 0e1h,04bh,00fh,00ch,069h,000h,00fh,000h,069h,000h,00fh,000h,069h,000h,00fh,000h	; 3963  .K..i...i...i...
	defb 069h,000h,00fh,004h,008h,00fh,00fh,00fh,00fh,0f0h,0e1h,0a5h,0a5h,078h,0e1h,00fh	; 3973  i............x..
	defb 00fh,078h,0f0h,008h,000h,078h,0f0h,084h,000h,078h,0f0h,084h,000h,00fh,00fh,00ch	; 3983  .x...x...x......
	defb 000h,000h,000h,000h,000h,002h,010h,00fh,000h,069h,000h,00fh,000h,069h,000h,00fh	; 3993  .........i...i..
	defb 000h,069h,000h,00fh,000h,069h,000h,00fh,003h,069h,025h,00fh,02dh,078h,0e1h,078h	; 39a3  .i...i...i%.-x.x
	defb 0e1h,078h,0e1h,078h,0e1h,00fh,00fh,004h,008h,000h,003h,00fh,00eh,000h,012h,0f0h	; 39b3  .x.x............
	defb 0c2h,000h,001h,0f0h,0c2h,000h,000h,078h,0c2h,00fh,00fh,078h,0c2h,05ah,05ah,078h	; 39c3  .......x...x.ZZx
	defb 0e1h,05ah,05ah,078h,0e1h,00fh,00fh,00fh,00fh,002h,010h,034h,084h,034h,084h,034h	; 39d3  .ZZx.......4.4.4
	defb 084h,00fh,00eh,0f0h,0e0h,0f0h,0e0h,00fh,00eh,034h,084h,034h,084h,034h,084h,034h	; 39e3  .........4.4.4.4
	defb 084h,034h,084h,034h,084h,034h,084h,034h,008h,025h,000h,004h,008h,000h,000h,034h	; 39f3  .4.4.4.4.%.....4
	defb 008h,001h,00fh,03ch,00fh,016h,0f0h,0b4h,078h,078h,0f0h,0b4h,078h,0f0h,0f0h,0b4h	; 3a03  ...<....xx..x...
	defb 078h,00fh,00fh,03ch,00fh,000h,000h,034h,008h,000h,000h,000h,000h,002h,010h,000h	; 3a13  x..<...4........
	defb 04ah,001h,0c2h,001h,0c2h,012h,0c2h,012h,0c2h,012h,0c2h,012h,0c2h,012h,0c2h,012h	; 3a23  J...............
	defb 0c2h,00fh,00fh,0f0h,0f0h,0f0h,0f0h,00fh,00fh,012h,0c2h,012h,0c2h,012h,0c2h,008h	; 3a33  ................
	defb 020h,000h,000h,000h,000h,034h,008h,000h,000h,00fh,000h,00fh,000h,007h,008h,000h	; 3a43   ....4..........
	defb 000h,0f0h,00dh,0f0h,00ch,034h,008h,000h,000h,0f0h,0c3h,0f0h,0c2h,007h,000h,000h	; 3a53  .....4..........
	defb 000h,03ch,0f0h,03ch,00ch,03ch,008h,000h,000h,003h,0f0h,0c3h,0c3h,0b4h,084h,000h	; 3a63  .<.<.<..........
	defb 000h,000h,03ch,0f0h,00fh,0b4h,084h,000h,000h,000h,003h,0f0h,0c3h,01eh,008h,000h	; 3a73  ..<.............
	defb 000h,000h,00fh,03ch,0f0h,00fh,00ch,000h,000h,003h,0c3h,0c3h,0f0h,00fh,0c2h,000h	; 3a83  ...<............
	defb 000h,034h,0e1h,0f0h,03ch,03ch,00ch,000h,000h,034h,0f0h,078h,0c3h,0c3h,00eh,000h	; 3a93  .4..<<...4.x....
	defb 00ch,078h,0f0h,03ch,0c3h,0c3h,0c2h,001h,0c2h,078h,0c3h,03ch,03ch,03ch,0e1h,001h	; 3aa3  .x.<.....x.<<<..
	defb 0e1h,05ah,096h,0c3h,00fh,03ch,0f0h,01ah,0b4h,069h,0b4h,0f0h,00fh,0c3h,0e1h,025h	; 3ab3  .Z...<...i.....%
	defb 04bh,078h,03ch,0e1h,05ah,0e1h,087h,00fh,0c3h,078h,0c3h,0e1h,0e1h,0c3h,00fh,0c3h	; 3ac3  Kx<.Z....x......
	defb 0f0h,034h,0f0h,03ch,0e1h,03ch,0f0h,00fh,0f0h,034h,0f0h,03ch,0c3h,0f0h,0e1h,01eh	; 3ad3  .4.<.<...4.<....
	defb 0e1h,012h,0f0h,087h,03ch,0e1h,0c3h,0e1h,0c2h,001h,0f0h,0c3h,0f0h,0f0h,069h,03ch	; 3ae3  ....<.........i<
	defb 084h,000h,03ch,03ch,0f0h,0c3h,034h,03ch,008h,000h,034h,0f0h,0f0h,0c2h,003h,003h	; 3af3  ..<<..4<..4.....
	defb 000h,000h,003h,0f0h,0f0h,084h,000h,000h,000h,000h,001h,0f0h,0f0h,008h,000h,000h	; 3b03  ................
	defb 000h,000h,000h,03ch,0e1h,000h,000h,000h,000h,000h,000h,003h,00eh,000h,000h,000h	; 3b13  ...<............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b33  ................
	defb 000h,008h,020h,000h,000h,000h,000h,034h,008h,000h,000h,001h,000h,00fh,000h,007h	; 3b43  .. ....4........
	defb 008h,000h,000h,012h,00bh,0f0h,008h,034h,008h,000h,000h,012h,03ch,0f0h,084h,007h	; 3b53  .......4....<...
	defb 008h,000h,000h,001h,0b4h,0c3h,00fh,03ch,008h,000h,000h,01eh,0c3h,03ch,0c3h,0b4h	; 3b63  .......<.....<..
	defb 084h,000h,000h,04bh,03ch,00fh,087h,0b4h,084h,000h,000h,004h,034h,04bh,00eh,03ch	; 3b73  ...K<.......4K.<
	defb 008h,000h,000h,000h,016h,069h,0c2h,007h,000h,000h,000h,000h,04bh,05ah,0c2h,034h	; 3b83  .....i......KZ.4
	defb 008h,000h,000h,001h,0e1h,069h,0c2h,007h,000h,000h,000h,012h,0f0h,078h,00ch,04bh	; 3b93  .....i.......x.K
	defb 008h,000h,00ch,03ch,0f0h,03ch,0c3h,0b4h,084h,000h,04ah,0f0h,0e1h,03ch,096h,078h	; 3ba3  ...<.<....J..<.x
	defb 0c3h,001h,069h,078h,0c3h,0c3h,00bh,087h,0f0h,01ah,0b4h,0b4h,03ch,0f0h,01ah,078h	; 3bb3  ..ix........<..x
	defb 03ch,02dh,05ah,0d2h,078h,0f0h,0a5h,0f0h,087h,00fh,0e1h,0e1h,03ch,0f0h,096h,0f0h	; 3bc3  <-Z.x.......<...
	defb 0c3h,0c3h,0f0h,087h,0f0h,0f0h,03ch,0a5h,0f0h,01eh,0e1h,0c3h,078h,0f0h,078h,0d2h	; 3bd3  ......<.....x.x.
	defb 0e1h,0f0h,0e1h,0e1h,078h,0e1h,0f0h,0d2h,0c2h,058h,0c2h,0e1h,078h,0c3h,0f0h,0d2h	; 3be3  ....x....X..x...
	defb 00ch,034h,084h,078h,03ch,03ch,0f0h,0c3h,000h,034h,008h,025h,00fh,0f0h,0f0h,084h	; 3bf3  .4.x<<...4.%....
	defb 000h,003h,000h,016h,01eh,078h,0f0h,084h,000h,000h,000h,034h,0d2h,078h,0f0h,008h	; 3c03  .....x.....4.x..
	defb 000h,000h,000h,034h,0a5h,03ch,0e1h,000h,000h,000h,000h,034h,02dh,00fh,00fh,00fh	; 3c13  ...4.<.....4-...
	defb 00fh,00ch,000h,012h,04bh,0f0h,0f0h,0f0h,0f0h,0c2h,000h,001h,0c3h,03ch,00fh,00fh	; 3c23  ....K........<..
	defb 078h,00ch,000h,001h,084h,003h,0f0h,0f0h,0c3h,000h,000h,000h,008h,000h,00fh,00fh	; 3c33  x...............
	defb 00ch,000h,000h,002h,008h,007h,008h,034h,008h,007h,008h,034h,008h,007h,008h,034h	; 3c43  .......4...4...4
	defb 008h,007h,008h,034h,008h,008h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c53  ...4.. .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,00eh,000h,000h,000h,000h,000h,000h	; 3c63  ................
	defb 034h,0e1h,000h,000h,008h,000h,000h,000h,078h,00fh,001h,001h,084h,000h,000h,00dh	; 3c73  4.......x.......
	defb 0c3h,0f0h,01ah,009h,0c2h,000h,000h,085h,0d2h,0c3h,009h,096h,00fh,000h,000h,0c3h	; 3c83  ................
	defb 0c3h,01eh,084h,069h,03ch,00ch,000h,03ch,01eh,087h,0c3h,02dh,0f0h,0c2h,000h,03ch	; 3c93  ...i<..<...-...<
	defb 01eh,0c3h,03ch,00fh,0f0h,084h,000h,0c3h,003h,03ch,0c3h,0f0h,078h,008h,000h,00ch	; 3ca3  ..<......<..x...
	defb 003h,0f0h,0b4h,0f0h,00fh,000h,000h,000h,03ch,0e1h,078h,0c3h,000h,000h,000h,007h	; 3cb3  ........<.x.....
	defb 0f0h,0d2h,0d2h,084h,000h,000h,000h,078h,0f0h,03ch,0c3h,008h,000h,000h,000h,007h	; 3cc3  .......x.<......
	defb 00fh,0f0h,0e1h,00fh,000h,000h,000h,000h,034h,0f0h,0c3h,0f0h,008h,000h,000h,000h	; 3cd3  ........4.......
	defb 034h,0e1h,01eh,0f0h,084h,000h,000h,000h,034h,096h,0b4h,0f0h,0c2h,000h,000h,000h	; 3ce3  4.......4.......
	defb 012h,078h,0b4h,0d2h,0e1h,000h,000h,000h,001h,0f0h,078h,0b4h,0f0h,008h,000h,000h	; 3cf3  .x........x.....
	defb 001h,078h,078h,0b4h,0f0h,008h,000h,000h,000h,02dh,0f0h,0b4h,0f0h,087h,000h,000h	; 3d03  .xx......-......
	defb 000h,007h,0f0h,0b4h,0c3h,03ch,00ch,000h,000h,034h,0f0h,01ah,03ch,0f0h,0c0h,000h	; 3d13  .....<...4..<...
	defb 000h,012h,0f0h,009h,0f0h,0f0h,084h,000h,000h,001h,0e1h,001h,0f0h,0e1h,008h,000h	; 3d23  ................
	defb 000h,000h,00eh,001h,078h,00eh,000h,000h,000h,000h,000h,000h,007h,000h,000h,000h	; 3d33  ....x...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,008h,020h,000h,003h,00eh,000h,000h,000h,000h	; 3d53  ........ .......
	defb 000h,000h,034h,0e1h,000h,000h,008h,000h,000h,000h,078h,00fh,001h,001h,084h,000h	; 3d63  ..4.......x.....
	defb 000h,00dh,0c3h,0f0h,01ah,009h,0c2h,000h,000h,085h,0d2h,0c3h,009h,096h,00ch,000h	; 3d73  ................
	defb 000h,0c3h,0c3h,03ch,00ch,069h,000h,000h,000h,03ch,01eh,087h,0c3h,02dh,000h,000h	; 3d83  ...<.i...<...-..
	defb 000h,078h,01ah,0c3h,03ch,01ah,008h,000h,000h,0c3h,003h,03ch,0f0h,009h,084h,000h	; 3d93  .x..<......<....
	defb 000h,00ch,012h,0f0h,0c3h,000h,00ch,00fh,000h,000h,03ch,0f0h,00fh,003h,00fh,078h	; 3da3  ..........<....x
	defb 008h,007h,0f0h,0c3h,0d2h,03ch,0c3h,0e1h,008h,078h,0f0h,03ch,0d2h,0f0h,069h,0f0h	; 3db3  .....<...x.<..i.
	defb 008h,007h,00fh,0f0h,0d2h,0f0h,0e1h,078h,008h,000h,034h,0f0h,0c3h,0c3h,00fh,007h	; 3dc3  .......x..4.....
	defb 000h,000h,034h,0f0h,02dh,00ch,000h,000h,000h,000h,034h,087h,0f0h,00bh,008h,000h	; 3dd3  ..4.-.....4.....
	defb 000h,000h,012h,078h,0f0h,03ch,084h,000h,000h,000h,001h,0f0h,0c3h,0f0h,0c2h,000h	; 3de3  ...x.<..........
	defb 000h,000h,001h,0f0h,0f0h,0d2h,0c2h,000h,000h,000h,001h,03ch,03ch,0d2h,0e1h,000h	; 3df3  ...........<<...
	defb 000h,000h,001h,0c3h,0f0h,0b4h,0f0h,008h,000h,000h,000h,078h,0f0h,0b4h,0f0h,008h	; 3e03  ...........x....
	defb 000h,000h,000h,034h,0e1h,078h,0c3h,008h,000h,000h,000h,012h,0c3h,03ch,0c3h,0c0h	; 3e13  ...4.x.......<..
	defb 000h,000h,000h,001h,00eh,012h,00fh,0a5h,000h,000h,000h,000h,000h,001h,03ch,0f0h	; 3e23  ..............<.
	defb 000h,000h,000h,000h,000h,001h,03ch,0e1h,000h,000h,000h,000h,000h,001h,0f0h,0c2h	; 3e33  ......<.........
	defb 000h,000h,000h,000h,000h,001h,0e1h,00ch,000h,000h,000h,000h,000h,001h,04bh,000h	; 3e43  ..............K.
	defb 000h,000h,000h,000h,000h,000h,004h,000h,000h,00ah,020h,000h,003h,00ch,000h,000h	; 3e53  .......... .....
	defb 000h,000h,000h,003h,0c2h,000h,034h,0c2h,000h,000h,000h,000h,000h,034h,0c2h,000h	; 3e63  ......4......4..
	defb 069h,00fh,000h,000h,000h,000h,000h,078h,0c2h,009h,0e1h,0f0h,008h,000h,000h,000h	; 3e73  i......x........
	defb 001h,0f0h,084h,085h,0d2h,0c3h,000h,000h,000h,000h,012h,0f0h,008h,0c3h,0c3h,03ch	; 3e83  ...............<
	defb 00ch,000h,000h,000h,034h,0e1h,000h,03ch,01eh,087h,0c2h,000h,000h,000h,078h,0c2h	; 3e93  ....4..<......x.
	defb 000h,03ch,03ch,0c3h,00ch,000h,000h,00fh,0f0h,084h,000h,0c3h,034h,00fh,0c2h,000h	; 3ea3  .<<.........4...
	defb 001h,0c3h,0e1h,008h,000h,00ch,003h,078h,0c2h,000h,000h,03ch,00eh,000h,000h,000h	; 3eb3  .......x...<....
	defb 003h,00fh,00fh,00fh,00eh,04bh,084h,000h,000h,000h,007h,0c3h,0e1h,03ch,087h,0e1h	; 3ec3  .....K.......<..
	defb 04ah,000h,000h,000h,016h,0f0h,0d2h,0f0h,0e1h,0f0h,00ch,000h,000h,000h,034h,0f0h	; 3ed3  J.............4.
	defb 0d2h,0f0h,0e1h,0e1h,000h,000h,000h,000h,034h,0f0h,0d2h,04bh,00fh,00eh,000h,000h	; 3ee3  ........4..K....
	defb 000h,000h,025h,0e1h,00fh,004h,000h,000h,000h,000h,000h,000h,034h,01eh,0e1h,003h	; 3ef3  ..%.........4...
	defb 008h,000h,000h,000h,000h,000h,012h,0f0h,0f0h,03ch,084h,000h,000h,000h,000h,000h	; 3f03  .........<......
	defb 001h,0f0h,0e1h,0f0h,0c2h,000h,000h,000h,000h,000h,001h,0f0h,0d2h,0d2h,0c2h,000h	; 3f13  ................
	defb 000h,000h,000h,000h,000h,03ch,03ch,0d2h,0e1h,000h,000h,000h,000h,000h,000h,00fh	; 3f23  .....<<.........
	defb 0f0h,0b4h,0f0h,008h,000h,000h,000h,000h,000h,078h,0f0h,078h,0f0h,008h,000h,000h	; 3f33  .........x.x....
	defb 000h,000h,000h,034h,0f0h,078h,0c3h,00ch,000h,000h,000h,000h,000h,012h,0e1h,034h	; 3f43  ...4.x.........4
	defb 087h,0c2h,000h,000h,000h,000h,000h,001h,00eh,034h,00fh,0a5h,000h,000h,000h,000h	; 3f53  .........4......
	defb 000h,000h,000h,003h,01eh,0f0h,008h,000h,000h,000h,000h,000h,000h,001h,03ch,0e1h	; 3f63  ..............<.
	defb 008h,000h,000h,000h,000h,000h,000h,001h,0f0h,0c2h,000h,000h,000h,000h,000h,000h	; 3f73  ................
	defb 000h,001h,0f0h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,069h,000h,000h,000h	; 3f83  ............i...
	defb 000h,000h,000h,000h,000h,000h,006h,000h,000h,000h,000h,008h,018h,000h,000h,000h	; 3f93  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,008h,000h,000h,000h,000h,007h,001h,0f0h,087h	; 3fa3  ................
	defb 000h,000h,000h,003h,078h,001h,00fh,078h,00ch,000h,000h,03ch,0f0h,001h,01eh,096h	; 3fb3  ....x..x...<....
	defb 0c2h,000h,001h,0f0h,0e1h,000h,05ah,0e1h,0e1h,000h,012h,0f0h,04ah,000h,005h,0b4h	; 3fc3  ......Z.....J...
	defb 03ch,008h,012h,0e1h,084h,000h,000h,05ah,0b4h,008h,034h,0d2h,008h,000h,000h,034h	; 3fd3  <......Z..4....4
	defb 0c3h,084h,007h,0e1h,000h,000h,000h,003h,0e1h,04bh,03ch,00eh,000h,000h,000h,000h	; 3fe3  .........K<.....
	defb 078h,04bh,0f0h,0c0h,000h,000h,000h,000h,034h,0d2h,087h,00ch,000h,000h,000h,002h	; 3ff3  xK......4.......
	defb 012h,0c3h,078h,084h,000h,000h,000h,02dh,001h,05ah,096h,00eh,000h,000h,001h,0b4h	; 4003  ..x....-.Z......
	defb 00bh,0c3h,0a5h,0c2h,000h,000h,012h,05ah,03ch,0d2h,0d2h,0e1h,000h,000h,034h,0f0h	; 4013  .......Z<.....4.
	defb 078h,0a5h,096h,0e1h,000h,000h,003h,0f0h,0f0h,04ah,04bh,0c2h,000h,000h,000h,00fh	; 4023  x........JK.....
	defb 0e1h,084h,025h,084h,000h,000h,000h,000h,05ah,008h,003h,008h,000h,000h,000h,003h	; 4033  ..%.....Z.......
	defb 087h,008h,000h,000h,000h,000h,000h,034h,0b4h,008h,000h,000h,000h,000h,000h,078h	; 4043  .......4.......x
	defb 069h,000h,000h,000h,000h,000h,000h,00fh,0c2h,000h,000h,000h,000h,00ah,010h,000h	; 4053  i...............
	defb 000h,000h,001h,0c2h,03ch,00ch,000h,000h,000h,000h,000h,000h,003h,0c3h,0f0h,0c2h	; 4063  ....<...........
	defb 001h,00fh,008h,000h,000h,000h,034h,01eh,00fh,00ch,01eh,0f0h,084h,000h,000h,00fh	; 4073  ......4.........
	defb 00fh,00fh,078h,0c3h,0f0h,0f0h,04ah,001h,00fh,0f0h,0f0h,00fh,0c3h,096h,0f0h,0c3h	; 4083  ..x...J.........
	defb 004h,016h,0f0h,0f0h,0f0h,0c3h,05ah,069h,00fh,00ch,000h,078h,0f0h,0f0h,0c3h,069h	; 4093  ......Zi...x...i
	defb 0e1h,0f0h,008h,000h,000h,0f0h,0f0h,0f0h,01eh,0e1h,04bh,0f0h,008h,000h,000h,00fh	; 40a3  ..........K.....
	defb 0f0h,0c3h,03ch,0f0h,02dh,069h,000h,000h,000h,000h,00fh,00dh,0f0h,096h,01ah,04ah	; 40b3  ..<.-i.........J
	defb 000h,000h,000h,000h,000h,000h,069h,069h,001h,00ch,000h,000h,000h,000h,000h,003h	; 40c3  ......ii........
	defb 03ch,086h,000h,000h,000h,000h,000h,000h,000h,03ch,00fh,008h,000h,000h,000h,000h	; 40d3  <........<......
	defb 000h,000h,001h,0f0h,03ch,008h,000h,000h,000h,000h,000h,000h,000h,00fh,0c3h,000h	; 40e3  ....<...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,000h,000h,000h,000h,000h,000h,008h	; 40f3  ................
	defb 018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4103  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4113  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,003h,008h	; 4123  ................
	defb 000h,000h,000h,000h,001h,0c2h,034h,00ch,000h,000h,000h,000h,003h,0c2h,078h,0c2h	; 4133  ......4.......x.
	defb 000h,000h,000h,000h,034h,00fh,087h,00ch,000h,000h,000h,002h,003h,000h,078h,0c2h	; 4143  ....4.........x.
	defb 000h,000h,000h,02dh,000h,001h,0c3h,086h,000h,000h,003h,0d2h,008h,00fh,05ah,069h	; 4153  ...-..........Zi
	defb 000h,000h,034h,078h,00fh,0e1h,0e1h,0f0h,008h,000h,003h,0f0h,078h,0f0h,04bh,0f0h	; 4163  ..4x........x.K.
	defb 008h,000h,000h,03ch,0b4h,0b4h,0a5h,069h,008h,000h,000h,003h,078h,0b4h,092h,05ah	; 4173  ...<...i....x..Z
	defb 008h,000h,000h,001h,0b4h,078h,009h,03ch,008h,000h,000h,012h,0f0h,04bh,001h,0f0h	; 4183  .....x.<.....K..
	defb 008h,000h,000h,025h,0f0h,00ch,012h,078h,084h,000h,000h,078h,0e1h,000h,001h,0f0h	; 4193  ...%...x...x....
	defb 084h,000h,001h,0f0h,0e1h,000h,012h,078h,00ch,000h,012h,078h,0c2h,000h,025h,0f0h	; 41a3  .......x...x..%.
	defb 008h,000h,034h,0f0h,084h,000h,034h,0e1h,000h,000h,012h,0e1h,008h,000h,012h,0c2h	; 41b3  ..4...4.........
	defb 000h,080h,0ech,041h,0c9h,041h,0f8h,002h,000h,0eeh,042h,0f0h,002h,000h,0eeh,042h	; 41c3  ...A.A....B....B
	defb 0e8h,002h,000h,044h,044h,0e0h,002h,000h,0d2h,043h,0d8h,002h,000h,060h,043h,0d0h	; 41d3  ...DD....C...`C.
	defb 002h,000h,0eeh,042h,0c8h,002h,000h,0eeh,042h,010h,010h,000h,003h,0f0h,087h,008h	; 41e3  ...B....B.......
	defb 000h,000h,000h,000h,007h,00fh,00fh,00fh,00fh,000h,000h,000h,03ch,0f0h,0e1h,00fh	; 41f3  ............<...
	defb 00fh,00fh,00fh,00fh,078h,0f0h,0f0h,0f0h,0f0h,00eh,000h,003h,0f0h,0f0h,0f0h,0f0h	; 4203  ....x...........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,00fh,069h,000h,034h,0f0h,0f0h,0f0h,0f0h	; 4213  .........i.4....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0f0h,01eh,00ch,078h,0f0h,0f0h,0f0h,0f0h	; 4223  ...........x....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,03ch,096h,0c3h,0c2h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4233  .......<........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,078h,00fh,0e1h,068h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4243  .......x..h.....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,0e1h,00fh,078h,078h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4253  .........xx.....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0c3h,00fh,03ch,03ch,0f0h,0f0h,0f0h,0f0h,0f0h	; 4263  .........<<.....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0c3h,069h,03ch,03ch,0f0h,0f0h,0f0h,0f0h,0f0h	; 4273  ........i<<.....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0c3h,03ch,03ch,03ch,0f0h,0f0h,0f0h,0f0h,0f0h	; 4283  ........<<<.....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0c3h,03ch,01eh,03ch,0f0h,0f0h,0f0h,0f0h,0f0h	; 4293  ........<.<.....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,0e1h,03ch,01eh,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 42a3  ........<.......
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,078h,03ch,00fh,0c2h,078h,0f0h,0f0h,0f0h,0c3h	; 42b3  .......x<..x....
	defb 00fh,00fh,00fh,00fh,0f0h,0f0h,0f0h,01eh,0e1h,01eh,084h,034h,0f0h,0f0h,0c3h,00ch	; 42c3  ...........4....
	defb 000h,000h,000h,000h,00fh,0f0h,0f0h,0c3h,00fh,03ch,008h,012h,0f0h,0c3h,00ch,000h	; 42d3  .........<......
	defb 000h,000h,000h,000h,000h,00fh,0f0h,0f0h,0f0h,0c3h,000h,00eh,008h,03ch,0f0h,0f0h	; 42e3  .............<..
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,00eh,0b4h,0f0h,0f0h,0f0h,0f0h	; 42f3  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,04ah,0c3h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4303  ........J.......
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,03ch,0c2h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4313  .....<..........
	defb 0f0h,0f0h,0f0h,0d2h,0c2h,03ch,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4323  .....<<.........
	defb 0f0h,03ch,086h,0c3h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0d2h	; 4333  .<..............
	defb 086h,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,00eh,0f0h	; 4343  .<..............
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,00eh,00eh,008h,0f0h	; 4353  ................
	defb 0c3h,03ch,0f0h,0e1h,01eh,0c3h,078h,0f0h,087h,0f0h,00fh,0c3h,0e1h,0f0h,03ch,01eh	; 4363  .<....x.......<.
	defb 0f0h,0f0h,03ch,0f0h,03ch,0f0h,03ch,0c3h,0f0h,03ch,0e1h,0e1h,03ch,0e1h,0f0h,0e1h	; 4373  ..<.<.<..<..<...
	defb 01eh,0f0h,01eh,0e1h,03ch,087h,0f0h,078h,0e1h,0e1h,03ch,0f0h,0f0h,0e1h,0d2h,0f0h	; 4383  ....<..x..<.....
	defb 00fh,0c3h,03ch,00fh,0f0h,0f0h,0e1h,0c3h,03ch,0f0h,0f0h,0e1h,0d2h,0f0h,02dh,0d2h	; 4393  ..<.....<.....-.
	defb 03ch,00fh,01eh,0f0h,0e1h,0c3h,03ch,01eh,0f0h,0c3h,0c3h,0f0h,03ch,03ch,03ch,00fh	; 43a3  <.....<.....<<<.
	defb 00fh,0f0h,0e1h,0c3h,03ch,0c3h,0f0h,0c3h,0c3h,0f0h,03ch,0f0h,03ch,00fh,0e1h,0f0h	; 43b3  ....<.....<.<...
	defb 0e1h,0c3h,03ch,0c3h,0f0h,0c3h,00fh,0f0h,03ch,0f0h,03ch,00fh,0f0h,03ch,0e1h,00eh	; 43c3  ..<.....<.<..<..
	defb 008h,0f0h,03ch,00fh,0f0h,0c3h,0c3h,0f0h,03ch,0f0h,03ch,0c3h,0f0h,078h,0e1h,0f0h	; 43d3  ..<.....<.<..x..
	defb 0c3h,00fh,03ch,01eh,0e1h,03ch,00fh,0f0h,00fh,0f0h,00fh,00fh,0e1h,0f0h,0f0h,0f0h	; 43e3  ..<..<..........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,0f0h,0f0h,0f0h,0f0h,0f0h	; 43f3  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4403  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4413  ................
	defb 0f0h,0f0h,0f0h,0f0h,0c3h,0f0h,0c3h,03ch,0c3h,03ch,0f0h,00fh,0f0h,00fh,0c3h,0c3h	; 4423  .......<.<......
	defb 00fh,03ch,0c3h,0f0h,03ch,0c3h,0f0h,00fh,0c3h,03ch,0c3h,0f0h,03ch,0f0h,03ch,00fh	; 4433  .<..<....<..<.<.
	defb 0c3h,00eh,008h,0c3h,03ch,0c3h,03ch,00fh,0c3h,03ch,00fh,0f0h,03ch,0f0h,03ch,00fh	; 4443  ....<.<..<..<.<.
	defb 0c3h,0c3h,03ch,0c3h,03ch,00fh,0c3h,03ch,00fh,0c3h,0f0h,0f0h,03ch,00fh,0c3h,0c3h	; 4453  ..<.<..<....<...
	defb 03ch,0c3h,03ch,087h,0c3h,078h,00fh,00fh,0f0h,0f0h,03ch,00fh,0c3h,0c3h,03ch,0c3h	; 4463  <.<..x....<...<.
	defb 03ch,0c3h,0c3h,0f0h,00fh,00fh,0f0h,0f0h,00fh,01eh,0c3h,0c3h,03ch,0c3h,03ch,0c3h	; 4473  <...........<.<.
	defb 00fh,0f0h,00fh,0c3h,0f0h,0f0h,00fh,03ch,0c3h,0c3h,03ch,0c3h,03ch,0e1h,01eh,0f0h	; 4483  .......<..<.<...
	defb 00fh,0f0h,078h,0f0h,03ch,096h,0c3h,0f0h,03ch,0c3h,0f0h,0f0h,03ch,0f0h,0c3h,0f0h	; 4493  ..x.<...<...<...
	defb 03ch,0f0h,03ch,0e1h,0c3h,0f0h,0c3h,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,00fh,00fh,0c3h	; 44a3  <.<....<........
	defb 00fh,0f0h,00fh,082h,0b9h,044h,000h,000h,000h,004h,045h,014h,000h,000h,020h,046h	; 44b3  .....D....E... F
	defb 082h,0c6h,044h,000h,000h,000h,004h,045h,014h,002h,000h,0a6h,045h,082h,0d3h,044h	; 44c3  ..D....E....E..D
	defb 000h,000h,000h,004h,045h,014h,000h,000h,0bah,046h,082h,0e0h,044h,000h,002h,0fah	; 44d3  ....E....F..D...
	defb 054h,047h,014h,0ffh,000h,020h,046h,082h,0edh,044h,000h,002h,0fah,054h,047h,014h	; 44e3  TG... F..D...TG.
	defb 001h,000h,0a6h,045h,082h,0fah,044h,000h,002h,0fah,054h,047h,014h,0ffh,000h,0bah	; 44f3  ...E..D...TG....
	defb 046h,008h,014h,0c2h,000h,000h,003h,0f0h,0f0h,008h,000h,0e1h,000h,000h,034h,0f0h	; 4503  F.............4.
	defb 087h,084h,000h,0f0h,008h,000h,025h,0e1h,078h,00ch,000h,0f0h,008h,000h,05ah,0d2h	; 4513  ......%.x.....Z.
	defb 087h,000h,000h,0f0h,084h,001h,0f0h,03ch,0b4h,008h,000h,078h,0c2h,001h,03ch,04bh	; 4523  .......<...x..<K
	defb 0c3h,084h,000h,034h,0c2h,001h,007h,078h,03ch,008h,000h,034h,0e1h,012h,069h,03ch	; 4533  ...4...x<..4..i<
	defb 0c3h,00fh,008h,012h,0e1h,001h,078h,00fh,0f0h,078h,084h,001h,0f0h,00fh,0f0h,0b4h	; 4543  ......x..x......
	defb 00fh,0e1h,00ch,000h,078h,087h,078h,0c3h,0c3h,0d2h,0c2h,000h,034h,0c3h,03ch,0f0h	; 4553  ....x.x.....4.<.
	defb 03ch,0b4h,0e1h,000h,012h,0e1h,03ch,0f0h,0f0h,03ch,0e1h,000h,007h,0f0h,03ch,0f0h	; 4563  <.....<..<....<.
	defb 0e1h,0d2h,0c2h,000h,04bh,078h,05ah,0f0h,0c3h,0e1h,084h,003h,0e1h,007h,087h,0f0h	; 4573  ....KxZ.........
	defb 03ch,078h,008h,03ch,00fh,012h,03ch,00fh,078h,0e1h,000h,0f0h,0c2h,025h,0f0h,03ch	; 4583  <x.<..<.x....%.<
	defb 078h,0c2h,000h,03ch,0e1h,003h,0f0h,078h,0b4h,00ch,000h,0c3h,01eh,008h,069h,078h	; 4593  x..<...x......ix
	defb 00fh,000h,000h,006h,014h,000h,001h,0f0h,0d2h,008h,000h,000h,001h,0f0h,0d2h,008h	; 45a3  ................
	defb 000h,000h,000h,078h,0d2h,084h,000h,000h,000h,078h,0d2h,084h,000h,000h,000h,034h	; 45b3  ...x.....x.....4
	defb 0d2h,084h,000h,000h,000h,034h,0d2h,084h,000h,000h,000h,034h,0d2h,0c2h,000h,000h	; 45c3  .....4.....4....
	defb 000h,012h,0d2h,0c2h,000h,000h,000h,003h,0d2h,0c2h,000h,000h,000h,034h,096h,00ch	; 45d3  .............4..
	defb 000h,000h,000h,078h,0b4h,008h,000h,000h,000h,00fh,02dh,000h,000h,000h,001h,0f0h	; 45e3  ...x......-.....
	defb 0c2h,000h,000h,000h,000h,078h,0c2h,000h,000h,000h,001h,0b4h,087h,000h,000h,000h	; 45f3  .....x..........
	defb 000h,00fh,03ch,008h,000h,000h,000h,078h,03ch,00ch,000h,000h,000h,034h,01eh,0c2h	; 4603  ..<....x<....4..
	defb 000h,000h,000h,05ah,0c3h,00ch,000h,000h,000h,078h,0f0h,008h,000h,008h,013h,000h	; 4613  ...Z.....x......
	defb 000h,000h,001h,0f0h,0c3h,000h,000h,000h,000h,000h,001h,0f0h,0f0h,008h,000h,000h	; 4623  ................
	defb 000h,000h,001h,03ch,0f0h,084h,000h,000h,000h,000h,001h,0c3h,0f0h,0c2h,000h,000h	; 4633  ...<............
	defb 000h,000h,001h,0f0h,078h,0e1h,000h,000h,000h,000h,001h,0e1h,034h,0e1h,000h,000h	; 4643  ....x.......4...
	defb 000h,000h,003h,0e1h,003h,0f0h,008h,000h,000h,000h,03ch,069h,000h,03ch,008h,000h	; 4653  ..........<i.<..
	defb 000h,001h,0f0h,0c2h,000h,078h,008h,000h,000h,025h,0f0h,084h,001h,0f0h,008h,000h	; 4663  .....x...%......
	defb 000h,078h,03ch,008h,001h,0c3h,008h,000h,001h,0f0h,0c3h,000h,001h,03ch,084h,000h	; 4673  .x<..........<..
	defb 000h,03ch,0c0h,000h,001h,0f0h,0c2h,000h,000h,007h,084h,000h,001h,0f0h,0c2h,000h	; 4683  .<..............
	defb 001h,078h,008h,000h,001h,0f0h,084h,000h,001h,0f0h,008h,000h,000h,04bh,008h,000h	; 4693  .x...........K..
	defb 001h,0f0h,084h,000h,000h,034h,00ch,000h,000h,03ch,0c2h,000h,000h,078h,0c3h,000h	; 46a3  .....4...<...x..
	defb 000h,003h,0c2h,000h,000h,078h,0f0h,008h,013h,000h,000h,000h,001h,0e1h,0d2h,008h	; 46b3  .....x..........
	defb 000h,000h,000h,000h,001h,0f0h,03ch,084h,000h,000h,000h,000h,001h,0f0h,0b4h,0c2h	; 46c3  ......<.........
	defb 000h,000h,000h,000h,001h,0f0h,0b4h,0c2h,000h,000h,000h,000h,000h,078h,0b4h,0e1h	; 46d3  .............x..
	defb 000h,000h,000h,000h,000h,078h,096h,0f0h,008h,000h,000h,000h,001h,03ch,085h,0f0h	; 46e3  .....x.......<..
	defb 084h,000h,000h,000h,016h,0b4h,084h,034h,084h,000h,000h,000h,078h,0f0h,008h,078h	; 46f3  .......4....x..x
	defb 084h,000h,000h,001h,03ch,0e1h,001h,0f0h,00ch,000h,000h,012h,0d2h,0c2h,001h,0c3h	; 4703  ....<...........
	defb 00ch,000h,000h,034h,0e1h,00ch,001h,03ch,084h,000h,000h,034h,0f0h,008h,001h,0f0h	; 4713  ...4...<...4....
	defb 0c2h,000h,000h,007h,0f0h,008h,001h,0f0h,0c2h,000h,000h,078h,02dh,000h,001h,0f0h	; 4723  ...........x-...
	defb 084h,000h,001h,0f0h,00ah,000h,000h,04bh,008h,000h,001h,0f0h,008h,000h,000h,034h	; 4733  .......K.......4
	defb 00ch,000h,000h,03ch,084h,000h,000h,078h,0c3h,000h,000h,034h,0c2h,000h,000h,078h	; 4743  ...<...x...4...x
	defb 0f0h,00bh,014h,000h,000h,00fh,00eh,000h,000h,000h,000h,000h,000h,000h,000h,00fh	; 4753  ................
	defb 0f0h,069h,000h,000h,000h,000h,000h,000h,000h,003h,0f0h,03ch,0f0h,008h,002h,00ch	; 4763  .i.........<....
	defb 000h,00fh,00fh,000h,030h,03ch,0f0h,0c3h,084h,025h,0c2h,007h,0f0h,0f0h,00ch,003h	; 4773  ....0<...%......
	defb 0f0h,0f0h,0c3h,008h,069h,0c2h,078h,0f0h,0f0h,0c3h,030h,0f0h,0d2h,086h,00fh,0c3h	; 4783  ....i.x...0.....
	defb 0c3h,0f0h,0f0h,0f0h,0f0h,003h,0d2h,00fh,00fh,0e1h,0e1h,0c3h,00fh,00fh,00fh,00fh	; 4793  ................
	defb 000h,02dh,0f0h,087h,0c2h,00fh,0c2h,000h,000h,000h,000h,001h,0d2h,0e1h,069h,00ch	; 47a3  .-............i.
	defb 000h,00ch,000h,000h,000h,000h,012h,0b4h,0e1h,0f0h,008h,000h,000h,000h,000h,000h	; 47b3  ................
	defb 000h,030h,078h,0c3h,0f0h,008h,000h,000h,000h,000h,000h,000h,030h,078h,0e1h,0f0h	; 47c3  .0x.........0x..
	defb 084h,000h,000h,000h,000h,000h,000h,030h,078h,0c3h,0f0h,0c3h,008h,000h,000h,000h	; 47d3  .......0x.......
	defb 000h,000h,030h,078h,0f0h,078h,0b4h,087h,00fh,008h,000h,000h,000h,030h,078h,0f0h	; 47e3  ..0x.x.......0x.
	defb 03ch,0f0h,0d2h,0b4h,084h,000h,000h,000h,030h,078h,0f0h,00bh,0f0h,0d2h,0b4h,0c2h	; 47f3  <.......0x......
	defb 000h,000h,000h,012h,0b4h,0e1h,000h,034h,00dh,01eh,0c2h,000h,000h,000h,012h,0b4h	; 4803  .......4........
	defb 00fh,000h,003h,000h,001h,00ch,000h,000h,000h,001h,087h,0f0h,008h,000h,000h,000h	; 4813  ................
	defb 000h,000h,000h,000h,012h,0b4h,0f0h,084h,000h,000h,000h,000h,000h,000h,000h,082h	; 4823  ................
	defb 035h,048h,000h,000h,000h,04dh,04eh,021h,000h,0fch,00fh,04ah,082h,042h,048h,000h	; 4833  5H...MN!...J.BH.
	defb 000h,000h,04dh,04eh,021h,000h,000h,073h,048h,082h,04fh,048h,000h,000h,000h,04dh	; 4843  ..MN!..sH.OH...M
	defb 04eh,021h,000h,0fch,0edh,048h,082h,05ch,048h,000h,000h,000h,0bfh,04ch,021h,000h	; 4853  N!...H.\H....L!.
	defb 000h,00fh,04ah,082h,069h,048h,000h,000h,000h,031h,04bh,021h,000h,000h,00fh,04ah	; 4863  ..J.iH...1K!...J
	defb 005h,018h,034h,0f0h,0d2h,0c2h,000h,012h,0f0h,0d2h,0c2h,000h,001h,0f0h,0e1h,0e1h	; 4873  ..4.............
	defb 000h,001h,0f0h,0f0h,078h,008h,000h,078h,0f0h,078h,008h,000h,078h,0f0h,0b4h,084h	; 4883  ....x..x.x..x...
	defb 000h,034h,0f0h,0d2h,0c2h,000h,012h,0f0h,0d2h,0c2h,000h,001h,03ch,0d2h,0c2h,000h	; 4893  .4..........<...
	defb 003h,0f0h,0d2h,0c2h,000h,034h,03ch,0b4h,084h,000h,078h,0f0h,078h,008h,001h,0f0h	; 48a3  .....4<...x.x...
	defb 0f0h,078h,008h,001h,0f0h,0e1h,0f0h,008h,012h,0f0h,0d2h,0e1h,000h,034h,0f0h,0d2h	; 48b3  .x...........4..
	defb 0c2h,000h,025h,03ch,087h,04ah,000h,012h,0c3h,078h,00ch,000h,02dh,0c3h,0e1h,000h	; 48c3  ..%<.J...x..-...
	defb 000h,069h,0e1h,069h,008h,003h,078h,078h,01eh,087h,03ch,078h,0f0h,0f0h,03ch,0f0h	; 48d3  .i.i..xx..<x..<.
	defb 007h,0f0h,0e1h,0d2h,0c3h,000h,000h,000h,000h,000h,00ch,018h,000h,000h,034h,0f0h	; 48e3  ..............4.
	defb 078h,0f0h,008h,000h,000h,000h,000h,000h,000h,000h,007h,0f0h,078h,0f0h,084h,000h	; 48f3  x...........x...
	defb 000h,000h,000h,000h,000h,000h,034h,0f0h,078h,0f0h,0c2h,000h,000h,000h,000h,000h	; 4903  ......4.x.......
	defb 000h,000h,034h,0f0h,03ch,0f0h,0e1h,000h,000h,000h,000h,000h,000h,000h,034h,0f0h	; 4913  ..4.<.........4.
	defb 03ch,0f0h,0f0h,008h,000h,000h,000h,000h,000h,000h,034h,0f0h,00bh,0f0h,0f0h,084h	; 4923  <.........4.....
	defb 000h,000h,000h,000h,000h,000h,05ah,0f0h,008h,03ch,078h,0c2h,000h,000h,000h,000h	; 4933  ......Z..<x.....
	defb 000h,003h,0f0h,0f0h,008h,003h,0b4h,0c2h,000h,000h,000h,000h,000h,03ch,0f0h,0e1h	; 4943  .............<..
	defb 000h,001h,0f0h,0e1h,000h,000h,000h,000h,003h,0f0h,0f0h,0e1h,000h,001h,0f0h,0e1h	; 4953  ................
	defb 000h,000h,000h,000h,034h,0f0h,0f0h,0c2h,000h,001h,0f0h,0f0h,008h,000h,000h,000h	; 4963  ....4...........
	defb 034h,0f0h,0f0h,00ch,000h,001h,0f0h,0f0h,008h,000h,000h,000h,034h,0f0h,0e1h,000h	; 4973  4...........4...
	defb 000h,001h,0f0h,0f0h,084h,000h,000h,000h,012h,0f0h,0c2h,000h,000h,001h,0f0h,0f0h	; 4983  ................
	defb 084h,000h,000h,000h,001h,0f0h,00ch,000h,000h,001h,0f0h,0f0h,084h,003h,000h,000h	; 4993  ................
	defb 00fh,02dh,008h,000h,000h,000h,078h,0c3h,04ah,03ch,008h,000h,0f0h,00eh,000h,000h	; 49a3  .-....x.J<......
	defb 000h,000h,025h,03ch,00fh,0f0h,008h,000h,0c3h,0c0h,000h,000h,000h,000h,025h,0f0h	; 49b3  ..%<..........%.
	defb 0f0h,03ch,008h,000h,0f0h,0c3h,000h,000h,000h,000h,002h,03ch,0f0h,0e1h,000h,000h	; 49c3  .<.........<....
	defb 034h,0f0h,00ch,000h,000h,000h,000h,034h,0f0h,0c2h,000h,000h,034h,0e1h,0c3h,000h	; 49d3  4......4....4...
	defb 000h,000h,000h,034h,0c3h,00ch,000h,000h,012h,0f0h,0b4h,008h,000h,000h,000h,012h	; 49e3  ...4............
	defb 084h,000h,000h,000h,001h,0f0h,0b4h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; 49f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,018h,000h,000h	; 4a03  ................
	defb 025h,0f0h,0f0h,0e1h,008h,000h,000h,000h,000h,000h,000h,000h,025h,0f0h,0f0h,0f0h	; 4a13  %...........%...
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,034h,02dh,0f0h,0f0h,0c2h,000h,000h,000h	; 4a23  ........4-......
	defb 000h,000h,000h,000h,034h,0c3h,0f0h,0f0h,0c3h,000h,000h,000h,000h,000h,000h,000h	; 4a33  ....4...........
	defb 034h,0f0h,03ch,0f0h,0f0h,00ch,000h,000h,000h,000h,000h,000h,02dh,0f0h,00bh,0f0h	; 4a43  4.<.........-...
	defb 0f0h,0c2h,000h,000h,000h,000h,000h,001h,0d2h,0f0h,008h,03ch,0b4h,0c2h,000h,000h	; 4a53  ...........<....
	defb 000h,000h,000h,003h,0e1h,0f0h,008h,003h,078h,0e1h,000h,000h,000h,000h,000h,03ch	; 4a63  ........x......<
	defb 0f0h,0e1h,000h,000h,078h,0e1h,000h,000h,000h,000h,003h,0f0h,0f0h,0c2h,000h,001h	; 4a73  ....x...........
	defb 0f0h,0e1h,000h,000h,000h,000h,034h,0f0h,0f0h,084h,000h,000h,078h,0f0h,008h,000h	; 4a83  ......4.....x...
	defb 000h,000h,034h,0f0h,0f0h,00ch,000h,001h,0f0h,0f0h,008h,000h,000h,000h,034h,0f0h	; 4a93  ..4...........4.
	defb 0e1h,000h,000h,001h,078h,0f0h,008h,002h,000h,000h,012h,0f0h,0c2h,000h,000h,001h	; 4aa3  ....x...........
	defb 0f0h,0f0h,084h,025h,000h,000h,003h,078h,084h,000h,000h,001h,0f0h,0f0h,084h,069h	; 4ab3  ...%...x.......i
	defb 000h,000h,03ch,0b4h,008h,000h,000h,001h,0f0h,0f0h,0c3h,0c3h,000h,000h,0f0h,087h	; 4ac3  ..<.............
	defb 000h,000h,000h,001h,0f0h,01eh,0b4h,0a5h,000h,000h,0f0h,086h,000h,000h,000h,001h	; 4ad3  ................
	defb 087h,0e1h,03ch,0c3h,000h,000h,0f0h,0c3h,000h,000h,000h,000h,078h,03ch,0f0h,0e1h	; 4ae3  ..<.........x<..
	defb 000h,000h,03ch,0f0h,00fh,000h,000h,000h,007h,02dh,0f0h,0c2h,000h,000h,012h,0f0h	; 4af3  ..<......-......
	defb 0f0h,008h,000h,000h,000h,034h,0f0h,00ch,000h,000h,001h,0f0h,0b4h,008h,000h,000h	; 4b03  .....4..........
	defb 000h,034h,0c3h,000h,000h,000h,000h,078h,0c3h,000h,000h,000h,000h,012h,084h,000h	; 4b13  .4.....x........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,021h	; 4b23  ...............!
	defb 000h,000h,000h,000h,03ch,0c2h,000h,000h,000h,000h,003h,00ch,000h,000h,000h,003h	; 4b33  ....<...........
	defb 0c3h,0c3h,000h,000h,000h,000h,034h,0c2h,000h,000h,000h,034h,03ch,03ch,008h,000h	; 4b43  ......4....4<<..
	defb 000h,000h,078h,0e1h,000h,000h,000h,034h,0c3h,0f0h,084h,000h,000h,001h,0f0h,0f0h	; 4b53  ..x....4........
	defb 000h,000h,000h,007h,0e1h,0c3h,0c2h,000h,000h,001h,0f0h,0f0h,000h,000h,000h,034h	; 4b63  ...............4
	defb 01eh,087h,00ch,000h,000h,001h,0f0h,03ch,000h,000h,000h,034h,03ch,0f0h,04bh,000h	; 4b73  .......<...4<.K.
	defb 000h,001h,00fh,0c2h,000h,000h,000h,012h,01eh,0c3h,03ch,008h,000h,001h,0e1h,00ch	; 4b83  ..........<.....
	defb 000h,000h,00fh,00fh,078h,03ch,0c3h,000h,000h,034h,0f0h,008h,000h,003h,0f0h,0c3h	; 4b93  ....x<...4......
	defb 078h,0c3h,078h,008h,000h,03ch,0f0h,008h,000h,034h,0f0h,0f0h,01eh,0f0h,00fh,000h	; 4ba3  x.x..<...4......
	defb 00fh,0f0h,0e1h,000h,000h,034h,0f0h,0c3h,00fh,03ch,0f0h,00bh,0e1h,03ch,0c2h,000h	; 4bb3  .....4...<...<..
	defb 000h,078h,0f0h,0b4h,0f0h,087h,00fh,03ch,0f0h,0b4h,00ch,000h,000h,05ah,0e1h,078h	; 4bc3  .x.....<.....Z.x
	defb 0f0h,0f0h,0c3h,0f0h,0f0h,0c3h,084h,000h,001h,0b4h,0e1h,0f0h,0e1h,0f0h,0f0h,03ch	; 4bd3  ...............<
	defb 0f0h,0f0h,008h,000h,001h,0b4h,0e1h,0f0h,0f0h,078h,0f0h,0d2h,0f0h,00fh,000h,000h	; 4be3  .........x......
	defb 012h,0b4h,0d2h,0f0h,0f0h,078h,0f0h,0d2h,0e1h,084h,000h,000h,034h,0b4h,0b4h,0f0h	; 4bf3  .....x......4...
	defb 0e1h,0f0h,0f0h,096h,0c3h,008h,000h,000h,034h,0b4h,0b4h,0f0h,0e1h,0f0h,0f0h,0b4h	; 4c03  ........4.......
	defb 00eh,000h,000h,000h,078h,0b4h,0b4h,0f0h,0f0h,0f0h,0f0h,00fh,000h,000h,000h,000h	; 4c13  ....x...........
	defb 0f0h,0b4h,0b4h,0f0h,0f0h,0f0h,0c3h,000h,000h,000h,000h,000h,0f0h,0b4h,0b4h,0f0h	; 4c23  ................
	defb 0f0h,0f0h,00ch,000h,000h,000h,000h,000h,0f0h,0b4h,0b4h,0f0h,0f0h,00fh,000h,000h	; 4c33  ................
	defb 000h,000h,000h,000h,0f0h,0d2h,078h,0f0h,0c3h,0c2h,000h,000h,000h,000h,000h,000h	; 4c43  ......x.........
	defb 03ch,00dh,078h,0f0h,03ch,00ch,000h,000h,000h,000h,000h,000h,003h,000h,078h,0c3h	; 4c53  <.x.<.........x.
	defb 0f0h,008h,000h,000h,000h,000h,000h,000h,000h,000h,034h,0f0h,0e1h,000h,000h,000h	; 4c63  ..........4.....
	defb 000h,000h,000h,000h,000h,000h,012h,0f0h,0c2h,000h,000h,000h,000h,000h,000h,000h	; 4c73  ................
	defb 000h,000h,001h,0f0h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,00fh	; 4c83  ................
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,0f0h,0c3h,000h,000h,000h	; 4c93  ................
	defb 000h,000h,000h,000h,000h,000h,034h,0f0h,0f0h,00ch,000h,000h,000h,000h,000h,000h	; 4ca3  ......4.........
	defb 000h,000h,034h,0e1h,03ch,0c2h,000h,000h,000h,000h,000h,000h,00ch,021h,000h,000h	; 4cb3  ..4.<........!..
	defb 000h,000h,03ch,0c2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0c3h,0c3h	; 4cc3  ..<.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,034h,03ch,03ch,00ch,000h,000h,000h	; 4cd3  .........4<<....
	defb 000h,000h,000h,000h,000h,034h,0c3h,0f0h,0c2h,000h,000h,000h,000h,000h,000h,000h	; 4ce3  .....4..........
	defb 000h,007h,0e1h,0c3h,0c2h,000h,000h,000h,000h,000h,000h,000h,000h,034h,01eh,087h	; 4cf3  .............4..
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,000h,034h,03ch,0f0h,04bh,000h,000h,000h	; 4d03  .........4<.K...
	defb 000h,000h,000h,000h,000h,012h,03ch,0c3h,03ch,008h,000h,000h,000h,000h,000h,000h	; 4d13  ......<.<.......
	defb 00fh,00fh,078h,03ch,0c3h,000h,000h,000h,000h,000h,000h,003h,0f0h,0c3h,078h,0c3h	; 4d23  ..x<..........x.
	defb 0f0h,008h,000h,000h,000h,000h,000h,034h,0f0h,0f0h,00fh,03ch,00fh,008h,000h,000h	; 4d33  .......4...<....
	defb 000h,000h,000h,034h,0f0h,0c3h,03ch,0c3h,0f0h,008h,000h,000h,000h,000h,000h,034h	; 4d43  ...4..<........4
	defb 0f0h,0b4h,0f0h,0f0h,00fh,000h,000h,000h,000h,000h,000h,078h,0e1h,078h,0f0h,0f0h	; 4d53  ...........x.x..
	defb 084h,000h,000h,000h,000h,000h,001h,0d2h,0e1h,0f0h,03ch,0f0h,0c2h,000h,000h,000h	; 4d63  ..........<.....
	defb 000h,000h,001h,0d2h,0e1h,0f0h,0f0h,0f0h,0c2h,000h,000h,000h,000h,000h,001h,096h	; 4d73  ................
	defb 0d2h,0f0h,0f0h,0f0h,0c3h,000h,000h,000h,000h,000h,012h,0b4h,0b4h,0f0h,0f0h,0f0h	; 4d83  ................
	defb 0b4h,008h,000h,000h,000h,000h,034h,0b4h,0b4h,0f0h,0f0h,0f0h,0b4h,084h,000h,000h	; 4d93  ......4.........
	defb 000h,000h,034h,0b4h,0b4h,0f0h,0f0h,00fh,078h,0c2h,000h,000h,000h,000h,078h,0b4h	; 4da3  ..4.....x.....x.
	defb 0b4h,0f0h,0c3h,0f0h,0f0h,0c2h,000h,000h,000h,000h,078h,0b4h,0b4h,0f0h,0f0h,03ch	; 4db3  ..........x....<
	defb 0f0h,0c3h,00eh,000h,003h,00ch,078h,0b4h,0b4h,0f0h,0f0h,01eh,0f0h,03ch,0c3h,000h	; 4dc3  ......x......<..
	defb 034h,0c2h,078h,0d2h,078h,0f0h,0c3h,00fh,0f0h,0f0h,0f0h,00fh,078h,0e1h,034h,00fh	; 4dd3  4.x.x.......x.4.
	defb 0f0h,0f0h,03ch,008h,03ch,0f0h,0e1h,0f0h,078h,0f0h,003h,000h,078h,0c3h,0f0h,008h	; 4de3  ..<.<...x...x...
	defb 034h,03ch,0e1h,0f0h,078h,0f0h,000h,000h,034h,0f0h,0e1h,000h,003h,0f0h,02dh,0f0h	; 4df3  4<..x...4.....-.
	defb 03ch,02dh,000h,000h,034h,0f0h,0c2h,000h,000h,03ch,0e1h,0c3h,00fh,0c2h,000h,000h	; 4e03  <-..4....<......
	defb 003h,0f0h,00ch,000h,000h,003h,00fh,00ch,000h,00ch,000h,000h,003h,00fh,00ch,000h	; 4e13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,0f0h,0c3h,000h,000h,000h,000h,000h	; 4e23  ................
	defb 000h,000h,000h,000h,034h,0f0h,0f0h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; 4e33  ....4...........
	defb 034h,0f0h,01eh,0c2h,000h,000h,000h,000h,000h,000h,007h,021h,000h,000h,000h,001h	; 4e43  4..........!....
	defb 01eh,0c2h,000h,000h,000h,000h,003h,0c3h,0c3h,000h,000h,000h,000h,034h,03ch,03ch	; 4e53  .............4<<
	defb 00ch,000h,000h,000h,034h,0c3h,0f0h,0c2h,000h,000h,000h,007h,0e1h,0c3h,0c2h,000h	; 4e63  ....4...........
	defb 000h,000h,034h,01eh,087h,00eh,000h,000h,000h,034h,03ch,0f0h,04bh,000h,000h,000h	; 4e73  ..4......4<.K...
	defb 012h,03ch,0c3h,03ch,000h,000h,000h,00dh,0f0h,03ch,0c3h,000h,000h,00fh,0c3h,0f0h	; 4e83  .<.<.....<......
	defb 01eh,0f0h,000h,003h,0f0h,0f0h,03ch,00fh,0f0h,000h,034h,0f0h,0f0h,03ch,0c3h,00fh	; 4e93  ......<...4..<..
	defb 000h,078h,0f0h,0f0h,01eh,0c3h,00eh,001h,0f0h,0f0h,0f0h,00fh,0f0h,0c2h,001h,0f0h	; 4ea3  .x..............
	defb 0f0h,0f0h,0c3h,0c3h,00ch,012h,0f0h,0f0h,03ch,0f0h,03ch,084h,034h,087h,0c3h,0f0h	; 4eb3  ........<.<.4...
	defb 0f0h,0d2h,0c2h,034h,0f0h,00fh,0f0h,0f0h,0d2h,0c2h,078h,0b4h,0c3h,0f0h,0f0h,0d2h	; 4ec3  ...4......x.....
	defb 0c2h,078h,0b4h,0c3h,078h,0b4h,0b4h,0c2h,0e1h,0f0h,0c3h,078h,0f0h,03ch,00ch,0e1h	; 4ed3  .x..x......x.<..
	defb 0f0h,087h,00fh,00fh,0c3h,000h,0f0h,0f0h,00fh,0c3h,03ch,0c2h,000h,0f0h,087h,00fh	; 4ee3  ..........<.....
	defb 0c3h,0f0h,0c3h,00ch,0f0h,0f0h,00fh,00fh,0f0h,0b4h,0c2h,078h,0f0h,0a5h,00fh,03ch	; 4ef3  ...........x...<
	defb 03ch,0e1h,034h,0f0h,0b4h,087h,0c3h,03ch,0f0h,007h,0f0h,078h,0b4h,0e1h,03ch,078h	; 4f03  <.4....<...x..<x
	defb 000h,00fh,0f0h,0b4h,0f0h,01eh,0f0h,000h,000h,03ch,078h,0f0h,009h,0c3h,000h,000h	; 4f13  .........<x.....
	defb 007h,0f0h,0e1h,000h,00ch,000h,000h,034h,03ch,0c2h,000h,000h,000h,000h,034h,0c3h	; 4f23  .......4<.....4.
	defb 00eh,000h,000h,006h,028h,000h,001h,00fh,000h,000h,000h,000h,003h,0f0h,008h,000h	; 4f33  ....(...........
	defb 000h,000h,034h,0c3h,000h,000h,000h,000h,034h,0d2h,008h,000h,000h,000h,03ch,0c3h	; 4f43  ..4.....4.....<.
	defb 084h,000h,000h,001h,0c3h,0b4h,084h,000h,000h,001h,0e1h,03ch,084h,000h,000h,000h	; 4f53  ...........<....
	defb 03ch,02dh,008h,000h,000h,000h,007h,02dh,008h,000h,000h,000h,069h,0f0h,086h,000h	; 4f63  <-.....-....i...
	defb 000h,000h,034h,03ch,0e1h,000h,000h,000h,05ah,0c3h,0c3h,000h,000h,001h,0e1h,0f0h	; 4f73  ..4<....Z.......
	defb 03ch,008h,000h,001h,0c3h,0b4h,0e1h,000h,000h,001h,0c2h,04bh,0c0h,000h,000h,012h	; 4f83  <..........K....
	defb 084h,078h,084h,000h,000h,012h,084h,00fh,00ch,000h,000h,034h,084h,00fh,00ch,000h	; 4f93  .x.........4....
	defb 000h,012h,085h,078h,0c2h,000h,000h,012h,096h,078h,0e1h,000h,000h,001h,087h,0f0h	; 4fa3  ...x.....x......
	defb 0f0h,008h,000h,001h,03ch,078h,0f0h,008h,000h,012h,0a5h,0f0h,0f0h,008h,000h,012h	; 4fb3  ....<x..........
	defb 0b4h,0f0h,0f0h,080h,000h,012h,05ah,0f0h,0f0h,084h,000h,001h,069h,0f0h,0f0h,084h	; 4fc3  ......Z.....i...
	defb 000h,001h,0b4h,0b4h,0f0h,0c2h,000h,001h,05ah,078h,0f0h,0c2h,000h,001h,0b4h,0f0h	; 4fd3  ........Zx......
	defb 0f0h,0c2h,000h,001h,069h,0b4h,0f0h,0c2h,000h,001h,096h,0f0h,0f0h,0c2h,000h,001h	; 4fe3  ....i...........
	defb 05ah,0f0h,0f0h,0c2h,000h,012h,0f0h,078h,0f0h,0c3h,000h,034h,02dh,069h,0d2h,0c3h	; 4ff3  Z......x...4-i..
	defb 000h,003h,0d2h,096h,0a5h,03ch,008h,034h,0b4h,0f0h,0f0h,0c3h,008h,034h,078h,03ch	; 5003  .....<.4.....4x<
	defb 03ch,03ch,008h,003h,0c3h,0c3h,0c3h,0e1h,000h,000h,00fh,00fh,00fh,00fh,000h,000h	; 5013  <<..............
	defb 000h,000h,000h,000h,000h,006h,030h,000h,00fh,000h,000h,000h,000h,003h,0f0h,00ch	; 5023  ......0.........
	defb 000h,000h,000h,012h,0f0h,0c2h,000h,000h,000h,030h,0f0h,0e1h,000h,000h,000h,034h	; 5033  .........0.....4
	defb 0f0h,0f0h,00ch,000h,000h,034h,0f0h,0f0h,0c2h,000h,000h,034h,0f0h,0f0h,0a5h,000h	; 5043  .....4.....4....
	defb 000h,034h,0f0h,0f0h,0f0h,008h,000h,034h,0f0h,0f0h,0f0h,008h,000h,034h,0c3h,0f0h	; 5053  .4.....4.....4..
	defb 0f0h,084h,000h,012h,00fh,03ch,0f0h,084h,000h,001h,00fh,01eh,0f0h,0c2h,000h,012h	; 5063  .....<..........
	defb 0f0h,0c3h,05ah,0c2h,000h,001h,078h,0f0h,03ch,0c2h,000h,001h,0f0h,0f0h,0f0h,0e1h	; 5073  ..Z...x.<.......
	defb 000h,001h,0f0h,0f0h,0f0h,0e1h,000h,001h,0f0h,0f0h,0f0h,0f0h,008h,000h,078h,0f0h	; 5083  ..............x.
	defb 0f0h,0f0h,00ch,000h,034h,0f0h,0f0h,0f0h,04ah,000h,034h,0f0h,0f0h,0f0h,04ah,000h	; 5093  ....4...J.4...J.
	defb 012h,0f0h,0f0h,0f0h,069h,000h,001h,0f0h,0f0h,0f0h,069h,000h,001h,078h,0f0h,0b4h	; 50a3  ....i.....i..x..
	defb 069h,000h,003h,0b4h,0e1h,0d2h,069h,001h,03ch,0b4h,0e1h,0e1h,02dh,001h,0f0h,096h	; 50b3  i.....i.<...-...
	defb 0f0h,078h,02dh,001h,0f0h,096h,0f0h,069h,00bh,000h,03ch,009h,0f0h,05ah,00bh,000h	; 50c3  .x-....i..<..Z..
	defb 003h,001h,0f0h,03ch,009h,000h,000h,001h,0f0h,0f0h,008h,000h,000h,001h,0f0h,0f0h	; 50d3  ...<............
	defb 008h,000h,000h,001h,0f0h,0e1h,000h,000h,000h,001h,0f0h,0c2h,000h,000h,000h,001h	; 50e3  ................
	defb 0f0h,0c2h,000h,000h,000h,001h,0f0h,0c2h,000h,000h,000h,012h,0f0h,084h,000h,000h	; 50f3  ................
	defb 000h,012h,0f0h,008h,000h,008h,000h,012h,0f0h,008h,000h,084h,000h,034h,0e1h,000h	; 5103  .............4..
	defb 000h,04bh,00fh,078h,0c2h,000h,000h,0f0h,0f0h,0f0h,084h,000h,000h,0f0h,0f0h,0f0h	; 5113  .K.x............
	defb 008h,000h,000h,03ch,0f0h,0a5h,000h,000h,000h,003h,078h,0c2h,000h,000h,000h,000h	; 5123  ...<......x.....
	defb 034h,0c2h,000h,000h,000h,000h,034h,0e1h,000h,000h,000h,000h,034h,0f0h,008h,000h	; 5133  4.....4.....4...
	defb 000h,000h,012h,0b4h,084h,000h,000h,006h,010h,000h,001h,00eh,034h,0f0h,0f0h,000h	; 5143  ............4...
	defb 01ah,0e1h,069h,0f0h,0f0h,003h,0b4h,0f0h,0d2h,078h,0f0h,034h,05ah,087h,0a5h,0f0h	; 5153  ..i......x.4Z...
	defb 0f0h,078h,02dh,078h,05ah,0f0h,0f0h,0f0h,087h,0f0h,0b4h,0f0h,0f0h,0f0h,0d2h,02dh	; 5163  .x-xZ..........-
	defb 05ah,0f0h,0f0h,078h,0c3h,0f0h,0d2h,0f0h,0f0h,0f0h,0c3h,05ah,03ch,0f0h,0f0h,0f0h	; 5173  Z..x.......Z<...
	defb 096h,078h,05ah,0f0h,0f0h,0f0h,02dh,00fh,0a5h,0f0h,0f0h,0f0h,04bh,096h,0d2h,0f0h	; 5183  .xZ...-.....K...
	defb 0f0h,0f0h,0b4h,0f0h,0f0h,0f0h,0c3h,0f0h,0f0h,0f0h,0c3h,0f0h,00ch,0f0h,01eh,0f0h	; 5193  ................
	defb 00ch,00fh,000h,0c3h,001h,00fh,000h,000h,000h,006h,010h,00ch,001h,00fh,00bh,0f0h	; 51a3  ................
	defb 0f0h,0c3h,012h,0f0h,0b4h,0f0h,0f0h,0f0h,0b4h,0f0h,0d2h,0f0h,0f0h,0f0h,05ah,087h	; 51b3  ..............Z.
	defb 0a5h,0f0h,0f0h,0f0h,02dh,078h,05ah,0f0h,0f0h,0f0h,087h,0f0h,0b4h,0f0h,0f0h,0f0h	; 51c3  ....-xZ.........
	defb 0d2h,02dh,05ah,0f0h,0f0h,0f0h,0c3h,0f0h,0d2h,0f0h,0f0h,0f0h,0c3h,05ah,03ch,0f0h	; 51d3  .-Z..........Z<.
	defb 0f0h,0f0h,096h,078h,05ah,0f0h,0f0h,0f0h,02dh,00fh,0a5h,0f0h,0f0h,0f0h,04bh,096h	; 51e3  ...xZ...-.....K.
	defb 0d2h,0f0h,0f0h,0f0h,0b4h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,00fh,0f0h,03ch	; 51f3  ...............<
	defb 0f0h,00fh,0c3h,000h,00fh,003h,00fh,000h,00ch,000h,000h,002h,018h,001h,0c2h,001h	; 5203  ................
	defb 0c2h,001h,00eh,001h,0c2h,001h,0c2h,001h,0c2h,003h,0c3h,034h,03ch,003h,0c3h,001h	; 5213  ...........4<...
	defb 0c2h,001h,0c2h,001h,0c2h,001h,00eh,001h,0c2h,001h,0c2h,001h,0c2h,001h,0c2h,001h	; 5223  ................
	defb 0c2h,001h,0c2h,001h,0c2h,001h,0c2h,001h,0c2h,001h,0c2h,001h,0c2h,082h,043h,052h	; 5233  ..............CR
	defb 012h,001h,002h,01dh,053h,000h,000h,000h,067h,052h,082h,050h,052h,010h,001h,004h	; 5243  ....S...gR.PR...
	defb 0a3h,053h,0feh,000h,000h,067h,052h,082h,05dh,052h,012h,001h,002h,0fdh,053h,000h	; 5253  .S...gR.]R....S.
	defb 000h,000h,067h,052h,00ah,012h,000h,000h,000h,000h,078h,0f0h,085h,00fh,008h,000h	; 5263  ..gR......x.....
	defb 000h,000h,000h,000h,078h,087h,04bh,0f0h,00ch,000h,000h,000h,000h,001h,0f0h,078h	; 5273  ....x.K........x
	defb 01eh,0b4h,0c2h,000h,000h,000h,000h,001h,0a5h,02dh,00fh,0b4h,0c2h,000h,000h,000h	; 5283  .........-......
	defb 000h,001h,05ah,0b4h,03ch,0d2h,0c3h,000h,000h,000h,001h,00eh,00fh,096h,03ch,0f0h	; 5293  ..Z.<.........<.
	defb 03ch,008h,000h,000h,012h,0c3h,0b4h,0e1h,03ch,0c3h,0f0h,008h,000h,000h,034h,0f0h	; 52a3  <.......<.....4.
	defb 01eh,087h,00fh,0c3h,0e1h,000h,000h,000h,00fh,078h,0c3h,0e1h,00fh,0c3h,00eh,000h	; 52b3  .........x......
	defb 000h,003h,0f0h,096h,0e1h,01eh,03ch,0e1h,0c2h,000h,000h,034h,0f0h,0e1h,0e1h,0e1h	; 52c3  ......<....4....
	defb 0b4h,03ch,0c2h,000h,000h,078h,0f0h,0f0h,069h,0f0h,0c3h,0f0h,00eh,000h,001h,0f0h	; 52d3  .<...x..i.......
	defb 0f0h,0f0h,087h,0e1h,0f0h,0e1h,0c2h,000h,052h,0f0h,0f0h,0f0h,0c3h,0c3h,04bh,0c3h	; 52e3  ........R.....K.
	defb 0c2h,000h,052h,0f0h,0f0h,0a5h,0e1h,03ch,03ch,00fh,0c2h,000h,043h,0f0h,0f0h,05ah	; 52f3  ..R....<<...C..Z
	defb 078h,0f0h,00fh,078h,0c2h,000h,030h,078h,0e1h,005h,0b4h,0f0h,069h,0f0h,084h,000h	; 5303  x..x..0x....i...
	defb 003h,0b4h,0c2h,000h,03ch,0e1h,04bh,00fh,008h,000h,006h,016h,000h,000h,00fh,00eh	; 5313  ....<.K.........
	defb 000h,000h,000h,001h,0f0h,0c2h,000h,000h,000h,012h,0f0h,0c2h,000h,000h,000h,012h	; 5323  ................
	defb 0f0h,0e1h,000h,000h,000h,001h,0f0h,03ch,008h,000h,000h,001h,0f0h,078h,084h,000h	; 5333  .......<.....x..
	defb 000h,001h,0f0h,078h,0c2h,000h,000h,001h,0f0h,078h,0c2h,000h,000h,001h,0f0h,038h	; 5343  ...x.....x.....8
	defb 0e1h,000h,000h,000h,078h,01ah,0f0h,008h,000h,003h,0b4h,009h,03ch,008h,000h,034h	; 5353  ....x.......<..4
	defb 0f0h,009h,0f0h,008h,000h,034h,0e1h,001h,0f0h,008h,000h,05ah,0c2h,001h,0c3h,008h	; 5363  .....4.....Z....
	defb 001h,0e1h,084h,000h,03ch,008h,003h,0b4h,008h,001h,0f0h,008h,03ch,0c3h,000h,001h	; 5373  ....<.......<...
	defb 0d2h,008h,0d2h,00ch,000h,000h,078h,008h,0f0h,008h,000h,000h,034h,008h,078h,008h	; 5383  ......x.....4.x.
	defb 000h,000h,034h,008h,034h,086h,000h,000h,05ah,0c3h,034h,0e1h,000h,000h,078h,0f0h	; 5393  ..4.4...Z.4...x.
	defb 004h,016h,001h,078h,084h,000h,003h,0f0h,086h,000h,012h,0f0h,086h,000h,012h,0f0h	; 53a3  ...x............
	defb 086h,000h,001h,0f0h,0a5h,000h,000h,078h,0a5h,000h,000h,078h,0a5h,000h,000h,078h	; 53b3  .......x...x...x
	defb 0a5h,000h,000h,078h,0a5h,000h,000h,078h,096h,008h,000h,078h,01eh,008h,001h,0b4h	; 53c3  ...x...x...x....
	defb 069h,000h,012h,0e1h,04ah,000h,012h,0e1h,084h,000h,001h,00fh,084h,000h,012h,0e1h	; 53d3  i...J...........
	defb 084h,000h,001h,0e1h,04ah,000h,001h,0e1h,0e1h,008h,000h,069h,078h,084h,000h,069h	; 53e3  ....J......ix..i
	defb 00fh,008h,001h,0b4h,086h,000h,001h,0f0h,0e1h,000h,006h,016h,000h,001h,0f0h,008h	; 53f3  ................
	defb 000h,000h,000h,012h,0f0h,084h,000h,000h,000h,012h,0f0h,084h,000h,000h,000h,012h	; 5403  ................
	defb 0f0h,0c2h,000h,000h,000h,001h,0f0h,0e1h,000h,000h,000h,001h,078h,0f0h,008h,000h	; 5413  ............x...
	defb 000h,000h,03ch,0f0h,084h,000h,000h,001h,0c3h,0f0h,0c2h,000h,000h,001h,0e1h,078h	; 5423  ..<............x
	defb 0e1h,000h,000h,003h,0f0h,01eh,0f0h,008h,000h,034h,03ch,009h,03ch,008h,000h,078h	; 5433  .........4<.<..x
	defb 0e1h,001h,0f0h,008h,001h,0b4h,0c2h,001h,0f0h,008h,012h,0d2h,00ch,001h,0c3h,008h	; 5443  ................
	defb 012h,0e1h,000h,000h,03ch,008h,012h,04ah,000h,001h,0f0h,008h,034h,084h,000h,001h	; 5453  ....<..J....4...
	defb 0f0h,008h,03ch,008h,000h,000h,078h,008h,0d2h,008h,000h,000h,034h,008h,0f0h,00ch	; 5463  ..<...x.....4...
	defb 000h,000h,034h,00ch,03ch,0c2h,000h,000h,05ah,0c3h,003h,0c2h,000h,000h,078h,0f0h	; 5473  ..4.<...Z.....x.
	defb 082h,086h,054h,000h,000h,000h,090h,054h,000h,000h,000h,082h,055h,006h,028h,000h	; 5483  ..T....T....U.(.
	defb 000h,078h,0c2h,000h,000h,000h,001h,0d2h,0e1h,000h,000h,000h,012h,0f0h,03ch,008h	; 5493  .x............<.
	defb 000h,002h,034h,0e1h,0c3h,00fh,000h,021h,034h,04bh,04bh,0f0h,00ch,030h,02dh,0b4h	; 54a3  ..4....!4KK..0-.
	defb 05ah,0b4h,0c2h,012h,087h,0d2h,00fh,0b4h,0c2h,001h,00fh,078h,0f0h,0d2h,0c3h,000h	; 54b3  Z..........x....
	defb 078h,01eh,0f0h,0f0h,03ch,000h,03ch,00fh,03ch,0c3h,0f0h,001h,0d2h,04bh,00fh,0c3h	; 54c3  x...<.<.<....K..
	defb 0e1h,001h,0e1h,069h,00fh,00fh,00eh,001h,0f0h,03ch,0f0h,0c2h,000h,001h,078h,01eh	; 54d3  ...i.....<....x.
	defb 0f0h,0c2h,000h,001h,0a5h,00fh,00fh,00eh,000h,001h,0d2h,087h,078h,0c2h,000h,001h	; 54e3  ............x...
	defb 078h,087h,03ch,0c2h,000h,001h,078h,00fh,04bh,0c2h,000h,001h,078h,0c3h,0f0h,04ah	; 54f3  x.<...x.K...x..J
	defb 000h,001h,0b4h,0f0h,0f0h,04ah,000h,001h,0e1h,0f0h,0e1h,00eh,000h,001h,0f0h,00fh	; 5503  .....J..........
	defb 00fh,0e1h,000h,000h,078h,0c3h,01eh,0d2h,008h,000h,078h,0c3h,03ch,0f0h,084h,000h	; 5513  ....x.....x.<...
	defb 078h,0c3h,078h,0e1h,084h,000h,078h,0c3h,078h,0f0h,04ah,000h,078h,0c3h,0f0h,0e1h	; 5523  x.x...x.x.J.x...
	defb 086h,000h,034h,0c3h,0f0h,0e1h,04ah,000h,034h,087h,0f0h,0f0h,086h,000h,078h,087h	; 5533  ..4...J.4.....x.
	defb 0f0h,0f0h,04ah,000h,078h,087h,0f0h,0f0h,086h,000h,007h,00fh,0f0h,0f0h,04ah,000h	; 5543  ..J.x.........J.
	defb 078h,00fh,0f0h,0f0h,086h,000h,078h,00fh,0f0h,0f0h,04ah,000h,078h,00fh,0f0h,0f0h	; 5553  x.....x...J.x...
	defb 086h,000h,03ch,01eh,0f0h,0f0h,04bh,000h,034h,03ch,0f0h,0e1h,087h,000h,034h,03ch	; 5563  ..<...K.4<....4<
	defb 0f0h,0f0h,0c3h,000h,078h,0c3h,0f0h,078h,04bh,000h,078h,0f0h,069h,0a5h,0a5h,006h	; 5573  ....x..xK.x.i...
	defb 010h,000h,001h,0f0h,084h,000h,000h,000h,012h,0b4h,0c2h,000h,000h,000h,034h,0e1h	; 5583  ..............4.
	defb 069h,000h,000h,002h,078h,0d2h,086h,00fh,000h,025h,069h,087h,085h,0f0h,00ch,034h	; 5593  i...x....%i....4
	defb 05ah,069h,096h,0b4h,0c2h,012h,01eh,0a5h,00fh,0b4h,0c2h,001h,00fh,0f0h,0b4h,0d2h	; 55a3  Zi..............
	defb 0c3h,000h,078h,03ch,0b4h,0f0h,03ch,001h,03ch,087h,03ch,0c3h,0f0h,001h,0d2h,04bh	; 55b3  ..x<..<.<.<....K
	defb 00fh,0c3h,0e1h,001h,0e1h,078h,00fh,00ch,00eh,000h,0f0h,03ch,0f0h,0c2h,000h,001h	; 55c3  .....x.....<....
	defb 078h,01eh,0f0h,0c2h,000h,001h,0a5h,00fh,00fh,00eh,000h,001h,0d2h,087h,078h,0c2h	; 55d3  x.............x.
	defb 000h,003h,010h,000h,003h,0c2h,001h,03ch,0e1h,012h,0c3h,0f0h,034h,00dh,0f0h,034h	; 55e3  .......<....4..4
	defb 009h,0f0h,034h,00bh,0e1h,034h,03ch,0c2h,034h,0f0h,00ch,034h,00eh,000h,034h,008h	; 55f3  ..4..4<.4..4..4.
	defb 000h,034h,008h,000h,034h,008h,000h,034h,008h,000h,007h,008h,000h,03ch,008h,000h	; 5603  .4..4..4.....<..
	defb 0c3h,000h,000h,003h,010h,000h,003h,0c2h,001h,03ch,0e1h,012h,0c3h,0f0h,034h,085h	; 5613  .........<....4.
	defb 0f0h,034h,009h,0f0h,034h,01eh,0e1h,034h,03ch,0c2h,034h,0e1h,00ch,034h,00fh,0c2h	; 5623  .4..4..4<.4..4..
	defb 034h,008h,02dh,034h,008h,034h,034h,008h,034h,034h,008h,034h,003h,008h,034h,03ch	; 5633  4.-4.44.44.4..4<
	defb 008h,003h,0c3h,000h,000h,003h,010h,000h,003h,0c2h,000h,03ch,0e1h,001h,0c3h,0f0h	; 5643  ...........<....
	defb 016h,00fh,0f0h,034h,009h,0f0h,078h,00bh,0e1h,0f0h,03ch,0c2h,0f0h,0f0h,00ch,0f0h	; 5653  ...4..x...<.....
	defb 00fh,000h,0f0h,008h,000h,0f0h,008h,003h,078h,008h,034h,034h,008h,078h,012h,087h	; 5663  ........x.44.x..
	defb 0c3h,001h,078h,00ch,000h,007h,000h,003h,010h,000h,03ch,00ch,001h,0f0h,0c3h,012h	; 5673  ..x.......<.....
	defb 0c3h,0f0h,034h,00dh,00fh,034h,008h,000h,034h,00ch,000h,012h,0c3h,000h,001h,0f0h	; 5683  ..4..4..4.......
	defb 00ch,000h,03ch,0c2h,000h,003h,0e1h,000h,000h,03ch,003h,00ch,03ch,034h,0c3h,0e1h	; 5693  ..<......<..<4..
	defb 003h,0f0h,0c2h,000h,03ch,00ch,000h,000h,000h,003h,010h,000h,003h,0c2h,001h,03ch	; 56a3  ....<..........<
	defb 0e1h,012h,087h,0f0h,034h,008h,03ch,034h,008h,003h,034h,008h,000h,034h,00eh,000h	; 56b3  ....4.<4..4..4..
	defb 034h,0e1h,000h,034h,03ch,008h,034h,00bh,000h,034h,008h,000h,034h,008h,000h,034h	; 56c3  4..4<.4..4..4..4
	defb 008h,000h,007h,008h,000h,03ch,000h,000h,0c3h,000h,000h,003h,010h,000h,000h,000h	; 56d3  .....<..........
	defb 003h,00eh,000h,012h,0c2h,000h,012h,0c2h,000h,012h,0c2h,000h,012h,0c2h,000h,012h	; 56e3  ................
	defb 0c2h,000h,012h,0c2h,000h,012h,0c2h,000h,012h,0c2h,000h,012h,0c2h,000h,012h,0c2h	; 56f3  ................
	defb 000h,012h,0c2h,000h,012h,0c2h,000h,012h,0c2h,000h,003h,00eh,000h,004h,010h,000h	; 5703  ................
	defb 003h,00ch,000h,000h,03ch,0c3h,000h,003h,0f0h,0f0h,00ch,034h,0f0h,03ch,0c3h,078h	; 5713  ....<......4.<.x
	defb 0c3h,003h,0f0h,0f0h,084h,000h,00fh,0f0h,008h,000h,000h,0f0h,008h,000h,000h,0f0h	; 5723  ................
	defb 008h,000h,000h,0f0h,008h,000h,000h,0f0h,008h,000h,000h,0f0h,084h,000h,00fh,078h	; 5733  ...............x
	defb 0c3h,003h,0f0h,034h,0f0h,03ch,0c3h,003h,0f0h,0f0h,00ch,000h,03ch,0c3h,000h,004h	; 5743  ...4.<......<...
	defb 010h,000h,003h,00ch,000h,000h,03ch,0c3h,000h,001h,0f0h,0f0h,00ch,012h,0f0h,03ch	; 5753  ......<........<
	defb 0c2h,034h,0c3h,012h,0e1h,078h,084h,001h,0f0h,0f0h,008h,001h,0f0h,0f0h,008h,001h	; 5763  .4...x..........
	defb 0f0h,0f0h,008h,001h,0f0h,0f0h,008h,001h,0f0h,0f0h,008h,001h,0f0h,0f0h,084h,001h	; 5773  ................
	defb 0f0h,078h,0c3h,012h,0e1h,034h,0f0h,03ch,0c2h,003h,0f0h,0f0h,00ch,000h,03ch,0c3h	; 5783  .x...4.<......<.
	defb 000h,004h,010h,000h,003h,0f0h,00ch,000h,03ch,0f0h,0c2h,003h,0f0h,00fh,0e1h,034h	; 5793  ........<......4
	defb 0e1h,001h,0f0h,034h,0c2h,001h,0f0h,034h,0c2h,001h,0f0h,034h,0c2h,003h,0e1h,034h	; 57a3  ...4...4...4...4
	defb 0c2h,03ch,0c2h,034h,0c3h,0f0h,00ch,034h,0d2h,0c3h,000h,034h,0d2h,03ch,008h,034h	; 57b3  .<.4...4...4.<.4
	defb 0c3h,003h,084h,034h,0c2h,001h,0c2h,034h,0c2h,001h,0c3h,034h,0c2h,000h,078h,078h	; 57c3  ...4...4...4..xx
	defb 00ch,000h,034h,004h,010h,000h,03ch,0c3h,000h,003h,0f0h,0f0h,00ch,034h,0f0h,0f0h	; 57d3  ..4...<......4..
	defb 0c3h,078h,0c3h,00fh,0f0h,0f0h,00ch,001h,00fh,0f0h,00ch,000h,000h,078h,0c3h,00ch	; 57e3  .x...........x..
	defb 000h,034h,0f0h,0c3h,008h,003h,0f0h,0f0h,00ch,000h,00fh,0f0h,0c2h,000h,000h,03ch	; 57f3  .4.............<
	defb 0e1h,00fh,00ch,003h,0f0h,0f0h,0c3h,00bh,0f0h,03ch,0f0h,03ch,0e1h,003h,0f0h,0f0h	; 5803  .........<.<....
	defb 0c2h,000h,03ch,0f0h,00ch,004h,010h,003h,0c3h,00ch,000h,03ch,0f0h,0c3h,000h,0c3h	; 5813  ..<........<....
	defb 01eh,0f0h,008h,00ch,001h,0f0h,084h,000h,001h,0f0h,0c2h,000h,00fh,0f0h,0c2h,003h	; 5823  ................
	defb 0e1h,0f0h,0c2h,034h,0c3h,0f0h,0c2h,078h,00dh,0f0h,0c2h,0c3h,001h,0f0h,0c2h,0c2h	; 5833  ...4...x........
	defb 001h,0f0h,0c2h,0c2h,001h,0f0h,0c2h,069h,001h,0f0h,0c2h,034h,00fh,0f0h,0c2h,003h	; 5843  .......i...4....
	defb 0c3h,03ch,0c3h,000h,000h,003h,0f0h,004h,010h,000h,001h,0c2h,000h,000h,012h,0c2h	; 5853  .<..............
	defb 000h,000h,034h,0c2h,000h,000h,034h,0c2h,000h,000h,034h,0c2h,000h,000h,034h,0c2h	; 5863  ..4...4...4...4.
	defb 000h,000h,034h,0c2h,000h,000h,034h,0c2h,000h,000h,034h,0c2h,000h,000h,034h,0c2h	; 5873  ..4...4...4...4.
	defb 000h,000h,034h,0c2h,000h,000h,034h,0c2h,000h,000h,034h,0c2h,000h,000h,034h,0c2h	; 5883  ..4...4...4...4.
	defb 000h,000h,034h,084h,000h,000h,034h,008h,000h	; 5893  ..4...4..

; ======================================================================
; CODIGO 0x589c..0x64cf  (3123 bytes)
; ======================================================================


mueve_a_todos:		; Recorre las fichas y llama a la rutina de cada una
	ld ix,08eb4h		;589c   ; la ficha del heroe
mueve_a_todos_1:
	ld a,(ix+000h)		;58a0   ; marcas
	cp 0ffh		;58a3   ; es 0xFF? (marcas)
	ret z			;58a5   ; sale de mueve_a_todos si es igual (marcas)
	bit 7,a		;58a6   ; viva?
	jr z,mueve_a_todos_2		;58a8   ; no: adelante, a 0x58BB
	push ix		;58aa   ; guarda IX mientras llama a mueve_a_uno
	call mueve_a_uno		;58ac   ; su rutina, y despues la de su estado
	pop ix		;58af   ; IX otra vez: se deja a medias la vuelta por las fichas
	ld hl,08da8h		;58b1   ; se deja a medias la vuelta por las fichas
	bit 7,(hl)		;58b4   ; bit 7 de se deja a medias la vuelta por las fichas?
	jr z,mueve_a_todos_2		;58b6   ; no: adelante, a 0x58BB
	ld (hl),000h		;58b8   ; 0, en se deja a medias la vuelta por las fichas
	ret			;58ba   ; fin de mueve_a_todos
mueve_a_todos_2:
	ld de,00012h		;58bb   ; 18: para sumarlo
	add ix,de		;58be   ; IX, 18 mas: a lo que sigue
	jr mueve_a_todos_1		;58c0   ; atras, a 0x58A0: marcas
mueve_a_uno:		; Su rutina, y despues la de su estado
	call datos_del_tipo		;58c2   ; IY, los ocho bytes de su tipo
	cp 0ffh		;58c5   ; es 0xFF? (IY, los ocho bytes de su tipo)
	jr z,mueve_a_uno_2		;58c7   ; si: adelante, a 0x58DD: tipo
	or a			;58c9   ; A es cero?
	jr nz,mueve_a_uno_1		;58ca   ; no: adelante, a 0x58D5: acarreo si la ficha cae en alguna ventana
	bit 6,(ix+000h)		;58cc   ; nacida aqui, sin mirar la ventana?
	jr z,mueve_a_uno_2		;58d0   ; no: adelante, a 0x58DD: tipo
	jp sale_de_la_ventana		;58d2   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_1:
	call esta_en_ventana		;58d5   ; acarreo si la ficha cae en alguna ventana
	jr nc,mueve_a_uno_2		;58d8   ; no: adelante, a 0x58DD: tipo
	jp sale_de_la_ventana		;58da   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_2:
	inc iy		;58dd   ; IY al byte siguiente: tipo
	inc iy		;58df   ; IY al byte siguiente: tipo
	ld a,(ix+00bh)		;58e1   ; tipo
	push af			;58e4   ; guarda A y banderas mientras llama a llama_a_su_rutina
	call llama_a_su_rutina		;58e5   ; salta a la de IY
	pop af			;58e8   ; A y banderas otra vez: tipo
	cp (ix+00bh)		;58e9   ; tipo
	ret nz			;58ec   ; sale de mueve_a_uno si no es igual (tipo)
	ld a,(ix+003h)		;58ed   ; estado
	cp 0ffh		;58f0   ; es 0xFF? (estado)
	ret z			;58f2   ; sale de mueve_a_uno si es igual (estado)
a_su_estado:		; IY, la rutina de su estado, en la tabla del tipo
	push iy		;58f3   ; guarda IY mientras llama a salta_hl
	ld e,(iy+002h)		;58f5   ; las rutinas por estado
	ld d,(iy+003h)		;58f8   ; las rutinas por estado, byte alto
	ld l,a			;58fb
	ld h,000h		;58fc   ; H a cero, para multiplicar solo L
	add hl,hl			;58fe   ; x 2: las rutinas por estado, byte alto
	add hl,de			;58ff   ; HL + DE
	ld a,(hl)			;5900   ; lee el byte que toca
	inc hl			;5901   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;5902
	ld l,a			;5903
	call salta_hl		;5904   ; jp
	pop iy		;5907   ; IY otra vez, como en 0x58F3
	ret			;5909   ; fin de a_su_estado
llama_a_su_rutina:		; Salta a la de IY
	push iy		;590a   ; guarda IY mientras llama a salta_hl
	ld l,(iy+000h)		;590c   ; la rutina de siempre
	ld h,(iy+001h)		;590f   ; la rutina, byte alto
	call salta_hl		;5912   ; jp
	pop iy		;5915   ; IY otra vez, como en 0x590A
	ret			;5917   ; fin de llama_a_su_rutina
salta_hl:		; jp (hl)
	jp (hl)			;5918   ; salta a donde diga HL
a_su_estado_2:		; Otra forma de lo mismo; nadie la llama
	call datos_del_tipo		;5919   ; IY, los ocho bytes de su tipo
	inc iy		;591c   ; IY al byte siguiente: estado
	inc iy		;591e   ; IY al byte siguiente: estado
	ld a,(ix+003h)		;5920   ; estado
	jp a_su_estado		;5923   ; IY, la rutina de su estado, en la tabla del tipo
anima_a:		; La animacion que no mira hacia donde va
	ld c,000h		;5926
	call anima_y_anda		;5928   ; la postura siguiente, con lo que dura cada una
	neg		;592b   ; A, con el signo cambiado
	neg		;592d   ; A, con el signo cambiado
	ret			;592f   ; fin de anima_a
cae_y_choca:		; Anima, cae y mira las losetas
	ld c,000h		;5930
	call anima_y_anda		;5932   ; la postura siguiente, con lo que dura cada una
	ret nc			;5935   ; sale de cae_y_choca si anima_y_anda vuelve con NC
	push af			;5936   ; guarda A y banderas mientras llama a suma_velocidad y mira_losetas
	ld a,(iy+003h)		;5937   ; lo que baja
	ld (ix+009h),a		;593a   ; guarda velocidad en Y
	ld a,(iy+004h)		;593d   ; lo que avanza
	ld (ix+008h),a		;5940   ; guarda velocidad en X
	call suma_velocidad		;5943   ; suma la velocidad a la posicion
	call mira_losetas		;5946   ; con que ha topado, en los bits altos de +1
	pop af			;5949   ; A y banderas otra vez, como en 0x5936
	ret			;594a   ; fin de cae_y_choca
anda_o_sube:		; Un paso, o el que sigue si no hay suelo
	bit 6,(ix+001h)		;594b   ; pisa suelo?
	jr nz,anda_o_sube_1		;594f   ; si: adelante, a 0x5969: dos posturas mas alla si mira a la izquierda
	ld c,004h		;5951   ; desde que postura: 4
	call elige_lado		;5953   ; dos posturas mas alla si mira a la izquierda
	ret nc			;5956   ; sale de anda_o_sube si elige_lado vuelve con NC
	ld a,(iy+009h)		;5957   ; lo que baja en este paso
	ld (ix+009h),a		;595a   ; guarda velocidad en Y
	ld (ix+008h),000h		;595d   ; velocidad en X, a cero
	call suma_velocidad		;5961   ; suma la velocidad a la posicion
	call mira_losetas		;5964   ; con que ha topado, en los bits altos de +1
	or a			;5967   ; sin acarreo; Z si A es cero
	ret			;5968   ; fin de anda_o_sube
anda_o_sube_1:
	ld c,000h		;5969   ; desde que postura: 0
	call elige_lado		;596b   ; dos posturas mas alla si mira a la izquierda
	ret nc			;596e   ; sale de anda_o_sube si elige_lado vuelve con NC
	dec (ix+005h)		;596f   ; cuenta, uno menos
	ld (ix+009h),000h		;5972   ; velocidad en Y, a cero
	ld a,(iy+00ah)		;5976   ; lo que avanza en este paso
	call pon_vx		;5979   ; la velocidad en X, segun hacia donde mira
	call mira_losetas		;597c   ; con que ha topado, en los bits altos de +1
	ld a,(ix+001h)		;597f   ; marcas de lado y suelo
	and 030h		;5982   ; marcas de lado y suelo: solo los bits de 0x30
	ret z			;5984   ; sale de anda_o_sube si es cero: marcas de lado y suelo
	scf			;5985   ; acarreo: anda_o_sube dice que no
	ret			;5986   ; sale con acarreo de anda_o_sube
anima_con_lado:		; La animacion, segun hacia donde mira
	ld c,000h		;5987   ; desde que postura: 0
	jp elige_lado		;5989   ; dos posturas mas alla si mira a la izquierda
pon_vx:		; La velocidad en X, segun hacia donde mira
	bit 2,(ix+001h)		;598c   ; mira a la izquierda?
	jr z,pon_vx_1		;5990   ; no: adelante, a 0x5994: velocidad en X
	neg		;5992   ; A, con el signo cambiado
pon_vx_1:
	ld (ix+008h),a		;5994   ; guarda velocidad en X
	jp suma_velocidad		;5997   ; suma la velocidad a la posicion
elige_trozo:		; Que trozo de la animacion toca; nadie la llama
	bit 7,(ix+008h)		;599a   ; mira el bit 7: velocidad en X
	jr z,anima_y_anda		;599e   ; si: la postura siguiente, con lo que dura cada una
	jr elige_lado_1		;59a0   ; adelante, a 0x59A8: cuadros por postura
elige_lado:		; Dos posturas mas alla si mira a la izquierda
	bit 2,(ix+001h)		;59a2   ; mira a la izquierda?
	jr z,anima_y_anda		;59a6   ; no: la postura siguiente, con lo que dura cada una
elige_lado_1:
	inc c			;59a8   ; desde que postura: 0 + 1
	inc c			;59a9   ; desde que postura: 0 + 1
anima_y_anda:		; La postura siguiente, con lo que dura cada una
	push iy		;59aa   ; guarda IY mientras llama a mezcla_azar
	ld e,(iy+000h)		;59ac   ; cuadros por postura
	inc iy		;59af   ; IY al byte siguiente: cuadros por postura
	ld b,000h		;59b1   ; ultima postura: 0
	add iy,bc		;59b3   ; IY + BC
	ld c,(iy+000h)		;59b5   ; cuadros por postura
	ld b,(iy+001h)		;59b8   ; primera postura
	call mezcla_azar		;59bb   ; un paso de la cuenta del azar
	pop iy		;59be   ; IY otra vez, como en 0x59AA
	ret			;59c0   ; fin de anima_y_anda
suma_velocidad:		; Suma la velocidad a la posicion
	ld l,(ix+00eh)		;59c1   ; X
	ld h,(ix+00fh)		;59c4   ; X, byte alto
	ld (08daeh),hl		;59c7   ; guarda su X, antes de moverse
	ld l,(ix+00ch)		;59ca   ; Y
	ld h,(ix+00dh)		;59cd   ; Y, byte alto
	ld (08db0h),hl		;59d0   ; guarda su Y, antes de moverse
	ld c,(ix+009h)		;59d3   ; velocidad en Y
	call con_signo		;59d6   ; BC, C con su signo
	add hl,bc			;59d9   ; HL + el numero con signo
	ld (ix+00ch),l		;59da   ; guarda Y
	ld (ix+00dh),h		;59dd   ; guarda Y, byte alto
	ld hl,(08daeh)		;59e0   ; su X, antes de moverse
	ld c,(ix+008h)		;59e3   ; velocidad en X
	call con_signo		;59e6   ; BC, C con su signo
	add hl,bc			;59e9   ; HL + el numero con signo
	ld (ix+00eh),l		;59ea   ; guarda X
	ld (ix+00fh),h		;59ed   ; guarda X, byte alto
	ret			;59f0   ; fin de suma_velocidad
pon_las_dos:		; Las dos velocidades de la tabla; nadie la llama
	push af			;59f1   ; guarda A y banderas mientras llama a suma_velocidad
	ld a,(iy+003h)		;59f2   ; lo que baja
	ld (ix+009h),a		;59f5   ; guarda velocidad en Y
	ld a,(iy+004h)		;59f8   ; lo que avanza
	ld (ix+008h),a		;59fb   ; guarda velocidad en X
	call suma_velocidad		;59fe   ; suma la velocidad a la posicion
	pop af			;5a01   ; A y banderas otra vez, como en 0x59F1
	ret			;5a02   ; fin de pon_las_dos
salto:		; El salto: sube C pasos y cae, cada vez mas
	bit 3,(ix+001h)		;5a03   ; ya ha empezado?
	jr nz,salto_1		;5a07   ; si: adelante, a 0x5A14: cuenta de caer
	set 3,(ix+001h)		;5a09   ; pone la marca: ya ha empezado
	ld (ix+006h),c		;5a0d   ; guarda cuenta de caer
	ld (ix+005h),000h		;5a10   ; cuenta, a cero
salto_1:
	ld a,(ix+006h)		;5a14   ; cuenta de caer
	or a			;5a17   ; cuenta de caer: es cero?
	jr z,salto_2		;5a18   ; si: adelante, a 0x5A23: dos posturas mas alla si mira a la izquierda
	cp (ix+005h)		;5a1a   ; cuenta
	jr nz,sube_en_el_salto		;5a1d   ; no: la mitad de subida
	ld (ix+006h),000h		;5a1f   ; cuenta de caer, a cero
salto_2:
	ld c,004h		;5a23   ; desde que postura: 4
	call elige_lado		;5a25   ; dos posturas mas alla si mira a la izquierda
	ld a,(iy+009h)		;5a28   ; lo que baja en este paso
	ld (ix+009h),a		;5a2b   ; guarda velocidad en Y
	ld a,(iy+00ah)		;5a2e   ; lo que avanza en este paso
	call pon_vx		;5a31   ; la velocidad en X, segun hacia donde mira
	call mira_losetas		;5a34   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;5a37   ; pisa suelo?
	jr nz,acaba_el_salto		;5a3b   ; si: al suelo
	ld a,(097a5h)		;5a3d   ; cuadros que lleva en el aire
	inc a			;5a40   ; cuadros que lleva en el aire + 1
	ld (097a5h),a		;5a41   ; guarda cuadros que lleva en el aire
	cp 014h		;5a44   ; veinte cuadros en el aire: de esta no sale vivo
	call nc,postura_en_el_aire		;5a46   ; da vueltas en el aire si lleva mucho cayendo
	or a			;5a49   ; sin acarreo; Z si A es cero
	ret			;5a4a   ; fin de salto
postura_en_el_aire:		; Da vueltas en el aire si lleva mucho cayendo
	bit 2,(ix+001h)		;5a4b   ; mira a la izquierda?
	jr nz,postura_en_el_aire_2		;5a4f   ; si: adelante, a 0x5A5F: postura:
	bit 1,a		;5a51   ; bit 1 de A?
	jr nz,postura_en_el_aire_1		;5a53   ; si: adelante, a 0x5A5A: postura:
	ld (ix+00ah),00ah		;5a55   ; postura: 0x0A
	ret			;5a59   ; fin de postura_en_el_aire
postura_en_el_aire_1:
	ld (ix+00ah),01eh		;5a5a   ; postura: 0x1E
	ret			;5a5e   ; fin de postura_en_el_aire
postura_en_el_aire_2:
	bit 1,a		;5a5f   ; bit 1 de A?
	jr nz,postura_en_el_aire_3		;5a61   ; si: adelante, a 0x5A68: postura:
	ld (ix+00ah),00ch		;5a63   ; postura: 0x0C
	ret			;5a67   ; fin de postura_en_el_aire
postura_en_el_aire_3:
	ld (ix+00ah),025h		;5a68   ; postura: 0x25
	ret			;5a6c   ; fin de postura_en_el_aire
sube_en_el_salto:		; La mitad de subida
	ld c,000h		;5a6d   ; desde que postura: 0
	call elige_lado		;5a6f   ; dos posturas mas alla si mira a la izquierda
	ret nc			;5a72   ; sale de sube_en_el_salto si elige_lado vuelve con NC
	ld a,(iy+009h)		;5a73   ; lo que baja en este paso
	neg		;5a76   ; lo que baja en este paso, con el signo cambiado
	ld (ix+009h),a		;5a78   ; guarda velocidad en Y
	ld a,(iy+00ah)		;5a7b   ; lo que avanza en este paso
	call pon_vx		;5a7e   ; la velocidad en X, segun hacia donde mira
	call mira_losetas		;5a81   ; con que ha topado, en los bits altos de +1
	ld a,0a0h		;5a84
	bit 2,(ix+001h)		;5a86   ; mira a la izquierda?
	jr z,sube_en_el_salto_1		;5a8a   ; no: adelante, a 0x5A8E: marcas de lado y suelo
	ld a,090h		;5a8c
sube_en_el_salto_1:
	and (ix+001h)		;5a8e   ; marcas de lado y suelo
	jr z,sube_en_el_salto_2		;5a91   ; si: adelante, a 0x5A97: cuenta, uno mas
	ld (ix+006h),000h		;5a93   ; cuenta de caer, a cero
sube_en_el_salto_2:
	inc (ix+005h)		;5a97   ; cuenta, uno mas
	or a			;5a9a   ; sin acarreo; Z si A es cero
	ret			;5a9b   ; fin de sube_en_el_salto
acaba_el_salto:		; Al suelo; si ha caido mucho, muere
	res 3,(ix+001h)		;5a9c   ; quita la marca: ya ha empezado
	ld a,(097a5h)		;5aa0   ; cuadros que lleva en el aire
	cp 014h		;5aa3   ; cuadros que lleva en el aire: 0x14?
	ret c			;5aa5   ; sale de acaba_el_salto si es menor (cuadros que lleva en el aire)
	ld (ix+003h),005h		;5aa6   ; estado: 5
	pop hl			;5aaa   ; saca HL, que se guardo antes de llegar aqui
	jp h_le_dan		;5aab   ; le han dado
pon_en_juego:		; Mira que cosas del nivel caen en la ventana y crea sus fichas
	ld de,00012h		;5aae   ; lo que se multiplica: 0x0012
	call multiplica		;5ab1   ; HL = A x DE
	ex de,hl			;5ab4   ; HL pasa a DE: HL = A x DE
	ld ix,08eb4h		;5ab5   ; la ficha del heroe
	add ix,de		;5ab9   ; IX, 18 mas: a lo que sigue
	ld iy,(076c3h)		;5abb   ; la lista de cosas del nivel
	ld hl,(076c5h)		;5abf   ; la lista viva del nivel
pon_en_juego_1:
	ld a,(iy+000h)		;5ac2   ; tipo de la cosa
	cp 0ffh		;5ac5   ; es 0xFF? (tipo de la cosa)
	jr z,pon_en_juego_6		;5ac7   ; si: adelante, a 0x5B2C
	push hl			;5ac9   ; guarda HL mientras llama a datos_de_tipo_l y cae_en_ventana
	push iy		;5aca   ; guarda IY mientras llama a datos_de_tipo_l
	ld l,a			;5acc   ; tipo de la cosa, a L
	call datos_de_tipo_l		;5acd   ; lo mismo, del tipo L
	cp 0ffh		;5ad0   ; es 0xFF? (lo mismo, del tipo L)
	jr z,pon_en_juego_3		;5ad2   ; si: adelante, a 0x5AFB: pone la marca: viva
	exx			;5ad4   ; cambia al otro juego de registros: Y de la cosa
	ld b,a			;5ad5
	ld c,(iy+001h)		;5ad6   ; Y de la cosa
	exx			;5ad9   ; vuelve a los de antes: Y de la cosa
	pop iy		;5ada   ; IY otra vez: Y de la cosa
	ld e,(iy+001h)		;5adc   ; Y de la cosa
	ld d,(iy+002h)		;5adf   ; Y de la cosa, byte alto
	ld l,(iy+003h)		;5ae2   ; X de la cosa
	ld h,(iy+004h)		;5ae5   ; X de la cosa, byte alto
	call cae_en_ventana		;5ae8   ; acarreo si el rectangulo cae en alguna ventana
	pop hl			;5aeb   ; HL otra vez: pasa la cosa a la lista viva del nivel
	jr nc,pon_en_juego_2		;5aec   ; no: adelante, a 0x5AF5: marca de donde ha salido
	ld a,040h		;5aee
	call copia_al_nivel		;5af0   ; pasa la cosa a la lista viva del nivel
	jr pon_en_juego_5		;5af3   ; adelante, a 0x5B25
pon_en_juego_2:
	xor a			;5af5   ; A a cero, para marca de donde ha salido
	call apunta_ficha		;5af6   ; marca de donde ha salido
	jr pon_en_juego_4		;5af9   ; adelante, a 0x5AFE: pone la marca: viva
pon_en_juego_3:
	pop iy		;5afb   ; saca IY, que se guardo antes de llegar aqui
	pop hl			;5afd   ; saca HL, que se guardo antes de llegar aqui
pon_en_juego_4:
	set 7,(ix+000h)		;5afe   ; pone la marca: viva
	ld a,(iy+000h)		;5b02   ; tipo de la cosa
	ld (ix+00bh),a		;5b05   ; guarda tipo
	ld a,(iy+001h)		;5b08   ; Y de la cosa
	ld (ix+00ch),a		;5b0b   ; guarda Y
	ld a,(iy+002h)		;5b0e   ; Y de la cosa, byte alto
	ld (ix+00dh),a		;5b11   ; guarda Y, byte alto
	ld a,(iy+003h)		;5b14   ; X de la cosa
	ld (ix+00eh),a		;5b17   ; guarda X
	ld a,(iy+004h)		;5b1a   ; X de la cosa, byte alto
	ld (ix+00fh),a		;5b1d   ; guarda X, byte alto
	ld de,00012h		;5b20   ; 18: para sumarlo
	add ix,de		;5b23   ; IX, 18 mas: a lo que sigue
pon_en_juego_5:
	ld de,00005h		;5b25   ; 5: para sumarlo
	add iy,de		;5b28   ; IY, 5 mas: a lo que sigue
	jr pon_en_juego_1		;5b2a   ; atras, a 0x5AC2: tipo de la cosa
pon_en_juego_6:
	ld (hl),0ffh		;5b2c   ; 0xFF, en la lista viva del nivel
	ret			;5b2e   ; fin de pon_en_juego
apunta_ficha:		; Marca de donde ha salido
	set 0,(ix+000h)		;5b2f   ; pone la marca: sale de la lista del nivel
	ld (ix+010h),l		;5b33   ; guarda su sitio en la lista del nivel
	ld (ix+011h),h		;5b36   ; guarda su sitio en la lista, byte alto
copia_al_nivel:		; Pasa la cosa a la lista viva del nivel
	set 7,a		;5b39   ; pone el bit 7 de A
	ld (hl),a			;5b3b   ; lo guarda donde apunta HL
	inc hl			;5b3c   ; HL al byte siguiente, para la proxima
	exx			;5b3d   ; cambia al otro juego de registros
	ld a,b			;5b3e
	exx			;5b3f   ; vuelve a los de antes
	ld (hl),a			;5b40   ; lo guarda donde apunta HL
	inc hl			;5b41   ; HL al byte siguiente, para la proxima
	exx			;5b42   ; cambia al otro juego de registros
	ld a,c			;5b43
	exx			;5b44   ; vuelve a los de antes
	ld (hl),a			;5b45   ; lo guarda donde apunta HL
	inc hl			;5b46   ; HL al byte siguiente, para la proxima
	ex de,hl			;5b47   ; HL pasa a DE, y al reves
	push iy		;5b48   ; IY pasa a HL
	pop hl			;5b4a   ; y ya esta en HL
	ld bc,00005h		;5b4b   ; 5 bytes
	ldir		;5b4e   ; copia BC bytes de HL a DE
	ex de,hl			;5b50   ; HL pasa a DE, y al reves
	ret			;5b51   ; fin de copia_al_nivel
esta_en_ventana:		; Acarreo si la ficha cae en alguna ventana
	ld l,(ix+00eh)		;5b52   ; X
	ld h,(ix+00fh)		;5b55   ; X, byte alto
	ld e,(ix+00ch)		;5b58   ; Y
	ld d,(ix+00dh)		;5b5b   ; Y, byte alto
	exx			;5b5e   ; cambia al otro juego de registros: marcas
	ld b,(iy+000h)		;5b5f   ; marcas
	ld c,(iy+001h)		;5b62   ; marcas de lado y suelo
	exx			;5b65   ; vuelve a los de antes: las ventanas del nivel
cae_en_ventana:		; Acarreo si el rectangulo cae en alguna ventana
	push ix		;5b66   ; guarda IX: el bucle lo gasta
	ld ix,(076abh)		;5b68   ; las ventanas del nivel
	ld b,(ix+000h)		;5b6c   ; cuantas ventanas, o hacia donde no corre
	res 7,b		;5b6f   ; quita el bit 7 de cuantas ventanas, o hacia donde no corre
	inc ix		;5b71   ; IX al byte siguiente: mira el bit 0
	bit 0,(ix+000h)		;5b73   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,cae_en_ventana_1		;5b77   ; si: adelante, a 0x5B7A
	inc b			;5b79   ; cuantas ventanas, o hacia donde no corre + 1
cae_en_ventana_1:
	push bc			;5b7a   ; guarda BC: hace falta para otra cosa
	push hl			;5b7b   ; guarda HL: hace falta para otra cosa
	push de			;5b7c   ; guarda DE: hace falta para otra cosa (columna de la ventana)
	push de			;5b7d   ; guarda DE, que saldra en HL
	exx			;5b7e   ; cambia al otro juego de registros: columna de la ventana
	ld a,b			;5b7f   ; cuantas ventanas, o hacia donde no corre, a A
	exx			;5b80   ; vuelve a los de antes: columna de la ventana
	ld e,(ix+005h)		;5b81   ; columna de la ventana
	ld d,(ix+006h)		;5b84   ; columna, byte alto
	ld c,(ix+013h)		;5b87   ; ancho, en medias losetas
	ld b,000h		;5b8a
	call su_sitio_en_el_nivel_1		;5b8c   ; acarreo si se cortan dos tramos
	pop hl			;5b8f   ; HL, con lo que habia en DE
	jr c,cae_en_ventana_2		;5b90   ; si: adelante, a 0x5BA9
	exx			;5b92   ; cambia al otro juego de registros: fila de la ventana
	ld a,c			;5b93
	exx			;5b94   ; vuelve a los de antes: fila de la ventana
	ld e,(ix+007h)		;5b95   ; fila de la ventana
	ld d,(ix+008h)		;5b98   ; fila, byte alto
	ld c,(ix+014h)		;5b9b   ; alto, en puntos
	srl c		;5b9e   ; entre 4: alto, en puntos
	srl c		;5ba0   ; entre 4: alto, en puntos
	ld b,000h		;5ba2
	call su_sitio_en_el_nivel_1		;5ba4   ; acarreo si se cortan dos tramos
	jr nc,cae_en_ventana_3		;5ba7   ; no: adelante, a 0x5BB7
cae_en_ventana_2:
	ld de,00015h		;5ba9   ; 21: para sumarlo
	add ix,de		;5bac   ; IX, 21 mas: a lo que sigue
	pop de			;5bae   ; DE otra vez, como en 0x5B7C
	pop hl			;5baf   ; HL otra vez, como en 0x5B7B
	pop bc			;5bb0   ; BC otra vez, como en 0x5B7A
	djnz cae_en_ventana_1		;5bb1   ; repite desde 0x5B7A, B vueltas
	pop ix		;5bb3   ; IX otra vez, como en 0x5B66
	scf			;5bb5   ; acarreo: cae_en_ventana dice que no
	ret			;5bb6   ; sale con acarreo de cae_en_ventana
cae_en_ventana_3:
	pop de			;5bb7   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;5bb8   ; saca HL, que se guardo antes de llegar aqui
	pop bc			;5bb9   ; saca BC, que se guardo antes de llegar aqui
	pop ix		;5bba   ; saca IX, que se guardo antes de llegar aqui
	or a			;5bbc   ; sin acarreo; Z si A es cero
	ret			;5bbd   ; fin de cae_en_ventana
sale_de_la_ventana:		; Quita la ficha y guarda donde se ha quedado
	push ix		;5bbe   ; IX pasa a IX
	pop ix		;5bc0   ; y ya esta en IX
	bit 1,(ix+000h)		;5bc2   ; no se guarda al salir?
	jr z,sale_de_la_ventana_1		;5bc6   ; no: adelante, a 0x5BD3: HL, de donde ha salido en la lista
	set 2,(ix+000h)		;5bc8   ; pone la marca: hay que quitarla
	call su_sitio_en_el_nivel		;5bcc   ; HL, de donde ha salido en la lista
	ret z			;5bcf   ; sale de sale_de_la_ventana si su_sitio_en_el_nivel vuelve con Z
	ld (hl),000h		;5bd0
	ret			;5bd2   ; fin de sale_de_la_ventana
sale_de_la_ventana_1:
	call su_sitio_en_el_nivel		;5bd3   ; HL, de donde ha salido en la lista
	ret z			;5bd6   ; sale de sale_de_la_ventana si su_sitio_en_el_nivel vuelve con Z
	push hl			;5bd7   ; HL pasa a IY
	pop iy		;5bd8   ; y ya esta en IY
	set 6,(iy+000h)		;5bda   ; pone el bit 6: marcas en la lista
	set 2,(ix+000h)		;5bde   ; pone la marca: hay que quitarla
	bit 3,(ix+000h)		;5be2   ; se queda donde estaba?
	ret nz			;5be6   ; si: sale de sale_de_la_ventana
	ld a,(ix+00bh)		;5be7   ; tipo
	ld (iy+003h),a		;5bea   ; guarda tipo
	ld l,(ix+00ch)		;5bed   ; Y
	ld h,(ix+00dh)		;5bf0   ; Y, byte alto
	ld (iy+004h),l		;5bf3   ; guarda Y
	ld (iy+005h),h		;5bf6   ; guarda Y, byte alto
	ld l,(ix+00eh)		;5bf9   ; X
	ld h,(ix+00fh)		;5bfc   ; X, byte alto
	ld (iy+006h),l		;5bff   ; guarda X
	ld (iy+007h),h		;5c02   ; guarda X, byte alto
	ret			;5c05   ; fin de sale_de_la_ventana
su_sitio_en_el_nivel:		; HL, de donde ha salido en la lista; Z si de ningun sitio
	ld l,(ix+010h)		;5c06   ; su sitio en la lista del nivel
	ld h,(ix+011h)		;5c09   ; su sitio en la lista, byte alto
	ld a,l			;5c0c   ; su sitio en la lista del nivel, a A
	or h			;5c0d   ; su sitio en la lista del nivel, junto con su sitio en la lista, byte alto
	ret z			;5c0e   ; sale de su_sitio_en_el_nivel si es cero
	bit 0,(ix+000h)		;5c0f   ; sale de la lista del nivel?
	ret			;5c13   ; fin de su_sitio_en_el_nivel
su_sitio_en_el_nivel_1:
	ex de,hl			;5c14   ; HL pasa a DE, y al reves
	srl d		;5c15   ; D: entre 2
	rr e		;5c17   ; E: a la derecha, con el acarreo
	srl d		;5c19   ; D: entre 2
	rr e		;5c1b   ; E: a la derecha, con el acarreo
	add hl,hl			;5c1d   ; HL x 2, y ya esta
	push hl			;5c1e   ; guarda HL: hace falta para otra cosa
	push de			;5c1f   ; guarda DE, que saldra en BC
	ld e,a			;5c20
	ld d,000h		;5c21   ; D a cero: solo cuenta E
	add hl,de			;5c23   ; HL + DE
	add hl,bc			;5c24   ; HL + BC
	pop bc			;5c25   ; BC, con lo que habia en DE
	sbc hl,bc		;5c26   ; HL - BC
	pop hl			;5c28   ; HL otra vez, como en 0x5C1E
	ret c			;5c29   ; sale de su_sitio_en_el_nivel si hay acarreo
	jr z,su_sitio_en_el_nivel_2		;5c2a   ; si: adelante, a 0x5C32
	sbc hl,de		;5c2c   ; HL - DE
	jr c,su_sitio_en_el_nivel_2		;5c2e   ; si: adelante, a 0x5C32
	sbc hl,bc		;5c30   ; HL - BC
su_sitio_en_el_nivel_2:
	ccf			;5c32   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;5c33   ; sale con el acarreo del reves de su_sitio_en_el_nivel
datos_del_tipo:		; IY, los ocho bytes de su tipo
	ld l,(ix+00bh)		;5c34   ; tipo
datos_de_tipo_l:		; Lo mismo, del tipo L
	ld h,000h		;5c37   ; H a cero, para multiplicar solo L
	add hl,hl			;5c39   ; HL x 2, y quedan 2
	add hl,hl			;5c3a   ; HL x 2, y quedan 1
	add hl,hl			;5c3b   ; HL x 2, y ya esta
	ld iy,064cfh		;5c3c   ; los 33 tipos
	ex de,hl			;5c40   ; HL pasa a DE: los 33 tipos
	add iy,de		;5c41   ; IY + DE
	ld a,(iy+000h)		;5c43   ; marcas en la lista
	ret			;5c46   ; fin de datos_de_tipo_l
vuelve_a_poner:		; Vuelve a crear los que se quedaron fuera y entran otra vez
	ld iy,(076c5h)		;5c47   ; la lista viva del nivel
vuelve_a_poner_1:
	ld a,(iy+000h)		;5c4b   ; marcas en la lista
	or a			;5c4e   ; marcas en la lista: es cero?
	jr z,vuelve_a_poner_3		;5c4f   ; si: adelante, a 0x5CA4
	cp 0ffh		;5c51   ; es 0xFF?
	ret z			;5c53   ; sale de vuelve_a_poner si es igual
	bit 5,a		;5c54   ; bit 5 de marcas en la lista?
	jr z,vuelve_a_poner_2		;5c56   ; no: adelante, a 0x5C67: acarreo si la cosa de la lista cae
	call cosa_en_ventana		;5c58   ; acarreo si la cosa de la lista cae en la ventana
	jr nc,vuelve_a_poner_3		;5c5b   ; no: adelante, a 0x5CA4
	res 5,(iy+000h)		;5c5d   ; quita el bit 5: marcas en la lista
	set 6,(iy+000h)		;5c61   ; pone el bit 6: marcas en la lista
	jr vuelve_a_poner_3		;5c65   ; adelante, a 0x5CA4
vuelve_a_poner_2:
	bit 6,a		;5c67   ; bit 6 de marcas en la lista?
	jr z,vuelve_a_poner_3		;5c69   ; no: adelante, a 0x5CA4
	call cosa_en_ventana		;5c6b   ; acarreo si la cosa de la lista cae en la ventana
	jr c,vuelve_a_poner_3		;5c6e   ; si: adelante, a 0x5CA4
	call busca_hueco		;5c70   ; IX, una ficha libre de las siete
	jr c,vuelve_a_poner_3		;5c73   ; si: adelante, a 0x5CA4
	set 0,(ix+000h)		;5c75   ; pone la marca: sale de la lista del nivel
	ld a,(iy+003h)		;5c79   ; tipo
	ld (ix+00bh),a		;5c7c   ; guarda tipo
	ld l,(iy+004h)		;5c7f   ; Y
	ld h,(iy+005h)		;5c82   ; Y, byte alto
	ld (ix+00ch),l		;5c85   ; guarda Y
	ld (ix+00dh),h		;5c88   ; guarda Y, byte alto
	ld l,(iy+006h)		;5c8b   ; X
	ld h,(iy+007h)		;5c8e   ; X, byte alto
	ld (ix+00eh),l		;5c91   ; guarda X
	ld (ix+00fh),h		;5c94   ; guarda X, byte alto
	push iy		;5c97   ; IY pasa a HL
	pop hl			;5c99   ; y ya esta en HL
	ld (ix+010h),l		;5c9a   ; guarda su sitio en la lista del nivel
	ld (ix+011h),h		;5c9d   ; guarda su sitio en la lista, byte alto
	res 6,(iy+000h)		;5ca0   ; quita el bit 6: marcas en la lista
vuelve_a_poner_3:
	ld bc,00008h		;5ca4   ; 8: para sumarlo
	add iy,bc		;5ca7   ; IY, 8 mas: a lo que sigue
	jr vuelve_a_poner_1		;5ca9   ; atras, a 0x5C4B: marcas en la lista
cosa_en_ventana:		; Acarreo si la cosa de la lista cae en la ventana
	exx			;5cab   ; cambia al otro juego de registros: alto
	ld b,(iy+001h)		;5cac   ; alto
	ld c,(iy+002h)		;5caf   ; ancho
	exx			;5cb2   ; vuelve a los de antes: X
	ld l,(iy+006h)		;5cb3   ; X
	ld h,(iy+007h)		;5cb6   ; X, byte alto
	ld e,(iy+004h)		;5cb9   ; Y
	ld d,(iy+005h)		;5cbc   ; Y, byte alto
	jp cae_en_ventana		;5cbf   ; acarreo si el rectangulo cae en alguna ventana
busca_hueco:		; IX, una ficha libre de las siete; acarreo si no hay
	ld ix,08f20h		;5cc2   ; las fichas de los que nacen
	ld de,00012h		;5cc6
	ld b,019h		;5cc9   ; 25 vueltas
busca_hueco_1:
	bit 7,(ix+000h)		;5ccb   ; viva?
	jr nz,busca_hueco_3		;5ccf   ; si: adelante, a 0x5CE4
	push ix		;5cd1   ; IX pasa a HL
	pop hl			;5cd3   ; y ya esta en HL
	ld (hl),000h		;5cd4
	ld d,h			;5cd6
	ld e,l			;5cd7
	inc de			;5cd8   ; DE al byte siguiente, para la proxima
	ld bc,00011h		;5cd9   ; 17 bytes
	ldir		;5cdc   ; copia BC bytes de HL a DE
	set 7,(ix+000h)		;5cde   ; pone la marca: viva
	or a			;5ce2   ; sin acarreo; Z si A es cero
	ret			;5ce3   ; fin de busca_hueco
busca_hueco_3:
	add ix,de		;5ce4   ; IX + DE
	djnz busca_hueco_1		;5ce6   ; repite desde 0x5CCB, 25 vueltas: viva
	scf			;5ce8   ; acarreo: busca_hueco dice que no
	ret			;5ce9   ; sale con acarreo de busca_hueco
multiplica:		; HL = A x DE
	push bc			;5cea   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;5ceb   ; 0: a lo que se suma
	ld b,008h		;5cee   ; 8 vueltas
multiplica_1:
	rra			;5cf0   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,multiplica_2		;5cf1   ; no: adelante, a 0x5CF4
	add hl,de			;5cf3   ; 0: a lo que se suma + DE
multiplica_2:
	rl e		;5cf4   ; E: a la izquierda, con el acarreo
	rl d		;5cf6   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;5cf8   ; repite desde 0x5CF0, 8 vueltas
	pop bc			;5cfa   ; BC otra vez, como en 0x5CEA
	ret			;5cfb   ; fin de multiplica
azar:		; Un numero al azar en A
	push hl			;5cfc   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	push de			;5cfd   ; guarda DE: hace falta para otra cosa (la semilla del azar)
	ld de,(08da9h)		;5cfe   ; la semilla del azar
	ld h,e			;5d02   ; la semilla del azar, byte bajo, a H
	ld l,0fdh		;5d03
	ld a,d			;5d05   ; la semilla del azar, byte alto, a A
	sbc hl,de		;5d06   ; HL - la semilla del azar
	sbc a,000h		;5d08   ; la semilla del azar, byte alto - 0, con el acarreo
	sbc hl,de		;5d0a   ; HL - la semilla del azar
	sbc a,000h		;5d0c   ; la semilla del azar, byte alto - 0, con el acarreo
	ld e,a			;5d0e   ; la semilla del azar, byte alto, a E
	ld d,000h		;5d0f
	sbc hl,de		;5d11   ; HL - DE
	jr nc,azar_1		;5d13   ; no: adelante, a 0x5D16: la semilla del azar
	inc hl			;5d15   ; HL al byte siguiente, para la proxima
azar_1:
	ld (08da9h),hl		;5d16   ; guarda la semilla del azar
	ld a,l			;5d19
	pop de			;5d1a   ; DE otra vez, como en 0x5CFD
	pop hl			;5d1b   ; HL otra vez, como en 0x5CFC
	ret			;5d1c   ; fin de azar
mezcla_azar:		; Un paso de la cuenta del azar
	inc b			;5d1d
	ld a,(ix+00ah)		;5d1e   ; postura
	cp c			;5d21   ; postura, contra C
	jr c,empieza_postura		;5d22   ; si: pone la primera postura
	cp b			;5d24   ; postura, contra B
	jr c,empieza_postura_1		;5d25   ; si: adelante, a 0x5D2F: cuadros de esta postura
empieza_postura:		; Pone la primera postura
	ld (ix+00ah),c		;5d27   ; guarda postura
	xor a			;5d2a   ; A a cero, para cuadros de esta postura
	ld (ix+004h),a		;5d2b   ; guarda cuadros de esta postura
	ret			;5d2e   ; fin de empieza_postura
empieza_postura_1:
	ld a,(ix+004h)		;5d2f   ; cuadros de esta postura
	cp e			;5d32   ; cuadros de esta postura, contra E
	jr nc,empieza_postura_2		;5d33   ; no: adelante, a 0x5D3A: postura
	inc (ix+004h)		;5d35   ; cuadros de esta postura, uno mas
	xor a			;5d38   ; A a cero y Z
	ret			;5d39   ; sale con A a cero y Z de empieza_postura
empieza_postura_2:
	ld a,(ix+00ah)		;5d3a   ; postura
	inc a			;5d3d   ; postura + 1
	cp b			;5d3e   ; postura, contra B
	jr nc,empieza_postura_3		;5d3f   ; no: adelante, a 0x5D4A: postura
	ld (ix+00ah),a		;5d41   ; guarda postura
	xor a			;5d44   ; A a cero, para cuadros de esta postura
	ld (ix+004h),a		;5d45   ; guarda cuadros de esta postura
	scf			;5d48   ; acarreo: empieza_postura dice que no
	ret			;5d49   ; sale con acarreo de empieza_postura
empieza_postura_3:
	dec b			;5d4a
	ld a,b			;5d4b
	ld (ix+00ah),c		;5d4c   ; guarda postura
	ld (ix+004h),000h		;5d4f   ; cuadros de esta postura, a cero
	scf			;5d53   ; acarreo: empieza_postura dice que no
	ret			;5d54   ; sale con acarreo de empieza_postura
lado_del_heroe:		; Acarreo segun a que lado esta el heroe
	ld hl,(08ec2h)		;5d55   ; la X del heroe
	ld e,(ix+00eh)		;5d58   ; X
	ld d,(ix+00fh)		;5d5b   ; X, byte alto
resta_x:		; Compara HL y DE
	or a			;5d5e   ; sin acarreo, para restar bien
	sbc hl,de		;5d5f   ; HL - DE
	ret nc			;5d61   ; sale de resta_x si no hay acarreo
	ex de,hl			;5d62   ; HL pasa a DE: la X del heroe
	ld hl,00000h		;5d63
	or a			;5d66   ; sin acarreo, para restar bien
	sbc hl,de		;5d67   ; HL - DE
	ret			;5d69   ; fin de resta_x
resta_y:		; Lo mismo con la Y del heroe
	ld hl,(08ec0h)		;5d6a   ; la Y del heroe
	ld e,(ix+00ch)		;5d6d   ; Y
	ld d,(ix+00dh)		;5d70   ; Y, byte alto
	jp resta_x		;5d73   ; compara HL y DE
va_hacia_el_heroe:		; Velocidad hacia el heroe; nadie la llama
	ld c,0feh		;5d76
	set 2,(ix+001h)		;5d78   ; pone la marca: mira a la izquierda
	call lado_del_heroe		;5d7c   ; acarreo segun a que lado esta el heroe
	jr c,va_hacia_el_heroe_1		;5d7f   ; si: adelante, a 0x5D87: velocidad en X
	ld c,002h		;5d81   ; 2, para velocidad en X
	res 2,(ix+001h)		;5d83   ; quita la marca: mira a la izquierda
va_hacia_el_heroe_1:
	ld (ix+008h),c		;5d87   ; guarda velocidad en X
	ld (ix+009h),000h		;5d8a   ; velocidad en Y, a cero
	call resta_y		;5d8e   ; lo mismo con la Y del heroe
	ret z			;5d91   ; sale de va_hacia_el_heroe si resta_y vuelve con Z
	push af			;5d92   ; guarda A y banderas: hace falta para otra cosa
	srl a		;5d93   ; entre 16: lo mismo con la Y del heroe
	srl a		;5d95   ; entre 16: lo mismo con la Y del heroe
	srl a		;5d97   ; entre 16: lo mismo con la Y del heroe
	srl a		;5d99   ; entre 16: lo mismo con la Y del heroe
	or 001h		;5d9b   ; A, con los bits de 1 puestos
	ld c,a			;5d9d
	ld (ix+009h),a		;5d9e   ; guarda velocidad en Y
	pop af			;5da1   ; A y banderas otra vez: velocidad en Y
	ret nc			;5da2   ; sale de va_hacia_el_heroe si no hay acarreo: velocidad en Y
	ld a,c			;5da3
	neg		;5da4   ; A, con el signo cambiado
	ld (ix+009h),a		;5da6   ; guarda velocidad en Y
	ret			;5da9   ; fin de va_hacia_el_heroe
toca_por_x:		; Acarreo si se tocan a lo ancho; nadie la llama
	ld l,(ix+00eh)		;5daa   ; X
	ld h,(ix+00fh)		;5dad   ; X, byte alto
	ld e,a			;5db0
	ld d,000h		;5db1   ; D a cero: solo cuenta E
	add hl,de			;5db3   ; HL + DE
	ld e,(iy+00eh)		;5db4   ; X
	ld d,(iy+00fh)		;5db7   ; X, byte alto
	sbc hl,de		;5dba   ; HL - DE
	jr c,toca_por_x_1		;5dbc   ; si: adelante, a 0x5DCA
	ld l,c			;5dbe
	ld h,000h		;5dbf
	add hl,de			;5dc1   ; HL + DE
	ld e,(ix+00eh)		;5dc2   ; X
	ld d,(ix+00fh)		;5dc5   ; X, byte alto
	sbc hl,de		;5dc8   ; HL - DE
toca_por_x_1:
	ccf			;5dca   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;5dcb   ; sale con el acarreo del reves de toca_por_x
se_solapan:		; Acarreo si se cortan dos tramos de un byte
	ld l,(ix+00ch)		;5dcc   ; Y
	ld h,(ix+00dh)		;5dcf   ; Y, byte alto
	ld e,a			;5dd2   ; alto del primero, a E
	ld d,000h		;5dd3   ; D a cero: solo cuenta E
	add hl,de			;5dd5   ; HL + DE
	ld e,(iy+00ch)		;5dd6   ; Y
	ld d,(iy+00dh)		;5dd9   ; Y, byte alto
	sbc hl,de		;5ddc   ; HL - DE
	jr c,se_solapan_1		;5dde   ; si: adelante, a 0x5DEC
	ld l,c			;5de0   ; alto y ancho, byte bajo, a L
	ld h,000h		;5de1
	add hl,de			;5de3   ; HL + DE
	ld e,(ix+00ch)		;5de4   ; Y
	ld d,(ix+00dh)		;5de7   ; Y, byte alto
	sbc hl,de		;5dea   ; HL - DE
se_solapan_1:
	ccf			;5dec   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;5ded   ; sale con el acarreo del reves de se_solapan
tamano_del_tipo:		; Ancho y alto del tipo
	ld l,(ix+00bh)		;5dee   ; tipo
	ld h,000h		;5df1   ; H a cero, para multiplicar solo L
	add hl,hl			;5df3   ; x 2: tipo
	ld de,067abh		;5df4   ; alto y ancho para chocar de cada tipo
	add hl,de			;5df7   ; HL + alto y ancho para chocar de cada tipo
	ld a,(hl)			;5df8   ; lee el byte que toca: alto del que se mira
	ld (08db2h),a		;5df9   ; guarda alto del que se mira
	inc hl			;5dfc   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5dfd   ; lee el byte que toca: ancho del que se mira
	ld (08db3h),a		;5dfe   ; guarda ancho del que se mira
	ret			;5e01   ; fin de tamano_del_tipo
cabe:		; Mira si cabe entre dos topes; nadie la llama
	ld a,c			;5e02
	cp h			;5e03
	jr c,cabe_1		;5e04   ; si: adelante, a 0x5E08
	ld a,l			;5e06
	cp b			;5e07
cabe_1:
	ccf			;5e08   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;5e09   ; sale con el acarreo del reves de cabe
tamano_a_bc:		; Lo mismo, en BC
	push iy		;5e0a   ; guarda IY, que saldra en HL
	exx			;5e0c   ; cambia al otro juego de registros
	pop hl			;5e0d   ; HL, con lo que habia en IY
	ld (hl),000h		;5e0e
	ld d,h			;5e10
	ld e,l			;5e11
	inc de			;5e12   ; DE al byte siguiente, para la proxima
	ld bc,00011h		;5e13   ; 17 bytes
	ldir		;5e16   ; copia BC bytes de HL a DE
	exx			;5e18   ; vuelve a los de antes: pone la marca: viva
	set 7,(iy+000h)		;5e19   ; pone la marca: viva
	ret			;5e1d   ; fin de tamano_a_bc
crea_ficha:		; Llena la ficha IY con los datos de HL
	call tamano_a_bc		;5e1e   ; lo mismo, en BC
	ld c,(hl)			;5e21
	call con_signo		;5e22   ; BC, C con su signo
	ld e,(ix+00ch)		;5e25   ; Y
	ld d,(ix+00dh)		;5e28   ; Y, byte alto
	ex de,hl			;5e2b   ; HL pasa a DE: Y, byte alto
	add hl,bc			;5e2c   ; HL + el numero con signo
	ex de,hl			;5e2d   ; HL pasa a DE, y al reves
	ld (iy+00ch),e		;5e2e   ; guarda Y
	ld (iy+00dh),d		;5e31   ; guarda Y, byte alto
	ld e,(ix+00eh)		;5e34   ; X
	ld d,(ix+00fh)		;5e37   ; X, byte alto
	inc hl			;5e3a   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;5e3b
	call con_signo		;5e3c   ; BC, C con su signo
	ex de,hl			;5e3f   ; HL pasa a DE: BC, C con su signo
	add hl,bc			;5e40   ; HL + el numero con signo
	ex de,hl			;5e41   ; HL pasa a DE, y al reves
	ld (iy+00eh),e		;5e42   ; guarda X
	ld (iy+00fh),d		;5e45   ; guarda X, byte alto
	inc hl			;5e48   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5e49   ; lee el byte que toca: velocidad en Y
	ld (iy+009h),a		;5e4a   ; guarda velocidad en Y
	inc hl			;5e4d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5e4e   ; lee el byte que toca: velocidad en X
	ld (iy+008h),a		;5e4f   ; guarda velocidad en X
	set 2,(iy+001h)		;5e52   ; pone la marca: mira a la izquierda
	bit 7,a		;5e56   ; bit 7 de A?
	jr nz,crea_ficha_1		;5e58   ; si: adelante, a 0x5E5E: tipo
	res 2,(iy+001h)		;5e5a   ; quita la marca: mira a la izquierda
crea_ficha_1:
	inc hl			;5e5e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5e5f   ; lee el byte que toca: tipo
	ld (iy+00bh),a		;5e60   ; guarda tipo
	inc hl			;5e63   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5e64   ; lee el byte que toca: postura
	ld (iy+00ah),a		;5e65   ; guarda postura
	ret			;5e68   ; fin de crea_ficha
busca_hueco_2:		; Un hueco entre las ultimas fichas; nadie la llama
	ld iy,08f20h		;5e69   ; las fichas de los que nacen
	ld b,019h		;5e6d   ; 25 vueltas
donde_nace:		; El sitio donde sale, segun quien lo suelta
	ld de,00012h		;5e6f   ; 18: para sumarlo
	or a			;5e72   ; sin acarreo
donde_nace_1:
	bit 7,(iy+000h)		;5e73   ; viva?
	ret z			;5e77   ; no: sale de donde_nace
	add iy,de		;5e78   ; IY, 18 mas: a lo que sigue
	djnz donde_nace_1		;5e7a   ; repite desde 0x5E73, 25 vueltas: viva
	scf			;5e7c   ; acarreo: donde_nace dice que no
	ret			;5e7d   ; sale con acarreo de donde_nace
suelta_algo:		; Crea una ficha en un hueco de los que hay desde IY
	call donde_nace		;5e7e   ; el sitio donde sale, segun quien lo suelta
	ret c			;5e81   ; sale de suelta_algo si donde_nace vuelve con C
	call crea_ficha		;5e82   ; llena la ficha IY con los datos de HL
	set 2,(iy+001h)		;5e85   ; pone la marca: mira a la izquierda
	call lado_del_heroe		;5e89   ; acarreo segun a que lado esta el heroe
	jr c,suelta_algo_1		;5e8c   ; si: adelante, a 0x5E92
	res 2,(iy+001h)		;5e8e   ; quita la marca: mira a la izquierda
suelta_algo_1:
	or a			;5e92   ; sin acarreo; Z si A es cero
	ret			;5e93   ; fin de suelta_algo
hay_uno_asi:		; Acarreo si no hay ninguno de ese tipo
	ld de,00012h		;5e94   ; 18: para sumarlo
hay_uno_asi_1:
	bit 7,(iy+000h)		;5e97   ; viva?
	jr z,hay_uno_asi_2		;5e9b   ; no: adelante, a 0x5EA1
	cp (iy+00bh)		;5e9d   ; tipo
	ret z			;5ea0   ; sale de hay_uno_asi si es igual (tipo)
hay_uno_asi_2:
	add iy,de		;5ea1   ; IY, 18 mas: a lo que sigue
	djnz hay_uno_asi_1		;5ea3   ; repite desde 0x5E97, B vueltas: viva
	scf			;5ea5   ; acarreo: hay_uno_asi dice que no
	ret			;5ea6   ; sale con acarreo de hay_uno_asi
persigue:		; Va hacia el heroe a su altura; nadie la llama
	ld (ix+008h),000h		;5ea7   ; velocidad en X, a cero
	call lado_del_heroe		;5eab   ; acarreo segun a que lado esta el heroe
	ex af,af'			;5eae   ; guarda A en el otro juego
	ld de,0000ah		;5eaf   ; 10: para restarlo
	or a			;5eb2   ; sin acarreo, para restar bien
	sbc hl,de		;5eb3   ; HL - 10: para restarlo
	jr c,persigue_2		;5eb5   ; si: adelante, a 0x5ECC: velocidad en Y, a cero
	ex af,af'			;5eb7   ; recupera el A guardado: velocidad en X:
	jr nc,persigue_1		;5eb8   ; no: adelante, a 0x5EC4: quita la marca: mira a la izquierda
	ld (ix+008h),0ffh		;5eba   ; velocidad en X: 0xFF
	set 2,(ix+001h)		;5ebe   ; pone la marca: mira a la izquierda
	jr persigue_2		;5ec2   ; adelante, a 0x5ECC: velocidad en Y, a cero
persigue_1:
	res 2,(ix+001h)		;5ec4   ; quita la marca: mira a la izquierda
	ld (ix+008h),001h		;5ec8   ; velocidad en X: 1
persigue_2:
	ld (ix+009h),000h		;5ecc   ; velocidad en Y, a cero
	call resta_y		;5ed0   ; lo mismo con la Y del heroe
	jr nc,persigue_4		;5ed3   ; no: adelante, a 0x5EDA
persigue_3:
	ld (ix+009h),0feh		;5ed5   ; velocidad en Y: 0xFE
	ret			;5ed9   ; fin de persigue
persigue_4:
	ld hl,08ebdh		;5eda
	bit 7,(hl)		;5edd   ; bit 7 de lo que hay en HL?
	ret nz			;5edf   ; sale de persigue si no es cero
	sub 02ah		;5ee0   ; A - 0x2A
	ret z			;5ee2   ; sale de persigue si es cero
	jr c,persigue_3		;5ee3   ; si: atras, a 0x5ED5: velocidad en Y:
	ld (ix+009h),002h		;5ee5   ; velocidad en Y: 2
	ret			;5ee9   ; fin de persigue
a_decimal:		; HL en cinco cifras, en 0x8C67
	or a			;5eea   ; sin acarreo
	ld d,0ffh		;5eeb
	ld bc,02710h		;5eed   ; 10000: para restarlo
a_decimal_1:
	inc d			;5ef0
	sbc hl,bc		;5ef1   ; HL - 10000: para restarlo
	jr nc,a_decimal_1		;5ef3   ; no: atras, a 0x5EF0
	add hl,bc			;5ef5   ; HL + 10000: para restarlo
	or a			;5ef6   ; sin acarreo
	ld bc,003e8h		;5ef7   ; 1000: para restarlo
	ld e,0ffh		;5efa
a_decimal_2:
	inc e			;5efc
	sbc hl,bc		;5efd   ; 10000: para restarlo - 1000: para restarlo
	jr nc,a_decimal_2		;5eff   ; no: atras, a 0x5EFC
	add hl,bc			;5f01   ; 10000: para restarlo + 1000: para restarlo
	push de			;5f02   ; guarda DE: hace falta para otra cosa
	or a			;5f03   ; sin acarreo
	ld de,00064h		;5f04   ; 100: para restarlo
	ld b,0ffh		;5f07
a_decimal_3:
	inc b			;5f09
	sbc hl,de		;5f0a   ; 10000: para restarlo - 100: para restarlo
	jr nc,a_decimal_3		;5f0c   ; no: atras, a 0x5F09
	add hl,de			;5f0e   ; 10000: para restarlo + 100: para restarlo
	or a			;5f0f   ; sin acarreo
	ld de,0000ah		;5f10   ; 10: para restarlo
	ld c,0ffh		;5f13
a_decimal_4:
	inc c			;5f15
	sbc hl,de		;5f16   ; 10000: para restarlo - 10: para restarlo
	jr nc,a_decimal_4		;5f18   ; no: atras, a 0x5F15
	add hl,de			;5f1a   ; 10000: para restarlo + 10: para restarlo
	pop de			;5f1b   ; DE otra vez: el numero, en cinco cifras
	ld ix,08dbbh		;5f1c   ; el numero, en cinco cifras
	ld (ix+000h),d		;5f20   ; guarda marcas
	ld (ix+001h),e		;5f23   ; guarda marcas de lado y suelo
	ld (ix+002h),b		;5f26   ; guarda marcas de orden
	ld (ix+003h),c		;5f29   ; guarda estado
	ld (ix+004h),l		;5f2c   ; guarda cuadros de esta postura
	ld (ix+005h),0ffh		;5f2f   ; cuenta: 0xFF
	ret			;5f33   ; fin de a_decimal
con_signo:		; BC, C con su signo
	ld b,000h		;5f34   ; 0 vueltas
	bit 7,c		;5f36   ; bit 7 de C?
	ret z			;5f38   ; sale de con_signo si es cero: 0 vueltas
	dec b			;5f39   ; 0 vueltas - 1
	ret			;5f3a   ; fin de con_signo
entre_ocho:		; HL entre ocho; nadie la llama
	srl h		;5f3b   ; H: entre 2
	rr l		;5f3d   ; L: a la derecha, con el acarreo
	srl h		;5f3f   ; H: entre 2
	rr l		;5f41   ; L: a la derecha, con el acarreo
	srl h		;5f43   ; H: entre 2
	rr l		;5f45   ; L: a la derecha, con el acarreo
	ret			;5f47   ; fin de entre_ocho
monta_fondo:		; Monta en el mapa las losetas de un trozo del nivel
	ld (08defh),hl		;5f48   ; guarda donde se monta el mapa de losetas
	call borra_trozo		;5f4b   ; deja a cero ese trozo
	call que_pantallas		;5f4e   ; que cuatro pantallas del nivel caen en el trozo
	ld b,004h		;5f51   ; 4 vueltas
	ld ix,08df5h		;5f53   ; donde esta la pantalla de arriba a la izquierda
monta_fondo_1:
	push bc			;5f57   ; guarda BC mientras llama a pon_piezas
	push ix		;5f58   ; guarda IX mientras llama a pon_piezas
	ld l,(ix+000h)		;5f5a   ; marcas
	ld a,(ix+001h)		;5f5d   ; marcas de lado y suelo
	or a			;5f60   ; marcas de lado y suelo: es cero?
	jr z,monta_fondo_2		;5f61   ; si: adelante, a 0x5F88
	ld h,a			;5f63   ; marcas de lado y suelo, a H
	ld a,(ix+006h)		;5f64   ; cuenta de caer
	ld (08de7h),a		;5f67   ; guarda X de la figura, o columna del mapa donde se monta
	ld a,(ix+007h)		;5f6a   ; cuenta propia
	ld (08de9h),a		;5f6d   ; guarda Y de la figura, o fila del mapa donde se monta
	ld a,(hl)			;5f70   ; lee el byte que toca
	inc hl			;5f71   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;5f72
	ld l,a			;5f73
	ld a,(hl)			;5f74   ; lee el byte que toca
	or a			;5f75   ; A es cero?
	jr z,monta_fondo_2		;5f76   ; si: adelante, a 0x5F88
	ld c,(ix+002h)		;5f78   ; marcas de orden
	ld b,(ix+003h)		;5f7b   ; estado
	ld e,(ix+004h)		;5f7e   ; cuadros de esta postura
	ld d,(ix+005h)		;5f81   ; cuenta
	inc hl			;5f84   ; HL al byte siguiente, para la proxima
	call pon_piezas		;5f85   ; las piezas de una pantalla, una a una
monta_fondo_2:
	pop ix		;5f88   ; IX otra vez, como en 0x5F58
	ld bc,00008h		;5f8a   ; 8: para sumarlo
	add ix,bc		;5f8d   ; IX, 8 mas: a lo que sigue
	pop bc			;5f8f   ; BC otra vez, como en 0x5F57
	djnz monta_fondo_1		;5f90   ; repite desde 0x5F57, 4 vueltas: marcas
	ret			;5f92   ; fin de monta_fondo
borra_trozo:		; Deja a cero ese trozo
	push bc			;5f93   ; guarda BC: el bucle lo gasta
	ld a,020h		;5f94   ; 0x20 menos B
	sub b			;5f96   ; 0x20 menos B - B
	ld e,a			;5f97
	ld d,000h		;5f98
	ld a,b			;5f9a
borra_trozo_1:
	ld b,a			;5f9b
borra_trozo_2:
	ld (hl),d			;5f9c
	inc hl			;5f9d   ; HL al byte siguiente, para la proxima
	djnz borra_trozo_2		;5f9e   ; repite desde 0x5F9C, B vueltas
	add hl,de			;5fa0   ; HL + DE
	dec c			;5fa1
	jr nz,borra_trozo_1		;5fa2   ; no: atras, a 0x5F9B
	pop bc			;5fa4   ; BC otra vez, como en 0x5F93
	ret			;5fa5   ; fin de borra_trozo
que_pantallas:		; Que cuatro pantallas del nivel caen en el trozo
	ld hl,(08dd6h)		;5fa6   ; Y de la ventana, en losetas
	ld de,(08ddah)		;5fa9   ; fila del trozo que se monta
	add hl,de			;5fad   ; Y de la ventana, en losetas + fila del trozo que se monta
	ld a,l			;5fae   ; Y de la ventana, en losetas, byte bajo, a A
	and 01fh		;5faf   ; Y de la ventana, en losetas, byte bajo: solo los bits de 0x1F
	ld e,a			;5fb1   ; Y de la ventana, en losetas, byte bajo, a E
	ld (08df8h),a		;5fb2   ; guarda primera fila de la pantalla de arriba a la izquierda
	ld (08e00h),a		;5fb5   ; guarda primera fila de la pantalla de arriba a la derecha
	add a,c			;5fb8   ; Y de la ventana, en losetas, byte bajo + C
	ld (08dfah),a		;5fb9   ; guarda hasta que fila de la pantalla de arriba a la izquierda
	ld (08e02h),a		;5fbc   ; guarda hasta que fila de la pantalla de arriba a la derecha
	ld a,020h		;5fbf   ; 0x20 menos Y de la ventana, en losetas, byte bajo
	sub e			;5fc1   ; 0x20 menos Y de la ventana - Y de la ventana, en losetas, byte bajo
	ld (08e0ch),a		;5fc2   ; guarda fila del mapa donde cae la pantalla de abajo a la izquierda
	ld (08e14h),a		;5fc5   ; guarda fila del mapa donde cae la pantalla de abajo a la derecha
	call entre_32		;5fc8   ; A, HL entre 32
	ld a,(076b1h)		;5fcb   ; pantallas a lo ancho
	ex de,hl			;5fce   ; HL pasa a DE: pantallas a lo ancho
	call multiplica		;5fcf   ; HL = A x DE
	push hl			;5fd2   ; guarda HL, que saldra en DE
	ld hl,(08dd4h)		;5fd3   ; X de la ventana, en losetas
	ld de,(08dd8h)		;5fd6   ; columna del trozo que se monta
	add hl,de			;5fda   ; X de la ventana, en losetas + columna del trozo que se monta
	ld a,l			;5fdb   ; X de la ventana, en losetas, byte bajo, a A
	and 01fh		;5fdc   ; X de la ventana, en losetas, byte bajo: solo los bits de 0x1F
	ld e,a			;5fde   ; X de la ventana, en losetas, byte bajo, a E
	ld (08df7h),a		;5fdf   ; guarda primera columna de la pantalla de arriba a la izquierda
	ld (08e07h),a		;5fe2   ; guarda primera columna de la pantalla de abajo a la izquierda
	add a,b			;5fe5   ; X de la ventana, en losetas, byte bajo + B
	ld (08df9h),a		;5fe6   ; guarda hasta que columna de la pantalla de arriba a la izquierda
	ld (08e09h),a		;5fe9   ; guarda hasta que columna de la pantalla de abajo a la izquierda
	ld a,020h		;5fec   ; 0x20 menos X de la ventana, en losetas, byte bajo
	sub e			;5fee   ; 0x20 menos X de la ventana - X de la ventana, en losetas, byte bajo
	ld (08e03h),a		;5fef   ; guarda columna del mapa donde cae la pantalla de arriba a la derecha
	ld (08e13h),a		;5ff2   ; guarda columna del mapa donde cae la pantalla de abajo a la derecha
	call entre_32		;5ff5   ; A, HL entre 32
	pop de			;5ff8   ; DE, con lo que habia en HL
	add hl,de			;5ff9   ; HL + DE
	add hl,hl			;5ffa   ; x 2: A, HL entre 32
	ld de,(076b5h)		;5ffb   ; la tabla de pantallas
	add hl,de			;5fff   ; HL + la tabla de pantallas
	ld (08df5h),hl		;6000   ; guarda donde esta la pantalla de arriba a la izquierda
	call pantallas_de_al_lado		;6003   ; las de la derecha
	ld a,(08dfah)		;6006   ; hasta que fila de la pantalla de arriba a la izquierda
	sub 021h		;6009   ; hasta que fila de la pantalla de arriba a la - 0x21
	jr c,que_pantallas_1		;600b   ; si: adelante, a 0x6028: donde esta la pantalla de abajo a la derecha
	inc a			;600d   ; hasta que fila de la pantalla de arriba a la + 1
	ld (08e0ah),a		;600e   ; guarda hasta que fila de la pantalla de abajo a la izquierda
	ld (08e12h),a		;6011   ; guarda hasta que fila de la pantalla de abajo a la derecha
	xor a			;6014   ; A a cero, para primera fila de la pantalla de abajo
	ld (08e08h),a		;6015   ; guarda primera fila de la pantalla de abajo a la izquierda
	ld (08e10h),a		;6018   ; guarda primera fila de la pantalla de abajo a la derecha
	ld de,(08df5h)		;601b   ; donde esta la pantalla de arriba a la izquierda
	ld hl,(076b1h)		;601f   ; pantallas a lo ancho
	add hl,hl			;6022   ; x 2: pantallas a lo ancho
	add hl,de			;6023   ; pantallas a lo ancho + donde esta la pantalla de arriba a la
	ld (08e05h),hl		;6024   ; guarda donde esta la pantalla de abajo a la izquierda
	ret			;6027   ; fin de que_pantallas
que_pantallas_1:
	xor a			;6028   ; A a cero, para donde esta la pantalla de abajo a la derecha
	ld (08e0eh),a		;6029   ; guarda donde esta la pantalla de abajo a la derecha, byte alto
	ld (08e06h),a		;602c   ; guarda donde esta la pantalla de abajo a la izquierda, byte alto
	ret			;602f   ; fin de que_pantallas
pantallas_de_al_lado:		; Las de la derecha
	ld a,(08df9h)		;6030   ; hasta que columna de la pantalla de arriba a la izquierda
	sub 021h		;6033   ; hasta que columna de la pantalla de arriba a la - 0x21
	jr c,pantallas_de_al_lado_1		;6035   ; si: adelante, a 0x6058: donde esta la pantalla de arriba
	inc a			;6037   ; hasta que columna de la pantalla de arriba a la + 1
	ld (08e01h),a		;6038   ; guarda hasta que columna de la pantalla de arriba a la derecha
	ld (08e11h),a		;603b   ; guarda hasta que columna de la pantalla de abajo a la derecha
	xor a			;603e   ; A a cero, para primera columna de la pantalla de arriba
	ld (08dffh),a		;603f   ; guarda primera columna de la pantalla de arriba a la derecha
	ld (08e0fh),a		;6042   ; guarda primera columna de la pantalla de abajo a la derecha
	ld de,(08df5h)		;6045   ; donde esta la pantalla de arriba a la izquierda
	inc de			;6049   ; DE al byte siguiente de donde esta la pantalla de arriba
	inc de			;604a   ; DE al byte siguiente de donde esta la pantalla de arriba
	ld (08dfdh),de		;604b   ; guarda donde esta la pantalla de arriba a la derecha
	ld hl,(076b1h)		;604f   ; pantallas a lo ancho
	add hl,hl			;6052   ; x 2: pantallas a lo ancho
	add hl,de			;6053   ; pantallas a lo ancho + donde esta la pantalla de arriba a la
	ld (08e0dh),hl		;6054   ; guarda donde esta la pantalla de abajo a la derecha
	ret			;6057   ; fin de pantallas_de_al_lado
pantallas_de_al_lado_1:
	xor a			;6058   ; A a cero, para donde esta la pantalla de arriba a la derecha
	ld (08dfeh),a		;6059   ; guarda donde esta la pantalla de arriba a la derecha, byte alto
	ld (08e0eh),a		;605c   ; guarda donde esta la pantalla de abajo a la derecha, byte alto
	ret			;605f   ; fin de pantallas_de_al_lado
pon_piezas:		; Las piezas de una pantalla, una a una
	push hl			;6060   ; HL pasa a IX
	pop ix		;6061   ; y ya esta en IX
pon_piezas_1:
	ex af,af'			;6063   ; guarda A en el otro juego: sitio, tamano y dibujo de una pieza
	push bc			;6064   ; guarda BC mientras llama a lee_pieza y corta_a_lo_ancho
	push de			;6065   ; guarda DE mientras llama a lee_pieza y corta_a_lo_ancho
	call lee_pieza		;6066   ; sitio, tamano y dibujo de una pieza
	bit 7,h		;6069   ; bit 7 de H?
	jr nz,pon_piezas_2		;606b   ; si: adelante, a 0x6080: donde sigue la lista de piezas
	ld (08d98h),hl		;606d   ; guarda la primera fila de la pieza, desde la columna que toca
	ld (08d9ah),hl		;6070   ; guarda la fila de la pieza por la que se empieza
	call corta_a_lo_ancho		;6073   ; cuanto se ve a lo ancho
	call nc,corta_a_lo_alto		;6076   ; cuanto se ve a lo alto
	push ix		;6079   ; guarda IX mientras llama a pon_pieza
	call nc,pon_pieza		;607b   ; copia la pieza al mapa, recortada
	pop ix		;607e   ; IX otra vez: donde sigue la lista de piezas
pon_piezas_2:
	ld de,(08d9ch)		;6080   ; donde sigue la lista de piezas
	add ix,de		;6084   ; IX + DE
	pop de			;6086   ; DE otra vez, como en 0x6065
	pop bc			;6087   ; BC otra vez, como en 0x6064
	ex af,af'			;6088   ; recupera el A guardado
	dec a			;6089
	jr nz,pon_piezas_1		;608a   ; no: atras, a 0x6063: sitio, tamano y dibujo de una pieza
	ret			;608c   ; fin de pon_piezas
lee_pieza:		; Sitio, tamano y dibujo de una pieza
	ld a,(ix+000h)		;608d   ; marcas
	or (ix+001h)		;6090   ; marcas de lado y suelo
	and 040h		;6093   ; marcas: solo los bits de 0x40
	jr z,lee_pieza_1		;6095   ; si: adelante, a 0x60C2: marcas
	ld l,(ix+000h)		;6097   ; marcas
	res 6,l		;609a   ; quita: nacida aqui
	ld h,(ix+001h)		;609c   ; marcas de lado y suelo
	res 6,h		;609f   ; quita: pisa suelo
	call quita_signo		;60a1   ; los desplazamientos, con su signo
	ld a,(ix+002h)		;60a4   ; marcas de orden
	ld (08ddfh),a		;60a7   ; guarda ancho de la pieza o la figura
	ld a,(ix+003h)		;60aa   ; estado
	ld (08ddeh),a		;60ad   ; guarda alto de la pieza o la figura
	ld hl,00006h		;60b0
	ld (08d9ch),hl		;60b3   ; guarda donde sigue la lista de piezas
	ld l,(ix+004h)		;60b6   ; cuadros de esta postura
	ld h,(ix+005h)		;60b9   ; cuenta
	ld (08d9eh),hl		;60bc   ; guarda la pieza
	inc hl			;60bf   ; HL al byte siguiente, para la proxima
	inc hl			;60c0   ; HL al byte siguiente, para la proxima
	ret			;60c1   ; fin de lee_pieza
lee_pieza_1:
	ld l,(ix+000h)		;60c2   ; marcas
	ld h,(ix+001h)		;60c5   ; marcas de lado y suelo
	call quita_signo		;60c8   ; los desplazamientos, con su signo
	ld hl,00004h		;60cb
	ld (08d9ch),hl		;60ce   ; guarda donde sigue la lista de piezas
	ld l,(ix+002h)		;60d1   ; marcas de orden
	ld h,(ix+003h)		;60d4   ; estado
fila_de_la_pieza:		; La fila donde va la pieza
	ld (08d9eh),hl		;60d7   ; guarda la pieza
	ld a,(hl)			;60da   ; lee el byte que toca: ancho de la pieza o la figura
	ld (08ddfh),a		;60db   ; guarda ancho de la pieza o la figura
	inc hl			;60de   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;60df   ; lee el byte que toca: alto de la pieza o la figura
	ld (08ddeh),a		;60e0   ; guarda alto de la pieza o la figura
	inc hl			;60e3   ; HL al byte siguiente, para la proxima
	ret			;60e4   ; fin de fila_de_la_pieza
quita_signo:		; Los desplazamientos, con su signo
	ld a,l			;60e5
	bit 7,a		;60e6   ; bit 7 de A?
	jr z,quita_signo_1		;60e8   ; no: adelante, a 0x60EE: columna de la pieza en su pantalla
	and 07fh		;60ea   ; A: solo los bits de 0x7F
	neg		;60ec   ; A, con el signo cambiado
quita_signo_1:
	ld (08de8h),a		;60ee   ; guarda columna de la pieza en su pantalla
	ld a,h			;60f1
	bit 7,a		;60f2   ; bit 7 de A?
	jr z,quita_signo_2		;60f4   ; no: adelante, a 0x60FA: fila de la pieza en su pantalla
	and 07fh		;60f6   ; A: solo los bits de 0x7F
	neg		;60f8   ; A, con el signo cambiado
quita_signo_2:
	ld (08deah),a		;60fa   ; guarda fila de la pieza en su pantalla
	ret			;60fd   ; fin de quita_signo
pon_pieza:		; Copia la pieza al mapa, recortada
	ld iy,(08d9eh)		;60fe   ; la pieza
	ld hl,00000h		;6102
	ld (08da0h),hl		;6105   ; guarda fila de la pieza que toca, si se repite
	ld a,(08deah)		;6108   ; fila de la pieza en su pantalla
	sub b			;610b   ; fila de la pieza en su pantalla - B
	jp p,pon_pieza_1		;610c   ; si es positivo, por el otro lado
	neg		;610f   ; A, con el signo cambiado
	call empieza_en_fila		;6111   ; por que fila de la pieza se empieza
	ld d,000h		;6114
	ld a,(iy+000h)		;6116   ; marcas
	call multiplica		;6119   ; HL = A x DE
	push hl			;611c   ; guarda HL: hace falta para otra cosa (la fila de la pieza)
	ld de,(08d9ah)		;611d   ; la fila de la pieza por la que se empieza
	add hl,de			;6121   ; el producto + la fila de la pieza por la que se
	ld (08d9ah),hl		;6122   ; guarda la fila de la pieza por la que se empieza
	pop hl			;6125   ; HL otra vez: columna de la pieza en su pantalla
pon_pieza_1:
	ld a,(08de8h)		;6126   ; columna de la pieza en su pantalla
	sub c			;6129   ; columna de la pieza en su pantalla - C
	jp p,pon_pieza_2		;612a   ; si es positivo, por el otro lado
	neg		;612d   ; A, con el signo cambiado
	call empieza_en_columna		;612f   ; por que columna de la pieza se empieza
	ld d,000h		;6132   ; D a cero: solo cuenta E
	push hl			;6134   ; guarda HL: hace falta para otra cosa (la primera fila de la pieza)
	ld hl,(08d98h)		;6135   ; la primera fila de la pieza, desde la columna que toca
	add hl,de			;6138   ; la primera fila de la pieza + DE
	ld (08d98h),hl		;6139   ; guarda la primera fila de la pieza, desde la columna que toca
	pop hl			;613c   ; HL otra vez: la pieza
	add hl,de			;613d   ; HL + DE
pon_pieza_2:
	ld de,(08d9eh)		;613e   ; la pieza
	inc de			;6142   ; DE al byte siguiente de la pieza
	inc de			;6143   ; DE al byte siguiente de la pieza
	add hl,de			;6144   ; HL + la pieza
	push hl			;6145   ; guarda HL mientras llama a multiplica
	ld hl,00000h		;6146
	ld a,(08de1h)		;6149   ; fila donde empieza lo que se ve
	or a			;614c   ; fila donde empieza lo que se ve: es cero?
	jr z,pon_pieza_3		;614d   ; si: adelante, a 0x6156: columna donde empieza lo que se ve
	ld d,h			;614f
	ld e,a			;6150   ; fila donde empieza lo que se ve, a E
	ld a,020h		;6151   ; por cuanto: 0x20
	call multiplica		;6153   ; HL = A x DE
pon_pieza_3:
	ld de,(08de0h)		;6156   ; columna donde empieza lo que se ve
	ld d,000h		;615a   ; D a cero: solo cuenta E
	add hl,de			;615c   ; el producto + DE
	ex de,hl			;615d   ; HL pasa a DE, y al reves
	ld iy,(08defh)		;615e   ; donde se monta el mapa de losetas
	add iy,de		;6162   ; IY + DE
	pop hl			;6164   ; HL otra vez: columnas que se ven
	ld a,(08de2h)		;6165   ; columnas que se ven
	ld b,a			;6168   ; columnas que se ven, a B
	ld a,(08de3h)		;6169   ; filas que se ven
	ld c,a			;616c   ; filas que se ven, a C
	ld ix,(08d9eh)		;616d   ; la pieza
	jp resto_5		;6171   ; adelante, a 0x61C4: columna de la pieza que toca, si se repite
empieza_en_fila:		; Por que fila de la pieza se empieza
	bit 6,(ix+001h)		;6174   ; pisa suelo?
	jr z,empieza_en_fila_2		;6178   ; no: adelante, a 0x6189
	cp (iy+001h)		;617a   ; marcas de lado y suelo
	jr c,empieza_en_fila_1		;617d   ; si: adelante, a 0x6186: fila de la pieza que toca, si se repite
	ld e,a			;617f
	ld a,(iy+001h)		;6180   ; marcas de lado y suelo
	call resto		;6183   ; A entre el lado de la pieza
empieza_en_fila_1:
	ld (08da0h),a		;6186   ; guarda fila de la pieza que toca, si se repite
empieza_en_fila_2:
	ld e,a			;6189
	ret			;618a   ; fin de empieza_en_fila
empieza_en_columna:		; Por que columna de la pieza se empieza
	bit 6,(ix+000h)		;618b   ; nacida aqui, sin mirar la ventana?
	jr z,empieza_en_columna_2		;618f   ; no: adelante, a 0x61A0
	cp (iy+000h)		;6191   ; marcas
	jr c,empieza_en_columna_1		;6194   ; si: adelante, a 0x619D: columna de la pieza que toca, si se repite
	ld e,a			;6196
	ld a,(iy+000h)		;6197   ; marcas
	call resto		;619a   ; A entre el lado de la pieza
empieza_en_columna_1:
	ld (08da1h),a		;619d   ; guarda columna de la pieza que toca, si se repite
empieza_en_columna_2:
	ld e,a			;61a0
	ret			;61a1   ; fin de empieza_en_columna
resto:		; A entre el lado de la pieza: el resto
	cp 005h		;61a2   ; 5?
	jr nc,resto_3		;61a4   ; no: adelante, a 0x61BD
	cp 001h		;61a6   ; 1?
	jr nz,resto_1		;61a8   ; no: adelante, a 0x61AD
	ld a,000h		;61aa
	ret			;61ac   ; fin de resto
resto_1:
	cp 002h		;61ad   ; 2?
	jr nz,resto_2		;61af   ; no: adelante, a 0x61B5
	ld a,e			;61b1
	and 001h		;61b2   ; A: solo los bits de 1
	ret			;61b4   ; fin de resto
resto_2:
	cp 003h		;61b5   ; 3?
	jr z,resto_3		;61b7   ; si: adelante, a 0x61BD
	ld a,e			;61b9
	and 003h		;61ba   ; A: solo los bits de 3
	ret			;61bc   ; fin de resto
resto_3:
	ld d,a			;61bd
	ld a,e			;61be
resto_4:
	sub d			;61bf
	jr nc,resto_4		;61c0   ; no: atras, a 0x61BF
	add a,d			;61c2
	ret			;61c3   ; fin de resto
resto_5:
	ld a,020h		;61c4   ; 0x20 menos columnas que se ven
	sub b			;61c6   ; 0x20 menos columnas que se ven - columnas que se ven
	ld e,a			;61c7   ; 0x20 menos columnas que se ven - columnas que se, a E
	ld d,000h		;61c8
resto_6:
	ld a,(08da1h)		;61ca   ; columna de la pieza que toca, si se repite
	push bc			;61cd   ; guarda BC: el bucle lo gasta
	push hl			;61ce   ; guarda HL: el bucle lo gasta
	push af			;61cf   ; guarda A y banderas: el bucle lo gasta
resto_7:
	ld a,(hl)			;61d0   ; lee el byte que toca
	or a			;61d1   ; A es cero?
	jr z,resto_8		;61d2   ; si: adelante, a 0x61D7: columna de la pieza que toca, si se repite
	ld (iy+000h),a		;61d4   ; guarda marcas
resto_8:
	inc hl			;61d7   ; HL al byte siguiente, para la proxima
	inc iy		;61d8   ; IY al byte siguiente: marcas
	ld a,(08da1h)		;61da   ; columna de la pieza que toca, si se repite
	inc a			;61dd   ; columna de la pieza que toca, si se repite + 1
	cp (ix+000h)		;61de   ; marcas
	jr nz,resto_9		;61e1   ; no: adelante, a 0x61E7: columna de la pieza que toca, si se repite
	ld hl,(08d9ah)		;61e3   ; la fila de la pieza por la que se empieza
	xor a			;61e6   ; A a cero, para columna de la pieza que toca, si se repite
resto_9:
	ld (08da1h),a		;61e7   ; guarda columna de la pieza que toca, si se repite
	djnz resto_7		;61ea   ; repite desde 0x61D0, B vueltas: marcas
	pop af			;61ec   ; A y banderas otra vez: columna de la pieza que toca, si se repite
	ld (08da1h),a		;61ed   ; guarda columna de la pieza que toca, si se repite
	add iy,de		;61f0   ; IY + DE
	ld a,(08da0h)		;61f2   ; fila de la pieza que toca, si se repite
	inc a			;61f5   ; fila de la pieza que toca, si se repite + 1
	cp (ix+001h)		;61f6   ; marcas de lado y suelo
	jr nz,resto_10		;61f9   ; no: adelante, a 0x6210: fila de la pieza que toca, si se repite
	xor a			;61fb   ; A a cero, para fila de la pieza que toca, si se repite
	ld (08da0h),a		;61fc   ; guarda fila de la pieza que toca, si se repite
	pop hl			;61ff   ; HL otra vez: la pieza
	ld hl,(08d9eh)		;6200   ; la pieza
	inc hl			;6203   ; HL al byte siguiente de la pieza
	inc hl			;6204   ; HL al byte siguiente de la pieza
	ld (08d9ah),hl		;6205   ; guarda la fila de la pieza por la que se empieza
	ld hl,(08d98h)		;6208   ; la primera fila de la pieza, desde la columna que toca
	pop bc			;620b   ; BC otra vez, como en 0x61CD
	dec c			;620c
	jr nz,resto_6		;620d   ; no: atras, a 0x61CA: columna de la pieza que toca, si se repite
	ret			;620f   ; fin de resto
resto_10:
	ld (08da0h),a		;6210   ; guarda fila de la pieza que toca, si se repite
	ld c,(ix+000h)		;6213   ; marcas
	ld hl,(08d9ah)		;6216   ; la fila de la pieza por la que se empieza
	add hl,bc			;6219   ; la fila de la pieza por la que se + BC
	ld (08d9ah),hl		;621a   ; guarda la fila de la pieza por la que se empieza
	pop hl			;621d   ; saca HL, que se guardo antes de llegar aqui
	add hl,bc			;621e   ; HL + BC
	pop bc			;621f   ; saca BC, que se guardo antes de llegar aqui
	dec c			;6220
	jr nz,resto_6		;6221   ; no: atras, a 0x61CA: columna de la pieza que toca, si se repite
	ret			;6223   ; fin de resto
corta_a_lo_ancho:		; Cuanto se ve a lo ancho; acarreo si nada
	ld hl,(08ddeh)		;6224   ; alto de la pieza o la figura
	ld a,(08de8h)		;6227   ; columna de la pieza en su pantalla
	sub c			;622a   ; columna de la pieza en su pantalla - C
	jp p,corta_a_lo_ancho_1		;622b   ; si es positivo, por el otro lado
	add a,h			;622e   ; A + alto de la pieza o la figura, byte alto
	scf			;622f   ; acarreo: corta_a_lo_ancho dice que no
	ret m			;6230   ; sale de corta_a_lo_ancho si negativo
	ret z			;6231   ; sale de corta_a_lo_ancho si es cero
	ld l,000h		;6232
	ld h,a			;6234
	jr corta_a_lo_ancho_2		;6235   ; adelante, a 0x623E
corta_a_lo_ancho_1:
	ld l,a			;6237
	ld a,(08de8h)		;6238   ; columna de la pieza en su pantalla
	cp e			;623b   ; columna de la pieza en su pantalla, contra E
	ccf			;623c   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;623d   ; sale de corta_a_lo_ancho si hay acarreo: columna de la pieza en su pantalla
corta_a_lo_ancho_2:
	ld a,e			;623e
	sub l			;623f
	sub c			;6240
	cp h			;6241
	jr c,corta_a_lo_ancho_3		;6242   ; si: adelante, a 0x6245: columnas que se ven
	ld a,h			;6244
corta_a_lo_ancho_3:
	ld (08de2h),a		;6245   ; guarda columnas que se ven
	ld a,(08de7h)		;6248   ; X de la figura, o columna del mapa donde se monta
	add a,l			;624b   ; X de la figura + L
	ld (08de0h),a		;624c   ; guarda columna donde empieza lo que se ve
	ret			;624f   ; fin de corta_a_lo_ancho
corta_a_lo_alto:		; Cuanto se ve a lo alto; acarreo si nada
	ld hl,(08ddeh)		;6250   ; alto de la pieza o la figura
	ld a,(08deah)		;6253   ; fila de la pieza en su pantalla
	sub b			;6256   ; fila de la pieza en su pantalla - B
	jp p,corta_a_lo_alto_1		;6257   ; si es positivo, por el otro lado
	add a,l			;625a   ; A + alto de la pieza o la figura, byte bajo
	scf			;625b   ; acarreo: corta_a_lo_alto dice que no
	ret m			;625c   ; sale de corta_a_lo_alto si negativo
	ret z			;625d   ; sale de corta_a_lo_alto si es cero
	ld h,000h		;625e
	ld l,a			;6260
	jr corta_a_lo_alto_2		;6261   ; adelante, a 0x626A
corta_a_lo_alto_1:
	ld h,a			;6263
	ld a,(08deah)		;6264   ; fila de la pieza en su pantalla
	cp d			;6267   ; fila de la pieza en su pantalla, contra D
	ccf			;6268   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;6269   ; sale de corta_a_lo_alto si hay acarreo: fila de la pieza en su pantalla
corta_a_lo_alto_2:
	ld a,d			;626a
	sub b			;626b
	sub h			;626c
	cp l			;626d
	jr c,corta_a_lo_alto_3		;626e   ; si: adelante, a 0x6271: filas que se ven
	ld a,l			;6270
corta_a_lo_alto_3:
	ld (08de3h),a		;6271   ; guarda filas que se ven
	ld a,(08de9h)		;6274   ; Y de la figura, o fila del mapa donde se monta
	add a,h			;6277   ; Y de la figura + H
	ld (08de1h),a		;6278   ; guarda fila donde empieza lo que se ve
	ret			;627b   ; fin de corta_a_lo_alto
entre_32:		; A, HL entre 32
	ld a,l			;627c
	srl h		;627d   ; H: entre 2
	rra			;627f   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;6280   ; H: entre 2
	rra			;6282   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;6283   ; H: entre 2
	rra			;6285   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;6286   ; H: entre 2
	rra			;6288   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;6289   ; H: entre 2
	rra			;628b   ; A: a la derecha: el bit 0 sale al acarreo
	ld l,a			;628c
	ret			;628d   ; fin de entre_32
mira_losetas:		; Con que ha topado, en los bits altos de +1
	xor a			;628e   ; A a cero, para los obstaculos de esta pantalla
	bit 1,(ix+001h)		;628f   ; no mira los obstaculos?
	ret nz			;6293   ; si: sale de mira_losetas
	call mira_obstaculos		;6294   ; los obstaculos de esta pantalla
	ld a,(ix+001h)		;6297   ; marcas de lado y suelo
	and 00fh		;629a   ; marcas de lado y suelo: solo los bits de 0x0F
	or c			;629c   ; marcas de lado y suelo, junto con C
	ld (ix+001h),a		;629d   ; guarda marcas de lado y suelo
	ret			;62a0   ; fin de mira_losetas
mira_sin_mover:		; Mira sin corregir la posicion; nadie la llama
	ld a,001h		;62a1   ; 1, para que se busca: obstaculos o cuerdas
mira_obstaculos:		; Los obstaculos de esta pantalla
	ld (08db4h),a		;62a3   ; guarda que se busca: obstaculos o cuerdas
	call tamano_del_tipo		;62a6   ; ancho y alto del tipo
	ld bc,(076bdh)		;62a9   ; los suelos de cada pantalla
	call lista_de_la_pantalla		;62ad   ; IY, los obstaculos de la pantalla en que esta
	ld c,000h		;62b0
	ret z			;62b2   ; sale de mira_obstaculos si es cero: IY, los obstaculos de la pantalla en que esta
	jp recorre_obstaculos		;62b3   ; uno a uno
toca_algo_especial:		; Si toca una cuerda, llama a su rutina
	ld a,001h		;62b6   ; que se busca: 1
	call mira_cuerdas		;62b8   ; las cuerdas de esta pantalla
	ld a,c			;62bb   ; con que ha topado, a A
	and 0c0h		;62bc   ; con que ha topado: solo los bits de 0xC0
	jr z,toca_de_lado		;62be   ; si: lo mismo a los lados
	ld iy,(08db5h)		;62c0   ; el suelo o la cuerda con que ha topado
	push bc			;62c4   ; guarda BC mientras llama a a_su_rutina
	call a_su_rutina		;62c5   ; salta a la rutina del objeto, con su dato en A
	pop bc			;62c8   ; BC otra vez: la pared con que ha topado
toca_de_lado:		; Lo mismo a los lados
	ld a,c			;62c9   ; con que ha topado, a A
	and 030h		;62ca   ; con que ha topado: solo los bits de 0x30
	ret z			;62cc   ; sale de toca_de_lado si es cero
	ld iy,(08db7h)		;62cd   ; la pared con que ha topado
a_su_rutina:		; Salta a la rutina del objeto, con su dato en A
	ld a,(iy+009h)		;62d1   ; su dato
	ld l,(iy+00ah)		;62d4   ; su rutina
	ld h,(iy+00bh)		;62d7   ; su rutina, byte alto
	jp (hl)			;62da   ; salta a donde diga HL
hay_algo:		; Que hay donde esta; nadie la llama
	ld a,020h		;62db   ; que se busca: 0x20
	call mira_cuerdas		;62dd   ; las cuerdas de esta pantalla
	ld a,c			;62e0   ; con que ha topado, a A
	or a			;62e1   ; con que ha topado: es cero?
	ret z			;62e2   ; sale de hay_algo si es cero
	ld a,(iy+009h)		;62e3   ; su dato
	scf			;62e6   ; acarreo: hay_algo dice que no
	ret			;62e7   ; sale con acarreo de hay_algo
mira_cuerdas:		; Las cuerdas de esta pantalla
	ld (08db4h),a		;62e8   ; guarda que se busca: obstaculos o cuerdas
	call tamano_del_tipo		;62eb   ; ancho y alto del tipo
	ld bc,(076bfh)		;62ee   ; las cuerdas de cada pantalla
	call lista_de_la_pantalla		;62f2   ; IY, los obstaculos de la pantalla en que esta
	ld c,000h		;62f5
	ret z			;62f7   ; sale de mira_cuerdas si es cero: IY, los obstaculos de la pantalla en que esta
	jp recorre_obstaculos		;62f8   ; uno a uno
recorre_obstaculos:		; Uno a uno: acarreo si lo corta en X y en Y
	push iy		;62fb   ; guarda IY mientras llama a se_cortan
	push bc			;62fd   ; guarda BC mientras llama a se_cortan
	ld c,(iy+000h)		;62fe   ; X de la izquierda
	ld b,(iy+001h)		;6301   ; X de la izquierda, byte alto
	ld iy,00000h		;6304
	add iy,bc		;6308   ; IY + BC
	ld a,(iy+008h)		;630a   ; por que lados no estorba
	and 0c0h		;630d   ; por que lados no estorba: solo los bits de 0xC0
	jr nz,obstaculo_siguiente		;630f   ; no: pasa al siguiente, o acaba si ya ha topado por los dos lados
	ld l,(iy+002h)		;6311   ; X de la derecha
	ld h,(iy+003h)		;6314   ; X de la derecha, byte alto
	ld e,(ix+00eh)		;6317   ; X
	ld d,(ix+00fh)		;631a   ; X, byte alto
	ld c,(iy+000h)		;631d   ; X de la izquierda
	ld b,(iy+001h)		;6320   ; X de la izquierda, byte alto
	ld a,(08db3h)		;6323   ; ancho del que se mira
	call se_cortan		;6326   ; acarreo si no se cortan dos tramos
	jr c,obstaculo_siguiente		;6329   ; si: pasa al siguiente, o acaba si ya ha topado por los dos lados
	ld l,(iy+006h)		;632b   ; Y de abajo
	ld h,(iy+007h)		;632e   ; Y de abajo, byte alto
	ld e,(ix+00ch)		;6331   ; Y
	ld d,(ix+00dh)		;6334   ; Y, byte alto
	ld c,(iy+004h)		;6337   ; Y de arriba
	ld b,(iy+005h)		;633a   ; Y de arriba, byte alto
	ld a,(08db2h)		;633d   ; alto del que se mira
	call se_cortan		;6340   ; acarreo si no se cortan dos tramos
	jr nc,topa_con_este		;6343   ; no: lo corta
obstaculo_siguiente:		; Pasa al siguiente, o acaba si ya ha topado por los dos lados
	pop bc			;6345   ; BC otra vez, como en 0x62FD
	pop iy		;6346   ; IY otra vez, como en 0x62FB
	inc iy		;6348   ; IY al byte siguiente
	inc iy		;634a   ; IY al byte siguiente
	ld a,c			;634c
	and 0c0h		;634d   ; A: solo los bits de 0xC0
	jr z,obstaculo_siguiente_1		;634f   ; si: adelante, a 0x6355
	ld a,c			;6351
	and 030h		;6352   ; A: solo los bits de 0x30
	ret nz			;6354   ; sale de obstaculo_siguiente si no es cero
obstaculo_siguiente_1:
	djnz recorre_obstaculos		;6355   ; repite desde 0x62FB, B vueltas: X de la izquierda
	ret			;6357   ; fin de obstaculo_siguiente
se_cortan:		; Acarreo si no se cortan dos tramos
	or a			;6358   ; sin acarreo, para restar bien
	sbc hl,de		;6359   ; HL - DE
	ret c			;635b   ; sale de se_cortan si hay acarreo
	add a,e			;635c
	ld e,a			;635d
	jr nc,se_cortan_1		;635e   ; no: adelante, a 0x6361
	inc d			;6360
se_cortan_1:
	ex de,hl			;6361   ; HL pasa a DE, y al reves
	or a			;6362   ; sin acarreo, para restar bien
	sbc hl,bc		;6363   ; HL - BC
	ret			;6365   ; fin de se_cortan
topa_con_este:		; Lo corta: por que lado ha entrado
	pop bc			;6366   ; saca BC, que se guardo antes de llegar aqui
	ld a,(08db4h)		;6367   ; que se busca: obstaculos o cuerdas
	bit 5,a		;636a   ; bit 5 de que se busca: obstaculos o cuerdas?
	jr nz,hay_uno		;636c   ; si: solo queria saber si hay algo
	call por_arriba_o_abajo		;636e   ; lo coloca encima o debajo
	call nc,por_los_lados		;6371   ; lo coloca a un lado
	push bc			;6374   ; guarda BC: se saca mas adelante, en otra parte
	jr obstaculo_siguiente		;6375   ; pasa al siguiente, o acaba si ya ha topado por los dos lados
por_arriba_o_abajo:		; Lo coloca encima o debajo
	or a			;6377   ; sin acarreo
	bit 7,(ix+009h)		;6378   ; mira el bit 7: velocidad en Y
	jr z,por_arriba_o_abajo_1		;637c   ; si: adelante, a 0x6395: mira el bit 2: por que lados no estorba
	bit 3,(iy+008h)		;637e   ; mira el bit 3: por que lados no estorba
	ret nz			;6382   ; sale de por_arriba_o_abajo si no es cero: mira el bit 3: por que lados no estorba
	bit 7,c		;6383   ; bit 7 de C?
	ret nz			;6385   ; sale de por_arriba_o_abajo si no es cero
	ld l,(iy+006h)		;6386   ; Y de abajo
	ld h,(iy+007h)		;6389   ; Y de abajo, byte alto
	call debajo		;638c   ; da con la cabeza
	bit 7,c		;638f   ; bit 7 de C?
	scf			;6391   ; acarreo: por_arriba_o_abajo dice que no
	ret nz			;6392   ; sale de por_arriba_o_abajo si no es cero: da con la cabeza
	or a			;6393   ; sin acarreo; Z si A es cero
	ret			;6394   ; fin de por_arriba_o_abajo
por_arriba_o_abajo_1:
	bit 2,(iy+008h)		;6395   ; mira el bit 2: por que lados no estorba
	ret nz			;6399   ; sale de por_arriba_o_abajo si no es cero: mira el bit 2: por que lados no estorba
	bit 6,c		;639a   ; bit 6 de C?
	ret nz			;639c   ; sale de por_arriba_o_abajo si no es cero
	ld l,(iy+004h)		;639d   ; Y de arriba
	ld h,(iy+005h)		;63a0   ; Y de arriba, byte alto
	call encima		;63a3   ; se queda de pie encima
	bit 6,c		;63a6   ; bit 6 de C?
	scf			;63a8   ; acarreo: por_arriba_o_abajo dice que no
	ret nz			;63a9   ; sale de por_arriba_o_abajo si no es cero: se queda de pie encima
	or a			;63aa   ; sin acarreo; Z si A es cero
	ret			;63ab   ; fin de por_arriba_o_abajo
por_los_lados:		; Lo coloca a un lado
	bit 7,(ix+008h)		;63ac   ; mira el bit 7: velocidad en X
	jr nz,por_los_lados_1		;63b0   ; no: adelante, a 0x63C3: mira el bit 0: por que lados no estorba
	bit 1,(iy+008h)		;63b2   ; mira el bit 1: por que lados no estorba
	ret nz			;63b6   ; sale de por_los_lados si no es cero: mira el bit 1: por que lados no estorba
	bit 5,c		;63b7   ; bit 5 de C?
	ret nz			;63b9   ; sale de por_los_lados si no es cero
	ld l,(iy+000h)		;63ba   ; X de la izquierda
	ld h,(iy+001h)		;63bd   ; X de la izquierda, byte alto
	jp por_la_izquierda		;63c0   ; se queda pegado a su izquierda
por_los_lados_1:
	bit 0,(iy+008h)		;63c3   ; mira el bit 0: por que lados no estorba
	ret nz			;63c7   ; sale de por_los_lados si no es cero: mira el bit 0: por que lados no estorba
	bit 4,c		;63c8   ; bit 4 de C?
	ret nz			;63ca   ; sale de por_los_lados si no es cero
	ld l,(iy+002h)		;63cb   ; X de la derecha
	ld h,(iy+003h)		;63ce   ; X de la derecha, byte alto
	jp por_la_derecha		;63d1   ; se queda pegado a su derecha
hay_uno:		; Solo queria saber si hay algo
	ld c,0f0h		;63d4
	pop hl			;63d6   ; saca HL, que se guardo antes de llegar aqui
	ret			;63d7   ; fin de hay_uno
encima:		; Se queda de pie encima
	push hl			;63d8   ; guarda HL: hace falta para otra cosa (alto del que se mira)
	ld a,(08db2h)		;63d9   ; alto del que se mira
	add a,(ix+00ch)		;63dc   ; Y
	ld e,a			;63df   ; alto del que se mira, a E
	ld a,000h		;63e0
	adc a,(ix+00dh)		;63e2   ; Y, byte alto
	ld d,a			;63e5
	ex de,hl			;63e6   ; HL pasa a DE: Y, byte alto
	sbc hl,de		;63e7   ; HL - DE
	ld a,h			;63e9
	or a			;63ea   ; A es cero?
	jr nz,encima_1		;63eb   ; no: adelante, a 0x63F5
	ld a,l			;63ed
	cp (ix+009h)		;63ee   ; velocidad en Y
	jr z,encima_2		;63f1   ; si: adelante, a 0x63F8: el suelo o la cuerda con que ha topado
	jr c,encima_2		;63f3   ; si: adelante, a 0x63F8: el suelo o la cuerda con que ha topado
encima_1:
	pop hl			;63f5   ; HL otra vez, como en 0x63D8
	scf			;63f6   ; acarreo: encima dice que no
	ret			;63f7   ; sale con acarreo de encima
encima_2:
	pop hl			;63f8   ; saca HL, que se guardo antes de llegar aqui
	set 6,c		;63f9   ; pone el bit 6 de C
	ld (08db5h),iy		;63fb   ; guarda el suelo o la cuerda con que ha topado
	ld a,(08db4h)		;63ff   ; que se busca: obstaculos o cuerdas
	bit 0,a		;6402   ; bit 0 de que se busca: obstaculos o cuerdas?
	ret nz			;6404   ; sale de encima si no es cero: que se busca: obstaculos o cuerdas
	ld de,(08db2h)		;6405   ; alto del que se mira
	ld d,000h		;6409
	or a			;640b   ; sin acarreo, para restar bien
	sbc hl,de		;640c   ; HL - DE
	ld (ix+00ch),l		;640e   ; guarda Y
	ld (ix+00dh),h		;6411   ; guarda Y, byte alto
	ret			;6414   ; fin de encima
debajo:		; Da con la cabeza
	push hl			;6415   ; guarda HL: hace falta para otra cosa (Y)
	ld e,(ix+00ch)		;6416   ; Y
	ld d,(ix+00dh)		;6419   ; Y, byte alto
	or a			;641c   ; sin acarreo, para restar bien
	sbc hl,de		;641d   ; HL - DE
	ld a,h			;641f
	or a			;6420   ; A es cero?
	jr nz,debajo_1		;6421   ; no: adelante, a 0x642B
	ld a,l			;6423
	add a,(ix+009h)		;6424   ; velocidad en Y
	jr z,debajo_2		;6427   ; si: adelante, a 0x642E: el suelo o la cuerda con que ha topado
	jr nc,debajo_2		;6429   ; no: adelante, a 0x642E: el suelo o la cuerda con que ha topado
debajo_1:
	pop hl			;642b   ; HL otra vez, como en 0x6415
	scf			;642c   ; acarreo: debajo dice que no
	ret			;642d   ; sale con acarreo de debajo
debajo_2:
	pop hl			;642e   ; saca HL, que se guardo antes de llegar aqui
	set 7,c		;642f   ; pone el bit 7 de C
	ld (08db5h),iy		;6431   ; guarda el suelo o la cuerda con que ha topado
	ld a,(08db4h)		;6435   ; que se busca: obstaculos o cuerdas
	bit 0,a		;6438   ; bit 0 de que se busca: obstaculos o cuerdas?
	ret nz			;643a   ; sale de debajo si no es cero: que se busca: obstaculos o cuerdas
	ld (ix+00ch),l		;643b   ; guarda Y
	ld (ix+00dh),h		;643e   ; guarda Y, byte alto
	ret			;6441   ; fin de debajo
por_la_derecha:		; Se queda pegado a su derecha
	push hl			;6442   ; guarda HL: hace falta para otra cosa (X)
	ld e,(ix+00eh)		;6443   ; X
	ld d,(ix+00fh)		;6446   ; X, byte alto
	or a			;6449   ; sin acarreo, para restar bien
	sbc hl,de		;644a   ; HL - DE
	ld a,h			;644c   ; X de la derecha, byte alto, a A
	or a			;644d   ; X de la derecha, byte alto: es cero?
	jr nz,por_la_derecha_1		;644e   ; no: adelante, a 0x6458
	ld a,l			;6450   ; X de la derecha, a A
	add a,(ix+008h)		;6451   ; velocidad en X
	jr z,por_la_derecha_2		;6454   ; si: adelante, a 0x645B: la pared con que ha topado
	jr nc,por_la_derecha_2		;6456   ; no: adelante, a 0x645B: la pared con que ha topado
por_la_derecha_1:
	pop hl			;6458   ; HL otra vez, como en 0x6442
	scf			;6459   ; acarreo: por_la_derecha dice que no
	ret			;645a   ; sale con acarreo de por_la_derecha
por_la_derecha_2:
	pop hl			;645b   ; saca HL, que se guardo antes de llegar aqui
	set 4,c		;645c   ; pone el bit 4 de C
	ld (08db7h),iy		;645e   ; guarda la pared con que ha topado
	ld a,(08db4h)		;6462   ; que se busca: obstaculos o cuerdas
	bit 0,a		;6465   ; bit 0 de que se busca: obstaculos o cuerdas?
	ret nz			;6467   ; sale de por_la_derecha si no es cero: que se busca: obstaculos o cuerdas
	ld (ix+00eh),l		;6468   ; guarda X
	ld (ix+00fh),h		;646b   ; guarda X, byte alto
	ret			;646e   ; fin de por_la_derecha
por_la_izquierda:		; Se queda pegado a su izquierda
	push hl			;646f   ; guarda HL: hace falta para otra cosa (ancho del que se mira)
	ld a,(08db3h)		;6470   ; ancho del que se mira
	add a,(ix+00eh)		;6473   ; X
	ld e,a			;6476   ; ancho del que se mira, a E
	ld a,000h		;6477
	adc a,(ix+00fh)		;6479   ; X, byte alto
	ld d,a			;647c
	ex de,hl			;647d   ; HL pasa a DE: X, byte alto
	sbc hl,de		;647e   ; HL - DE
	ld a,h			;6480
	or a			;6481   ; A es cero?
	jr nz,por_la_izquierda_1		;6482   ; no: adelante, a 0x648C
	ld a,l			;6484
	cp (ix+008h)		;6485   ; velocidad en X
	jr z,por_la_izquierda_2		;6488   ; si: adelante, a 0x648F: la pared con que ha topado
	jr c,por_la_izquierda_2		;648a   ; si: adelante, a 0x648F: la pared con que ha topado
por_la_izquierda_1:
	pop hl			;648c   ; HL otra vez, como en 0x646F
	scf			;648d   ; acarreo: por_la_izquierda dice que no
	ret			;648e   ; sale con acarreo de por_la_izquierda
por_la_izquierda_2:
	pop hl			;648f   ; saca HL, que se guardo antes de llegar aqui
	set 5,c		;6490   ; pone el bit 5 de C
	ld (08db7h),iy		;6492   ; guarda la pared con que ha topado
	ld a,(08db4h)		;6496   ; que se busca: obstaculos o cuerdas
	bit 0,a		;6499   ; bit 0 de que se busca: obstaculos o cuerdas?
	ret nz			;649b   ; sale de por_la_izquierda si no es cero: que se busca: obstaculos o cuerdas
	ld de,(08db3h)		;649c   ; ancho del que se mira
	ld d,000h		;64a0
	or a			;64a2   ; sin acarreo, para restar bien
	sbc hl,de		;64a3   ; HL - DE
	ld (ix+00eh),l		;64a5   ; guarda X
	ld (ix+00fh),h		;64a8   ; guarda X, byte alto
	ret			;64ab   ; fin de por_la_izquierda
lista_de_la_pantalla:		; IY, los obstaculos de la pantalla en que esta; Z si no hay
	ld a,c			;64ac   ; por cuanto para multiplica
	or b			;64ad   ; por cuanto, junto con B
	ret z			;64ae   ; sale de lista_de_la_pantalla si es cero
	ld a,(ix+00dh)		;64af   ; Y, byte alto
	ld de,(076b1h)		;64b2   ; pantallas a lo ancho
	ld d,000h		;64b6
	call multiplica		;64b8   ; HL = A x DE
	ld e,(ix+00fh)		;64bb   ; X, byte alto
	ld d,000h		;64be   ; D a cero: solo cuenta E
	add hl,de			;64c0   ; el producto + DE
	add hl,hl			;64c1   ; x 2: X, byte alto
	add hl,bc			;64c2   ; el producto + BC
	ld a,(hl)			;64c3   ; lee el byte que toca
	inc hl			;64c4   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;64c5   ; H, del producto
	ld l,a			;64c6   ; el producto, a L
	ld a,(hl)			;64c7   ; lee el byte que toca
	ld b,a			;64c8
	inc hl			;64c9   ; HL al byte siguiente, para la proxima
	push hl			;64ca   ; HL pasa a IY
	pop iy		;64cb   ; y ya esta en IY
	or a			;64cd   ; sin acarreo; Z si A es cero
	ret			;64ce   ; fin de lista_de_la_pantalla

; ----------------------------------------------------------------------
; DATOS tipos: Los 33 tipos: marcas, la rutina de siempre, la tabla de rutinas
;   por estado y la de dibujos
;   0x64cf..0x65d7  (264 bytes)
DATA_tipos:
	defb 0ffh,0ffh,07fh,012h,0d7h,065h,04dh,066h,000h,000h,071h,067h,0efh,065h,0bdh,066h	; 64cf  .....eMf..qg.e.f
	defb 000h,000h,071h,067h,0f1h,065h,04dh,066h,00ah,00ah,071h,067h,0f3h,065h,0c3h,066h	; 64df  ..qg.eMf..qg.e.f
	defb 000h,000h,071h,067h,0f7h,065h,04dh,066h,00ah,00ah,071h,067h,0f9h,065h,0d3h,066h	; 64ef  ..qg.eMf..qg.e.f
	defb 000h,000h,071h,067h,0ffh,065h,04dh,066h,000h,000h,071h,067h,001h,066h,0d7h,066h	; 64ff  ..qg.eMf..qg.f.f
	defb 00ah,00ah,071h,067h,0fdh,065h,0d3h,066h,000h,000h,071h,067h,043h,066h,03fh,067h	; 650f  ..qg.e.f..qgCf?g
	defb 0ffh,0ffh,071h,067h,005h,066h,0e7h,066h,0ffh,0ffh,071h,067h,00bh,066h,0e9h,066h	; 651f  ..qg.f.f..qg.f.f
	defb 000h,000h,071h,067h,00fh,066h,04dh,066h,000h,000h,071h,067h,011h,066h,0edh,066h	; 652f  ..qg.fMf..qg.f.f
	defb 000h,000h,071h,067h,017h,066h,04dh,066h,000h,000h,071h,067h,019h,066h,0f9h,066h	; 653f  ..qg.fMf..qg.f.f
	defb 000h,000h,071h,067h,01dh,066h,009h,067h,000h,000h,071h,067h,023h,066h,009h,067h	; 654f  ..qg.f.g..qg#f.g
	defb 000h,000h,071h,067h,025h,066h,04dh,066h,00ah,00ah,071h,067h,027h,066h,00bh,067h	; 655f  ..qg%fMf..qg'f.g
	defb 000h,000h,0dfh,01ah,02fh,066h,027h,067h,0ffh,0ffh,071h,067h,033h,066h,033h,067h	; 656f  ..../f'g..qg3f3g
	defb 000h,000h,071h,067h,037h,066h,035h,067h,000h,000h,071h,067h,03bh,066h,0bdh,066h	; 657f  ..qg7f5g..qg;f.f
	defb 005h,005h,071h,067h,03dh,066h,039h,067h,000h,000h,0e3h,01ah,02fh,066h,027h,067h	; 658f  ..qg=f9g..../f'g
	defb 000h,000h,0e7h,01ah,02fh,066h,027h,067h,000h,000h,0ebh,01ah,02fh,066h,027h,067h	; 659f  ..../f'g..../f'g
	defb 0ffh,0ffh,071h,067h,03fh,066h,039h,067h,0ffh,0ffh,071h,067h,03fh,066h,039h,067h	; 65af  ..qg?f9g..qg?f9g
	defb 0ffh,0ffh,071h,067h,03fh,066h,039h,067h,0ffh,0ffh,071h,067h,03fh,066h,039h,067h	; 65bf  ..qg?f9g..qg?f9g
	defb 000h,000h,071h,067h,04bh,066h,04dh,067h	; 65cf  ..qgKfMg

; ----------------------------------------------------------------------
; DATOS estados: Las rutinas de cada estado, tipo por tipo
;   0x65d7..0x664d  (118 bytes)
DATA_estados:
	defb 0bdh,00eh,0beh,00fh,0dah,00fh,003h,010h,012h,010h,0a6h,010h,0c5h,010h,0e5h,010h	; 65d7  ................
	defb 0c0h,011h,0dfh,011h,0e6h,011h,0edh,011h,022h,013h,099h,015h,065h,016h,09ch,016h	; 65e7  ........"...e...
	defb 0ach,015h,0cah,016h,0e9h,016h,008h,017h,0bdh,015h,009h,017h,008h,017h,097h,017h	; 65f7  ................
	defb 0b4h,017h,0dfh,017h,022h,018h,09ch,016h,0f3h,015h,0c1h,018h,09ch,016h,0f0h,018h	; 6607  ...."...........
	defb 022h,016h,00ah,019h,09ch,016h,02bh,019h,05fh,019h,07ch,019h,071h,067h,047h,016h	; 6617  ".....+._.|.qgG.
	defb 092h,019h,09ch,016h,0e3h,019h,010h,01ah,011h,01ah,05ch,01ah,0f7h,01ah,05eh,01bh	; 6627  ..........\...^.
	defb 08ah,01bh,0c1h,01bh,0d0h,01bh,071h,067h,016h,01ch,04eh,01ch,065h,01ch,084h,01ch	; 6637  ......qg..N.e...
	defb 0a0h,01ch,0c2h,01ch,0f2h,01ch	; 6647

; ----------------------------------------------------------------------
; DATOS posturas: El dibujo de cada postura; el bit 15 le da la vuelta
;   0x664d..0x6771  (292 bytes)
DATA_posturas:
	defb 093h,01dh,09bh,01dh,0a3h,01dh,09bh,01dh,093h,09dh,09bh,09dh,0a3h,09dh,09bh,09dh	; 664d  ................
	defb 0cbh,01dh,0cbh,09dh,0d3h,01dh,0dbh,01dh,0d3h,09dh,0dbh,09dh,0deh,02bh,000h,02dh	; 665d  .............+.-
	defb 0deh,0abh,000h,0adh,0dbh,01dh,0dbh,09dh,0abh,01dh,0b3h,01dh,0abh,09dh,0b3h,09dh	; 666d  ................
	defb 0e3h,01dh,0e3h,09dh,0d3h,01dh,0d3h,01dh,0d3h,01dh,0d3h,01dh,0ebh,01dh,0ebh,01dh	; 667d  ................
	defb 0ebh,01dh,0d3h,09dh,0d3h,09dh,0d3h,09dh,0d3h,09dh,0ebh,09dh,0ebh,09dh,0ebh,09dh	; 668d  ................
	defb 0dbh,01dh,0dbh,09dh,0bbh,01dh,0b3h,01dh,0bbh,09dh,0b3h,09dh,0c3h,01dh,0c3h,09dh	; 669d  ................
	defb 0dbh,01dh,0dbh,01dh,0dbh,01dh,0dbh,01dh,0c3h,01dh,0c3h,01dh,0c3h,01dh,0ebh,01dh	; 66ad  ................
	defb 06eh,037h,06ch,036h,06eh,037h,0f3h,01dh,0fbh,01dh,003h,01eh,0fbh,01dh,0f3h,09dh	; 66bd  n7l6n7..........
	defb 0fbh,09dh,003h,09eh,0fbh,09dh,030h,038h,0c2h,038h,054h,039h,076h,039h,098h,039h	; 66cd  ......08.8T9v9.9
	defb 0bah,039h,0feh,0b9h,0dch,039h,0feh,039h,020h,03ah,00bh,01eh,042h,03ah,044h,03bh	; 66dd  .9...9.9 :..B:D;
	defb 058h,03ch,05ah,03dh,038h,01eh,058h,0bch,05ah,0bdh,038h,09eh,09eh,03fh,040h,01eh	; 66ed  X<Z=8.X.Z.8..?@.
	defb 002h,041h,040h,01eh,09eh,0bfh,040h,09eh,002h,0c1h,040h,09eh,0c4h,041h,0b6h,044h	; 66fd  .A@...@...@..A.D
	defb 0c3h,044h,0d0h,044h,0c3h,044h,0b6h,0c4h,0c3h,0c4h,0d0h,0c4h,0c3h,0c4h,0ddh,044h	; 670d  .D.D.D.........D
	defb 0ddh,0c4h,0ddh,044h,0eah,044h,0f7h,044h,0eah,044h,032h,0c8h,03fh,0c8h,04ch,0c8h	; 671d  ...D.D.D.D2.?.L.
	defb 03fh,0c8h,059h,0c8h,066h,0c8h,036h,04fh,028h,050h,028h,0d0h,00eh,052h,04ah,051h	; 672d  ?.Y.f.6O(P(..RJQ
	defb 0ach,051h,090h,054h,083h,054h,040h,052h,040h,0d2h,04dh,0d2h,05ah,0d2h,04dh,0d2h	; 673d  .Q.T.T@R@.M.Z.M.
	defb 010h,057h,052h,057h,094h,057h,0d6h,057h,018h,058h,094h,057h,05ah,058h,052h,057h	; 674d  .WRW.W.W.X.WZXRW
	defb 0d6h,057h,0e4h,055h,016h,056h,048h,056h,07ah,056h,07ah,056h,0ach,056h,0deh,056h	; 675d  .W.U.VHVzVzV.V.V
	defb 016h,056h,048h,056h	; 676d

; ======================================================================
; CODIGO 0x6771..0x6772  (1 bytes)
; ======================================================================


nada_3:		; Un ret: no hace nada
	ret			;6771   ; nada que hacer aqui

; ----------------------------------------------------------------------
; DATOS zonas: Hasta que X llega la zona, la unica, y de que color van alli
;   los personajes
;   0x6772..0x6777  (5 bytes)
DATA_zonas:
	defb 000h,04ch,0e0h,000h,000h	; 6772

; ----------------------------------------------------------------------
; DATOS color_del_tipo: El color de cada tipo; con el bit 1, el de la zona
;   0x6777..0x6798  (33 bytes)
DATA_color_del_tipo:
	defb 0b1h,070h,002h,0b1h,002h,001h,002h,061h,020h,0b1h,0b1h,0b1h,002h,0b1h,002h,071h	; 6777  .p.....a ......q
	defb 020h,020h,002h,0b1h,0b1h,021h,070h,070h,060h,0b1h,0b1h,0b1h,060h,060h,060h,060h	; 6787    ...!pp`...````
	defb 0b0h	; 6797

; ----------------------------------------------------------------------
; DATOS teclas: Las ocho teclas: fila y bit de cada una
;   0x6798..0x67a9  (17 bytes)
DATA_teclas:
	defb 008h,020h,007h,010h,007h,080h,007h,001h,008h,020h,004h,010h,004h,040h,002h,040h	; 6798  . ....... ...@.@
	defb 004h	; 67a8

; ----------------------------------------------------------------------
; DATOS fin_teclas: Dos bytes que nadie lee
;   0x67a9..0x67ab  (2 bytes)
DATA_fin_teclas:
	defb 0ffh,0ffh	; 67a9

; ----------------------------------------------------------------------
; DATOS medidas_del_tipo: Alto y ancho para chocar de cada tipo
;   0x67ab..0x67eb  (64 bytes)
DATA_medidas_del_tipo:
	defb 028h,018h,000h,000h,000h,000h,028h,01ch,000h,000h,018h,018h,000h,000h,008h,008h	; 67ab  (.....(.........
	defb 018h,018h,028h,01ch,000h,000h,020h,020h,000h,000h,020h,020h,000h,000h,010h,020h	; 67bb  ..(...  ..  ... 
	defb 000h,000h,000h,000h,000h,000h,028h,020h,039h,020h,028h,020h,000h,000h,000h,000h	; 67cb  ......( 9 ( ....
	defb 000h,000h,039h,020h,039h,020h,039h,020h,010h,018h,010h,018h,010h,018h,010h,018h	; 67db  ..9 9 9 ........

; ----------------------------------------------------------------------
; DATOS cosas_del_nivel: Lo que hay en el nivel: tipo, Y y X; 0xFF acaba
;   0x67eb..0x6904  (281 bytes)
DATA_cosas_del_nivel:
	defb 000h,07ch,001h,068h,000h,015h,0c0h,001h,016h,007h,01ch,0bah,000h,048h,000h,01dh	; 67eb  .|.h.........H..
	defb 0aah,000h,010h,002h,01eh,022h,000h,0e4h,003h,01fh,03ah,000h,01ch,006h,003h,058h	; 67fb  ....."....:....X
	defb 001h,0f0h,001h,003h,038h,001h,0b0h,003h,003h,038h,001h,060h,004h,003h,0ech,001h	; 680b  ....8....8.`....
	defb 0e8h,004h,003h,0ech,001h,050h,005h,003h,0ech,001h,098h,005h,003h,080h,001h,020h	; 681b  .....P......... 
	defb 007h,008h,0b0h,001h,090h,001h,008h,0b0h,001h,0a8h,001h,008h,09eh,001h,09ch,001h	; 682b  ................
	defb 005h,0fch,001h,060h,003h,005h,0fch,001h,0e0h,003h,005h,0fch,001h,070h,004h,005h	; 683b  ...`.........p..
	defb 0fch,001h,0d8h,004h,005h,0fch,001h,040h,005h,006h,090h,001h,020h,001h,006h,0e0h	; 684b  .......@.... ...
	defb 001h,070h,003h,006h,0e0h,000h,038h,006h,00ah,080h,001h,028h,002h,00ah,0b9h,000h	; 685b  .p....8....(....
	defb 000h,004h,00ah,061h,001h,000h,004h,00ah,05fh,001h,018h,006h,00ah,0dfh,000h,018h	; 686b  ...a...._.......
	defb 006h,00ch,098h,001h,07ah,000h,00ch,068h,001h,042h,002h,00ch,068h,001h,01ah,004h	; 687b  ....z..h.B..h...
	defb 00eh,000h,001h,060h,000h,00eh,0e0h,001h,080h,001h,00eh,04eh,001h,040h,002h,00eh	; 688b  ...`.......N.@..
	defb 060h,000h,040h,002h,00eh,04eh,001h,010h,004h,00eh,078h,000h,010h,004h,00eh,0e0h	; 689b  `.@..N....x.....
	defb 001h,0d8h,004h,00eh,040h,001h,038h,006h,012h,0e0h,001h,0c0h,003h,013h,0f8h,000h	; 68ab  ....@.8.........
	defb 0a8h,000h,013h,0e8h,000h,020h,002h,013h,058h,001h,078h,002h,013h,090h,000h,0f8h	; 68bb  ..... ..X.x.....
	defb 003h,013h,020h,000h,018h,004h,013h,038h,001h,030h,006h,013h,0bch,001h,008h,006h	; 68cb  .. ....8.0......
	defb 014h,08bh,001h,040h,001h,019h,0bch,001h,098h,002h,01ah,0dch,001h,070h,004h,01bh	; 68db  ...@.........p..
	defb 0afh,001h,0f0h,006h,018h,0c8h,000h,058h,000h,018h,0b8h,000h,020h,002h,018h,030h	; 68eb  .......X.... ..0
	defb 000h,0f4h,003h,018h,048h,000h,02ch,006h,0ffh	; 68fb  ....H.,..

; ----------------------------------------------------------------------
; DATOS cosas_del_titulo: Lo mismo, para el titulo
;   0x6904..0x695f  (91 bytes)
DATA_cosas_del_titulo:
	defb 020h,088h,001h,058h,004h,020h,088h,001h,048h,004h,020h,088h,001h,038h,004h,020h	; 6904   ..X. ..H. ..8. 
	defb 088h,001h,028h,004h,020h,088h,001h,018h,004h,020h,088h,001h,008h,004h,020h,088h	; 6914  ..(. .... .... .
	defb 001h,0f8h,003h,020h,088h,001h,0e8h,003h,020h,088h,001h,0d8h,003h,020h,050h,001h	; 6924  ... .... .... P.
	defb 058h,004h,020h,050h,001h,048h,004h,020h,050h,001h,038h,004h,020h,050h,001h,028h	; 6934  X. P.H. P.8. P.(
	defb 004h,020h,050h,001h,018h,004h,020h,050h,001h,0f8h,003h,020h,050h,001h,0e8h,003h	; 6944  . P... P... P...
	defb 020h,050h,001h,0d8h,003h,020h,050h,001h,0c8h,003h,0ffh	; 6954   P... P....

; ----------------------------------------------------------------------
; DATOS andar: El paso del heroe: cuatro posturas, y lo que baja y avanza
;   0x695f..0x696a  (11 bytes)
DATA_andar:
	defb 000h,000h,003h,004h,007h,000h,003h,004h,007h,008h,008h	; 695f  ...........

; ----------------------------------------------------------------------
; DATOS salto_tabla: El salto del heroe: posturas, lo que sube y lo que avanza
;   0x696a..0x6975  (11 bytes)
DATA_salto_tabla:
	defb 000h,01ah,020h,021h,027h,00bh,00bh,00dh,00dh,008h,008h	; 696a  .. !'......

; ----------------------------------------------------------------------
; DATOS caer: La caida del heroe, a un lado y a otro
;   0x6975..0x697f  (10 bytes)
DATA_caer:
	defb 000h,00bh,00bh,008h,000h,000h,00dh,00dh,008h,000h	; 6975  ..........

; ----------------------------------------------------------------------
; DATOS trepar: Las posturas de la cuerda
;   0x697f..0x6984  (5 bytes)
DATA_trepar:
	defb 000h,00eh,00fh,010h,011h	; 697f

; ----------------------------------------------------------------------
; DATOS tajo: Las posturas del tajo
;   0x6984..0x6989  (5 bytes)
DATA_tajo:
	defb 000h,014h,015h,016h,017h	; 6984

; ----------------------------------------------------------------------
; DATOS patada_en_la_cuerda: Las de la patada en la cuerda
;   0x6989..0x698e  (5 bytes)
DATA_patada_en_la_cuerda:
	defb 000h,018h,018h,019h,019h	; 6989

; ----------------------------------------------------------------------
; DATOS patada: Las de la patada
;   0x698e..0x6998  (10 bytes)
DATA_patada:
	defb 000h,02ah,02bh,02ch,02dh,000h,028h,028h,029h,029h	; 698e  .*+,-.(())

; ----------------------------------------------------------------------
; DATOS salto_largo: La caida que acaba mal
;   0x6998..0x69a3  (11 bytes)
DATA_salto_largo:
	defb 000h,030h,036h,030h,036h,037h,037h,037h,037h,010h,010h	; 6998  .06067777..

; ----------------------------------------------------------------------
; DATOS salpicar: Las posturas de la salpicadura
;   0x69a3..0x69a6  (3 bytes)
DATA_salpicar:
	defb 001h,000h,002h	; 69a3

; ----------------------------------------------------------------------
; DATOS andar_marinero: El andar de los que patrullan
;   0x69a6..0x69ab  (5 bytes)
DATA_andar_marinero:
	defb 000h,000h,003h,004h,007h	; 69a6

; ----------------------------------------------------------------------
; DATOS nace_marinero: Lo que nace, por la izquierda y por la derecha: cuanto
;   se aparta en Y y X, velocidades, tipo y postura
;   0x69ab..0x69b7  (12 bytes)
DATA_nace_marinero:
	defb 000h,000h,000h,008h,003h,000h,000h,000h,000h,0f8h,003h,004h	; 69ab  ............

; ----------------------------------------------------------------------
; DATOS nace_tonel: Lo mismo, los toneles
;   0x69b7..0x69c3  (12 bytes)
DATA_nace_tonel:
	defb 010h,000h,000h,008h,005h,000h,010h,000h,000h,0f8h,005h,000h	; 69b7  ............

; ----------------------------------------------------------------------
; DATOS rodar: Como ruedan
;   0x69c3..0x69c8  (5 bytes)
DATA_rodar:
	defb 000h,000h,001h,000h,001h	; 69c3

; ----------------------------------------------------------------------
; DATOS nace_cosa: Lo que cae
;   0x69c8..0x69ce  (6 bytes)
DATA_nace_cosa:
	defb 000h,000h,008h,000h,007h,000h	; 69c8

; ----------------------------------------------------------------------
; DATOS caer_cosa: Como cae
;   0x69ce..0x69d3  (5 bytes)
DATA_caer_cosa:
	defb 000h,000h,003h,000h,003h	; 69ce

; ----------------------------------------------------------------------
; DATOS nace_colgado: El que cuelga de la cuerda
;   0x69d3..0x69d9  (6 bytes)
DATA_nace_colgado:
	defb 000h,0f0h,000h,000h,00bh,000h	; 69d3

; ----------------------------------------------------------------------
; DATOS balanceo: Sus posturas
;   0x69d9..0x69de  (5 bytes)
DATA_balanceo:
	defb 003h,000h,001h,000h,001h	; 69d9

; ----------------------------------------------------------------------
; DATOS vaiven: La cuerda sube o baja
;   0x69de..0x69df  (1 bytes)
DATA_vaiven:
	defb 000h	; 69de

; ----------------------------------------------------------------------
; DATOS nace_trepador: Los que bajan por las cuerdas
;   0x69df..0x69eb  (12 bytes)
DATA_nace_trepador:
	defb 000h,0e8h,008h,000h,00dh,000h,000h,0f8h,008h,000h,00dh,003h	; 69df  ............

; ----------------------------------------------------------------------
; DATOS trepar_malos: Sus posturas
;   0x69eb..0x69f0  (5 bytes)
DATA_trepar_malos:
	defb 002h,000h,002h,003h,005h	; 69eb

; ----------------------------------------------------------------------
; DATOS nace_pajaro: Los pajaros
;   0x69f0..0x69fc  (12 bytes)
DATA_nace_pajaro:
	defb 000h,000h,000h,008h,00fh,000h,000h,000h,000h,0f8h,00fh,002h	; 69f0  ............

; ----------------------------------------------------------------------
; DATOS volar: Su vuelo
;   0x69fc..0x6a01  (5 bytes)
DATA_volar:
	defb 000h,000h,003h,004h,007h	; 69fc

; ----------------------------------------------------------------------
; DATOS letrero_fin: El letrero del final
;   0x6a01..0x6a07  (6 bytes)
DATA_letrero_fin:
	defb 000h,000h,000h,000h,010h,000h	; 6a01

; ----------------------------------------------------------------------
; DATOS letrero_adios: El letrero de GAME OVER
;   0x6a07..0x6a0d  (6 bytes)
DATA_letrero_adios:
	defb 000h,000h,000h,000h,011h,000h	; 6a07

; ----------------------------------------------------------------------
; DATOS nace_pirata: Los piratas del sable
;   0x6a0d..0x6a19  (12 bytes)
DATA_nace_pirata:
	defb 000h,000h,000h,008h,013h,000h,000h,000h,000h,0f8h,013h,004h	; 6a0d  ............

; ----------------------------------------------------------------------
; DATOS andar_pirata: Su andar
;   0x6a19..0x6a1e  (5 bytes)
DATA_andar_pirata:
	defb 000h,000h,003h,004h,007h	; 6a19

; ----------------------------------------------------------------------
; DATOS gigante_quieto: Las posturas del gigante
;   0x6a1e..0x6a21  (3 bytes)
DATA_gigante_quieto:
	defb 000h,000h,003h	; 6a1e

; ----------------------------------------------------------------------
; DATOS gigante_vaiven: Cuanto le falta para cambiar de lado, y hacia cual
;   0x6a21..0x6a23  (2 bytes)
DATA_gigante_vaiven:
	defb 002h,0f8h	; 6a21

; ----------------------------------------------------------------------
; DATOS gigante_pega: Las posturas de levantar al heroe
;   0x6a23..0x6a26  (3 bytes)
DATA_gigante_pega:
	defb 001h,004h,005h	; 6a23

; ----------------------------------------------------------------------
; DATOS golpes_que_faltan: Golpes antes de tirarlo
;   0x6a26..0x6a27  (1 bytes)
DATA_golpes_que_faltan:
	defb 014h	; 6a26

; ----------------------------------------------------------------------
; DATOS nace_verdugo: Sin vidas, el pirata que empuja a la dama
;   0x6a27..0x6a2d  (6 bytes)
DATA_nace_verdugo:
	defb 000h,000h,000h,000h,013h,00ah	; 6a27

; ----------------------------------------------------------------------
; DATOS andar_verdugo: Su andar
;   0x6a2d..0x6a30  (3 bytes)
DATA_andar_verdugo:
	defb 000h,00ah,00dh	; 6a2d

; ----------------------------------------------------------------------
; DATOS nace_tiburon: El tiburon
;   0x6a30..0x6a36  (6 bytes)
DATA_nace_tiburon:
	defb 005h,000h,000h,000h,016h,000h	; 6a30

; ----------------------------------------------------------------------
; DATOS tiburon_posturas: Sus posturas
;   0x6a36..0x6a3f  (9 bytes)
DATA_tiburon_posturas:
	defb 001h,000h,001h,000h,000h,000h,000h,017h,000h	; 6a36  .........

; ----------------------------------------------------------------------
; DATOS ondear: La bandera al viento
;   0x6a3f..0x6a42  (3 bytes)
DATA_ondear:
	defb 001h,001h,002h	; 6a3f

; ----------------------------------------------------------------------
; DATOS beso: Las posturas de la pareja
;   0x6a42..0x6a48  (6 bytes)
DATA_beso:
	defb 001h,000h,001h,000h,003h,006h	; 6a42

; ----------------------------------------------------------------------
; DATOS teclas_truco: El truco: C, A, R, L, E y S
;   0x6a48..0x6a55  (13 bytes)
DATA_teclas_truco:
	defb 006h,001h,003h,040h,002h,080h,004h,002h,004h,004h,003h,001h,005h	; 6a48  ...@.........

; ----------------------------------------------------------------------
; DATOS sitio_letras: Por donde empieza la curva cada letra del titulo, y su
;   dibujo
;   0x6a55..0x6ac2  (109 bytes)
DATA_sitio_letras:
	defb 04ch,088h,001h,058h,004h,000h,048h,088h,001h,048h,004h,001h,044h,088h,001h,038h	; 6a55  L..X..H..H..D..8
	defb 004h,002h,040h,088h,001h,028h,004h,003h,03ch,088h,001h,018h,004h,004h,038h,088h	; 6a65  ..@..(..<.....8.
	defb 001h,008h,004h,005h,034h,088h,001h,0f8h,003h,006h,030h,088h,001h,0e8h,003h,007h	; 6a75  ....4.....0.....
	defb 02ch,088h,001h,0d8h,003h,008h,04ch,050h,001h,058h,004h,009h,048h,050h,001h,048h	; 6a85  ,.....LP.X..HP.H
	defb 004h,00ah,044h,050h,001h,038h,004h,00bh,040h,050h,001h,028h,004h,00ch,03ch,050h	; 6a95  ..DP.8..@P.(..<P
	defb 001h,018h,004h,00dh,034h,050h,001h,0f8h,003h,00eh,030h,050h,001h,0e8h,003h,00fh	; 6aa5  ....4P....0P....
	defb 02ch,050h,001h,0d8h,003h,010h,028h,050h,001h,0c8h,003h,011h,0ffh	; 6ab5  ,P....(P.....

; ----------------------------------------------------------------------
; DATOS curva_letras: La curva de las letras: velocidades y altura
;   0x6ac2..0x6bb3  (241 bytes)
DATA_curva_letras:
	defb 04fh,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h	; 6ac2  O...............
	defb 000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h	; 6ad2  ................
	defb 0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch	; 6ae2  ................
	defb 0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h	; 6af2  ................
	defb 000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h	; 6b02  ................
	defb 0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch	; 6b12  ................
	defb 0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h	; 6b22  ................
	defb 000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,004h,000h,000h,004h,000h,000h	; 6b32  ................
	defb 004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h	; 6b42  ................
	defb 000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h	; 6b52  ................
	defb 000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h	; 6b62  ................
	defb 004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h	; 6b72  ................
	defb 000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h	; 6b82  ................
	defb 000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h	; 6b92  ................
	defb 004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h	; 6ba2  ................
	defb 000h	; 6bb2

; ----------------------------------------------------------------------
; DATOS losetas: Las 256 losetas, ocho bytes cada una
;   0x6bb3..0x73b3  (2048 bytes)
DATA_losetas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h,0bfh,02ch,000h,018h,02ch	; 6bb3  ............,..,
	defb 01ch,02ch,018h,000h,03ch,000h,0ffh,000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 6bc3  .,..<...........
	defb 000h,000h,055h,0ffh,000h,000h,055h,0ffh,000h,000h,000h,000h,0c3h,00fh,0dfh,03ch	; 6bd3  ..U...U........<
	defb 0ffh,0fch,0f2h,0ceh,016h,00eh,016h,00eh,0ffh,0fch,0f2h,0cfh,000h,000h,0aah,0ffh	; 6be3  ................
	defb 000h,000h,050h,0c0h,000h,000h,000h,000h,000h,000h,055h,0ffh,000h,000h,000h,040h	; 6bf3  ..P.......U....@
	defb 003h,003h,000h,003h,00fh,000h,00fh,000h,000h,000h,000h,000h,0c0h,000h,0c0h,000h	; 6c03  ................
	defb 003h,00fh,03fh,0ffh,000h,02bh,01bh,02bh,000h,0c0h,0f0h,0fch,000h,0b0h,0b0h,0b0h	; 6c13  ..?..+.+........
	defb 01dh,02dh,01dh,02dh,01dh,00dh,000h,00fh,070h,070h,070h,070h,060h,040h,000h,0c0h	; 6c23  .-.-....pppp`@..
	defb 0dch,0ech,0f0h,0f8h,0fch,0feh,07fh,03fh,0bch,0dch,0ech,0f4h,0f8h,0fch,07eh,03fh	; 6c33  .......?......~?
	defb 003h,00fh,03fh,0ffh,0ffh,0fch,0f0h,0c0h,0ffh,0fch,0f0h,0c0h,000h,000h,000h,000h	; 6c43  ..?.............
	defb 000h,000h,000h,000h,003h,00fh,03fh,0ffh,03fh,03fh,000h,003h,02fh,017h,00fh,03fh	; 6c53  ......?.??../..?
	defb 000h,000h,00fh,03fh,0f0h,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0c5h,01fh	; 6c63  ...?............
	defb 03fh,00fh,0a3h,0fch,000h,000h,0aah,0ffh,01fh,08fh,0c7h,0e3h,0f1h,0f8h,0fch,0feh	; 6c73  ?...............
	defb 03fh,00fh,0a3h,0fch,000h,000h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,00fh,0a3h,0fch	; 6c83  ?.....W.....?...
	defb 003h,031h,018h,02ch,01ch,02ch,01ch,02ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 6c93  .1.,.,.,........
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,000h,000h,0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh	; 6ca3  <<<<<<<.........
	defb 000h,003h,0cfh,03fh,0ffh,0ffh,0ffh,0ffh,000h,000h,0aah,0ffh,000h,007h,04fh,0bfh	; 6cb3  ...?..........O.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,030h,0dch,030h,0c0h,000h,000h,000h	; 6cc3  .........0.0....
	defb 000h,0cah,0f3h,0fch,0ffh,0ffh,0ffh,0ffh,000h,000h,055h,0ffh,000h,000h,002h,000h	; 6cd3  ..........U.....
	defb 070h,030h,00ch,003h,00ch,030h,0c0h,0c0h,000h,003h,00ch,0ffh,00ch,003h,000h,000h	; 6ce3  p0...0..........
	defb 0c0h,0f0h,0fch,0ffh,03fh,0cfh,0f3h,0fch,000h,000h,000h,000h,0c0h,0f0h,0fch,0ffh	; 6cf3  ....?...........
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,03fh,0cfh,0f3h,0fch,0ffh,0ffh,0ffh,0ffh	; 6d03  ........?.......
	defb 000h,0c0h,0bfh,060h,0bfh,0c0h,000h,000h,038h,07ch,0ceh,086h,0ceh,07ch,038h,000h	; 6d13  ...`....8|...|8.
	defb 0c0h,0c0h,0c0h,030h,00fh,000h,000h,000h,0ffh,0cfh,030h,0fch,0f0h,0ech,0ffh,0efh	; 6d23  ...0......0.....
	defb 000h,000h,000h,001h,003h,00fh,073h,07fh,040h,042h,022h,035h,01eh,000h,037h,000h	; 6d33  ......s.@B"5..7.
	defb 002h,042h,044h,0ach,078h,000h,0ech,000h,000h,000h,000h,080h,0c0h,0f0h,0ceh,0feh	; 6d43  .BD.x...........
	defb 01ch,002h,006h,00eh,03eh,07eh,0feh,0feh,000h,000h,003h,00ch,033h,0cfh,03fh,0c3h	; 6d53  ....>~......3.?.
	defb 000h,000h,000h,0c0h,030h,0cch,0f2h,0feh,038h,080h,0c0h,0f0h,0fch,0feh,0feh,0feh	; 6d63  ....0...8.......
	defb 0eeh,0eeh,076h,03ah,00ch,006h,00eh,03eh,000h,001h,007h,00bh,021h,033h,03fh,01fh	; 6d73  ..v:...>....!3?.
	defb 0feh,0feh,0feh,08eh,006h,0e6h,086h,006h,0eeh,0eeh,0dch,0b0h,060h,0e0h,0f0h,0fch	; 6d83  ............`...
	defb 07eh,07ch,03eh,00eh,003h,00dh,03fh,000h,001h,043h,07fh,03fh,01fh,00fh,003h,000h	; 6d93  ~|>...?..C.?....
	defb 024h,000h,0f8h,0f8h,0f0h,0e0h,080h,000h,07fh,01fh,00eh,01ch,020h,058h,07eh,000h	; 6da3  $........... X~.
	defb 000h,033h,048h,0d4h,0c8h,0e3h,07fh,01ch,00eh,0f1h,00ch,03fh,0f8h,0f3h,00ch,003h	; 6db3  .3H........?....
	defb 070h,08fh,030h,0fch,01fh,0cfh,030h,0c0h,000h,0cch,012h,02bh,013h,0c3h,0feh,03ch	; 6dc3  p.0...0....+...<
	defb 000h,03ch,0c3h,0dbh,0c3h,03ch,000h,000h,000h,000h,0c0h,030h,0cch,030h,0c0h,000h	; 6dd3  .<...<.....0.0..
	defb 000h,002h,00bh,00fh,017h,00eh,016h,00ah,0aah,055h,0ffh,0ffh,000h,000h,000h,000h	; 6de3  .........U......
	defb 000h,0c0h,0e0h,0f0h,0f0h,0f8h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 6df3  ......xxxxxxxxxx
	defb 016h,00eh,016h,00eh,016h,00eh,016h,00eh,000h,0aah,0ffh,0ffh,000h,0ffh,0ffh,000h	; 6e03  ................
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0c0h,0f0h,0fch,0ffh,03fh,00fh,003h,000h	; 6e13  .U.U.U.U....?...
	defb 03fh,00fh,013h,01ch,01eh,01eh,01eh,000h,000h,0ffh,000h,0cch,033h,000h,000h,000h	; 6e23  ?...........3...
	defb 0ffh,0ffh,0ffh,0fch,0f3h,0cfh,000h,0ffh,0f3h,0cch,03ch,0ffh,033h,033h,000h,0ffh	; 6e33  ..........<.33..
	defb 000h,0ffh,0ebh,0f7h,000h,000h,0aah,0ffh,0ffh,0cch,0cch,0ffh,033h,033h,000h,0ffh	; 6e43  ............33..
	defb 000h,000h,000h,033h,0cch,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; 6e53  ...3............
	defb 0ffh,0ffh,000h,0bfh,02ch,000h,018h,02ch,01ch,02ch,018h,000h,03ch,000h,0ffh,000h	; 6e63  ....,..,.,..<...
	defb 003h,00fh,03fh,0fch,0f3h,0cfh,03fh,0ffh,000h,000h,000h,000h,003h,00fh,03fh,0fch	; 6e73  ..?...?.......?.
	defb 0f3h,0cfh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0cah,03fh,000h,000h,055h,0ffh	; 6e83  ..?........?..U.
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0cah,03fh,080h,0c0h,0e0h,0f0h,078h,03ch,01eh,00fh	; 6e93  .......?....x<..
	defb 037h,03bh,03dh,03ch,03ch,03ch,03ch,0bch,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 6ea3  7;=<<<<.........
	defb 02fh,01fh,02fh,01dh,02fh,017h,02bh,015h,000h,000h,000h,000h,000h,000h,070h,0f8h	; 6eb3  /././.+.......p.
	defb 0ffh,0cch,0cch,0f3h,00ch,033h,0cfh,03fh,0dfh,033h,0c9h,039h,0f9h,0c9h,0f9h,0c0h	; 6ec3  .....3.?.3.9....
	defb 0f3h,0fch,0f2h,0cfh,000h,000h,0aah,0ffh,080h,0c0h,0e0h,070h,038h,01ch,00eh,007h	; 6ed3  ...........p8...
	defb 0ffh,0feh,0f8h,0c0h,000h,003h,000h,03fh,080h,000h,080h,000h,080h,020h,00ah,080h	; 6ee3  .......?..... ..
	defb 000h,040h,000h,040h,000h,040h,000h,040h,010h,000h,010h,000h,010h,040h,010h,000h	; 6ef3  .@.@.@.@.....@..
	defb 084h,000h,084h,000h,084h,030h,084h,000h,080h,001h,080h,001h,080h,031h,08ch,001h	; 6f03  .....0.......1..
	defb 008h,000h,008h,000h,008h,002h,008h,000h,020h,000h,020h,000h,020h,008h,023h,000h	; 6f13  ........ . . .#.
	defb 000h,002h,000h,002h,000h,002h,000h,002h,000h,000h,000h,080h,0c0h,0c0h,0e0h,0c0h	; 6f23  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0fch,000h,0ffh,055h,000h,0fch,030h,000h	; 6f33  ...........U..0.
	defb 0ffh,0ffh,000h,033h,0cch,0cch,033h,033h,000h,01fh,039h,035h,00ah,000h,000h,000h	; 6f43  ...3..33..95....
	defb 000h,0f0h,0fch,0ach,050h,000h,000h,000h,0cch,0cch,033h,033h,0cch,0cch,033h,000h	; 6f53  ....P.....33..3.
	defb 000h,0ffh,0ffh,055h,0aah,000h,000h,000h,0fch,07ch,0bch,07ch,0bch,07ch,0bch,05ch	; 6f63  ...U.....|.|.|.\
	defb 030h,078h,0bch,07ch,0bch,07ch,0bch,05ch,084h,0cch,000h,0ffh,0ffh,033h,0ffh,000h	; 6f73  0x.|.|.\.....3..
	defb 02fh,015h,02fh,017h,00bh,000h,0aah,0ffh,0fch,0fch,0fch,0f8h,0f0h,000h,0aah,0ffh	; 6f83  /./.............
	defb 000h,0ffh,07fh,000h,02fh,01fh,02fh,017h,000h,0ffh,0feh,000h,0fch,0fch,0fch,0fch	; 6f93  ...././.........
	defb 0aah,000h,055h,000h,0aah,000h,055h,000h,000h,000h,000h,000h,003h,00eh,02bh,0bdh	; 6fa3  ..U...U.......+.
	defb 003h,00dh,036h,0dbh,06fh,0bfh,0ffh,0ffh,01fh,00fh,007h,083h,0c1h,0f0h,0ceh,0feh	; 6fb3  ..6.o...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0c0h,003h,00fh,03fh,0ffh,0ffh,0fch,0f0h,0c0h	; 6fc3  ..........?.....
	defb 0ffh,0fch,0f0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00fh,03fh,0ffh	; 6fd3  ..............?.
	defb 000h,0ffh,0ffh,03ch,0f3h,00fh,03fh,0ffh,0fch,0beh,05fh,02fh,08fh,0cbh,0e7h,0f3h	; 6fe3  ...<..?..._/....
	defb 000h,000h,000h,080h,0c0h,0e0h,0f0h,0f8h,0f9h,0f8h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ff3  ................
	defb 0e4h,0cah,013h,027h,05fh,08eh,062h,0f3h,07fh,007h,0dfh,0e5h,07fh,03fh,03fh,01fh	; 7003  ...'_.b......??.
	defb 0f9h,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0fch,0feh,0bfh,0beh,0ach,0d3h,00ch	; 7013  ................
	defb 000h,000h,000h,080h,0c0h,0e0h,0f0h,0e8h,01fh,00fh,003h,000h,000h,000h,000h,000h	; 7023  ................
	defb 0fch,0feh,0ffh,0ffh,0ffh,03fh,003h,000h,00fh,00fh,007h,007h,003h,003h,003h,001h	; 7033  .....?..........
	defb 000h,001h,003h,003h,003h,007h,00fh,00fh,03fh,00fh,00fh,003h,001h,000h,000h,000h	; 7043  ........?.......
	defb 0feh,0ffh,0ffh,0e7h,03fh,0ffh,03fh,00fh,060h,0beh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7053  ....?.?.`.......
	defb 0d8h,0ech,0fch,0fch,0feh,0ffh,0ffh,0fch,0c0h,047h,08fh,04fh,08fh,01fh,03fh,03fh	; 7063  .........G.O..??
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f0h,0e0h	; 7073  ................
	defb 0ffh,0ffh,0ffh,0fbh,0f0h,0c0h,000h,000h,000h,0b0h,0d8h,0fch,0fch,0fch,0fch,0fch	; 7083  ................
	defb 0ffh,03fh,000h,000h,000h,000h,000h,000h,0f0h,0c0h,000h,000h,000h,000h,000h,000h	; 7093  .?..............
	defb 03fh,01fh,00fh,003h,000h,000h,000h,000h,0ffh,0ffh,0fdh,0cfh,03fh,0ffh,03fh,003h	; 70a3  ?...........?.?.
	defb 068h,0dch,0f8h,0f0h,0e0h,0c0h,000h,000h,007h,08fh,00fh,0cfh,00fh,0cfh,003h,0c0h	; 70b3  h...............
	defb 0bch,05ch,0ach,0d4h,0e8h,074h,03ah,01dh,000h,000h,000h,000h,000h,000h,010h,008h	; 70c3  .\...t:.........
	defb 000h,018h,000h,018h,000h,000h,03ch,0ffh,000h,000h,000h,000h,010h,020h,040h,000h	; 70d3  ......<...... @.
	defb 000h,0e2h,031h,03ch,01fh,000h,007h,000h,000h,047h,08ch,03ch,0f8h,000h,0e0h,000h	; 70e3  ..1<.....G.<....
	defb 005h,003h,007h,00fh,00fh,01fh,01fh,01fh,0f1h,0edh,0cch,08ch,08ch,00ch,00ch,00ch	; 70f3  ................
	defb 000h,0ffh,001h,033h,0cdh,080h,0ffh,000h,080h,0c0h,0e0h,0e0h,0f0h,070h,070h,070h	; 7103  ...3.........ppp
	defb 03eh,03eh,00eh,056h,00eh,03eh,03eh,01fh,000h,000h,000h,000h,003h,00fh,03fh,0ffh	; 7113  >>.V.>>.......?.
	defb 003h,00fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,003h,00fh,03fh,0ffh,0ffh,0ffh,0ffh	; 7123  ..?........?....
	defb 00ch,000h,00ch,033h,0c7h,00fh,000h,00fh,007h,00bh,007h,00bh,007h,00bh,007h,00ah	; 7133  ...3............
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,000h,0ffh,0ffh,0ffh,000h,0ffh,000h,03ch	; 7143  ...............<
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0fch,0dfh,0efh,0d0h,038h,084h,0eeh,0ffh,0f7h	; 7153  ...........8....
	defb 00fh,01fh,03fh,033h,027h,048h,000h,000h,0f8h,0f1h,0f3h,0c3h,007h,04fh,04fh,0cfh	; 7163  ..?3'H.......OO.
	defb 0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0e7h,0c0h,0e0h,0f0h,0f0h,0e0h,0c0h,000h,000h	; 7173  ................
	defb 001h,003h,007h,00fh,00eh,01ch,079h,0f3h,09fh,0bfh,0bfh,07fh,0ffh,0ffh,0ffh,0ffh	; 7183  ......y.........
	defb 0cch,0cch,0cch,0cch,0cch,09ch,03ch,03ch,000h,000h,0ffh,0ffh,0fch,0f3h,00ch,0d1h	; 7193  ......<<........
	defb 000h,000h,000h,01fh,03fh,03fh,01fh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 71a3  ....??..........
	defb 000h,000h,000h,000h,000h,0fch,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,00fh	; 71b3  ................
	defb 000h,000h,000h,000h,000h,000h,0f0h,0fch,01fh,01fh,00fh,007h,007h,003h,00ch,030h	; 71c3  ...............0
	defb 008h,00bh,089h,08bh,0c9h,0ebh,0e9h,06bh,000h,000h,000h,000h,000h,00fh,0ffh,0ffh	; 71d3  .......k........
	defb 000h,000h,000h,00fh,0ffh,0ffh,0ffh,0f8h,003h,00fh,0ffh,0fch,0f0h,0c3h,00fh,03fh	; 71e3  ...............?
	defb 0e3h,0cfh,00fh,03fh,0ffh,0ffh,0ffh,0ffh,03ch,03ch,03ch,078h,0f0h,0f0h,0e0h,0c0h	; 71f3  ...?....<<<x....
	defb 01ch,03fh,03fh,00fh,030h,03ch,03ch,000h,0f3h,0cfh,0bch,0b3h,084h,0b3h,0b7h,0b7h	; 7203  .??.0<<.........
	defb 0ffh,0ffh,0ffh,0fch,0f2h,0ceh,03ch,0f2h,0b7h,0b7h,0b7h,0b7h,0b7h,0b7h,0b7h,0b7h	; 7213  ......<.........
	defb 0b7h,0b7h,0b7h,0b4h,0b3h,0bfh,0bch,0b3h,0f2h,0ceh,03ch,0f3h,0cfh,03fh,0ffh,0ffh	; 7223  ..........<..?..
	defb 003h,0f0h,0ffh,0ffh,0ffh,00fh,037h,033h,0ffh,000h,0fch,07fh,03fh,0cfh,000h,0c0h	; 7233  ......73....?...
	defb 02ch,01ch,02ch,01ch,02ch,01ch,02ch,000h,000h,000h,000h,0ffh,0f3h,0efh,00fh,0e3h	; 7243  ,.,.,.,.........
	defb 055h,055h,055h,055h,055h,055h,055h,055h,000h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7253  UUUUUUUU........
	defb 0c6h,036h,0c6h,036h,0f6h,0f6h,0f6h,0f6h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7263  .6.6............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,055h,0aah,000h	; 7273  .............U..
	defb 0f9h,0f9h,0f9h,0f3h,0c7h,08fh,03fh,03fh,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 7283  ......??........
	defb 0ffh,08fh,0f0h,0ffh,03fh,00fh,030h,033h,009h,00bh,048h,0cfh,000h,000h,0aah,0ffh	; 7293  ....?.03..H.....
	defb 054h,053h,05ch,0d3h,000h,000h,0aah,0ffh,000h,001h,003h,007h,00fh,00fh,00fh,00fh	; 72a3  TS\.............
	defb 000h,0ffh,03fh,0c0h,03fh,08fh,0f0h,0ffh,0ceh,0efh,0f3h,03ch,0cfh,0f3h,03fh,0c3h	; 72b3  ..?.?......<..?.
	defb 0ffh,0ffh,0ffh,03fh,03ch,0f0h,0c3h,00fh,0fch,0f8h,0f3h,0c7h,00fh,03fh,0ffh,0ffh	; 72c3  ...?<........?..
	defb 03fh,003h,03ch,03ch,03ch,03ch,03ch,000h,0fch,0e3h,01fh,03fh,03fh,03fh,01fh,000h	; 72d3  ?.<<<<<....???..
	defb 0ffh,0ffh,0ffh,00fh,080h,0c0h,000h,000h,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h	; 72e3  ................
	defb 0f8h,0f0h,0c0h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh	; 72f3  ................
	defb 000h,000h,000h,000h,000h,0ffh,000h,0ffh,081h,099h,099h,0c3h,0e7h,0c3h,099h,099h	; 7303  ................
	defb 000h,0ffh,0ffh,0ffh,000h,0ffh,000h,03ch,0feh,0fdh,0feh,0fdh,0eah,055h,0aah,000h	; 7313  .......<.....U..
	defb 00fh,00fh,04fh,0cfh,0cfh,0cfh,0cfh,0cfh,000h,001h,001h,007h,00fh,00fh,00fh,00fh	; 7323  ..O.............
	defb 000h,01eh,033h,033h,033h,033h,033h,01eh,000h,03eh,033h,033h,03eh,030h,030h,030h	; 7333  ..33333..>33>000
	defb 000h,01eh,033h,033h,03fh,030h,031h,01eh,000h,03eh,033h,033h,03eh,03ch,032h,031h	; 7343  ..33?01..>33><21
	defb 000h,01eh,033h,033h,033h,03fh,033h,033h,000h,078h,0cch,0cch,0cch,0cch,0c0h,077h	; 7353  ..333?33.x.....w
	defb 000h,000h,033h,033h,033h,033h,033h,01eh,000h,033h,033h,03bh,037h,033h,033h,033h	; 7363  ..33333..33;7333
	defb 000h,000h,000h,000h,003h,00fh,03fh,0fch,003h,00fh,03fh,0fch,0f0h,0c0h,000h,000h	; 7373  ......?...?.....
	defb 0f3h,0cch,030h,0cch,030h,008h,01ch,03ch,03ch,018h,013h,00ch,033h,04fh,03fh,0ffh	; 7383  ..0.0..<<...3O?.
	defb 0f3h,0cfh,03fh,0ffh,0ffh,0fch,0f3h,0cch,0ffh,0fch,0f3h,0cch,033h,0cfh,03fh,0ffh	; 7393  ..?.........3.?.
	defb 0cfh,0cfh,0cfh,0ceh,0cch,0cch,0c8h,0c0h,00eh,00ch,00ch,00ch,048h,0c0h,0c0h,080h	; 73a3  ............H...

; ----------------------------------------------------------------------
; DATOS colores_losetas: El color de cada loseta
;   0x73b3..0x74b3  (256 bytes)
DATA_colores_losetas:
	defb 011h,081h,061h,081h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,081h,0b1h,0e1h,0f1h,0e1h,0f1h	; 73b3  ..a.............
	defb 081h,061h,0b1h,0b1h,0b1h,0b1h,071h,0b1h,0b1h,081h,0b1h,0b1h,0b1h,061h,0e1h,081h	; 73c3  .a....q......a..
	defb 0b1h,0b1h,0b1h,071h,0b1h,0b1h,071h,071h,0b1h,0b1h,0b1h,0b1h,071h,071h,071h,0b1h	; 73d3  ...q..qq....qqq.
	defb 061h,081h,091h,081h,061h,041h,051h,081h,061h,0b1h,051h,081h,061h,041h,051h,081h	; 73e3  a...aAQ.a.Q.aAQ.
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,071h,0e1h,0f1h,0f1h,0f1h,0e1h,0f1h,0a1h,0e1h,0e1h,081h	; 73f3  .....q..........
	defb 0b1h,0b1h,0b1h,0b1h,081h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,081h,081h,0b1h	; 7403  ................
	defb 0b1h,0e1h,0b1h,0b1h,0b1h,0b1h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0f1h	; 7413  ................
	defb 0e1h,0e1h,0e1h,0b1h,0b1h,0e1h,0b1h,0b1h,0b1h,0b1h,0e1h,0f1h,0e1h,0f1h,0a1h,0e1h	; 7423  ................
	defb 0e1h,081h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 7433  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,011h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 7443  ................
	defb 0f1h,0f1h,0b1h,0b1h,0b1h,0b1h,081h,091h,0b1h,0b1h,091h,0b1h,0b1h,0efh,0efh,0feh	; 7453  ................
	defb 0b1h,021h,031h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; 7463  .!1.............
	defb 0b1h,071h,071h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; 7473  .qq.............
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,051h,0b1h,0b1h,0b1h,041h	; 7483  ...........Q...A
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,041h,081h,0b1h,041h,041h	; 7493  ...........A..AA
	defb 071h,071h,071h,071h,071h,071h,071h,071h,081h,081h,081h,061h,081h,081h,041h,041h	; 74a3  qqqqqqqq...a..AA

; ----------------------------------------------------------------------
; DATOS cifras: Las diez cifras del marcador: ancho, alto y dibujo
;   0x74b3..0x76a7  (500 bytes)
DATA_cifras:
	defb 003h,010h,000h,030h,0c0h,000h,0c0h,0e0h,010h,000h,0f0h,030h,000h,0f0h,030h,000h	; 74b3  ...0.......0..0.
	defb 0f0h,030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h	; 74c3  .0..0..0..0..0..
	defb 030h,000h,0f0h,030h,000h,0f0h,030h,000h,0e0h,010h,030h,0c0h,000h,0f0h,000h,000h	; 74d3  0..0..0...0.....
	defb 000h,000h,003h,010h,000h,000h,0c0h,000h,030h,0c0h,000h,0f0h,0c0h,030h,030h,0c0h	; 74e3  ........0....00.
	defb 000h,030h,0c0h,000h,030h,0c0h,000h,030h,0c0h,000h,030h,0c0h,000h,030h,0c0h,000h	; 74f3  .0..0..0..0..0..
	defb 030h,0c0h,000h,030h,0c0h,000h,030h,0c0h,000h,030h,000h,000h,0c0h,000h,000h,0c0h	; 7503  0..0..0..0......
	defb 000h,000h,000h,000h,003h,010h,000h,030h,0e0h,000h,0c0h,0f0h,030h,000h,0f0h,000h	; 7513  .......0....0...
	defb 000h,0f0h,000h,000h,0f0h,000h,000h,0e0h,000h,030h,080h,000h,0e0h,000h,000h,0c0h	; 7523  .........0......
	defb 000h,010h,080h,000h,030h,000h,030h,030h,000h,0f0h,030h,010h,0f0h,030h,0f0h,0c0h	; 7533  ....0.00..0..0..
	defb 000h,000h,000h,000h,000h,000h,003h,010h,000h,030h,0c0h,000h,0c0h,0e0h,030h,000h	; 7543  .........0....0.
	defb 0f0h,000h,000h,0f0h,000h,000h,0e0h,000h,000h,0c0h,000h,030h,000h,000h,0c0h,0c0h	; 7553  ...........0....
	defb 000h,000h,0e0h,000h,000h,0f0h,000h,000h,0f0h,000h,000h,0e0h,000h,000h,0c0h,000h	; 7563  ................
	defb 0f0h,000h,030h,000h,000h,000h,000h,000h,003h,010h,000h,0c0h,000h,030h,000h,030h	; 7573  ..0..........0.0
	defb 030h,000h,070h,030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h	; 7583  0.p0..0..0..0..0
	defb 030h,0f0h,030h,0c0h,0f0h,030h,000h,0f0h,000h,000h,0f0h,000h,000h,0f0h,000h,000h	; 7593  0.0..0..........
	defb 0c0h,000h,030h,000h,000h,030h,000h,000h,000h,000h,003h,010h,030h,0f0h,0c0h,030h	; 75a3  ..0..0......0..0
	defb 000h,0e0h,030h,000h,0c0h,030h,000h,080h,030h,000h,000h,030h,000h,000h,000h,0f0h	; 75b3  ..0..0..0..0....
	defb 000h,000h,030h,0c0h,000h,000h,0f0h,000h,000h,0f0h,000h,000h,0f0h,000h,000h,0f0h	; 75c3  ..0.............
	defb 030h,000h,0f0h,030h,000h,0c0h,000h,0f0h,000h,000h,000h,000h,003h,010h,000h,030h	; 75d3  0..0...........0
	defb 0c0h,000h,0c0h,0e0h,010h,000h,0c0h,030h,000h,080h,030h,000h,000h,030h,000h,000h	; 75e3  .......0..0..0..
	defb 030h,000h,0c0h,030h,030h,0e0h,030h,0c0h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h	; 75f3  0..00.0..0..0..0
	defb 000h,0f0h,030h,000h,0e0h,010h,030h,0c0h,000h,0f0h,000h,000h,000h,000h,003h,010h	; 7603  ..0...0.........
	defb 000h,000h,0c0h,000h,0f0h,0c0h,0f0h,030h,0c0h,0c0h,030h,0c0h,000h,030h,0c0h,000h	; 7613  .......0..0..0..
	defb 030h,0f0h,000h,030h,0c0h,000h,030h,0c0h,000h,0f0h,0c0h,000h,030h,0c0h,000h,030h	; 7623  0..0..0.....0..0
	defb 0c0h,000h,030h,080h,000h,030h,000h,000h,0c0h,000h,000h,0c0h,000h,000h,000h,000h	; 7633  ..0..0..........
	defb 003h,010h,000h,030h,0c0h,000h,0c0h,0e0h,010h,000h,0f0h,030h,000h,0f0h,030h,000h	; 7643  ...0.......0..0.
	defb 0f0h,010h,000h,0e0h,000h,0c0h,0c0h,000h,030h,000h,000h,0c0h,0c0h,010h,000h,0e0h	; 7653  ........0.......
	defb 030h,000h,0f0h,030h,000h,0f0h,030h,000h,0e0h,010h,030h,0c0h,000h,0f0h,000h,000h	; 7663  0..0..0...0.....
	defb 000h,000h,003h,010h,000h,030h,0c0h,000h,0c0h,0e0h,010h,000h,0f0h,030h,000h,0f0h	; 7673  .....0.......0..
	defb 030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h,030h,0f0h,000h,0c0h,0f0h,000h	; 7683  0..0..0..00.....
	defb 000h,0f0h,000h,000h,0f0h,000h,000h,0f0h,000h,000h,0e0h,030h,030h,0c0h,000h,0f0h	; 7693  ...........00...
	defb 000h,000h,000h,000h	; 76a3

; ----------------------------------------------------------------------
; DATOS nivel: El nivel: tamano, tablas, las dos ventanas y el cuadro
;   0x76a7..0x76e7  (64 bytes)
DATA_nivel:
	defb 000h,000h,000h,000h,0d1h,076h,0f3h,000h,045h,000h,008h,000h,003h,000h,01bh,001h	; 76a7  .....v..E.......
	defb 0b3h,06bh,0b3h,073h,072h,067h,0efh,00ah,0e7h,00ch,000h,000h,0ebh,067h,007h,096h	; 76b7  .k.srg.......g..
	defb 002h,002h,010h,01ch,004h,010h,080h,000h,038h,000h,001h,000h,00dh,00dh,006h,006h	; 76c7  ........8.......
	defb 000h,000h,000h,000h,0b4h,08eh,007h,091h,002h,093h,01ch,010h,004h,010h,038h,080h	; 76d7  ..............8.

; ======================================================================
; CODIGO 0x76e7..0x7e70  (1929 bytes)
; ======================================================================


dibuja_todo:		; Un cuadro entero: mover, desplazar, pintar y volcar
	call mueve_a_todos		;76e7   ; recorre las fichas y llama a la rutina de cada una
	call mueve_y_pinta		;76ea   ; los personajes, y despues el cuadro
	call pinta_personajes		;76ed   ; los personajes de cada ventana
	call vuelve_a_poner		;76f0   ; vuelve a crear los que se quedaron fuera y entran otra vez
	jp vuelca_cuadro		;76f3   ; lleva a la VRAM los dibujos y los colores
mueve_y_pinta:		; Los personajes, y despues el cuadro
	ld a,(097c0h)		;76f6   ; cuadros que le quedan al temblor
	or a			;76f9   ; cuadros que le quedan al temblor: es cero?
	jp nz,prepara_vacio		;76fa   ; no: un ret
desplaza_ventanas:		; Mueve cada ventana detras del heroe
	ld iy,(076abh)		;76fd   ; las ventanas del nivel
	ld b,(iy+000h)		;7701   ; cuantas ventanas, o hacia donde no corre
	res 7,b		;7704   ; quita el bit 7 de cuantas ventanas, o hacia donde no corre
	inc iy		;7706   ; IY al byte siguiente
desplaza_ventanas_1:
	push bc			;7708   ; guarda BC mientras llama a desplaza_x y desplaza_y
	xor a			;7709   ; A a cero, para losetas que ha corrido a lo ancho
	ld (08ddch),a		;770a   ; guarda losetas que ha corrido a lo ancho
	ld (08dddh),a		;770d   ; guarda losetas que ha corrido a lo alto
	call desplaza_x		;7710   ; cuanto tiene que correr a lo ancho
	call desplaza_y		;7713   ; cuanto tiene que correr a lo alto
	call corre_ventana		;7716   ; corre las losetas y monta solo lo que entra
	ld a,(iy+000h)		;7719   ; cuantas ventanas, o hacia donde no corre
	bit 0,a		;771c   ; bit 0 de cuantas ventanas, o hacia donde no corre?
	call nz,ventana_pegada		;771e   ; la segunda ventana va pegada a la primera
	ld bc,00015h		;7721   ; 21: para sumarlo
	add iy,bc		;7724   ; IY, 21 mas: a lo que sigue
	pop bc			;7726   ; BC otra vez: se monta la ventana entera
	djnz desplaza_ventanas_1		;7727   ; repite desde 0x7708, B vueltas: losetas que ha corrido a lo ancho
	xor a			;7729   ; A a cero, para se monta la ventana entera
	ld (08de5h),a		;772a   ; guarda se monta la ventana entera
	jp prepara_vacio		;772d   ; un ret
corre_ventana:		; Corre las losetas y monta solo lo que entra
	ld a,(08de5h)		;7730   ; se monta la ventana entera
	or (iy+000h)		;7733   ; cuantas ventanas, o hacia donde no corre
	bit 1,a		;7736   ; bit 1 de se monta la ventana entera?
	jp nz,monta_ventana		;7738   ; si: monta la ventana entera
	ld a,(08ddch)		;773b   ; losetas que ha corrido a lo ancho
	or a			;773e   ; losetas que ha corrido a lo ancho: es cero?
	jr z,corre_ventana_2		;773f   ; si: adelante, a 0x776E: losetas que ha corrido a lo alto
	bit 7,a		;7741   ; bit 7 de losetas que ha corrido a lo ancho?
	jr z,corre_ventana_1		;7743   ; no: adelante, a 0x7747: ancho de la ventana
	neg		;7745   ; losetas que ha corrido a lo ancho, con el signo cambiado
corre_ventana_1:
	cp (iy+00fh)		;7747   ; ancho de la ventana
	jp nc,monta_ventana		;774a   ; no: monta la ventana entera
	ld a,(08dddh)		;774d   ; losetas que ha corrido a lo alto
	neg		;7750   ; losetas que ha corrido a lo alto, con el signo cambiado
	ld c,a			;7752   ; losetas que ha corrido a lo alto, a C
	call con_signo		;7753   ; BC, C con su signo
	ld l,(iy+007h)		;7756   ; fila de la ventana
	ld h,(iy+008h)		;7759   ; fila, byte alto
	push hl			;775c   ; guarda HL mientras llama a corre_a_lo_ancho
	add hl,bc			;775d   ; HL + el numero con signo
	ld (iy+007h),l		;775e   ; guarda fila de la ventana
	ld (iy+008h),h		;7761   ; guarda fila, byte alto
	call corre_a_lo_ancho		;7764   ; corre las losetas a lo ancho
	pop hl			;7767   ; HL otra vez: fila de la ventana
	ld (iy+007h),l		;7768   ; guarda fila de la ventana
	ld (iy+008h),h		;776b   ; guarda fila, byte alto
corre_ventana_2:
	ld a,(08dddh)		;776e   ; losetas que ha corrido a lo alto
	or a			;7771   ; losetas que ha corrido a lo alto: es cero?
	ret z			;7772   ; sale de corre_ventana si es cero: losetas que ha corrido a lo alto
	bit 7,a		;7773   ; bit 7 de losetas que ha corrido a lo alto?
	jr z,corre_ventana_3		;7775   ; no: adelante, a 0x7779: alto de la ventana
	neg		;7777   ; losetas que ha corrido a lo alto, con el signo cambiado
corre_ventana_3:
	cp (iy+010h)		;7779   ; alto de la ventana
	jp nc,monta_ventana		;777c   ; no: monta la ventana entera
	jp corre_a_lo_alto		;777f   ; corre las losetas a lo alto
ventana_pegada:		; La segunda ventana va pegada a la primera
	res 0,a		;7782   ; quita el bit 0 de A
	ld (iy+015h),a		;7784
	ld c,(iy+01eh)		;7787
	ld b,(iy+01fh)		;778a
	ld l,(iy+005h)		;778d   ; columna de la ventana
	ld h,(iy+006h)		;7790   ; columna, byte alto
	add hl,bc			;7793   ; HL + BC
	ld (iy+01ah),l		;7794
	ld (iy+01bh),h		;7797
	ld c,(iy+019h)		;779a
	call con_signo		;779d   ; BC, C con su signo
	ld l,(iy+007h)		;77a0   ; fila de la ventana
	ld h,(iy+008h)		;77a3   ; fila, byte alto
	add hl,bc			;77a6   ; HL + el numero con signo
	ld (iy+01ch),l		;77a7
	ld (iy+01dh),h		;77aa
	ld bc,00015h		;77ad   ; 21: para sumarlo
	add iy,bc		;77b0   ; IY, 21 mas: a lo que sigue
	jp corre_ventana		;77b2   ; corre las losetas y monta solo lo que entra
desplaza_x:		; Cuanto tiene que correr a lo ancho
	ld de,0000eh		;77b5
	call donde_esta_el_que_sigue		;77b8   ; la posicion del que sigue la ventana, en losetas
	ld e,(iy+005h)		;77bb   ; columna de la ventana
	ld d,(iy+006h)		;77be   ; columna, byte alto
	or a			;77c1   ; sin acarreo, para restar bien
	sbc hl,de		;77c2   ; HL - DE
	ld a,l			;77c4
	sub (iy+001h)		;77c5   ; columna donde se quiere a quien sigue
	ret z			;77c8   ; sale de desplaza_x si es cero: columna donde se quiere a quien sigue
	jp m,desplaza_x_2		;77c9   ; si es negativo, por el otro lado
	jr c,desplaza_x_2		;77cc   ; si: adelante, a 0x77E7: cuantas ventanas, o hacia donde no corre
	ld a,l			;77ce
	sub (iy+002h)		;77cf   ; la columna, yendo a la izquierda
	ret z			;77d2   ; sale de desplaza_x si es cero: la columna, yendo a la izquierda
	jp nc,desplaza_x_1		;77d3   ; no: adelante, a 0x77D7: cuantas ventanas, o hacia donde no corre
	ret			;77d6   ; fin de desplaza_x
desplaza_x_1:
	ld e,a			;77d7
	ld a,(iy+000h)		;77d8   ; cuantas ventanas, o hacia donde no corre
	and 0a0h		;77db   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0xA0
	ret nz			;77dd   ; sale de desplaza_x si no es cero: cuantas ventanas, o hacia donde no corre
	res 4,(iy+000h)		;77de   ; quita el bit 4: cuantas ventanas, o hacia donde no corre
	call tope_de_la_derecha		;77e2   ; ni del final por la derecha
	jr desplaza_x_3		;77e5   ; adelante, a 0x77F5: losetas que ha corrido a lo ancho
desplaza_x_2:
	ld e,a			;77e7
	ld a,(iy+000h)		;77e8   ; cuantas ventanas, o hacia donde no corre
	and 090h		;77eb   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0x90
	ret nz			;77ed   ; sale de desplaza_x si no es cero: cuantas ventanas, o hacia donde no corre
	res 5,(iy+000h)		;77ee   ; quita el bit 5: cuantas ventanas, o hacia donde no corre
	call tope_de_la_izquierda		;77f2   ; ni del principio por la izquierda
desplaza_x_3:
	ld a,e			;77f5
	ld (08ddch),a		;77f6   ; guarda losetas que ha corrido a lo ancho
	ld d,000h		;77f9   ; D a cero: solo cuenta E
	bit 7,a		;77fb   ; bit 7 de A?
	jr z,desplaza_x_4		;77fd   ; no: adelante, a 0x7800: columna de la ventana
	dec d			;77ff   ; D a cero: solo cuenta E - 1
desplaza_x_4:
	ld l,(iy+005h)		;7800   ; columna de la ventana
	ld h,(iy+006h)		;7803   ; columna, byte alto
	add hl,de			;7806   ; HL + DE
	ld (iy+005h),l		;7807   ; guarda columna de la ventana
	ld (iy+006h),h		;780a   ; guarda columna, byte alto
	ret			;780d   ; fin de desplaza_x
desplaza_y:		; Cuanto tiene que correr a lo alto
	ld de,0000ch		;780e
	call donde_esta_el_que_sigue		;7811   ; la posicion del que sigue la ventana, en losetas
	ld e,(iy+007h)		;7814   ; fila de la ventana
	ld d,(iy+008h)		;7817   ; fila, byte alto
	or a			;781a   ; sin acarreo, para restar bien
	sbc hl,de		;781b   ; HL - DE
	ld a,l			;781d
	sub (iy+003h)		;781e   ; fila donde se quiere a quien sigue
	ret z			;7821   ; sale de desplaza_y si es cero: fila donde se quiere a quien sigue
	jp m,desplaza_y_2		;7822   ; si es negativo, por el otro lado
	jr c,desplaza_y_2		;7825   ; si: adelante, a 0x7840: cuantas ventanas, o hacia donde no corre
	ld a,l			;7827
	sub (iy+004h)		;7828   ; la fila, yendo hacia arriba
	ret z			;782b   ; sale de desplaza_y si es cero: la fila, yendo hacia arriba
	jp nc,desplaza_y_1		;782c   ; no: adelante, a 0x7830: cuantas ventanas, o hacia donde no corre
	ret			;782f   ; fin de desplaza_y
desplaza_y_1:
	ld e,a			;7830
	ld a,(iy+000h)		;7831   ; cuantas ventanas, o hacia donde no corre
	and 044h		;7834   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0x44
	ret nz			;7836   ; sale de desplaza_y si no es cero: cuantas ventanas, o hacia donde no corre
	res 3,(iy+000h)		;7837   ; quita el bit 3: cuantas ventanas, o hacia donde no corre
	call tope_de_abajo		;783b   ; no pasa del final del nivel
	jr desplaza_y_3		;783e   ; adelante, a 0x784E: losetas que ha corrido a lo alto
desplaza_y_2:
	ld e,a			;7840
	ld a,(iy+000h)		;7841   ; cuantas ventanas, o hacia donde no corre
	and 048h		;7844   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0x48
	ret nz			;7846   ; sale de desplaza_y si no es cero: cuantas ventanas, o hacia donde no corre
	res 2,(iy+000h)		;7847   ; quita el bit 2: cuantas ventanas, o hacia donde no corre
	call tope_de_arriba		;784b   ; ni del principio
desplaza_y_3:
	ld a,e			;784e
	ld (08dddh),a		;784f   ; guarda losetas que ha corrido a lo alto
	ld d,000h		;7852   ; D a cero: solo cuenta E
	bit 7,a		;7854   ; bit 7 de A?
	jr z,desplaza_y_4		;7856   ; no: adelante, a 0x7859: fila de la ventana
	dec d			;7858   ; D a cero: solo cuenta E - 1
desplaza_y_4:
	ld l,(iy+007h)		;7859   ; fila de la ventana
	ld h,(iy+008h)		;785c   ; fila, byte alto
	add hl,de			;785f   ; HL + DE
	ld (iy+007h),l		;7860   ; guarda fila de la ventana
	ld (iy+008h),h		;7863   ; guarda fila, byte alto
	ret			;7866   ; fin de desplaza_y
donde_esta_el_que_sigue:		; La posicion del que sigue la ventana, en losetas
	ld l,(iy+009h)		;7867   ; a quien sigue
	ld h,(iy+00ah)		;786a   ; a quien sigue, byte alto
	add hl,de			;786d   ; HL + DE
	ld a,(hl)			;786e   ; lee el byte que toca
	inc hl			;786f   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7870
	ld l,a			;7871
	srl h		;7872   ; entre 2: a quien sigue, byte alto
	rr l		;7874   ; L: a la derecha, con el acarreo
	srl h		;7876   ; H: entre 2
	rr l		;7878   ; L: a la derecha, con el acarreo
	srl h		;787a   ; H: entre 2
	rr l		;787c   ; L: a la derecha, con el acarreo
	ret			;787e   ; fin de donde_esta_el_que_sigue
tope_de_abajo:		; No pasa del final del nivel
	ld hl,(076afh)		;787f   ; alto del nivel, en losetas
	ld a,(iy+010h)		;7882   ; alto de la ventana
	bit 0,(iy+000h)		;7885   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,tope_de_abajo_1		;7889   ; si: adelante, a 0x788E
	add a,(iy+018h)		;788b
tope_de_abajo_1:
	ld c,a			;788e   ; alto de la ventana, a C
	xor a			;788f   ; A a cero, y sin acarreo
	ld b,a			;7890
	sbc hl,bc		;7891   ; alto del nivel, en losetas - BC
	ld c,l			;7893   ; alto del nivel, en losetas, byte bajo, a C
	ld b,h			;7894   ; alto del nivel, en losetas, byte alto, a B
	ld l,(iy+007h)		;7895   ; fila de la ventana
	ld h,(iy+008h)		;7898   ; fila, byte alto
	ld d,000h		;789b   ; D a cero: solo cuenta E
	add hl,de			;789d   ; HL + DE
	sbc hl,bc		;789e   ; HL - BC
	ret c			;78a0   ; sale de tope_de_abajo si hay acarreo
	ld a,e			;78a1
	sub l			;78a2
	ld e,a			;78a3
	set 2,(iy+000h)		;78a4   ; pone el bit 2: cuantas ventanas, o hacia donde no corre
	ret			;78a8   ; fin de tope_de_abajo
tope_de_arriba:		; Ni del principio
	ld l,(iy+007h)		;78a9   ; fila de la ventana
	ld h,(iy+008h)		;78ac   ; fila, byte alto
	ld bc,00000h		;78af
	bit 0,(iy+000h)		;78b2   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,tope_de_arriba_1		;78b6   ; si: adelante, a 0x78BE: fila donde empieza el nivel
	ld c,(iy+019h)		;78b8
	call con_signo		;78bb   ; BC, C con su signo
tope_de_arriba_1:
	add hl,bc			;78be   ; HL + el numero con signo
	ld bc,(076a9h)		;78bf   ; fila donde empieza el nivel
	or a			;78c3   ; sin acarreo, para restar bien
	sbc hl,bc		;78c4   ; el numero con signo - fila donde empieza el nivel
	ld d,0ffh		;78c6
	adc hl,de		;78c8   ; el numero con signo + DE
	jr z,tope_de_arriba_2		;78ca   ; si: adelante, a 0x78D0: pone el bit 3
	ret p			;78cc   ; sale de tope_de_arriba si positivo
	ld a,e			;78cd
	sub l			;78ce   ; A - el numero con signo, byte bajo
	ld e,a			;78cf
tope_de_arriba_2:
	set 3,(iy+000h)		;78d0   ; pone el bit 3: cuantas ventanas, o hacia donde no corre
	ret			;78d4   ; fin de tope_de_arriba
tope_de_la_derecha:		; Ni del final por la derecha
	ld hl,(076adh)		;78d5   ; ancho del nivel, en losetas
	ld a,(iy+00fh)		;78d8   ; ancho de la ventana
	bit 0,(iy+000h)		;78db   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,tope_de_la_derecha_1		;78df   ; si: adelante, a 0x78E4
	add a,(iy+016h)		;78e1
tope_de_la_derecha_1:
	ld c,a			;78e4   ; ancho de la ventana, a C
	xor a			;78e5   ; A a cero, y sin acarreo
	ld b,a			;78e6
	sbc hl,bc		;78e7   ; ancho del nivel, en losetas - BC
	ld c,l			;78e9   ; ancho del nivel, en losetas, byte bajo, a C
	ld b,h			;78ea   ; ancho del nivel, en losetas, byte alto, a B
	ld l,(iy+005h)		;78eb   ; columna de la ventana
	ld h,(iy+006h)		;78ee   ; columna, byte alto
	ld d,000h		;78f1   ; D a cero: solo cuenta E
	add hl,de			;78f3   ; HL + DE
	sbc hl,bc		;78f4   ; HL - BC
	ret c			;78f6   ; sale de tope_de_la_derecha si hay acarreo
	ld a,e			;78f7
	sub l			;78f8
	ld e,a			;78f9
	set 5,(iy+000h)		;78fa   ; pone el bit 5: cuantas ventanas, o hacia donde no corre
	ret			;78fe   ; fin de tope_de_la_derecha
tope_de_la_izquierda:		; Ni del principio por la izquierda
	ld l,(iy+005h)		;78ff   ; columna de la ventana
	ld h,(iy+006h)		;7902   ; columna, byte alto
	ld bc,00000h		;7905
	bit 0,(iy+000h)		;7908   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,tope_de_la_izquierda_1		;790c   ; si: adelante, a 0x7914: el nivel: donde se paran las ventanas
	ld c,(iy+017h)		;790e
	call con_signo		;7911   ; BC, C con su signo
tope_de_la_izquierda_1:
	add hl,bc			;7914   ; HL + el numero con signo
	ld bc,(076a7h)		;7915   ; el nivel: donde se paran las ventanas
	or a			;7919   ; sin acarreo, para restar bien
	sbc hl,bc		;791a   ; el numero con signo - el nivel: donde se paran las ventanas
	ld d,0ffh		;791c
	adc hl,de		;791e   ; el numero con signo + DE
	jr z,tope_de_la_izquierda_2		;7920   ; si: adelante, a 0x7926: pone el bit 4
	ret p			;7922   ; sale de tope_de_la_izquierda si positivo
	ld a,e			;7923
	sub l			;7924   ; A - el numero con signo, byte bajo
	ld e,a			;7925
tope_de_la_izquierda_2:
	set 4,(iy+000h)		;7926   ; pone el bit 4: cuantas ventanas, o hacia donde no corre
	ret			;792a   ; fin de tope_de_la_izquierda
corre_a_lo_ancho:		; Corre las losetas a lo ancho
	ld b,000h		;792b
	ld a,(08ddch)		;792d   ; losetas que ha corrido a lo ancho
	bit 7,a		;7930   ; bit 7 de losetas que ha corrido a lo ancho?
	jr z,corre_a_lo_ancho_2		;7932   ; no: adelante, a 0x7975: el mapa de losetas
	neg		;7934   ; losetas que ha corrido a lo ancho, con el signo cambiado
	ld c,a			;7936   ; losetas que ha corrido a lo ancho, a C
	ld l,(iy+00dh)		;7937   ; el final del mapa
	ld h,(iy+00eh)		;793a   ; el final del mapa, byte alto
	push hl			;793d   ; guarda HL, que saldra en DE
	or a			;793e   ; sin acarreo, para restar bien
	sbc hl,bc		;793f   ; HL - BC
	ld a,(iy+00fh)		;7941   ; ancho de la ventana
	sub c			;7944   ; ancho de la ventana - losetas que ha corrido a lo ancho
	ld c,a			;7945   ; ancho de la ventana - losetas que ha corrido a lo, a C
	pop de			;7946   ; DE, con lo que habia en HL
	ld a,(iy+010h)		;7947   ; alto de la ventana
corre_a_lo_ancho_1:
	push bc			;794a   ; guarda BC: hace falta para otra cosa
	push hl			;794b   ; guarda HL: hace falta para otra cosa
	push de			;794c   ; guarda DE, que saldra en HL
	lddr		;794d
	ld c,020h		;794f
	pop hl			;7951   ; HL, con lo que habia en DE
	sbc hl,bc		;7952   ; HL - BC
	ex de,hl			;7954   ; HL pasa a DE, y al reves
	pop hl			;7955   ; HL otra vez, como en 0x794B
	sbc hl,bc		;7956   ; HL - BC
	pop bc			;7958   ; BC otra vez: el mapa de losetas
	dec a			;7959   ; alto de la ventana - 1
	jr nz,corre_a_lo_ancho_1		;795a   ; no: atras, a 0x794A
	ld l,(iy+00bh)		;795c   ; el mapa de losetas
	ld h,(iy+00ch)		;795f   ; el mapa, byte alto
	ld a,(08ddch)		;7962   ; losetas que ha corrido a lo ancho
	neg		;7965   ; losetas que ha corrido a lo ancho, con el signo cambiado
	ld b,a			;7967   ; losetas que ha corrido a lo ancho, a B
	ld c,(iy+010h)		;7968   ; alto de la ventana
	xor a			;796b   ; A a cero, para fila del trozo que se monta
	ld (08ddah),a		;796c   ; guarda fila del trozo que se monta
	ld (08dd8h),a		;796f   ; guarda columna del trozo que se monta
	jp monta_lo_que_entra		;7972   ; monta solo la franja nueva
corre_a_lo_ancho_2:
	ld c,a			;7975   ; losetas que ha corrido a lo ancho, a C
	ld l,(iy+00bh)		;7976   ; el mapa de losetas
	ld h,(iy+00ch)		;7979   ; el mapa, byte alto
	push hl			;797c   ; guarda HL, que saldra en DE
	add hl,bc			;797d   ; HL + BC
	ld a,(iy+00fh)		;797e   ; ancho de la ventana
	sub c			;7981   ; ancho de la ventana - losetas que ha corrido a lo ancho
	ld c,a			;7982   ; ancho de la ventana - losetas que ha corrido a lo, a C
	pop de			;7983   ; DE, con lo que habia en HL
	ld a,(iy+010h)		;7984   ; alto de la ventana
corre_a_lo_ancho_3:
	push bc			;7987   ; guarda BC: el bucle lo gasta
	push hl			;7988   ; guarda HL: el bucle lo gasta
	push de			;7989   ; guarda DE, que saldra en HL
	ldir		;798a   ; copia BC bytes de HL a DE
	ld c,020h		;798c
	pop hl			;798e   ; HL, con lo que habia en DE
	add hl,bc			;798f   ; HL + BC
	ex de,hl			;7990   ; HL pasa a DE, y al reves
	pop hl			;7991   ; HL otra vez, como en 0x7988
	add hl,bc			;7992   ; HL + BC
	pop bc			;7993   ; BC otra vez: ancho de la ventana
	dec a			;7994   ; alto de la ventana - 1
	jr nz,corre_a_lo_ancho_3		;7995   ; no: atras, a 0x7987
	ld c,(iy+00fh)		;7997   ; ancho de la ventana
	ld b,a			;799a   ; alto de la ventana, a B
	ld d,a			;799b   ; alto de la ventana, a D
	ld a,(08ddch)		;799c   ; losetas que ha corrido a lo ancho
	ld e,a			;799f   ; losetas que ha corrido a lo ancho, a E
	ld l,(iy+00bh)		;79a0   ; el mapa de losetas
	ld h,(iy+00ch)		;79a3   ; el mapa, byte alto
	add hl,bc			;79a6   ; HL + BC
	sbc hl,de		;79a7   ; HL - DE
	ld b,a			;79a9   ; losetas que ha corrido a lo ancho, a B
	ld c,(iy+010h)		;79aa   ; alto de la ventana
	ld a,(iy+00fh)		;79ad   ; ancho de la ventana
	sub b			;79b0   ; ancho de la ventana - losetas que ha corrido a lo ancho
	ld (08dd8h),a		;79b1   ; guarda columna del trozo que se monta
	xor a			;79b4   ; A a cero, para fila del trozo que se monta
	ld (08ddah),a		;79b5   ; guarda fila del trozo que se monta
	jp monta_lo_que_entra		;79b8   ; monta solo la franja nueva
corre_a_lo_alto:		; Corre las losetas a lo alto
	ld a,(08dddh)		;79bb   ; losetas que ha corrido a lo alto
	bit 7,a		;79be   ; bit 7 de losetas que ha corrido a lo alto?
	jr z,corre_a_lo_alto_3		;79c0   ; no: adelante, a 0x7A13: el mapa de losetas
	ld l,(iy+00dh)		;79c2   ; el final del mapa
	ld h,(iy+00eh)		;79c5   ; el final del mapa, byte alto
	ld e,(iy+00fh)		;79c8   ; ancho de la ventana
	dec e			;79cb   ; ancho de la ventana - 1
	ld d,000h		;79cc
	or a			;79ce   ; sin acarreo, para restar bien
	sbc hl,de		;79cf   ; HL - DE
	push hl			;79d1   ; guarda HL, que saldra en DE
	neg		;79d2   ; losetas que ha corrido a lo alto, con el signo cambiado
	ld bc,0ffe0h		;79d4   ; 32 menos, al sumarlo
corre_a_lo_alto_1:
	add hl,bc			;79d7   ; HL + 32 menos, al sumarlo
	dec a			;79d8   ; losetas que ha corrido a lo alto - 1
	jr nz,corre_a_lo_alto_1		;79d9   ; no: atras, a 0x79D7: ancho de la ventana
	pop de			;79db   ; DE, con lo que habia en HL
	ld c,(iy+00fh)		;79dc   ; ancho de la ventana
	ld b,000h		;79df
	ld a,(08dddh)		;79e1   ; losetas que ha corrido a lo alto
	add a,(iy+010h)		;79e4   ; alto de la ventana
corre_a_lo_alto_2:
	ex af,af'			;79e7   ; guarda A en el otro juego
	push bc			;79e8   ; guarda BC: el bucle lo gasta
	push hl			;79e9   ; guarda HL: el bucle lo gasta
	push de			;79ea   ; guarda DE, que saldra en HL
	ldir		;79eb   ; copia BC bytes de HL a DE
	ld bc,0ffe0h		;79ed   ; 32 menos, al sumarlo
	pop hl			;79f0   ; HL, con lo que habia en DE
	add hl,bc			;79f1   ; HL + 32 menos, al sumarlo
	ex de,hl			;79f2   ; HL pasa a DE, y al reves
	pop hl			;79f3   ; HL otra vez, como en 0x79E9
	add hl,bc			;79f4   ; HL + 32 menos, al sumarlo
	pop bc			;79f5   ; BC otra vez: el mapa de losetas
	ex af,af'			;79f6   ; recupera el A guardado: el mapa de losetas
	dec a			;79f7   ; losetas que ha corrido a lo alto - 1
	jr nz,corre_a_lo_alto_2		;79f8   ; no: atras, a 0x79E7
	ld l,(iy+00bh)		;79fa   ; el mapa de losetas
	ld h,(iy+00ch)		;79fd   ; el mapa, byte alto
	ld a,(08dddh)		;7a00   ; losetas que ha corrido a lo alto
	neg		;7a03   ; losetas que ha corrido a lo alto, con el signo cambiado
	ld c,a			;7a05   ; losetas que ha corrido a lo alto, a C
	ld b,(iy+00fh)		;7a06   ; ancho de la ventana
	xor a			;7a09   ; A a cero, para columna del trozo que se monta
	ld (08dd8h),a		;7a0a   ; guarda columna del trozo que se monta
	ld (08ddah),a		;7a0d   ; guarda fila del trozo que se monta
	jp monta_lo_que_entra		;7a10   ; monta solo la franja nueva
corre_a_lo_alto_3:
	ld e,(iy+00bh)		;7a13   ; el mapa de losetas
	ld d,(iy+00ch)		;7a16   ; el mapa, byte alto
	ld bc,00020h		;7a19   ; 32: una fila del mapa mas abajo
	ld hl,00000h		;7a1c   ; 0: a lo que se suma
corre_a_lo_alto_4:
	add hl,bc			;7a1f   ; 0: a lo que se suma + 32: una fila del mapa mas abajo
	dec a			;7a20   ; losetas que ha corrido a lo alto - 1
	jr nz,corre_a_lo_alto_4		;7a21   ; no: atras, a 0x7A1F: ancho de la ventana
	add hl,de			;7a23   ; 0: a lo que se suma + DE
	ld c,(iy+00fh)		;7a24   ; ancho de la ventana
	ld a,(08dddh)		;7a27   ; losetas que ha corrido a lo alto
	neg		;7a2a   ; losetas que ha corrido a lo alto, con el signo cambiado
	add a,(iy+010h)		;7a2c   ; alto de la ventana
corre_a_lo_alto_5:
	ex af,af'			;7a2f   ; guarda A en el otro juego
	push bc			;7a30   ; guarda BC: el bucle lo gasta
	push hl			;7a31   ; guarda HL: el bucle lo gasta
	push de			;7a32   ; guarda DE, que saldra en HL
	ldir		;7a33   ; copia BC bytes de HL a DE
	ld c,020h		;7a35
	pop hl			;7a37   ; HL, con lo que habia en DE
	add hl,bc			;7a38   ; HL + BC
	ex de,hl			;7a39   ; HL pasa a DE, y al reves
	pop hl			;7a3a   ; HL otra vez, como en 0x7A31
	add hl,bc			;7a3b   ; HL + BC
	pop bc			;7a3c   ; BC otra vez, como en 0x7A30
	ex af,af'			;7a3d   ; recupera el A guardado
	dec a			;7a3e   ; losetas que ha corrido a lo alto - 1
	jr nz,corre_a_lo_alto_5		;7a3f   ; no: atras, a 0x7A2F
	ld l,e			;7a41
	ld h,d			;7a42
	ld bc,(08dddh)		;7a43   ; losetas que ha corrido a lo alto
	ld b,(iy+00fh)		;7a47   ; ancho de la ventana
	ld a,(iy+010h)		;7a4a   ; alto de la ventana
	sub c			;7a4d   ; alto de la ventana - C
	ld (08ddah),a		;7a4e   ; guarda fila del trozo que se monta
	xor a			;7a51   ; A a cero, para columna del trozo que se monta
	ld (08dd8h),a		;7a52   ; guarda columna del trozo que se monta
	jp monta_lo_que_entra		;7a55   ; monta solo la franja nueva
monta_ventana:		; Monta la ventana entera
	xor a			;7a58   ; A a cero, para columna del trozo que se monta
	ld (08dd8h),a		;7a59   ; guarda columna del trozo que se monta
	ld (08ddah),a		;7a5c   ; guarda fila del trozo que se monta
	ld l,(iy+00bh)		;7a5f   ; el mapa de losetas
	ld h,(iy+00ch)		;7a62   ; el mapa, byte alto
	ld b,(iy+00fh)		;7a65   ; ancho de la ventana
	ld c,(iy+010h)		;7a68   ; alto de la ventana
monta_lo_que_entra:		; Monta solo la franja nueva
	ld e,(iy+005h)		;7a6b   ; columna de la ventana
	ld d,(iy+006h)		;7a6e   ; columna, byte alto
	ld (08dd4h),de		;7a71   ; guarda X de la ventana, en losetas
	ld e,(iy+007h)		;7a75   ; fila de la ventana
	ld d,(iy+008h)		;7a78   ; fila, byte alto
	ld (08dd6h),de		;7a7b   ; guarda Y de la ventana, en losetas
	push iy		;7a7f   ; guarda IY mientras llama a monta_fondo
	call monta_fondo		;7a81   ; monta en el mapa las losetas de un trozo del nivel
	pop iy		;7a84   ; IY otra vez, como en 0x7A7F
	ret			;7a86   ; fin de monta_lo_que_entra
borra_y_pinta:		; Otra forma de volcar; nadie la llama
	call prepara_vacio		;7a87   ; un ret
	jp vuelca_cuadro		;7a8a   ; lleva a la VRAM los dibujos y los colores
borra_colores_a_mano:		; Los colores del cuadro a cero, sin contar; nadie la llama
	ld hl,09387h		;7a8d   ; los colores del cuadro
	ld de,09388h		;7a90   ; los colores del cuadro, a cero
	ld bc,0027fh		;7a93   ; 639 bytes
	ld (hl),000h		;7a96   ; 0, en los colores del cuadro
	ldir		;7a98   ; copia los colores del cuadro en: los colores del cuadro, a cero
	ret			;7a9a   ; fin de borra_colores_a_mano
prepara_vacio:		; Un ret: aqui no hace falta borrar
	exx			;7a9b   ; cambia al otro juego de registros: los dibujos de las losetas
	ld de,(076b7h)		;7a9c   ; los dibujos de las losetas
	ld bc,(076b9h)		;7aa0   ; los colores de las losetas
	exx			;7aa4   ; vuelve a los de antes: el cuadro montado, todo con la loseta 0
	call borra_cuadro		;7aa5   ; el cuadro montado, todo con la loseta 0
	ld hl,(082feh)		;7aa8   ; donde se monta el cuadro
	ld de,09107h		;7aab   ; el mapa de losetas de la ventana
	ld iy,09387h		;7aae   ; los colores del cuadro
	ld bc,(076c9h)		;7ab2   ; alto del cuadro, en losetas
prepara_vacio_1:
	push hl			;7ab6   ; guarda HL mientras llama a pinta_loseta
	push iy		;7ab7   ; guarda IY mientras llama a pinta_loseta
	push de			;7ab9   ; guarda DE, que saldra en HL
	ld a,(076cah)		;7aba   ; ancho del cuadro, en losetas
	ld b,a			;7abd   ; ancho del cuadro, en losetas, a B
prepara_vacio_2:
	ld a,(de)			;7abe   ; lee el mapa de losetas de la ventana
	exx			;7abf   ; cambia al otro juego de registros
	ld l,a			;7ac0   ; ancho del cuadro, en losetas, a L
	ld h,000h		;7ac1
	add hl,bc			;7ac3   ; HL + BC
	ld l,(hl)			;7ac4
	ld (iy+000h),l		;7ac5   ; guarda el color de esa celda
	exx			;7ac8   ; vuelve a los de antes
	or a			;7ac9   ; ancho del cuadro, en losetas: es cero?
	jr z,prepara_vacio_3		;7aca   ; si: adelante, a 0x7AD8
	exx			;7acc   ; cambia al otro juego de registros
	ld l,a			;7acd   ; ancho del cuadro, en losetas, a L
	ld h,000h		;7ace   ; H a cero, para multiplicar solo L
	add hl,hl			;7ad0   ; HL x 2, y quedan 2
	add hl,hl			;7ad1   ; HL x 2, y quedan 1
	add hl,hl			;7ad2   ; HL x 2, y ya esta
	add hl,de			;7ad3   ; HL + el mapa de losetas de la ventana
	exx			;7ad4   ; vuelve a los de antes: ocho bytes, sacados con la pila
	call pinta_loseta		;7ad5   ; ocho bytes, sacados con la pila
prepara_vacio_3:
	inc hl			;7ad8   ; HL al byte siguiente, para la proxima
	inc de			;7ad9   ; DE al byte siguiente, para la proxima
	inc iy		;7ada   ; IY al byte siguiente
	djnz prepara_vacio_2		;7adc   ; repite desde 0x7ABE, B vueltas
	pop hl			;7ade   ; HL, con lo que habia en DE
	ld de,00020h		;7adf   ; 32: una fila del mapa mas abajo
	add hl,de			;7ae2   ; HL + 32: una fila del mapa mas abajo
	pop iy		;7ae3   ; IY otra vez, como en 0x7AB7
	add iy,de		;7ae5   ; IY, 32 mas: a lo que sigue
	ex de,hl			;7ae7   ; HL pasa a DE, y al reves
	pop hl			;7ae8   ; HL otra vez, como en 0x7AB6
	ld a,c			;7ae9
	ld bc,00100h		;7aea   ; 256: para sumarlo
	add hl,bc			;7aed   ; HL + 256: para sumarlo
	ld c,a			;7aee
	dec c			;7aef
	jr nz,prepara_vacio_1		;7af0   ; no: atras, a 0x7AB6: ancho del cuadro, en losetas
	ret			;7af2   ; fin de prepara_vacio
pinta_loseta:		; Ocho bytes, sacados con la pila
	di			;7af3   ; sin interrupciones mientras: la pila, para volver a ponerla
	push bc			;7af4   ; guarda BC, que saldra en DE
	push de			;7af5   ; guarda DE: hace falta para otra cosa (la pila, para volver a ponerla)
	push hl			;7af6   ; guarda HL, que saldra en DE
	ld bc,00020h		;7af7
	ld (08dedh),sp		;7afa   ; guarda la pila, para volver a ponerla
	exx			;7afe   ; cambia al otro juego de registros
	ld sp,hl			;7aff
	exx			;7b00   ; vuelve a los de antes
	pop de			;7b01   ; DE, con lo que habia en HL
	ld (hl),e			;7b02
	add hl,bc			;7b03   ; HL + BC
	ld (hl),d			;7b04
	add hl,bc			;7b05   ; HL + BC
	pop de			;7b06   ; DE otra vez, como en 0x7AF5
	ld (hl),e			;7b07
	add hl,bc			;7b08   ; HL + BC
	ld (hl),d			;7b09
	add hl,bc			;7b0a   ; HL + BC
	pop de			;7b0b   ; DE, con lo que habia en BC
	ld (hl),e			;7b0c
	add hl,bc			;7b0d   ; HL + BC
	ld (hl),d			;7b0e
	add hl,bc			;7b0f   ; HL + BC
	pop de			;7b10   ; saca DE, que se guardo antes de llegar aqui
	ld (hl),e			;7b11
	add hl,bc			;7b12   ; HL + BC
	ld (hl),d			;7b13
	ld sp,(08dedh)		;7b14   ; la pila, para volver a ponerla
	pop hl			;7b18   ; saca HL, que se guardo antes de llegar aqui
	pop de			;7b19   ; saca DE, que se guardo antes de llegar aqui
	pop bc			;7b1a   ; saca BC, que se guardo antes de llegar aqui
	ei			;7b1b   ; vuelven las interrupciones, y con ellas la musica
	ret			;7b1c   ; fin de pinta_loseta
borra_cuadro:		; El cuadro montado, todo con la loseta 0
	ld hl,(082feh)		;7b1d   ; donde se monta el cuadro
	ld a,(076cah)		;7b20   ; ancho del cuadro, en losetas
	add a,l			;7b23   ; ancho del cuadro, en losetas + donde se monta el cuadro, byte bajo
	ld l,a			;7b24   ; ancho del cuadro, a L
	jr nc,borra_cuadro_1		;7b25   ; no: adelante, a 0x7B28: alto del cuadro, en losetas
	inc h			;7b27
borra_cuadro_1:
	ld a,(076c9h)		;7b28   ; alto del cuadro, en losetas
	ld bc,00020h		;7b2b
borra_cuadro_2:
	ex af,af'			;7b2e   ; guarda A en el otro juego: la loseta vacia, linea 0
	ld de,(08302h)		;7b2f   ; la loseta vacia, linea 0
	ld d,e			;7b33   ; la loseta vacia, linea 0, byte bajo, a D
	call borra_linea		;7b34   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7b37   ; HL + BC
	ld de,(08303h)		;7b38   ; la loseta vacia, linea 1
	ld d,e			;7b3c   ; la loseta vacia, linea 1, byte bajo, a D
	call borra_linea		;7b3d   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7b40   ; HL + BC
	ld de,(08304h)		;7b41   ; la loseta vacia, linea 2
	ld d,e			;7b45   ; la loseta vacia, linea 2, byte bajo, a D
	call borra_linea		;7b46   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7b49   ; HL + BC
	ld de,(08305h)		;7b4a   ; la loseta vacia, linea 3
	ld d,e			;7b4e   ; la loseta vacia, linea 3, byte bajo, a D
	call borra_linea		;7b4f   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7b52   ; HL + BC
	ld de,(08306h)		;7b53   ; la loseta vacia, linea 4
	ld d,e			;7b57   ; la loseta vacia, linea 4, byte bajo, a D
	call borra_linea		;7b58   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7b5b   ; HL + BC
	ld de,(08307h)		;7b5c   ; la loseta vacia, linea 5
	ld d,e			;7b60   ; la loseta vacia, linea 5, byte bajo, a D
	call borra_linea		;7b61   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7b64   ; HL + BC
	ld de,(08308h)		;7b65   ; la loseta vacia, linea 6
	ld d,e			;7b69   ; la loseta vacia, linea 6, byte bajo, a D
	call borra_linea		;7b6a   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7b6d   ; HL + BC
	ld de,(08309h)		;7b6e   ; la loseta vacia, linea 7
	ld d,e			;7b72   ; la loseta vacia, linea 7, byte bajo, a D
	call borra_linea		;7b73   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7b76   ; HL + BC
	ex af,af'			;7b77   ; recupera el A guardado
	dec a			;7b78   ; alto del cuadro, en losetas - 1
	jr nz,borra_cuadro_2		;7b79   ; no: atras, a 0x7B2E: la loseta vacia, linea 0
	ret			;7b7b   ; fin de borra_cuadro
pinta_personajes:		; Los personajes de cada ventana
	ld iy,(076abh)		;7b7c   ; las ventanas del nivel
	ld b,(iy+000h)		;7b80   ; cuantas ventanas, o hacia donde no corre
	res 7,b		;7b83   ; quita el bit 7 de cuantas ventanas, o hacia donde no corre
	inc iy		;7b85   ; IY al byte siguiente: columna de la ventana
pinta_personajes_1:
	push bc			;7b87   ; guarda BC mientras llama a letrero_encima
	push iy		;7b88   ; guarda IY mientras llama a letrero_encima
	ld l,(iy+005h)		;7b8a   ; columna de la ventana
	ld h,(iy+006h)		;7b8d   ; columna, byte alto
	ld (08dd4h),hl		;7b90   ; guarda X de la ventana, en losetas
	ld l,(iy+007h)		;7b93   ; fila de la ventana
	ld h,(iy+008h)		;7b96   ; fila, byte alto
	ld (08dd6h),hl		;7b99   ; guarda Y de la ventana, en losetas
	ld a,(iy+011h)		;7b9c   ; columna en la pantalla
	ld (076cbh),a		;7b9f   ; guarda columna de la esquina
	ld a,(iy+012h)		;7ba2   ; fila en la pantalla
	ld (076cch),a		;7ba5   ; guarda fila de la esquina
	ld h,000h		;7ba8
	ld l,(iy+013h)		;7baa   ; ancho, en medias losetas
	ld (076cfh),hl		;7bad   ; guarda ancho de la ventana, en medias losetas
	ld l,(iy+014h)		;7bb0   ; alto, en puntos
	ld (076cdh),hl		;7bb3   ; guarda alto de la ventana, en puntos
	call letrero_encima		;7bb6   ; el letrero se pinta siempre el ultimo
	ld bc,00015h		;7bb9   ; 21: para sumarlo
	pop iy		;7bbc   ; IY otra vez, como en 0x7B88
	add iy,bc		;7bbe   ; IY, 21 mas: a lo que sigue
	pop bc			;7bc0   ; BC otra vez, como en 0x7B87
	djnz pinta_personajes_1		;7bc1   ; repite desde 0x7B87, B vueltas: columna de la ventana
	ret			;7bc3   ; fin de pinta_personajes
letrero_encima:		; El letrero se pinta siempre el ultimo
	ld ix,090f4h		;7bc4   ; la ficha del letrero
	ld a,(08eb4h)		;7bc8   ; la ficha del heroe
	bit 4,a		;7bcb   ; bit 4 de la ficha del heroe?
	jr nz,letrero_encima_1		;7bcd   ; si: adelante, a 0x7BD3: marcas
	ld ix,08eb4h		;7bcf   ; la ficha del heroe
letrero_encima_1:
	ld a,(ix+000h)		;7bd3   ; marcas
	cp 0ffh		;7bd6   ; es 0xFF? (marcas)
	ret z			;7bd8   ; sale de letrero_encima si es igual (marcas)
	bit 2,a		;7bd9   ; hay que quitarla?
	jr z,letrero_encima_2		;7bdb   ; no: adelante, a 0x7BE3: una figura, simple o hecha de partes
	ld (ix+000h),000h		;7bdd   ; marcas, a cero
	jr letrero_encima_3		;7be1   ; adelante, a 0x7BEE: la ficha del heroe
letrero_encima_2:
	bit 7,a		;7be3   ; viva?
	jr z,letrero_encima_3		;7be5   ; no: adelante, a 0x7BEE: la ficha del heroe
	push ix		;7be7   ; guarda IX mientras llama a pinta_personaje
	call pinta_personaje		;7be9   ; una figura, simple o hecha de partes
	pop ix		;7bec   ; IX otra vez: la ficha del heroe
letrero_encima_3:
	ld de,0ffeeh		;7bee   ; 18 menos, al sumarlo
	ld a,(08eb4h)		;7bf1   ; la ficha del heroe
	bit 4,a		;7bf4   ; bit 4 de la ficha del heroe?
	jr nz,letrero_encima_4		;7bf6   ; si: adelante, a 0x7BFB
	ld de,00012h		;7bf8   ; 18: para sumarlo
letrero_encima_4:
	add ix,de		;7bfb   ; IX, 18 mas: a lo que sigue
	jr letrero_encima_1		;7bfd   ; atras, a 0x7BD3: marcas
pinta_personaje:		; Una figura, simple o hecha de partes
	xor a			;7bff   ; A a cero, y sin acarreo
	bit 4,(ix+000h)		;7c00   ; se pinta sin mascara?
	jr z,pinta_personaje_1		;7c04   ; no: adelante, a 0x7C08: la figura va sin mascara
	ld a,008h		;7c06   ; 8, para la figura va sin mascara
pinta_personaje_1:
	ld (08de6h),a		;7c08   ; guarda la figura va sin mascara
	res 7,(ix+002h)		;7c0b   ; quita el bit 7: marcas de orden
	set 6,(ix+000h)		;7c0f   ; pone la marca: nacida aqui, sin mirar la ventana
	call sitio_de_la_figura		;7c13   ; su X y su Y en el cuadro
	ld l,(ix+00bh)		;7c16   ; tipo
	ld c,(ix+00ah)		;7c19   ; postura
	call busca_dibujo		;7c1c   ; HL, el dibujo del tipo L y la postura C
	bit 7,b		;7c1f   ; bit 7 de B?
	jp z,pinta_parte		;7c21   ; no: una parte de la figura, recortada
	res 7,b		;7c24   ; quita el bit 7 de B
	ld a,b			;7c26
	or a			;7c27   ; A es cero?
	jp z,pinta_personaje_2		;7c28   ; si: adelante, a 0x7C44: marcas
	push af			;7c2b   ; guarda A y banderas: hace falta para otra cosa (marcas)
	dec hl			;7c2c   ; HL, al byte de antes del dibujo
	push hl			;7c2d   ; HL pasa a IY
	pop iy		;7c2e   ; y ya esta en IY
	pop af			;7c30   ; A y banderas otra vez: marcas
	ld l,(iy+000h)		;7c31   ; marcas
	ld h,(iy+001h)		;7c34   ; marcas de lado y suelo
	ld b,a			;7c37
	call ultima_parte		;7c38   ; si va del reves, empieza por la ultima
	push hl			;7c3b   ; HL pasa a IY
	pop iy		;7c3c   ; y ya esta en IY
	ld a,(08de4h)		;7c3e   ; la figura va del reves
	jp pinta_personaje_3		;7c41   ; adelante, a 0x7C71: marcas de lado y suelo
pinta_personaje_2:
	push ix		;7c44   ; guarda IX mientras llama a medidas_del_dibujo y pinta_parte
	dec hl			;7c46   ; HL, al byte de antes del dibujo
	push hl			;7c47   ; HL pasa a IY
	pop iy		;7c48   ; y ya esta en IY
	ld l,(iy+000h)		;7c4a   ; marcas
	ld h,(iy+001h)		;7c4d   ; marcas de lado y suelo
	push iy		;7c50   ; guarda IY mientras llama a medidas_del_dibujo y pinta_parte
	call medidas_del_dibujo		;7c52   ; ancho, alto y si va sin mascara
	call pinta_parte		;7c55   ; una parte de la figura, recortada
	pop iy		;7c58   ; IY otra vez: marcas de orden
	pop ix		;7c5a   ; IX otra vez: marcas de orden
	ld l,(iy+002h)		;7c5c   ; marcas de orden
	ld h,(iy+003h)		;7c5f   ; estado
	ld a,(ix+007h)		;7c62   ; cuenta propia
	or a			;7c65   ; cuenta propia: es cero?
	ret z			;7c66   ; sale de pinta_personaje si es cero: cuenta propia
	ld b,a			;7c67   ; cuenta propia, a B
	call ultima_parte		;7c68   ; si va del reves, empieza por la ultima
	push hl			;7c6b   ; HL pasa a IY
	pop iy		;7c6c   ; y ya esta en IY
	ld a,(08de4h)		;7c6e   ; la figura va del reves
pinta_personaje_3:
	push bc			;7c71   ; guarda BC mientras llama a x_en_cuartos y medidas_del_dibujo
	push iy		;7c72   ; guarda IY mientras llama a x_en_cuartos y medidas_del_dibujo
	push ix		;7c74   ; guarda IX mientras llama a x_en_cuartos y medidas_del_dibujo
	push af			;7c76   ; guarda A y banderas mientras llama a x_en_cuartos y medidas_del_dibujo
	ld c,(iy+001h)		;7c77   ; marcas de lado y suelo
	ld e,a			;7c7a   ; la figura va del reves, a E
	or a			;7c7b   ; la figura va del reves: es cero?
	jr z,pinta_personaje_4		;7c7c   ; si: adelante, a 0x7C81: marcas
	ld c,(iy+002h)		;7c7e   ; marcas de orden
pinta_personaje_4:
	ld a,(iy+000h)		;7c81   ; marcas
	push bc			;7c84   ; guarda BC: hace falta para otra cosa
	ld c,a			;7c85   ; marcas, a C
	ld b,000h		;7c86   ; B a cero: solo cuenta C
	and 080h		;7c88   ; marcas: solo los bits de 0x80
	jr z,pinta_personaje_5		;7c8a   ; si: adelante, a 0x7C8D: Y
	dec b			;7c8c   ; B a cero: solo cuenta C - 1
pinta_personaje_5:
	ld l,(ix+00ch)		;7c8d   ; Y
	ld h,(ix+00dh)		;7c90   ; Y, byte alto
	add hl,bc			;7c93   ; HL + BC
	ld (08de9h),hl		;7c94   ; guarda Y de la figura, o fila del mapa donde se monta
	pop bc			;7c97   ; BC otra vez, como en 0x7C84
	ld b,000h		;7c98
	bit 7,c		;7c9a   ; bit 7 de C?
	jr z,pinta_personaje_6		;7c9c   ; no: adelante, a 0x7C9F: la X, de cuatro en cuatro puntos
	dec b			;7c9e
pinta_personaje_6:
	call x_en_cuartos		;7c9f   ; la X, de cuatro en cuatro puntos
	add hl,bc			;7ca2   ; HL + BC
	ld (08de7h),hl		;7ca3   ; guarda X de la figura, o columna del mapa donde se monta
	ld l,(iy+003h)		;7ca6   ; estado
	ld h,(iy+004h)		;7ca9   ; cuadros de esta postura
	ld a,e			;7cac
	xor h			;7cad   ; A, comparado, bit a bit, con cuadros de esta postura
	and 080h		;7cae   ; A: solo los bits de 0x80
	ld (08de4h),a		;7cb0   ; guarda la figura va del reves
	res 7,h		;7cb3   ; quita el bit 7 de cuadros de esta postura
	call medidas_del_dibujo		;7cb5   ; ancho, alto y si va sin mascara
	call pinta_parte		;7cb8   ; una parte de la figura, recortada
	pop af			;7cbb   ; A y banderas otra vez: se pinta sin mascara
	pop ix		;7cbc   ; IX otra vez: se pinta sin mascara
	pop iy		;7cbe   ; IY otra vez: se pinta sin mascara
	ld de,00005h		;7cc0   ; 5: para sumarlo
	bit 4,(ix+000h)		;7cc3   ; se pinta sin mascara?
	jr z,pinta_personaje_7		;7cc7   ; no: adelante, a 0x7CCC
	ld de,0fffbh		;7cc9   ; 5 menos, al sumarlo
pinta_personaje_7:
	add iy,de		;7ccc   ; IY, 5 menos: a lo que sigue
	pop bc			;7cce   ; BC otra vez, como en 0x7C71
	djnz pinta_personaje_3		;7ccf   ; repite desde 0x7C71, B vueltas: marcas de lado y suelo
	ret			;7cd1   ; fin de pinta_personaje
ultima_parte:		; Si va del reves, empieza por la ultima
	bit 4,(ix+000h)		;7cd2   ; se pinta sin mascara?
	ret z			;7cd6   ; no: sale de ultima_parte
	ld a,b			;7cd7
	dec a			;7cd8
	ld e,a			;7cd9
	add a,a			;7cda   ; por cuatro, y con el uno de antes, por cinco: cada parte son cinco bytes
	add a,a			;7cdb   ; por cuatro, y con el uno de antes, por cinco: cada parte son cinco bytes
	add a,e			;7cdc
	ld e,a			;7cdd
	ld d,000h		;7cde   ; D a cero: solo cuenta E
	add hl,de			;7ce0   ; HL + DE
	ret			;7ce1   ; fin de ultima_parte
sitio_del_cuadro:		; DE, donde se monta el cuadro
	ld de,0a000h		;7ce2   ; el cuadro que se monta
	ret			;7ce5   ; fin de sitio_del_cuadro
sitio_en_vram:		; DE, donde va en la VRAM
	ld bc,(076c7h)		;7ce6   ; columna de la ventana en la pantalla
	sla c		;7cea   ; columna de la ventana en la pantalla, byte bajo: x 2
	ld a,(076c8h)		;7cec   ; fila de la ventana en la pantalla
	add a,a			;7cef   ; x 8: fila de la ventana en la pantalla
	add a,a			;7cf0   ; x 8: fila de la ventana en la pantalla
	add a,a			;7cf1   ; x 8: fila de la ventana en la pantalla
	ld b,a			;7cf2   ; fila de la ventana en la + + + fila de la ventana, a B
	jp dir_vram		;7cf3   ; DE, la direccion de B y C en la pantalla
pinta_parte:		; Una parte de la figura, recortada
	call recorta		;7cf6   ; que trozo de la figura se ve
	ret c			;7cf9   ; sale de pinta_parte si recorta vuelve con C
	push hl			;7cfa   ; guarda HL, que saldra en BC
	push de			;7cfb   ; guarda DE mientras llama a multiplica
	ld hl,00000h		;7cfc
	ld de,(08de3h)		;7cff   ; filas que se ven
	ld a,(08ddeh)		;7d03   ; alto de la pieza o la figura
	sub e			;7d06   ; alto de la pieza o la figura - filas que se ven, byte bajo
	jr z,pinta_parte_2		;7d07   ; si: adelante, a 0x7D27: columnas que se ven
	set 7,(ix+002h)		;7d09   ; pone el bit 7: marcas de orden
	ex af,af'			;7d0d   ; guarda A en el otro juego: fila donde empieza lo que se ve
	ld a,(08de1h)		;7d0e   ; fila donde empieza lo que se ve
	or a			;7d11   ; fila donde empieza lo que se ve: es cero?
	jr nz,pinta_parte_2		;7d12   ; no: adelante, a 0x7D27: columnas que se ven
	ld de,(08ddfh)		;7d14   ; ancho de la pieza o la figura
	ld d,000h		;7d18
	ld a,(08df4h)		;7d1a   ; encima o con mascara
	bit 4,a		;7d1d   ; bit 4 de encima o con mascara?
	jr z,pinta_parte_1		;7d1f   ; no: adelante, a 0x7D23: HL = A x DE
	srl e		;7d21   ; E: entre 2
pinta_parte_1:
	ex af,af'			;7d23   ; recupera el A guardado: HL = A x DE
	call multiplica		;7d24   ; HL = A x DE
pinta_parte_2:
	ld de,(08de2h)		;7d27   ; columnas que se ven
	ld a,(08ddfh)		;7d2b   ; ancho de la pieza o la figura
	ld d,a			;7d2e   ; ancho de la pieza o la figura, a D
	dec d			;7d2f   ; ancho de la pieza o la figura - 1
	ld bc,(08de4h)		;7d30   ; la figura va del reves
	bit 7,c		;7d34   ; bit 7 de la figura va del reves, byte bajo?
	jr z,pinta_parte_4		;7d36   ; no: adelante, a 0x7D4C: pone el bit 7: marcas de orden
	sub e			;7d38   ; ancho de la pieza o la figura - E
	jr z,pinta_parte_3		;7d39   ; si: adelante, a 0x7D49
	set 7,(ix+002h)		;7d3b   ; pone el bit 7: marcas de orden
	ld e,a			;7d3f
	ld a,(08de0h)		;7d40   ; columna donde empieza lo que se ve
	or a			;7d43   ; columna donde empieza lo que se ve: es cero?
	jr nz,pinta_parte_3		;7d44   ; no: adelante, a 0x7D49
	ld a,d			;7d46   ; ancho de la pieza o la figura, a A
	sub e			;7d47   ; ancho de la pieza o la figura - E
	ld d,a			;7d48
pinta_parte_3:
	ld e,d			;7d49
	jr pinta_parte_5		;7d4a   ; adelante, a 0x7D5A: encima o con mascara
pinta_parte_4:
	sub e			;7d4c   ; ancho de la pieza o la figura - E
	jr z,pinta_parte_7		;7d4d   ; si: adelante, a 0x7D6C: alto de la pieza o la figura
	set 7,(ix+002h)		;7d4f   ; pone el bit 7: marcas de orden
	ld e,a			;7d53
	ld a,(08de0h)		;7d54   ; columna donde empieza lo que se ve
	or a			;7d57   ; columna donde empieza lo que se ve: es cero?
	jr nz,pinta_parte_7		;7d58   ; no: adelante, a 0x7D6C: alto de la pieza o la figura
pinta_parte_5:
	ld a,(08df4h)		;7d5a   ; encima o con mascara
	bit 4,a		;7d5d   ; bit 4 de encima o con mascara?
	jr z,pinta_parte_6		;7d5f   ; no: adelante, a 0x7D69
	xor a			;7d61   ; A a cero, para la figura va corrida media loseta
	srl e		;7d62   ; E: entre 2
	adc a,000h		;7d64   ; A + 0, con el acarreo
	ld (08df2h),a		;7d66   ; guarda la figura va corrida media loseta
pinta_parte_6:
	ld d,000h		;7d69   ; D a cero: solo cuenta E
	add hl,de			;7d6b   ; el producto + DE
pinta_parte_7:
	pop de			;7d6c   ; DE otra vez: alto de la pieza o la figura
	pop bc			;7d6d   ; BC, con lo que habia en HL
	add hl,bc			;7d6e   ; el producto + BC
	ld bc,(08ddeh)		;7d6f   ; alto de la pieza o la figura
	ld a,(08df4h)		;7d73   ; encima o con mascara
	bit 4,a		;7d76   ; bit 4 de encima o con mascara?
	jp z,elige_pintor		;7d78   ; no: que rutina pinta
	srl b		;7d7b   ; alto de la pieza o la figura, byte alto: entre 2
	jp elige_pintor		;7d7d   ; que rutina pinta
recorta:		; Que trozo de la figura se ve; acarreo si nada
	ld (08ddeh),bc		;7d80   ; guarda alto de la pieza o la figura
	push hl			;7d84   ; guarda HL mientras llama a se_ve y dir_cuadro
	call se_ve		;7d85   ; acarreo si no se ve
	jr c,recorta_1		;7d88   ; si: adelante, a 0x7DA2
	res 6,(ix+000h)		;7d8a   ; quita la marca: nacida aqui, sin mirar la ventana
	bit 5,(ix+000h)		;7d8e   ; no se pinta?
	jr nz,recorta_1		;7d92   ; si: adelante, a 0x7DA2
	ld a,(08de1h)		;7d94   ; fila donde empieza lo que se ve
	ld b,a			;7d97   ; fila donde empieza lo que se ve, a B
	ld a,(08de0h)		;7d98   ; columna donde empieza lo que se ve
	ld c,a			;7d9b   ; columna donde empieza lo que se ve, a C
	call dir_cuadro		;7d9c   ; DE, la direccion de B y C en el cuadro
	pop hl			;7d9f   ; HL otra vez, como en 0x7D84
	or a			;7da0   ; sin acarreo; Z si A es cero
	ret			;7da1   ; fin de recorta
recorta_1:
	pop hl			;7da2   ; saca HL, que se guardo antes de llegar aqui
	scf			;7da3   ; acarreo: recorta dice que no
	ret			;7da4   ; sale con acarreo de recorta
busca_dibujo:		; HL, el dibujo del tipo L y la postura C
	xor a			;7da5   ; A a cero, para la figura va del reves
	ld (08de4h),a		;7da6   ; guarda la figura va del reves
	ld h,a			;7da9
	add hl,hl			;7daa   ; x 8: la figura va del reves
	add hl,hl			;7dab   ; x 8: la figura va del reves
	add hl,hl			;7dac   ; x 8: la figura va del reves
	ld de,064d5h		;7dad   ; 25813: para sumarlo
	add hl,de			;7db0   ; HL + 25813: para sumarlo
	ld e,(hl)			;7db1   ; E, byte bajo de la direccion leida
	inc hl			;7db2   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7db3   ; D, byte alto de la direccion leida
	ld l,c			;7db4
	ld h,a			;7db5
	add hl,hl			;7db6   ; x 2: D, byte alto de la direccion leida
	add hl,de			;7db7   ; HL + DE
	ld a,(hl)			;7db8   ; lee el byte que toca
	inc hl			;7db9   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7dba
	ld l,a			;7dbb
	bit 7,h		;7dbc   ; bit 7 de H?
	jr z,medidas_del_dibujo		;7dbe   ; no: ancho, alto y si va sin mascara
	ld a,080h		;7dc0   ; 0x80, para la figura va del reves
	ld (08de4h),a		;7dc2   ; guarda la figura va del reves
	res 7,h		;7dc5   ; quita el bit 7 de H
medidas_del_dibujo:		; Ancho, alto y si va sin mascara
	xor a			;7dc7   ; A a cero, y sin acarreo
	ld b,(hl)			;7dc8
	inc hl			;7dc9   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;7dca
	bit 7,c		;7dcb   ; bit 7 de C?
	jr z,medidas_del_dibujo_1		;7dcd   ; no: adelante, a 0x7DD1: encima o con mascara
	ld a,010h		;7dcf   ; 0x10, para encima o con mascara
medidas_del_dibujo_1:
	ld (08df4h),a		;7dd1   ; guarda encima o con mascara
	res 7,c		;7dd4   ; quita el bit 7 de C
	inc hl			;7dd6   ; HL al byte siguiente, para la proxima
	ret			;7dd7   ; fin de medidas_del_dibujo
pon_colores:		; Pone el color de la figura en las losetas que toca
	exx			;7dd8   ; cambia al otro juego de registros: que color toca, segun la zona del nivel
	call color_de_la_zona		;7dd9   ; que color toca, segun la zona del nivel
	ld (08df3h),a		;7ddc   ; guarda el color de la figura
	ld bc,(08de0h)		;7ddf   ; columna donde empieza lo que se ve
	srl c		;7de3   ; entre 2: columna donde empieza lo que se ve
	ex af,af'			;7de5   ; guarda A en el otro juego: fila donde empieza lo que se ve
	ld h,000h		;7de6   ; H a cero, para multiplicar solo L
	ld b,h			;7de8   ; H a cero, para multiplicar solo L, a B
	ld a,(08de1h)		;7de9   ; fila donde empieza lo que se ve
	ld e,a			;7dec   ; fila donde empieza lo que se ve, a E
	and 0f8h		;7ded   ; fila donde empieza lo que se ve: solo los bits de 0xF8
	ld l,a			;7def   ; fila donde empieza lo que se ve, a L
	add hl,hl			;7df0   ; x 4: fila donde empieza lo que se ve
	add hl,hl			;7df1   ; x 4: fila donde empieza lo que se ve
	add hl,bc			;7df2   ; HL + BC
	ld bc,09387h		;7df3   ; los colores del cuadro
	add hl,bc			;7df6   ; HL + los colores del cuadro
	ex af,af'			;7df7   ; recupera el A guardado: columnas que se ven
	ld a,(08de2h)		;7df8   ; columnas que se ven
	adc a,000h		;7dfb   ; columnas que se ven + 0, con el acarreo
	rra			;7dfd   ; columnas que se ven: a la derecha: el bit 0 sale al acarreo
	adc a,000h		;7dfe   ; columnas que se ven + 0, con el acarreo
	ld b,a			;7e00   ; columnas que se ven, a B
	ld a,e			;7e01   ; fila donde empieza lo que se ve, a A
	and 007h		;7e02   ; fila donde empieza lo que se ve: solo los bits de 7
	ld de,(08de3h)		;7e04   ; filas que se ven
	add a,e			;7e08   ; fila donde empieza lo que se ve + filas que se ven, byte bajo
	ld c,a			;7e09   ; fila donde empieza lo que se + filas que se ven, a C
	and 007h		;7e0a   ; fila donde empieza lo que se + filas que se ven: solo los bits de 7
	jr z,pon_colores_1		;7e0c   ; si: adelante, a 0x7E10
	ld a,001h		;7e0e
pon_colores_1:
	srl c		;7e10   ; fila donde empieza lo que se + filas que se ven: entre 2
	srl c		;7e12   ; fila donde empieza lo que se + filas que se ven: entre 2
	srl c		;7e14   ; fila donde empieza lo que se + filas que se ven: entre 2
	add a,c			;7e16   ; A + fila donde empieza lo que se + filas
	ld c,a			;7e17
	ld de,(08df3h)		;7e18   ; el color de la figura
	ld d,e			;7e1c   ; el color de la figura, byte bajo, a D
	res 0,e		;7e1d   ; quita el bit 0 de E
pon_colores_2:
	push bc			;7e1f   ; guarda BC: el bucle lo gasta
	push hl			;7e20   ; guarda HL: el bucle lo gasta
pon_colores_3:
	bit 0,d		;7e21   ; bit 0 del color de la figura, byte bajo?
	jr z,pon_colores_4		;7e23   ; no: adelante, a 0x7E2A
	ld a,(hl)			;7e25   ; lee el byte que toca
	and 0e0h		;7e26   ; los colores del cuadro: solo los bits de 0xE0
	jr nz,pon_colores_5		;7e28   ; no: adelante, a 0x7E2F
pon_colores_4:
	ld a,(hl)			;7e2a   ; lee el byte que toca
	and 00fh		;7e2b   ; los colores del cuadro: solo los bits de 0x0F
	or e			;7e2d   ; los colores del cuadro, junto con E
	ld (hl),a			;7e2e   ; lo guarda donde apunta HL
pon_colores_5:
	inc hl			;7e2f   ; HL al byte siguiente, para la proxima
	djnz pon_colores_3		;7e30   ; repite desde 0x7E21, B vueltas
	pop hl			;7e32   ; HL otra vez, como en 0x7E20
	ld c,020h		;7e33
	add hl,bc			;7e35   ; HL + BC
	pop bc			;7e36   ; BC otra vez, como en 0x7E1F
	dec c			;7e37
	jr nz,pon_colores_2		;7e38   ; no: atras, a 0x7E1F
	exx			;7e3a   ; vuelve a los de antes
	ret			;7e3b   ; fin de pon_colores
color_de_la_zona:		; Que color toca, segun la zona del nivel
	ld l,(ix+00bh)		;7e3c   ; tipo
	ld h,000h		;7e3f
	ld de,06777h		;7e41   ; el color de cada tipo
	add hl,de			;7e44   ; HL + el color de cada tipo
	ld a,(hl)			;7e45   ; lee el byte que toca
	bit 1,a		;7e46   ; bit 1 del color de cada tipo?
	ret z			;7e48   ; sale de color_de_la_zona si es cero
	push iy		;7e49   ; guarda IY: hace falta para otra cosa (X)
	ld e,(ix+00eh)		;7e4b   ; X
	ld d,(ix+00fh)		;7e4e   ; X, byte alto
	ld bc,00003h		;7e51
	ld iy,(076bbh)		;7e54   ; las zonas de color
color_de_la_zona_1:
	ld l,(iy+000h)		;7e58   ; hasta que X llega la zona
	ld a,(iy+001h)		;7e5b   ; hasta que X, byte alto
	or a			;7e5e   ; hasta que X, byte alto: es cero?
	jr z,color_de_la_zona_3		;7e5f   ; si: adelante, a 0x7E6D
	ld h,a			;7e61   ; hasta que X, byte alto, a H
	sbc hl,de		;7e62   ; HL - DE
	jr nc,color_de_la_zona_2		;7e64   ; no: adelante, a 0x7E6A: su color
	add iy,bc		;7e66   ; IY + BC
	jr color_de_la_zona_1		;7e68   ; atras, a 0x7E58: hasta que X llega la zona
color_de_la_zona_2:
	ld a,(iy+002h)		;7e6a   ; su color
color_de_la_zona_3:
	pop iy		;7e6d   ; IY otra vez, como en 0x7E49
	ret			;7e6f   ; fin de color_de_la_zona

; ----------------------------------------------------------------------
; DATOS pintores: Las rutinas que pintan media celda, segun vaya la figura
;   0x7e70..0x7ea0  (48 bytes)
DATA_pintores:
	defb 0f9h,07eh,0f8h,07eh,00ch,07fh,0f8h,07eh,020h,07fh,0f8h,07eh,03eh,07fh,0f8h,07eh	; 7e70  .~.~...~ ..~>..~
	defb 06dh,07fh,0f8h,07eh,05dh,07fh,0f8h,07eh,0a4h,07fh,0f8h,07eh,094h,07fh,0f8h,07eh	; 7e80  m..~]..~...~...~
	defb 0fbh,07fh,0e1h,07fh,003h,080h,0eeh,07fh,033h,080h,00dh,080h,042h,080h,01fh,080h	; 7e90  ........3...B...

; ======================================================================
; CODIGO 0x7ea0..0x81fa  (858 bytes)
; ======================================================================


elige_pintor:		; Que rutina pinta: del derecho o del reves, corrida o no
	call pon_colores		;7ea0   ; pone el color de la figura en las losetas que toca
	exx			;7ea3   ; cambia al otro juego de registros: la figura va del reves
	ld a,(08de4h)		;7ea4   ; la figura va del reves
	rlca			;7ea7   ; los bits altos, abajo: la figura va del reves
	rlca			;7ea8   ; los bits altos, abajo: la figura va del reves
	rlca			;7ea9   ; los bits altos, abajo: la figura va del reves
	ld de,(08df1h)		;7eaa   ; el resto de la X, en medias losetas
	sla e		;7eae   ; x 2: el resto de la X, en medias losetas
	add a,e			;7eb0   ; la figura va del reves + el resto de la X
	ld e,a			;7eb1   ; la figura va del reves + el resto de la X, a E
	ld a,(08df2h)		;7eb2   ; la figura va corrida media loseta
	or e			;7eb5   ; la figura va corrida media loseta, junto con la figura va del reves + el resto
	ld e,a			;7eb6   ; la figura va corrida media loseta, a E
	ld a,(08de6h)		;7eb7   ; la figura va sin mascara
	add a,e			;7eba   ; la figura va sin mascara + la figura va corrida media loseta
	ld de,(08df4h)		;7ebb   ; encima o con mascara
	add a,e			;7ebf   ; la figura va sin mascara + la figura va + encima o con mascara, byte bajo
	ld e,a			;7ec0   ; la figura va sin mascara + la + encima o con, a E
	ld d,000h		;7ec1   ; D a cero: solo cuenta E
	sla e		;7ec3   ; x 2: encima o con mascara
	ld hl,07e70h		;7ec5   ; las rutinas que pintan media celda, segun vaya la figura
	add hl,de			;7ec8   ; las rutinas que pintan media celda + DE
	ld a,(hl)			;7ec9   ; lee las rutinas que pintan media celda, segun vaya la figura
	ld (07ee4h),a		;7eca   ; lo escribe dentro de la instruccion de 0x7EE3
	inc hl			;7ecd   ; HL al byte siguiente de las rutinas que pintan media celda
	ld a,(hl)			;7ece   ; lee las rutinas que pintan media celda, segun vaya la figura
	ld (07ee5h),a		;7ecf   ; lo escribe dentro de la instruccion de 0x7EE3
	exx			;7ed2   ; vuelve a los de antes: la figura que se pinta
	ld ix,0827ch		;7ed3   ; la figura que se pinta
	ld a,(08de3h)		;7ed7   ; filas que se ven
elige_pintor_1:
	ex af,af'			;7eda   ; guarda A en el otro juego
	push bc			;7edb   ; guarda BC mientras llama a la BIOS
	push hl			;7edc   ; guarda HL mientras llama a la BIOS
	push de			;7edd   ; guarda DE, que saldra en HL
	ld a,(08de2h)		;7ede   ; columnas que se ven
	ld b,a			;7ee1   ; columnas que se ven, a B
	ex de,hl			;7ee2   ; HL pasa a DE: columnas que se ven
	call 00000h		;7ee3   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;7ee6   ; HL, con lo que habia en DE
	ld de,00020h		;7ee7   ; 32: una fila del mapa mas abajo
	add hl,de			;7eea   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;7eeb   ; HL pasa a DE, y al reves
	pop hl			;7eec   ; HL otra vez, como en 0x7EDC
	pop bc			;7eed   ; BC otra vez, como en 0x7EDB
	ld a,b			;7eee
	add a,l			;7eef
	ld l,a			;7ef0
	jr nc,elige_pintor_2		;7ef1   ; no: adelante, a 0x7EF4
	inc h			;7ef3
elige_pintor_2:
	ex af,af'			;7ef4   ; recupera el A guardado
	dec a			;7ef5   ; filas que se ven - 1
	jr nz,elige_pintor_1		;7ef6   ; no: atras, a 0x7EDA: columnas que se ven
elige_pintor_3:
	ret			;7ef8   ; fin de elige_pintor
pinta_a:		; Media celda con mascara, del derecho
	ld a,(de)			;7ef9   ; lee el byte que toca
	and 00fh		;7efa   ; A: solo los bits de 0x0F
	cpl			;7efc
	rlca			;7efd   ; A: gira a la izquierda
	rlca			;7efe   ; A: gira a la izquierda
	rlca			;7eff   ; A: gira a la izquierda
	rlca			;7f00   ; A: gira a la izquierda
	and (hl)			;7f01
	ld c,a			;7f02
	ld a,(de)			;7f03   ; lee el byte que toca
	and 0f0h		;7f04   ; A: solo los bits de 0xF0
	or c			;7f06
	ld (hl),a			;7f07   ; lo guarda donde apunta HL
	inc de			;7f08   ; DE al byte siguiente, para la proxima
	djnz pinta_a2		;7f09   ; repite desde 0x7E0C, B vueltas
	ret			;7f0b   ; fin de pinta_a
pinta_a2:		; La otra media
	ld a,(de)			;7f0c   ; lee el byte que toca
	and 00fh		;7f0d   ; A: solo los bits de 0x0F
	cpl			;7f0f
	and (hl)			;7f10
	ld c,a			;7f11
	ld a,(de)			;7f12   ; lee el byte que toca
	rlca			;7f13   ; A: gira a la izquierda
	rlca			;7f14   ; A: gira a la izquierda
	rlca			;7f15   ; A: gira a la izquierda
	rlca			;7f16   ; A: gira a la izquierda
	and 00fh		;7f17   ; A: solo los bits de 0x0F
	or c			;7f19
	ld (hl),a			;7f1a   ; lo guarda donde apunta HL
	inc de			;7f1b   ; DE al byte siguiente, para la proxima
	inc hl			;7f1c   ; HL al byte siguiente, para la proxima
	djnz pinta_a		;7f1d   ; repite desde 0x7EF9, B vueltas
	ret			;7f1f   ; fin de pinta_a2
pinta_b:		; Media celda con mascara, del reves
	ld a,(de)			;7f20   ; lee el byte que toca
	ld (07f29h),a		;7f21   ; lo escribe dentro de la instruccion de 0x7F27
	ld (07f35h),a		;7f24   ; lo escribe dentro de la instruccion de 0x7F33
	ld a,(ix+000h)		;7f27   ; el byte, ya del reves
	and 00fh		;7f2a   ; el byte, ya del reves: solo los bits de 0x0F
	cpl			;7f2c
	rlca			;7f2d   ; el byte, ya del reves: gira a la izquierda
	rlca			;7f2e   ; el byte, ya del reves: gira a la izquierda
	rlca			;7f2f   ; el byte, ya del reves: gira a la izquierda
	rlca			;7f30   ; el byte, ya del reves: gira a la izquierda
	and (hl)			;7f31   ; el byte, ya del reves, solo lo comun con .
	ld c,a			;7f32   ; el byte, ya del reves, a C
	ld a,(ix+000h)		;7f33   ; el byte, ya del reves
	and 0f0h		;7f36   ; el byte, ya del reves: solo los bits de 0xF0
	or c			;7f38   ; el byte, ya del reves, junto con el byte, ya del reves
	ld (hl),a			;7f39   ; lo guarda donde apunta HL: el byte, ya del reves
	dec de			;7f3a   ; DE, al byte de antes
	djnz pinta_b2		;7f3b   ; a la otra media celda; al acabar la fila, vuelve
	ret			;7f3d   ; fin de pinta_b
pinta_b2:		; La otra media
	ld a,(de)			;7f3e   ; lee el byte que toca
	ld (07f47h),a		;7f3f   ; lo escribe dentro de la instruccion de 0x7F45
	ld (07f4fh),a		;7f42   ; lo escribe dentro de la instruccion de 0x7F4D
	ld a,(ix+000h)		;7f45   ; el byte, ya del reves
	and 00fh		;7f48   ; el byte, ya del reves: solo los bits de 0x0F
	cpl			;7f4a
	and (hl)			;7f4b   ; el byte, ya del reves, solo lo comun con .
	ld c,a			;7f4c   ; el byte, ya del reves, a C
	ld a,(ix+000h)		;7f4d   ; el byte, ya del reves
	rlca			;7f50   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7f51   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7f52   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7f53   ; los bits altos, abajo: el byte, ya del reves
	and 00fh		;7f54   ; el byte, ya del reves: solo los bits de 0x0F
	or c			;7f56   ; el byte, ya del reves, junto con el byte, ya del reves
	ld (hl),a			;7f57   ; lo guarda donde apunta HL
	dec de			;7f58   ; DE, al byte de antes
	inc hl			;7f59   ; HL al byte siguiente, para la proxima
	djnz pinta_b		;7f5a   ; repite desde 0x7F20, B vueltas: el byte, ya del reves
	ret			;7f5c   ; fin de pinta_b2
pinta_c0:		; Empieza por la segunda media
	ld a,(hl)			;7f5d   ; lee el byte que toca
	push hl			;7f5e   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;7f5f   ; HL, la fila de losetas siguiente
	or (hl)			;7f62
	pop hl			;7f63   ; HL otra vez, como en 0x7F5E
	ld c,a			;7f64
	rra			;7f65   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;7f66
	rla			;7f67   ; A: a la izquierda, con el acarreo
	or c			;7f68
	cpl			;7f69
	ld c,a			;7f6a
	jr pinta_c2		;7f6b   ; la otra media
pinta_c:		; Media celda sin mascara, con un borde vacio alrededor
	ld a,(hl)			;7f6d   ; lee el byte que toca
	push hl			;7f6e   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;7f6f   ; HL, la fila de losetas siguiente
	or (hl)			;7f72
	pop hl			;7f73   ; HL otra vez, como en 0x7F6E
	ld c,a			;7f74
	rra			;7f75   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;7f76
	rla			;7f77   ; A: a la izquierda, con el acarreo
	or c			;7f78
	cpl			;7f79
	ld c,a			;7f7a
	ld a,(de)			;7f7b   ; lee el byte que toca
	and 0f0h		;7f7c   ; A: solo los bits de 0xF0
	and c			;7f7e
	or (hl)			;7f7f
	ld (hl),a			;7f80   ; lo guarda donde apunta HL
	inc de			;7f81   ; DE al byte siguiente, para la proxima
	djnz pinta_c2		;7f82   ; a la otra media celda; al acabar la fila, vuelve
	ret			;7f84   ; fin de pinta_c
pinta_c2:		; La otra media
	ld a,(de)			;7f85   ; lee el byte que toca
	rlca			;7f86   ; A: gira a la izquierda
	rlca			;7f87   ; A: gira a la izquierda
	rlca			;7f88   ; A: gira a la izquierda
	rlca			;7f89   ; A: gira a la izquierda
	and 00fh		;7f8a   ; A: solo los bits de 0x0F
	and c			;7f8c
	or (hl)			;7f8d
	ld (hl),a			;7f8e   ; lo guarda donde apunta HL
	inc de			;7f8f   ; DE al byte siguiente, para la proxima
	inc hl			;7f90   ; HL al byte siguiente, para la proxima
	djnz pinta_c		;7f91   ; repite desde 0x7F6D, B vueltas: HL, la fila de losetas siguiente
	ret			;7f93   ; fin de pinta_c2
pinta_d0:		; Empieza por la segunda media
	ld a,(hl)			;7f94   ; lee el byte que toca
	push hl			;7f95   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;7f96   ; HL, la fila de losetas siguiente
	or (hl)			;7f99
	pop hl			;7f9a   ; HL otra vez, como en 0x7F95
	ld c,a			;7f9b
	rra			;7f9c   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;7f9d
	rla			;7f9e   ; A: a la izquierda, con el acarreo
	or c			;7f9f
	cpl			;7fa0
	ld c,a			;7fa1
	jr pinta_d2		;7fa2   ; la otra media
pinta_d:		; Lo mismo, del reves
	ld a,(de)			;7fa4   ; lee el byte que toca
	ld (07fb8h),a		;7fa5   ; lo escribe dentro de la instruccion de 0x7FB6
	ld a,(hl)			;7fa8   ; lee el byte que toca
	push hl			;7fa9   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;7faa   ; HL, la fila de losetas siguiente
	or (hl)			;7fad
	pop hl			;7fae   ; HL otra vez, como en 0x7FA9
	ld c,a			;7faf
	rra			;7fb0   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;7fb1
	rla			;7fb2   ; A: a la izquierda, con el acarreo
	or c			;7fb3
	cpl			;7fb4
	ld c,a			;7fb5
	ld a,(ix+000h)		;7fb6   ; el byte, ya del reves
	and 0f0h		;7fb9   ; el byte, ya del reves: solo los bits de 0xF0
	and c			;7fbb   ; el byte, ya del reves, solo lo comun con C
	or (hl)			;7fbc   ; el byte, ya del reves, junto con .
	ld (hl),a			;7fbd   ; lo guarda donde apunta HL
	dec de			;7fbe   ; DE, al byte de antes
	djnz pinta_d2		;7fbf   ; a la otra media celda; al acabar la fila, vuelve
	ret			;7fc1   ; fin de pinta_d
pinta_d2:		; La otra media
	ld a,(de)			;7fc2   ; lee el byte que toca
	ld (07fc8h),a		;7fc3   ; lo escribe dentro de la instruccion de 0x7FC6
	ld a,(ix+000h)		;7fc6   ; el byte, ya del reves
	rlca			;7fc9   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7fca   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7fcb   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7fcc   ; los bits altos, abajo: el byte, ya del reves
	and 00fh		;7fcd   ; el byte, ya del reves: solo los bits de 0x0F
	and c			;7fcf   ; el byte, ya del reves, solo lo comun con C
	or (hl)			;7fd0   ; el byte, ya del reves, junto con .
	ld (hl),a			;7fd1   ; lo guarda donde apunta HL
	dec de			;7fd2   ; DE, al byte de antes
	inc hl			;7fd3   ; HL al byte siguiente, para la proxima
	djnz pinta_d		;7fd4   ; repite desde 0x7FA4, B vueltas: HL, la fila de losetas siguiente
	ret			;7fd6   ; fin de pinta_d2
linea_mas_abajo:		; HL, la fila de losetas siguiente
	push af			;7fd7   ; guarda A y banderas: hace falta para otra cosa
	ld a,l			;7fd8
	add a,020h		;7fd9   ; A + 0x20
	ld l,a			;7fdb
	jr nc,linea_mas_abajo_1		;7fdc   ; no: adelante, a 0x7FDF
	inc h			;7fde
linea_mas_abajo_1:
	pop af			;7fdf   ; A y banderas otra vez, como en 0x7FD7
	ret			;7fe0   ; fin de linea_mas_abajo
pinta_e:		; Encima de lo que haya, corrida media celda
	ld a,(de)			;7fe1   ; lee el byte que toca
	rlca			;7fe2   ; A: gira a la izquierda
	rlca			;7fe3   ; A: gira a la izquierda
	rlca			;7fe4   ; A: gira a la izquierda
	rlca			;7fe5   ; A: gira a la izquierda
	and 0f0h		;7fe6   ; A: solo los bits de 0xF0
	or (hl)			;7fe8
	ld (hl),a			;7fe9   ; lo guarda donde apunta HL
	inc de			;7fea   ; DE al byte siguiente, para la proxima
	djnz pinta_e2		;7feb   ; repite desde 0x7EEE, B vueltas
	ret			;7fed   ; fin de pinta_e
pinta_e2:		; La otra media
	ld a,(de)			;7fee   ; lee el byte que toca
	rlca			;7fef   ; A: gira a la izquierda
	rlca			;7ff0   ; A: gira a la izquierda
	rlca			;7ff1   ; A: gira a la izquierda
	rlca			;7ff2   ; A: gira a la izquierda
	and 00fh		;7ff3   ; A: solo los bits de 0x0F
	or (hl)			;7ff5
	ld (hl),a			;7ff6   ; lo guarda donde apunta HL
	inc hl			;7ff7   ; HL al byte siguiente, para la proxima
	djnz pinta_e		;7ff8   ; repite desde 0x7FE1, B vueltas
	ret			;7ffa   ; fin de pinta_e2
pinta_f:		; Encima de lo que haya
	ld a,(de)			;7ffb   ; lee el byte que toca
	and 0f0h		;7ffc   ; A: solo los bits de 0xF0
	or (hl)			;7ffe
	ld (hl),a			;7fff   ; lo guarda donde apunta HL
	djnz pinta_f2		;8000   ; repite desde 0x7F03, B vueltas
	ret			;8002   ; fin de pinta_f
pinta_f2:		; La otra media
	ld a,(de)			;8003   ; lee el byte que toca
	and 00fh		;8004   ; A: solo los bits de 0x0F
	or (hl)			;8006
	ld (hl),a			;8007   ; lo guarda donde apunta HL
	inc hl			;8008   ; HL al byte siguiente, para la proxima
	inc de			;8009   ; DE al byte siguiente, para la proxima
	djnz pinta_f		;800a   ; repite desde 0x7FFB, B vueltas
	ret			;800c   ; fin de pinta_f2
pinta_g:		; Encima, corrida y del reves
	ld a,(de)			;800d   ; lee el byte que toca
	ld (08013h),a		;800e   ; lo escribe dentro de la instruccion de 0x8011
	ld a,(ix+000h)		;8011   ; el byte, ya del reves
	rlca			;8014   ; los bits altos, abajo: el byte, ya del reves
	rlca			;8015   ; los bits altos, abajo: el byte, ya del reves
	rlca			;8016   ; los bits altos, abajo: el byte, ya del reves
	rlca			;8017   ; los bits altos, abajo: el byte, ya del reves
	and 0f0h		;8018   ; el byte, ya del reves: solo los bits de 0xF0
	or (hl)			;801a   ; el byte, ya del reves, junto con .
	ld (hl),a			;801b   ; lo guarda donde apunta HL
	djnz pinta_g2		;801c   ; repite desde 0x7F1F, B vueltas: el byte, ya del reves
	ret			;801e   ; fin de pinta_g
pinta_g2:		; La otra media
	ld a,(de)			;801f   ; lee el byte que toca
	ld (08025h),a		;8020   ; lo escribe dentro de la instruccion de 0x8023
	ld a,(ix+000h)		;8023   ; el byte, ya del reves
	rlca			;8026   ; los bits altos, abajo: el byte, ya del reves
	rlca			;8027   ; los bits altos, abajo: el byte, ya del reves
	rlca			;8028   ; los bits altos, abajo: el byte, ya del reves
	rlca			;8029   ; los bits altos, abajo: el byte, ya del reves
	and 00fh		;802a   ; el byte, ya del reves: solo los bits de 0x0F
	or (hl)			;802c   ; el byte, ya del reves, junto con .
	ld (hl),a			;802d   ; lo guarda donde apunta HL
	dec de			;802e   ; DE, al byte de antes
	inc hl			;802f   ; HL al byte siguiente, para la proxima
	djnz pinta_g		;8030   ; repite desde 0x800D, B vueltas: el byte, ya del reves
	ret			;8032   ; fin de pinta_g2
pinta_h:		; Encima, del reves
	ld a,(de)			;8033   ; lee el byte que toca
	ld (08039h),a		;8034   ; lo escribe dentro de la instruccion de 0x8037
	ld a,(ix+000h)		;8037   ; el byte, ya del reves
	and 0f0h		;803a   ; el byte, ya del reves: solo los bits de 0xF0
	or (hl)			;803c   ; el byte, ya del reves, junto con .
	ld (hl),a			;803d   ; lo guarda donde apunta HL: el byte, ya del reves
	dec de			;803e   ; DE, al byte de antes
	djnz pinta_h2		;803f   ; repite desde 0x7F42, B vueltas: el byte, ya del reves
	ret			;8041   ; fin de pinta_h
pinta_h2:		; La otra media
	ld a,(de)			;8042   ; lee el byte que toca
	ld (08048h),a		;8043   ; lo escribe dentro de la instruccion de 0x8046
	ld a,(ix+000h)		;8046   ; el byte, ya del reves
	and 00fh		;8049   ; el byte, ya del reves: solo los bits de 0x0F
	or (hl)			;804b   ; el byte, ya del reves, junto con .
	ld (hl),a			;804c   ; lo guarda donde apunta HL: el byte, ya del reves
	inc hl			;804d   ; HL al byte siguiente, para la proxima
	djnz pinta_h		;804e   ; repite desde 0x8033, B vueltas: el byte, ya del reves
	ret			;8050   ; fin de pinta_h2
sitio_de_la_figura:		; Su X y su Y en el cuadro
	ld l,(ix+00ch)		;8051   ; Y
	ld h,(ix+00dh)		;8054   ; Y, byte alto
	ld (08de9h),hl		;8057   ; guarda Y de la figura, o fila del mapa donde se monta
x_en_cuartos:		; La X, de cuatro en cuatro puntos
	ld l,(ix+00eh)		;805a   ; X
	ld h,(ix+00fh)		;805d   ; X, byte alto
	bit 7,h		;8060   ; bit 7 de X, byte alto?
	jr z,x_en_cuartos_1		;8062   ; no: adelante, a 0x8067: X de la figura
	inc hl			;8064   ; HL al byte siguiente, para la proxima
	inc hl			;8065   ; HL al byte siguiente, para la proxima
	inc hl			;8066   ; HL al byte siguiente, para la proxima
x_en_cuartos_1:
	sra h		;8067   ; X, byte alto: entre 2, con signo
	rr l		;8069   ; X: a la derecha, con el acarreo
	sra h		;806b   ; X, byte alto: entre 2, con signo
	rr l		;806d   ; X: a la derecha, con el acarreo
	ld (08de7h),hl		;806f   ; guarda X de la figura, o columna del mapa donde se monta
	ret			;8072   ; fin de x_en_cuartos
vuelca_cuadro:		; Lleva a la VRAM los dibujos y los colores
	exx			;8073   ; cambia al otro juego de registros: donde van los colores en la VRAM
	ld de,(08300h)		;8074   ; donde van los colores en la VRAM
	ld hl,09387h		;8078   ; los colores del cuadro
	exx			;807b   ; vuelve a los de antes: donde se monta el cuadro
	ld hl,(082feh)		;807c   ; donde se monta el cuadro
	ld de,(082fch)		;807f   ; donde va el cuadro en la VRAM
	ld a,(076c9h)		;8083   ; alto del cuadro, en losetas
	ld b,a			;8086   ; alto del cuadro, en losetas, a B
vuelca_cuadro_1:
	push bc			;8087   ; guarda BC: el bucle lo gasta
	push hl			;8088   ; guarda HL: el bucle lo gasta
	di			;8089   ; sin interrupciones mientras: al VDP
	ld a,e			;808a   ; la direccion de la VRAM, byte bajo
	out (099h),a		;808b   ; al VDP
	ld a,d			;808d   ; la direccion de la VRAM, byte alto
	and 03fh		;808e   ; solo 14 bits de direccion
	or 040h		;8090   ; bit 6: es para escribir
	out (099h),a		;8092   ; al VDP
	ld a,(076cah)		;8094   ; ancho del cuadro, en losetas
	ld bc,00020h		;8097   ; 32: una fila del mapa mas abajo
vuelca_cuadro_2:
	ex af,af'			;809a   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;809b   ; lee donde se monta el cuadro
	out (098h),a		;809c   ; a la VRAM
	add hl,bc			;809e   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;809f   ; lee donde se monta el cuadro
	out (098h),a		;80a0   ; a la VRAM
	add hl,bc			;80a2   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;80a3   ; lee donde se monta el cuadro
	out (098h),a		;80a4   ; a la VRAM
	add hl,bc			;80a6   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;80a7   ; lee donde se monta el cuadro
	out (098h),a		;80a8   ; a la VRAM
	add hl,bc			;80aa   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;80ab   ; lee donde se monta el cuadro
	out (098h),a		;80ac   ; a la VRAM
	add hl,bc			;80ae   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;80af   ; lee donde se monta el cuadro
	out (098h),a		;80b0   ; a la VRAM
	add hl,bc			;80b2   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;80b3   ; lee donde se monta el cuadro
	out (098h),a		;80b4   ; a la VRAM
	add hl,bc			;80b6   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;80b7   ; lee donde se monta el cuadro
	out (098h),a		;80b8   ; a la VRAM
	add hl,bc			;80ba   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	dec h			;80bb   ; donde se monta el cuadro, byte alto - 1
	inc l			;80bc   ; donde se monta el cuadro, byte bajo + 1
	ex af,af'			;80bd   ; recupera el A guardado
	dec a			;80be   ; ancho del cuadro, en losetas - 1
	jr nz,vuelca_cuadro_2		;80bf   ; no: atras, a 0x809A: a la VRAM
	exx			;80c1   ; cambia al otro juego de registros: al VDP
	ld a,e			;80c2   ; la direccion de la VRAM, byte bajo
	out (099h),a		;80c3   ; al VDP
	ld a,d			;80c5   ; la direccion de la VRAM, byte alto
	and 03fh		;80c6   ; solo 14 bits de direccion
	or 040h		;80c8   ; bit 6: es para escribir
	out (099h),a		;80ca   ; al VDP
	ld bc,(076cah)		;80cc   ; ancho del cuadro, en losetas
	push hl			;80d0   ; guarda HL: el bucle lo gasta
vuelca_cuadro_3:
	ld b,008h		;80d1   ; 8 vueltas
	ld a,(hl)			;80d3   ; lee el byte que toca: a la VRAM
vuelca_cuadro_4:
	out (098h),a		;80d4   ; a la VRAM
	djnz vuelca_cuadro_4		;80d6   ; repite desde 0x80D4, 8 vueltas: a la VRAM
	inc hl			;80d8   ; HL al byte siguiente, para la proxima
	dec c			;80d9
	jr nz,vuelca_cuadro_3		;80da   ; no: atras, a 0x80D1: 8 vueltas
	pop hl			;80dc   ; HL otra vez, como en 0x80D0
	ld c,020h		;80dd
	add hl,bc			;80df   ; HL + BC
	inc d			;80e0   ; donde va el cuadro en la VRAM, byte alto + 1
	exx			;80e1   ; vuelve a los de antes
	ei			;80e2   ; vuelven las interrupciones, y con ellas la musica
	pop hl			;80e3   ; HL otra vez, como en 0x8088
	inc h			;80e4
	inc d			;80e5   ; donde va el cuadro en la VRAM, byte alto + 1
	pop bc			;80e6   ; BC otra vez, como en 0x8087
	djnz vuelca_cuadro_1		;80e7   ; repite desde 0x8087, B vueltas: al VDP
	ret			;80e9   ; fin de vuelca_cuadro
dir_vram_ventana:		; Suma la esquina de la ventana; nadie la llama
	ld a,(076cbh)		;80ea   ; columna de la esquina
	add a,c			;80ed   ; columna de la esquina + C
	ld c,a			;80ee
	ld a,(076cch)		;80ef   ; fila de la esquina
	add a,b			;80f2   ; fila de la esquina + B
	ld b,a			;80f3
dir_vram:		; DE, la direccion de B y C en la pantalla
	xor a			;80f4   ; A a cero, para el resto de la X, en medias losetas
	srl c		;80f5   ; C: entre 2
	adc a,000h		;80f7   ; A + 0, con el acarreo
	ld (08df1h),a		;80f9   ; guarda el resto de la X, en medias losetas
	ld a,b			;80fc   ; fila de la ventana en la + + + fila de la ventana, a A
	and 007h		;80fd   ; fila de la ventana en la + + + fila de la ventana: solo los bits de 7
	sla c		;80ff   ; C: x 2
	sla c		;8101   ; C: x 2
	sla c		;8103   ; C: x 2
	add a,c			;8105   ; fila de la ventana en la + + + fila de + C
	ld e,a			;8106
	ld a,b			;8107   ; fila de la ventana en la + + + fila de la ventana, a A
	rra			;8108   ; fila de la ventana en la + + + fila de la ventana: a la derecha: el bit 0 sale al acarreo
	rra			;8109   ; fila de la ventana en la + + + fila de la ventana: a la derecha: el bit 0 sale al acarreo
	rra			;810a   ; fila de la ventana en la + + + fila de la ventana: a la derecha: el bit 0 sale al acarreo
	and 01fh		;810b   ; fila de la ventana en la + + + fila de la ventana: solo los bits de 0x1F
	ld d,a			;810d   ; fila de la ventana en la + + + fila de la ventana, a D
	ret			;810e   ; fin de dir_vram
dir_cuadro:		; DE, la direccion de B y C en el cuadro
	xor a			;810f   ; A a cero, para el resto de la X, en medias losetas
	ld e,a			;8110
	srl c		;8111   ; C: entre 2
	adc a,000h		;8113   ; A + 0, con el acarreo
	ld (08df1h),a		;8115   ; guarda el resto de la X, en medias losetas
	ld a,b			;8118
	srl a		;8119   ; A: entre 2
	rr e		;811b   ; E: a la derecha, con el acarreo
	srl a		;811d   ; A: entre 2
	rr e		;811f   ; E: a la derecha, con el acarreo
	srl a		;8121   ; A: entre 2
	rr e		;8123   ; E: a la derecha, con el acarreo
	add a,0a0h		;8125   ; A + 0xA0
	ld d,a			;8127
	ld a,c			;8128
	add a,e			;8129
	ld e,a			;812a
	ret			;812b   ; fin de dir_cuadro
se_ve:		; Acarreo si no se ve
	call se_ve_a_lo_ancho		;812c   ; acarreo si no se ve a lo ancho
	ret c			;812f   ; sale de se_ve si se_ve_a_lo_ancho vuelve con C
	jp se_ve_a_lo_alto		;8130   ; acarreo si no se ve a lo alto
se_ve_a_lo_ancho:		; Acarreo si no se ve a lo ancho
	ld hl,(08de7h)		;8133   ; X de la figura, o columna del mapa donde se monta
	ld de,(08dd4h)		;8136   ; X de la ventana, en losetas
	sla e		;813a   ; x 2: X de la ventana, en losetas
	rl d		;813c   ; X de la ventana, en losetas, byte alto: a la izquierda, con el acarreo
	xor a			;813e   ; A a cero, y sin acarreo
	sbc hl,de		;813f   ; X de la figura - X de la ventana, en losetas
	jp p,se_ve_a_lo_ancho_1		;8141   ; si es positivo, por el otro lado
	ld de,(08ddfh)		;8144   ; ancho de la pieza o la figura
	ld d,a			;8148
	add hl,de			;8149   ; X de la figura + DE
	ccf			;814a   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;814b   ; sale de se_ve_a_lo_ancho si hay acarreo
	ld a,l			;814c   ; X de la figura, a A
	or a			;814d   ; X de la figura: es cero?
	scf			;814e   ; acarreo: se_ve_a_lo_ancho dice que no
	ret z			;814f   ; sale de se_ve_a_lo_ancho si es cero
	ld e,000h		;8150
	jr se_ve_a_lo_ancho_2		;8152   ; adelante, a 0x8166: columnas que se ven
se_ve_a_lo_ancho_1:
	ex de,hl			;8154   ; HL pasa a DE: X de la figura
	ld hl,(076cfh)		;8155   ; ancho de la ventana, en medias losetas
	sbc hl,de		;8158   ; ancho de la ventana, en medias losetas - X de la figura
	ret c			;815a   ; sale de se_ve_a_lo_ancho si hay acarreo: ancho de la ventana, en medias losetas
	scf			;815b   ; acarreo: se_ve_a_lo_ancho dice que no
	ret z			;815c   ; sale de se_ve_a_lo_ancho si es cero
	ld a,l			;815d   ; ancho de la ventana, en medias losetas, byte bajo, a A
	ld bc,(08ddfh)		;815e   ; ancho de la pieza o la figura
	cp c			;8162   ; ancho de la ventana, contra ancho de la pieza o la figura, byte bajo
	jr c,se_ve_a_lo_ancho_2		;8163   ; si: adelante, a 0x8166: columnas que se ven
	ld a,c			;8165   ; ancho de la pieza o la figura, byte bajo, a A
se_ve_a_lo_ancho_2:
	ld (08de2h),a		;8166   ; guarda columnas que se ven
	ld a,e			;8169   ; X de la figura, a A
	ld (08de0h),a		;816a   ; guarda columna donde empieza lo que se ve
	or a			;816d   ; sin acarreo; Z si A es cero
	ret			;816e   ; fin de se_ve_a_lo_ancho
se_ve_a_lo_alto:		; Acarreo si no se ve a lo alto
	ld hl,(08dd6h)		;816f   ; Y de la ventana, en losetas
	add hl,hl			;8172   ; x 8: Y de la ventana, en losetas
	add hl,hl			;8173   ; x 8: Y de la ventana, en losetas
	add hl,hl			;8174   ; x 8: Y de la ventana, en losetas
	ld de,(08de9h)		;8175   ; Y de la figura, o fila del mapa donde se monta
	ex de,hl			;8179   ; HL pasa a DE: Y de la ventana, en losetas
	xor a			;817a   ; A a cero, y sin acarreo
	sbc hl,de		;817b   ; Y de la figura - Y de la ventana, en losetas
	jp p,se_ve_a_lo_alto_1		;817d   ; si es positivo, por el otro lado
	ld de,(08ddeh)		;8180   ; alto de la pieza o la figura
	ld d,a			;8184
	add hl,de			;8185   ; Y de la figura + DE
	ccf			;8186   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8187   ; sale de se_ve_a_lo_alto si hay acarreo
	ld a,l			;8188   ; Y de la figura, a A
	or a			;8189   ; Y de la figura: es cero?
	scf			;818a   ; acarreo: se_ve_a_lo_alto dice que no
	ret z			;818b   ; sale de se_ve_a_lo_alto si es cero
	ld e,000h		;818c
	jr se_ve_a_lo_alto_2		;818e   ; adelante, a 0x81A2: filas que se ven
se_ve_a_lo_alto_1:
	ex de,hl			;8190   ; HL pasa a DE, y al reves
	ld hl,(076cdh)		;8191   ; alto de la ventana, en puntos
	sbc hl,de		;8194   ; alto de la ventana, en puntos - Y de la figura
	ret c			;8196   ; sale de se_ve_a_lo_alto si hay acarreo: alto de la ventana, en puntos
	scf			;8197   ; acarreo: se_ve_a_lo_alto dice que no
	ret z			;8198   ; sale de se_ve_a_lo_alto si es cero
	ld a,l			;8199   ; alto de la ventana, en puntos, byte bajo, a A
	ld bc,(08ddeh)		;819a   ; alto de la pieza o la figura
	cp c			;819e   ; alto de la ventana, en puntos, byte bajo, contra alto de la pieza o la figura, byte bajo
	jr c,se_ve_a_lo_alto_2		;819f   ; si: adelante, a 0x81A2: filas que se ven
	ld a,c			;81a1   ; alto de la pieza o la figura, byte bajo, a A
se_ve_a_lo_alto_2:
	ld (08de3h),a		;81a2   ; guarda filas que se ven
	ld a,e			;81a5   ; Y de la figura, a A
	ld (08de1h),a		;81a6   ; guarda fila donde empieza lo que se ve
	or a			;81a9   ; sin acarreo; Z si A es cero
	ret			;81aa   ; fin de se_ve_a_lo_alto
prepara_cuadro:		; Las direcciones del cuadro y las rutinas de borrar
	call sitio_del_cuadro		;81ab   ; DE, donde se monta el cuadro
	ld (082feh),de		;81ae   ; guarda donde se monta el cuadro
	call sitio_en_vram		;81b2   ; DE, donde va en la VRAM
	ld (082fch),de		;81b5   ; guarda donde va el cuadro en la VRAM
	ld hl,02000h		;81b9   ; 0x2000: a lo que se suma
	add hl,de			;81bc   ; 0x2000: a lo que se suma + DE
	ld (08300h),hl		;81bd   ; guarda donde van los colores en la VRAM
	call sitio_del_cuadro		;81c0   ; DE, donde se monta el cuadro
	ld (082feh),de		;81c3   ; guarda donde se monta el cuadro
	call sitio_en_vram		;81c7   ; DE, donde va en la VRAM
	ld (082fch),de		;81ca   ; guarda donde va el cuadro en la VRAM
	ld hl,02000h		;81ce   ; 0x2000: a lo que se suma
	add hl,de			;81d1   ; 0x2000: a lo que se suma + DE
	ld (08300h),hl		;81d2   ; guarda donde van los colores en la VRAM
	ld hl,08389h		;81d5
	ld de,0838ah		;81d8
	ld bc,(076cah)		;81db   ; ancho del cuadro, en losetas
	ld b,000h		;81df
	srl c		;81e1   ; entre 2: ancho del cuadro, en losetas
	dec c			;81e3
	ldir		;81e4   ; copia BC bytes de HL a DE
	ld hl,083a4h		;81e6   ; y detras, el final de la rutina
	ld bc,00006h		;81e9   ; 6 bytes
	ldir		;81ec   ; copia y detras, el final de la rutina
trozo_que_se_repite:		; Copia ocho bytes de la loseta vacia
	ld bc,00008h		;81ee   ; 8 bytes
	ld hl,(076b7h)		;81f1   ; los dibujos de las losetas
	ld de,08302h		;81f4   ; la loseta vacia, linea 0
	ldir		;81f7   ; copia los dibujos de las losetas en: la loseta vacia, linea 0
	ret			;81f9   ; fin de trozo_que_se_repite

; ----------------------------------------------------------------------
; DATOS sueltos: Dos ret a los que no llega nadie
;   0x81fa..0x81fc  (2 bytes)
DATA_sueltos:
	defb 0c9h,0c9h	; 81fa

; ----------------------------------------------------------------------
; DATOS tabla_del_reves: Cada byte de una figura, del reves
;   0x81fc..0x82fc  (256 bytes)
DATA_tabla_del_reves:
	defb 010h,018h,014h,01ch,012h,01ah,016h,01eh,011h,019h,015h,01dh,013h,01bh,017h,01fh	; 81fc  ................
	defb 090h,098h,094h,09ch,092h,09ah,096h,09eh,091h,099h,095h,09dh,093h,09bh,097h,09fh	; 820c  ................
	defb 050h,058h,054h,05ch,052h,05ah,056h,05eh,051h,059h,055h,05dh,053h,05bh,057h,05fh	; 821c  PXT\RZV^QYU]S[W_
	defb 0d0h,0d8h,0d4h,0dch,0d2h,0dah,0d6h,0deh,0d1h,0d9h,0d5h,0ddh,0d3h,0dbh,0d7h,0dfh	; 822c  ................
	defb 030h,038h,034h,03ch,032h,03ah,036h,03eh,031h,039h,035h,03dh,033h,03bh,037h,03fh	; 823c  084<2:6>195=3;7?
	defb 0b0h,0b8h,0b4h,0bch,0b2h,0bah,0b6h,0beh,0b1h,0b9h,0b5h,0bdh,0b3h,0bbh,0b7h,0bfh	; 824c  ................
	defb 070h,078h,074h,07ch,072h,07ah,076h,07eh,071h,079h,075h,07dh,073h,07bh,077h,07fh	; 825c  pxt|rzv~qyu}s{w.
	defb 0f0h,0f8h,0f4h,0fch,0f2h,0fah,0f6h,0feh,0f1h,0f9h,0f5h,0fdh,0f3h,0fbh,0f7h,0ffh	; 826c  ................
	defb 000h,008h,004h,00ch,002h,00ah,006h,00eh,001h,009h,005h,00dh,003h,00bh,007h,00fh	; 827c  ................
	defb 080h,088h,084h,08ch,082h,08ah,086h,08eh,081h,089h,085h,08dh,083h,08bh,087h,08fh	; 828c  ................
	defb 040h,048h,044h,04ch,042h,04ah,046h,04eh,041h,049h,045h,04dh,043h,04bh,047h,04fh	; 829c  @HDLBJFNAIEMCKGO
	defb 0c0h,0c8h,0c4h,0cch,0c2h,0cah,0c6h,0ceh,0c1h,0c9h,0c5h,0cdh,0c3h,0cbh,0c7h,0cfh	; 82ac  ................
	defb 020h,028h,024h,02ch,022h,02ah,026h,02eh,021h,029h,025h,02dh,023h,02bh,027h,02fh	; 82bc   ($,"*&.!)%-#+'/
	defb 0a0h,0a8h,0a4h,0ach,0a2h,0aah,0a6h,0aeh,0a1h,0a9h,0a5h,0adh,0a3h,0abh,0a7h,0afh	; 82cc  ................
	defb 060h,068h,064h,06ch,062h,06ah,066h,06eh,061h,069h,065h,06dh,063h,06bh,067h,06fh	; 82dc  `hdlbjfnaiemckgo
	defb 0e0h,0e8h,0e4h,0ech,0e2h,0eah,0e6h,0eeh,0e1h,0e9h,0e5h,0edh,0e3h,0ebh,0e7h,0efh	; 82ec  ................

; ----------------------------------------------------------------------
; DATOS montaje: Donde se monta el cuadro, y la lista de pintar
;   0x82fc..0x8383  (135 bytes)
DATA_montaje:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh	; 82fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 830c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 831c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 832c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 833c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 834c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 835c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 836c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 837c

; ======================================================================
; CODIGO 0x8383..0x83aa  (39 bytes)
; ======================================================================


borra_linea:		; Una linea del cuadro, de dos en dos bytes, con la pila
	di			;8383   ; sin interrupciones mientras: la pila, para volver a ponerla
	ld (08dedh),sp		;8384   ; guarda la pila, para volver a ponerla
	ld sp,hl			;8388
	push de			;8389   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;838a   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;838b   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;838c   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;838d   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;838e   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;838f   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8390   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8391   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8392   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8393   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8394   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8395   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8396   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8397   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8398   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8399   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;839a   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;839b   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;839c   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;839d   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;839e   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;839f   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;83a0   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;83a1   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;83a2   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;83a3   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	ld sp,(08dedh)		;83a4   ; la pila, para volver a ponerla
	ei			;83a8   ; vuelven las interrupciones, y con ellas la musica
	ret			;83a9   ; fin de borra_linea

; ----------------------------------------------------------------------
; DATOS musica_b: La musica del titulo, canal B
;   0x83aa..0x8412  (104 bytes)
DATA_musica_b:
	defb 08ch,006h,098h,0e0h,082h,0fbh,083h,09ah,098h,002h,08eh,001h,0cah,085h,086h,000h	; 83aa  ................
	defb 000h,000h,02ah,000h,086h,00fh,08eh,001h,0c7h,085h,088h,098h,003h,000h,000h,00ch	; 83ba  ..*.............
	defb 000h,09ah,08ah,086h,000h,08eh,001h,0cah,085h,000h,000h,012h,000h,09ah,098h,002h	; 83ca  ................
	defb 086h,00fh,08eh,001h,0c7h,085h,088h,098h,003h,000h,000h,006h,000h,09ah,000h,000h	; 83da  ................
	defb 00ch,000h,09ah,08ah,086h,000h,08eh,001h,0cah,085h,000h,000h,024h,000h,092h,0aah	; 83ea  ............$...
	defb 083h,08eh,001h,0cah,085h,086h,000h,000h,000h,018h,000h,08eh,002h,0c7h,085h,086h	; 83fa  ................
	defb 00fh,088h,000h,000h,018h,000h,08ah,094h	; 840a  ........

; ----------------------------------------------------------------------
; DATOS musica_c: La del canal C
;   0x8412..0x850e  (252 bytes)
DATA_musica_c:
	defb 086h,00ah,098h,002h,082h,083h,084h,09ah,086h,00bh,098h,002h,082h,083h,084h,09ah	; 8412  ................
	defb 098h,006h,086h,00ch,098h,002h,082h,083h,084h,09ah,086h,00dh,098h,002h,082h,083h	; 8422  ................
	defb 084h,09ah,09ah,098h,002h,002h,07eh,006h,000h,001h,03fh,006h,000h,001h,066h,006h	; 8432  ......~...?...f.
	defb 000h,001h,07bh,006h,000h,001h,0aah,006h,000h,002h,018h,006h,000h,001h,0fah,006h	; 8442  ..{.............
	defb 000h,002h,07eh,00ch,000h,001h,03fh,006h,000h,001h,066h,006h,000h,001h,07bh,006h	; 8452  ..~...?...f...{.
	defb 000h,001h,0aah,006h,000h,002h,038h,006h,000h,002h,018h,006h,000h,001h,0fah,006h	; 8462  ......8.........
	defb 000h,09ah,002h,07eh,00ch,000h,08eh,001h,0cah,085h,000h,000h,054h,000h,092h,012h	; 8472  ...~........T...
	defb 084h,08eh,001h,0cbh,085h,098h,002h,002h,07eh,00ch,000h,002h,07eh,00ch,000h,002h	; 8482  ........~...~...
	defb 0cch,006h,000h,002h,0f6h,006h,000h,003h,053h,006h,000h,002h,07eh,00ch,000h,002h	; 8492  ........S...~...
	defb 07eh,00ch,000h,002h,0cch,00ch,000h,003h,053h,006h,000h,002h,0f6h,006h,000h,002h	; 84a2  ~.......S.......
	defb 0cch,006h,000h,002h,07eh,00ch,000h,003h,053h,006h,000h,003h,053h,006h,000h,002h	; 84b2  ....~...S...S...
	defb 0cch,006h,000h,002h,0cch,006h,000h,002h,0a4h,006h,000h,002h,07eh,00ch,000h,09ch	; 84c2  ............~...
	defb 0f1h,084h,004h,0fch,006h,000h,004h,031h,006h,000h,003h,0f4h,006h,000h,003h,053h	; 84d2  .......1.......S
	defb 006h,000h,002h,0f6h,006h,000h,002h,0cch,006h,000h,002h,0a4h,006h,000h,09ah,001h	; 84e2  ................
	defb 03fh,006h,000h,001h,066h,006h,000h,001h,07bh,006h,000h,001h,0aah,006h,000h,001h	; 84f2  ?...f...{.......
	defb 0deh,006h,000h,002h,018h,006h,000h,001h,0fah,006h,000h,094h	; 8502  ............

; ----------------------------------------------------------------------
; DATOS musica_a: La del canal A
;   0x850e..0x85d2  (196 bytes)
DATA_musica_a:
	defb 086h,009h,08eh,001h,0cah,085h,090h,001h,0cah,085h,000h,000h,000h,003h,098h,002h	; 850e  ................
	defb 000h,0b3h,0c0h,000h,000h,09fh,0c0h,000h,09ah,098h,002h,098h,002h,090h,001h,0cdh	; 851e  ................
	defb 085h,08eh,001h,0cah,085h,086h,00ah,098h,002h,000h,0b3h,0c0h,000h,000h,09fh,0c0h	; 852e  ................
	defb 000h,09ah,086h,00bh,098h,002h,000h,08eh,0c0h,000h,000h,07fh,0c0h,000h,09ah,09ah	; 853e  ................
	defb 08eh,001h,0d0h,085h,086h,009h,098h,002h,098h,020h,000h,059h,006h,000h,09ah,098h	; 854e  ......... .Y....
	defb 020h,000h,050h,006h,000h,09ah,09ah,098h,002h,098h,020h,000h,047h,006h,000h,09ah	; 855e   .P....... .G...
	defb 098h,020h,000h,03fh,006h,000h,09ah,09ah,09ah,086h,00ah,098h,002h,000h,09fh,006h	; 856e  . .?............
	defb 000h,000h,050h,006h,000h,000h,059h,006h,000h,000h,05fh,006h,000h,000h,06ah,006h	; 857e  ..P...Y..._...j.
	defb 000h,000h,086h,006h,000h,000h,07fh,006h,000h,000h,09fh,00ch,000h,000h,050h,006h	; 858e  ..............P.
	defb 000h,000h,059h,006h,000h,000h,05fh,006h,000h,000h,06ah,006h,000h,000h,08eh,006h	; 859e  ..Y..._...j.....
	defb 000h,000h,086h,006h,000h,000h,07fh,006h,000h,09ah,000h,09fh,00ch,000h,08eh,001h	; 85ae  ................
	defb 0cah,085h,000h,000h,054h,000h,092h,00eh,085h,0f8h,0f9h,081h,081h,0ffh,080h,001h	; 85be  ....T...........
	defb 0ffh,080h,0fdh,080h	; 85ce

; ----------------------------------------------------------------------
; DATOS silencio: Una partitura callada
;   0x85d2..0x85d3  (1 bytes)
DATA_silencio:
	defb 080h	; 85d2

; ----------------------------------------------------------------------
; DATOS efectos: Los efectos de sonido
;   0x85d3..0x8687  (180 bytes)
DATA_efectos:
	defb 086h,00ch,08eh,001h,0e2h,085h,08ch,008h,088h,000h,000h,014h,000h,08ah,080h,001h	; 85d3  ................
	defb 001h,001h,0feh,0feh,0feh,0feh,0feh,0feh,0fdh,081h,086h,00dh,08ch,008h,088h,000h	; 85e3  ................
	defb 000h,003h,000h,08ah,080h,086h,000h,08eh,001h,007h,086h,090h,002h,00ah,086h,000h	; 85f3  ................
	defb 010h,014h,000h,080h,00fh,0f1h,080h,014h,0f0h,080h,08eh,001h,028h,086h,086h,000h	; 8603  ............(...
	defb 08ch,000h,088h,000h,000h,014h,000h,08eh,003h,026h,086h,086h,00fh,000h,000h,032h	; 8613  .........&.....2
	defb 000h,08ah,080h,0ffh,080h,001h,080h,086h,00dh,090h,002h,045h,086h,000h,0beh,00ch	; 8623  ...........E....
	defb 000h,000h,0c9h,00ch,000h,000h,0d5h,00ch,000h,000h,0e1h,00ch,000h,000h,0efh,00ch	; 8633  ................
	defb 000h,080h,002h,080h,086h,00fh,08ch,01fh,088h,000h,000h,003h,000h,08ah,080h,086h	; 8643  ................
	defb 000h,08ch,01eh,08eh,001h,060h,086h,088h,000h,000h,00eh,000h,080h,002h,080h,086h	; 8653  .....`..........
	defb 00ch,08eh,003h,071h,086h,08ch,01eh,088h,000h,000h,02dh,000h,08ah,080h,001h,001h	; 8663  ...q......-.....
	defb 001h,0feh,0feh,0feh,0feh,0feh,0feh,0fdh,081h,086h,00eh,08eh,002h,026h,086h,000h	; 8673  .............&..
	defb 024h,00ch,000h,080h	; 8683

; ----------------------------------------------------------------------
; DATOS ordenes: Las rutinas de las quince ordenes de la partitura
;   0x8687..0x86a5  (30 bytes)
DATA_ordenes:
	defb 07dh,08ah,0f4h,088h,004h,089h,057h,08ah,03ah,08ah,060h,08ah,050h,089h,05bh,089h	; 8687  }.....W.:.`.P.[.
	defb 06eh,089h,081h,089h,0a3h,089h,0c8h,089h,0ffh,089h,00ch,08ah,08dh,089h	; 8697  n.............

; ----------------------------------------------------------------------
; DATOS envolvente_quieta: Una envolvente que no mueve nada
;   0x86a5..0x86a6  (1 bytes)
DATA_envolvente_quieta:
	defb 080h	; 86a5

; ======================================================================
; CODIGO 0x86a6..0x8b65  (1215 bytes)
; ======================================================================


pon_musica:		; HL, DE y BC, las tres partituras
	di			;86a6   ; sin interrupciones mientras: el canal A de la musica
	push hl			;86a7   ; guarda HL: el bucle lo gasta
	push de			;86a8   ; guarda DE: el bucle lo gasta
	push bc			;86a9   ; guarda BC: el bucle lo gasta
	ld hl,08e15h		;86aa   ; el canal A de la musica
	ld (hl),000h		;86ad   ; 0, en el canal A de la musica
	ld de,08e16h		;86af   ; el canal A, desde el segundo byte
	ld bc,0004eh		;86b2   ; 78 bytes
	ldir		;86b5   ; copia el canal A de la musica en: el canal A, desde el segundo byte
	ld a,038h		;86b7   ; tonos en los tres canales, sin ruido
	ld (08e64h),a		;86b9   ; guarda la mezcla del PSG
	pop bc			;86bc   ; BC otra vez, como en 0x86A9
	pop de			;86bd   ; DE otra vez: la partitura HL en el canal A
	pop hl			;86be   ; HL otra vez: la partitura HL en el canal A
	xor a			;86bf   ; A a cero, para la partitura HL en el canal A
	push af			;86c0   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;86c1   ; la partitura HL en el canal A
	pop af			;86c4   ; A y banderas otra vez, como en 0x86C0
	push bc			;86c5   ; BC pasa a BC
	pop bc			;86c6   ; y ya esta en BC
	push de			;86c7   ; DE pasa a HL
	pop hl			;86c8   ; y ya esta en HL
	ld a,001h		;86c9   ; en que canal: 1
	push af			;86cb   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;86cc   ; la partitura HL en el canal A
	pop af			;86cf   ; A y banderas otra vez, como en 0x86CB
	push bc			;86d0   ; BC pasa a HL
	pop hl			;86d1   ; y ya esta en HL
	ld a,002h		;86d2   ; en que canal: 2
	push af			;86d4   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;86d5   ; la partitura HL en el canal A
	pop af			;86d8   ; A y banderas otra vez, como en 0x86D4
	ei			;86d9   ; vuelven las interrupciones, y con ellas la musica
	ret			;86da   ; fin de pon_musica
pon_efecto_libre:		; En el primer canal callado; nadie la llama
	xor a			;86db   ; A a cero, para Z si el canal A calla
	call esta_libre		;86dc   ; Z si el canal A calla
	jp z,pon_canal		;86df   ; si: la partitura HL en el canal A
	inc a			;86e2
	call esta_libre		;86e3   ; Z si el canal A calla
	jp z,pon_canal		;86e6   ; si: la partitura HL en el canal A
	inc a			;86e9
	call esta_libre		;86ea   ; Z si el canal A calla
	jp z,pon_canal		;86ed   ; si: la partitura HL en el canal A
	ret			;86f0   ; fin de pon_efecto_libre
esta_libre:		; Z si el canal A calla; nadie la llama
	ld c,a			;86f1
	or a			;86f2   ; A es cero?
	jr z,mira_canal_a		;86f3   ; si: el canal A
	dec a			;86f5
	jr z,mira_canal_b		;86f6   ; si: el canal B
	ld a,(08e49h)		;86f8   ; el canal C de la musica
	bit 7,a		;86fb   ; bit 7 del canal C de la musica?
	ld a,c			;86fd
	ret			;86fe   ; fin de esta_libre
mira_canal_b:		; El canal B
	ld a,(08e2fh)		;86ff   ; el canal B de la musica
	bit 7,a		;8702   ; bit 7 del canal B de la musica?
	ld a,c			;8704
	ret			;8705   ; fin de mira_canal_b
mira_canal_a:		; El canal A
	ld a,(08e15h)		;8706   ; el canal A de la musica
	bit 7,a		;8709   ; bit 7 del canal A de la musica?
	ld a,c			;870b
	ret			;870c   ; fin de mira_canal_a
pon_canal:		; La partitura HL en el canal A
	push af			;870d   ; guarda A y banderas: hace falta para otra cosa (el canal A de la musica)
	push ix		;870e   ; guarda IX: hace falta para otra cosa (el canal A de la musica)
	push de			;8710   ; guarda DE: hace falta para otra cosa (el canal A de la musica)
	or a			;8711   ; en que canal: 3: es cero?
	jr nz,pon_canal_1		;8712   ; no: adelante, a 0x871D: el canal B de la musica
	ld ix,08e15h		;8714   ; el canal A de la musica
	ld de,08e66h		;8718   ; la pila del canal A
	jr pon_canal_3		;871b   ; adelante, a 0x8730: la partitura
pon_canal_1:
	dec a			;871d   ; en que canal: 3 - 1
	jr nz,pon_canal_2		;871e   ; no: adelante, a 0x8729: el canal C de la musica
	ld ix,08e2fh		;8720   ; el canal B de la musica
	ld de,08e7ah		;8724   ; la pila del canal B
	jr pon_canal_3		;8727   ; adelante, a 0x8730: la partitura
pon_canal_2:
	ld ix,08e49h		;8729   ; el canal C de la musica
	ld de,08e8eh		;872d   ; la pila del canal C
pon_canal_3:
	ld (ix+011h),l		;8730   ; guarda la partitura
	ld (ix+012h),h		;8733   ; guarda la partitura, byte alto
	ld hl,086a5h		;8736   ; una envolvente que no mueve nada
	ld (ix+005h),l		;8739   ; guarda envolvente de volumen
	ld (ix+006h),h		;873c   ; guarda envolvente de volumen, byte alto
	ld (ix+00bh),l		;873f   ; guarda envolvente de tono
	ld (ix+00ch),h		;8742   ; guarda envolvente de tono, byte alto
	ld (ix+013h),e		;8745   ; guarda su pila
	ld (ix+017h),e		;8748   ; guarda fondo de su pila
	ld (ix+014h),d		;874b   ; guarda su pila, byte alto
	ld (ix+018h),d		;874e   ; guarda fondo de su pila, byte alto
	xor a			;8751   ; A a cero, para marcas del canal
	set 7,a		;8752   ; pone el bit 7 de A
	ld (ix+000h),a		;8754   ; guarda marcas del canal
	xor a			;8757   ; A a cero, para cuadros de esta nota
	ld (ix+003h),a		;8758   ; guarda cuadros de esta nota
	ld (ix+004h),a		;875b   ; guarda cuadros de la nota, byte alto
	pop de			;875e   ; DE otra vez, como en 0x8710
	pop ix		;875f   ; IX otra vez, como en 0x870E
	pop af			;8761   ; A y banderas otra vez, como en 0x870D
	ret			;8762   ; fin de pon_canal
toca:		; Un cuadro de musica: los tres canales, y al PSG
	push ix		;8763   ; guarda IX mientras llama a lleva_canal y al_psg
	ld ix,08e15h		;8765   ; el canal A de la musica
	ld a,001h		;8769
	call lleva_canal		;876b   ; un canal
	ld ix,08e2fh		;876e   ; el canal B de la musica
	ld a,002h		;8772
	call lleva_canal		;8774   ; un canal
	ld ix,08e49h		;8777   ; el canal C de la musica
	ld a,003h		;877b
	call lleva_canal		;877d   ; un canal
	call al_psg		;8780   ; tono, volumen y ruido, a los registros
	pop ix		;8783   ; IX otra vez, como en 0x8763
	ret			;8785   ; fin de toca
al_psg:		; Tono, volumen y ruido, a los registros
	ld ix,08e15h		;8786   ; el canal A de la musica
	bit 6,(ix+000h)		;878a   ; en silencio?
	jr nz,al_psg_1		;878e   ; si: adelante, a 0x87A8: el canal B de la musica
	ld a,00ah		;8790   ; registro del PSG: 0x0A
	ld c,(ix+015h)		;8792   ; volumen
	call al_registro		;8795   ; C al registro A del PSG
	ld a,004h		;8798   ; registro del PSG: 4
	ld c,(ix+001h)		;879a   ; periodo
	call al_registro		;879d   ; C al registro A del PSG
	ld a,005h		;87a0   ; registro del PSG: 5
	ld c,(ix+002h)		;87a2   ; periodo, byte alto
	call al_registro		;87a5   ; C al registro A del PSG
al_psg_1:
	ld ix,08e2fh		;87a8   ; el canal B de la musica
	bit 6,(ix+000h)		;87ac   ; en silencio?
	jr nz,al_psg_2		;87b0   ; si: adelante, a 0x87CA: el canal C de la musica
	ld a,009h		;87b2   ; registro del PSG: 9
	ld c,(ix+015h)		;87b4   ; volumen
	call al_registro		;87b7   ; C al registro A del PSG
	ld a,002h		;87ba   ; registro del PSG: 2
	ld c,(ix+001h)		;87bc   ; periodo
	call al_registro		;87bf   ; C al registro A del PSG
	ld a,003h		;87c2   ; registro del PSG: 3
	ld c,(ix+002h)		;87c4   ; periodo, byte alto
	call al_registro		;87c7   ; C al registro A del PSG
al_psg_2:
	ld ix,08e49h		;87ca   ; el canal C de la musica
	bit 6,(ix+000h)		;87ce   ; en silencio?
	jr nz,al_psg_3		;87d2   ; si: adelante, a 0x87EC: la mezcla del PSG
	ld a,008h		;87d4   ; registro del PSG: 8
	ld c,(ix+015h)		;87d6   ; volumen
	call al_registro		;87d9   ; C al registro A del PSG
	ld a,000h		;87dc   ; registro del PSG: 0
	ld c,(ix+001h)		;87de   ; periodo
	call al_registro		;87e1   ; C al registro A del PSG
	ld a,001h		;87e4   ; registro del PSG: 1
	ld c,(ix+002h)		;87e6   ; periodo, byte alto
	call al_registro		;87e9   ; C al registro A del PSG
al_psg_3:
	ld a,(08e64h)		;87ec   ; la mezcla del PSG
	ld c,a			;87ef   ; la mezcla del PSG, a C
	ld a,007h		;87f0   ; registro del PSG: 7
	call al_registro		;87f2   ; C al registro A del PSG
	ld a,(08e63h)		;87f5   ; periodo del ruido, si ha cambiado
	bit 7,a		;87f8   ; bit 7 de periodo del ruido, si ha cambiado?
	ret z			;87fa   ; sale de al_psg si es cero: periodo del ruido, si ha cambiado
	res 7,a		;87fb   ; quita el bit 7 de periodo del ruido, si ha cambiado
	ld (08e63h),a		;87fd   ; guarda periodo del ruido, si ha cambiado
	ld c,a			;8800   ; periodo del ruido, si ha cambiado, a C
	ld a,006h		;8801   ; registro del PSG: 6
	call al_registro		;8803   ; C al registro A del PSG
	ret			;8806   ; fin de al_psg
lleva_canal:		; Un canal: la nota que suena, o la orden siguiente
	bit 7,(ix+000h)		;8807   ; sonando?
	jr nz,lleva_canal_1		;880b   ; si: adelante, a 0x8812: que canal se esta llevando
	set 6,(ix+000h)		;880d   ; pone la marca: en silencio
	ret			;8811   ; fin de lleva_canal
lleva_canal_1:
	ld (08e65h),a		;8812   ; guarda que canal se esta llevando
	ld c,(ix+003h)		;8815   ; cuadros de esta nota
	ld b,(ix+004h)		;8818   ; cuadros de la nota, byte alto
	ld a,c			;881b   ; cuadros de esta nota, a A
	or b			;881c   ; cuadros de esta nota, junto con cuadros de la nota, byte alto
	jr z,lleva_canal_2		;881d   ; si: adelante, a 0x882D: partitura acabada
	dec bc			;881f   ; BC, al byte de antes
	ld (ix+003h),c		;8820   ; guarda cuadros de esta nota
	ld (ix+004h),b		;8823   ; guarda cuadros de la nota, byte alto
	call mueve_volumen		;8826   ; un paso de la envolvente de volumen
	call mueve_tono		;8829   ; un paso de la envolvente de tono
	ret			;882c   ; fin de lleva_canal
lleva_canal_2:
	bit 0,(ix+000h)		;882d   ; partitura acabada?
	jr nz,lleva_canal_3		;8831   ; si: adelante, a 0x8838: quita la marca: partitura acabada
	call lee_partitura		;8833   ; la orden o la nota siguiente
	jr lleva_canal_2		;8836   ; atras, a 0x882D: partitura acabada
lleva_canal_3:
	res 0,(ix+000h)		;8838   ; quita la marca: partitura acabada
	ret			;883c   ; fin de lleva_canal
mueve_volumen:		; Un paso de la envolvente de volumen
	bit 1,(ix+000h)		;883d   ; envolvente de volumen acabada?
	ret nz			;8841   ; si: sale de mueve_volumen
	ld a,(ix+009h)		;8842   ; cuadros hasta el paso de volumen
	or a			;8845   ; cuadros hasta el paso de volumen: es cero?
	jr z,mueve_volumen_1		;8846   ; si: adelante, a 0x884C: cada cuantos cuadros, el volumen
	dec (ix+009h)		;8848   ; cuadros hasta el paso de volumen, uno menos
	ret			;884b   ; fin de mueve_volumen
mueve_volumen_1:
	ld a,(ix+00ah)		;884c   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;884f   ; guarda cuadros hasta el paso de volumen
	ld l,(ix+007h)		;8852   ; por donde va la de volumen
	ld h,(ix+008h)		;8855   ; por donde va, byte alto
	ld a,080h		;8858
	cp (hl)			;885a
	jr nz,mueve_volumen_2		;885b   ; no: adelante, a 0x8867: pone la marca: envolvente de volumen acabada
	ld l,(ix+005h)		;885d   ; envolvente de volumen
	ld h,(ix+006h)		;8860   ; envolvente de volumen, byte alto
	cp (hl)			;8863
	ret z			;8864   ; sale de mueve_volumen si es igual
	jr mueve_volumen_3		;8865   ; adelante, a 0x8871: por donde va la de volumen
mueve_volumen_2:
	ld a,081h		;8867
	cp (hl)			;8869
	jr nz,mueve_volumen_3		;886a   ; no: adelante, a 0x8871: por donde va la de volumen
	set 1,(ix+000h)		;886c   ; pone la marca: envolvente de volumen acabada
	ret			;8870   ; fin de mueve_volumen
mueve_volumen_3:
	ld c,(hl)			;8871
	inc hl			;8872   ; HL al byte siguiente, para la proxima
	ld (ix+007h),l		;8873   ; guarda por donde va la de volumen
	ld (ix+008h),h		;8876   ; guarda por donde va, byte alto
	ld a,(ix+015h)		;8879   ; volumen
	add a,c			;887c   ; volumen + C
	ld c,a			;887d
	bit 7,a		;887e   ; bit 7 de A?
	jr z,mueve_volumen_4		;8880   ; no: adelante, a 0x8883: volumen
	xor a			;8882   ; A a cero, para volumen
mueve_volumen_4:
	ld (ix+015h),a		;8883   ; guarda volumen
	ret			;8886   ; fin de mueve_volumen
mueve_tono:		; Un paso de la envolvente de tono
	bit 2,(ix+000h)		;8887   ; envolvente de tono acabada?
	ret nz			;888b   ; si: sale de mueve_tono
	ld a,(ix+00fh)		;888c   ; cuadros hasta el paso de tono
	or a			;888f   ; cuadros hasta el paso de tono: es cero?
	jr z,mueve_tono_1		;8890   ; si: adelante, a 0x8896: cada cuantos cuadros, el tono
	dec (ix+00fh)		;8892   ; cuadros hasta el paso de tono, uno menos
	ret			;8895   ; fin de mueve_tono
mueve_tono_1:
	ld a,(ix+010h)		;8896   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;8899   ; guarda cuadros hasta el paso de tono
	ld l,(ix+00dh)		;889c   ; por donde va la de tono
	ld h,(ix+00eh)		;889f   ; por donde va, byte alto
	ld a,080h		;88a2
	cp (hl)			;88a4
	jr nz,mueve_tono_2		;88a5   ; no: adelante, a 0x88B1: pone la marca: envolvente de tono acabada
	ld l,(ix+00bh)		;88a7   ; envolvente de tono
	ld h,(ix+00ch)		;88aa   ; envolvente de tono, byte alto
	cp (hl)			;88ad
	ret z			;88ae   ; sale de mueve_tono si es igual
	jr mueve_tono_3		;88af   ; adelante, a 0x88BB: por donde va la de tono
mueve_tono_2:
	ld a,081h		;88b1
	cp (hl)			;88b3
	jr nz,mueve_tono_3		;88b4   ; no: adelante, a 0x88BB: por donde va la de tono
	set 2,(ix+000h)		;88b6   ; pone la marca: envolvente de tono acabada
	ret			;88ba   ; fin de mueve_tono
mueve_tono_3:
	ld c,(hl)			;88bb
	inc hl			;88bc   ; HL al byte siguiente, para la proxima
	ld (ix+00dh),l		;88bd   ; guarda por donde va la de tono
	ld (ix+00eh),h		;88c0   ; guarda por donde va, byte alto
	ld l,(ix+001h)		;88c3   ; periodo
	ld h,(ix+002h)		;88c6   ; periodo, byte alto
	ld b,000h		;88c9   ; B a cero: solo cuenta C
	bit 7,c		;88cb   ; bit 7 de C?
	jr z,mueve_tono_4		;88cd   ; no: adelante, a 0x88D0: periodo
	dec b			;88cf   ; B a cero: solo cuenta C - 1
mueve_tono_4:
	add hl,bc			;88d0   ; HL + BC
	ld (ix+001h),l		;88d1   ; guarda periodo
	ld (ix+002h),h		;88d4   ; guarda periodo, byte alto
	ret			;88d7   ; fin de mueve_tono
lee_partitura:		; La orden o la nota siguiente
	ld l,(ix+011h)		;88d8   ; la partitura
	ld h,(ix+012h)		;88db   ; la partitura, byte alto
	ld e,(hl)			;88de
	ld d,000h		;88df
	bit 7,e		;88e1   ; bit 7 de E?
	jr nz,lee_partitura_1		;88e3   ; si: adelante, a 0x88E8: las rutinas de las quince ordenes
	dec hl			;88e5   ; HL, al byte de antes
	ld e,084h		;88e6
lee_partitura_1:
	res 7,e		;88e8   ; quita el bit 7 de E
	push hl			;88ea   ; guarda HL: hace falta para otra cosa (las rutinas de las quince ordenes)
	ld hl,08687h		;88eb   ; las rutinas de las quince ordenes de la partitura
	add hl,de			;88ee   ; las rutinas de las quince ordenes de la + DE
	ld e,(hl)			;88ef   ; E, byte bajo de las rutinas de las quince ordenes
	inc hl			;88f0   ; HL al byte siguiente de las rutinas de las quince ordenes
	ld d,(hl)			;88f1   ; D, byte alto de las rutinas de las quince ordenes
	ex de,hl			;88f2   ; HL pasa a DE: las rutinas de las quince ordenes
	jp (hl)			;88f3   ; salta a donde diga HL
orden_salta:		; La partitura sigue en otro sitio
	pop hl			;88f4   ; HL otra vez, como en 0x88EA
	inc hl			;88f5   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;88f6   ; E, byte bajo de la direccion leida
	inc hl			;88f7   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;88f8   ; D, byte alto: la partitura
	inc hl			;88f9   ; HL al byte siguiente, para la proxima
	ex de,hl			;88fa   ; HL pasa a DE, y al reves
	ld (ix+011h),l		;88fb   ; guarda la partitura
	ld (ix+012h),h		;88fe   ; guarda la partitura, byte alto
	jp guarda_vuelta		;8901   ; guarda DE en la pila del canal
orden_periodo:		; Una nota con su periodo y su duracion
	pop hl			;8904   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),081h		;8905   ; marcas del canal: 0x81
	inc hl			;8909   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;890a
	inc hl			;890b   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;890c
	ld (ix+001h),e		;890d   ; guarda periodo
	ld (ix+002h),d		;8910   ; guarda periodo, byte alto
	inc hl			;8913   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8914   ; E, byte bajo: cuadros de esta nota
	inc hl			;8915   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8916   ; D, byte alto: cuadros de esta nota
	dec de			;8917   ; DE, al byte de antes
	ld (ix+003h),e		;8918   ; guarda cuadros de esta nota
	ld (ix+004h),d		;891b   ; guarda cuadros de la nota, byte alto
	ld a,(ix+016h)		;891e   ; volumen de cada nota
	bit 7,a		;8921   ; bit 7 de volumen de cada nota?
	jr z,orden_periodo_1		;8923   ; no: adelante, a 0x8926: volumen
	xor a			;8925   ; A a cero, para volumen
orden_periodo_1:
	ld (ix+015h),a		;8926   ; guarda volumen
	ld e,(ix+005h)		;8929   ; envolvente de volumen
	ld d,(ix+006h)		;892c   ; envolvente de volumen, byte alto
	ld (ix+007h),e		;892f   ; guarda por donde va la de volumen
	ld (ix+008h),d		;8932   ; guarda por donde va, byte alto
	ld a,(ix+00ah)		;8935   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;8938   ; guarda cuadros hasta el paso de volumen
	ld e,(ix+00bh)		;893b   ; envolvente de tono
	ld d,(ix+00ch)		;893e   ; envolvente de tono, byte alto
	ld (ix+00dh),e		;8941   ; guarda por donde va la de tono
	ld (ix+00eh),d		;8944   ; guarda por donde va, byte alto
	ld a,(ix+010h)		;8947   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;894a   ; guarda cuadros hasta el paso de tono
	jp sigue_tras_orden		;894d   ; guarda por donde va la partitura
orden_ruido:		; El periodo del ruido
	pop hl			;8950   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8951   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8952   ; lee el byte que toca
	or 080h		;8953   ; A, con los bits de 0x80 puestos
	ld (08e63h),a		;8955   ; guarda periodo del ruido, si ha cambiado
	jp sigue_tras_orden		;8958   ; guarda por donde va la partitura
orden_volumen:		; La envolvente de volumen, y su paso
	pop hl			;895b   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;895c   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;895d   ; lee el byte que toca: cada cuantos cuadros, el volumen
	ld (ix+00ah),a		;895e   ; guarda cada cuantos cuadros, el volumen
	inc hl			;8961   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8962   ; E, byte bajo: envolvente de volumen
	inc hl			;8963   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8964   ; D, byte alto: envolvente de volumen
	ld (ix+005h),e		;8965   ; guarda envolvente de volumen
	ld (ix+006h),d		;8968   ; guarda envolvente de volumen, byte alto
	jp sigue_tras_orden		;896b   ; guarda por donde va la partitura
orden_tono:		; La envolvente de tono, y su paso
	pop hl			;896e   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;896f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8970   ; lee el byte que toca: cada cuantos cuadros, el tono
	ld (ix+010h),a		;8971   ; guarda cada cuantos cuadros, el tono
	inc hl			;8974   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8975   ; E, byte bajo: envolvente de tono
	inc hl			;8976   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8977   ; D, byte alto: envolvente de tono
	ld (ix+00bh),e		;8978   ; guarda envolvente de tono
	ld (ix+00ch),d		;897b   ; guarda envolvente de tono, byte alto
	jp sigue_tras_orden		;897e   ; guarda por donde va la partitura
orden_sigue:		; La partitura sigue en la direccion que viene
	pop hl			;8981   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8982   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8983   ; E, byte bajo: la partitura
	inc hl			;8984   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8985   ; D, byte alto: la partitura
	ld (ix+011h),e		;8986   ; guarda la partitura
	ld (ix+012h),d		;8989   ; guarda la partitura, byte alto
	ret			;898c   ; fin de orden_sigue
orden_sale:		; Sale de la repeticion en la ultima vuelta
	call saca_cuenta		;898d   ; saca B de la pila del canal
	call saca_vuelta		;8990   ; saca DE de la pila del canal
	dec b			;8993
	jr z,orden_sigue		;8994   ; si: la partitura sigue en la direccion que viene
	inc b			;8996
	call guarda_vuelta		;8997   ; guarda DE en la pila del canal
	call guarda_cuenta		;899a   ; guarda B en la pila del canal
	pop hl			;899d   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;899e   ; HL al byte siguiente, para la proxima
	inc hl			;899f   ; HL al byte siguiente, para la proxima
	jp sigue_tras_orden		;89a0   ; guarda por donde va la partitura
orden_vuelve:		; Vuelve de un trozo; sin trozo, se acaba
	pop hl			;89a3   ; saca HL, que se guardo antes de llegar aqui
	ld l,(ix+013h)		;89a4   ; su pila
	ld h,(ix+014h)		;89a7   ; su pila, byte alto
	ld e,(ix+017h)		;89aa   ; fondo de su pila
	ld d,(ix+018h)		;89ad   ; fondo de su pila, byte alto
	or a			;89b0   ; sin acarreo, para restar bien
	sbc hl,de		;89b1   ; HL - DE
	jr z,orden_vuelve_1		;89b3   ; si: adelante, a 0x89BF: marcas del canal: 1
	call saca_vuelta		;89b5   ; saca DE de la pila del canal
	ld (ix+011h),e		;89b8   ; guarda la partitura
	ld (ix+012h),d		;89bb   ; guarda la partitura, byte alto
	ret			;89be   ; fin de orden_vuelve
orden_vuelve_1:
	ld (ix+000h),001h		;89bf   ; marcas del canal: 1
	ld (ix+015h),000h		;89c3   ; volumen, a cero
	ret			;89c7   ; fin de orden_vuelve
orden_psg:		; Escribe en un registro del PSG
	pop hl			;89c8   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;89c9   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;89ca   ; lee el byte que toca
	inc hl			;89cb   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;89cc   ; valor para al_registro
	push hl			;89cd   ; guarda HL mientras llama a al_registro
	call al_registro		;89ce   ; C al registro A del PSG
	jp orden_psg_1		;89d1   ; adelante, a 0x89D4: la partitura
orden_psg_1:
	pop hl			;89d4   ; HL otra vez: la partitura
sigue_tras_orden:		; Guarda por donde va la partitura
	inc hl			;89d5   ; HL al byte siguiente, para la proxima
	ld (ix+011h),l		;89d6   ; guarda la partitura
	ld (ix+012h),h		;89d9   ; guarda la partitura, byte alto
	ret			;89dc   ; fin de sigue_tras_orden
guarda_vuelta:		; Guarda DE en la pila del canal
	ld l,(ix+013h)		;89dd   ; su pila
	ld h,(ix+014h)		;89e0   ; su pila, byte alto
	ld (hl),e			;89e3
	inc hl			;89e4   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;89e5
	inc hl			;89e6   ; HL al byte siguiente, para la proxima
	ld (ix+013h),l		;89e7   ; guarda su pila
	ld (ix+014h),h		;89ea   ; guarda su pila, byte alto
	ret			;89ed   ; fin de guarda_vuelta
saca_vuelta:		; Saca DE de la pila del canal
	ld l,(ix+013h)		;89ee   ; su pila
	ld h,(ix+014h)		;89f1   ; su pila, byte alto
	dec hl			;89f4   ; HL, al byte de antes
	ld d,(hl)			;89f5
	dec hl			;89f6   ; HL, al byte de antes
	ld e,(hl)			;89f7
	ld (ix+013h),l		;89f8   ; guarda su pila
	ld (ix+014h),h		;89fb   ; guarda su pila, byte alto
	ret			;89fe   ; fin de saca_vuelta
orden_repite:		; Empieza una repeticion de B vueltas
	pop hl			;89ff   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8a00   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8a01
	ex de,hl			;8a02   ; HL pasa a DE, y al reves
	call guarda_vuelta		;8a03   ; guarda DE en la pila del canal
	call guarda_cuenta		;8a06   ; guarda B en la pila del canal
	ex de,hl			;8a09   ; HL pasa a DE: B en la pila del canal
	jr sigue_tras_orden		;8a0a   ; guarda por donde va la partitura
orden_otra_vez:		; Otra vuelta de la repeticion
	call saca_cuenta		;8a0c   ; saca B de la pila del canal
	call saca_vuelta		;8a0f   ; saca DE de la pila del canal
	dec b			;8a12
	jr z,orden_psg_1		;8a13   ; si: atras, a 0x89D4: la partitura
	pop hl			;8a15   ; saca HL, que se guardo antes de llegar aqui
	ld l,e			;8a16
	ld h,d			;8a17
	push hl			;8a18   ; guarda HL: se saca mas adelante, en otra parte
	call guarda_vuelta		;8a19   ; guarda DE en la pila del canal
	call guarda_cuenta		;8a1c   ; guarda B en la pila del canal
	jr orden_psg_1		;8a1f   ; atras, a 0x89D4: la partitura
guarda_cuenta:		; Guarda B en la pila del canal
	ld l,(ix+013h)		;8a21   ; su pila
	ld h,(ix+014h)		;8a24   ; su pila, byte alto
	ld (hl),b			;8a27
	inc hl			;8a28   ; HL al byte siguiente, para la proxima
	jr saca_cuenta_1		;8a29   ; adelante, a 0x8A33: su pila
saca_cuenta:		; Saca B de la pila del canal
	ld l,(ix+013h)		;8a2b   ; su pila
	ld h,(ix+014h)		;8a2e   ; su pila, byte alto
	dec hl			;8a31   ; HL, al byte de antes
	ld b,(hl)			;8a32
saca_cuenta_1:
	ld (ix+013h),l		;8a33   ; guarda su pila
	ld (ix+014h),h		;8a36   ; guarda su pila, byte alto
	ret			;8a39   ; fin de saca_cuenta
orden_con_ruido:		; Ruido en el canal
	ld hl,08e64h		;8a3a   ; la mezcla del PSG
	ld a,(08e65h)		;8a3d   ; que canal se esta llevando
	cp 003h		;8a40   ; que canal se esta llevando: 3?
	jr nz,orden_con_ruido_1		;8a42   ; no: adelante, a 0x8A49
	res 3,(hl)		;8a44   ; quita el bit 3 de la mezcla del PSG
	jp orden_psg_1		;8a46   ; atras, a 0x89D4: la partitura
orden_con_ruido_1:
	cp 002h		;8a49   ; que canal se esta llevando: 2?
	jr nz,orden_con_ruido_2		;8a4b   ; no: adelante, a 0x8A52
	res 4,(hl)		;8a4d   ; quita el bit 4 de la mezcla del PSG
	jp orden_psg_1		;8a4f   ; atras, a 0x89D4: la partitura
orden_con_ruido_2:
	res 5,(hl)		;8a52   ; quita el bit 5 de la mezcla del PSG
	jp orden_psg_1		;8a54   ; atras, a 0x89D4: la partitura
orden_sin_volumen:		; El volumen con que empiezan las notas
	pop hl			;8a57   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8a58   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8a59   ; lee el byte que toca: volumen de cada nota
	ld (ix+016h),a		;8a5a   ; guarda volumen de cada nota
	jp sigue_tras_orden		;8a5d   ; guarda por donde va la partitura
orden_sin_ruido:		; Quita el ruido del canal
	ld hl,08e64h		;8a60   ; la mezcla del PSG
	ld a,(08e65h)		;8a63   ; que canal se esta llevando
	cp 003h		;8a66   ; que canal se esta llevando: 3?
	jr nz,orden_sin_ruido_1		;8a68   ; no: adelante, a 0x8A6F
	set 3,(hl)		;8a6a   ; pone el bit 3 de la mezcla del PSG
	jp orden_psg_1		;8a6c   ; atras, a 0x89D4: la partitura
orden_sin_ruido_1:
	cp 002h		;8a6f   ; que canal se esta llevando: 2?
	jr nz,orden_sin_ruido_2		;8a71   ; no: adelante, a 0x8A78
	set 4,(hl)		;8a73   ; pone el bit 4 de la mezcla del PSG
	jp orden_psg_1		;8a75   ; atras, a 0x89D4: la partitura
orden_sin_ruido_2:
	set 5,(hl)		;8a78   ; pone el bit 5 de la mezcla del PSG
	jp orden_psg_1		;8a7a   ; atras, a 0x89D4: la partitura
orden_fin:		; Se acaba la partitura
	pop hl			;8a7d   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),001h		;8a7e   ; marcas del canal: 1
	ld (ix+015h),000h		;8a82   ; volumen, a cero
	ret			;8a86   ; fin de orden_fin
cuenta_cuadros:		; Cuenta el cuadro y acaba la interrupcion
	ld a,(09798h)		;8a87   ; cuenta atras que nadie mira
	or a			;8a8a   ; cuenta atras que nadie mira: es cero?
	jr z,cuenta_cuadros_1		;8a8b   ; si: adelante, a 0x8A91
	dec a			;8a8d   ; cuenta atras que nadie mira - 1
	ld (09798h),a		;8a8e   ; guarda cuenta atras que nadie mira
cuenta_cuadros_1:
	rst 38h			;8a91
	rst 38h			;8a92
	rst 38h			;8a93
	rst 38h			;8a94
	rst 38h			;8a95
pon_interrupcion:		; Pone los dos ganchos
	di			;8a96   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,0fd9fh		;8a97   ; H.TIMI: el gancho de la interrupcion
	ld de,cuenta_cuadros_1		;8a9a   ; la rutina: sigue en cuenta_cuadros
	ld bc,00005h		;8a9d   ; 5 bytes
	ldir		;8aa0   ; copia H.TIMI: el gancho de la interrupcion en: la rutina: sigue en cuenta_cuadros
	ld a,0c3h		;8aa2   ; 0xC3, para H.TIMI: el gancho de la interrupcion
	ld hl,en_cada_cuadro		;8aa4   ; la rutina: el gancho
	ld (0fd9fh),a		;8aa7   ; guarda H.TIMI: el gancho de la interrupcion
	ld (0fda0h),hl		;8aaa   ; guarda H.TIMI, la direccion
	ld hl,la_interrupcion		;8aad   ; la rutina: guarda todo y llama a la rutina 0x0038 de la BIOS
	ld (00038h),a		;8ab0
	ld (00039h),hl		;8ab3
	ei			;8ab6   ; vuelven las interrupciones, y con ellas la musica
	ret			;8ab7   ; fin de pon_interrupcion
la_interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	di			;8ab8   ; sin interrupciones: va a usar la pila o el VDP
	push ix		;8ab9   ; guarda IX mientras llama a llama_bios
	push iy		;8abb   ; guarda IY mientras llama a llama_bios
	push hl			;8abd   ; guarda HL mientras llama a llama_bios
	push bc			;8abe   ; guarda BC mientras llama a llama_bios
	push de			;8abf   ; guarda DE mientras llama a llama_bios
	push af			;8ac0   ; guarda A y banderas mientras llama a llama_bios
	exx			;8ac1   ; cambia al otro juego de registros
	push hl			;8ac2   ; guarda HL mientras llama a llama_bios
	push bc			;8ac3   ; guarda BC mientras llama a llama_bios
	push de			;8ac4   ; guarda DE mientras llama a llama_bios
	ex af,af'			;8ac5   ; guarda A en el otro juego: la rutina IX de la BIOS
	push af			;8ac6   ; guarda A y banderas mientras llama a llama_bios
	ld ix,00038h		;8ac7
	call llama_bios		;8acb   ; la rutina IX de la BIOS
	pop af			;8ace   ; A y banderas otra vez, como en 0x8AC6
	ex af,af'			;8acf   ; recupera el A guardado
	pop de			;8ad0   ; DE otra vez, como en 0x8AC4
	pop bc			;8ad1   ; BC otra vez, como en 0x8AC3
	pop hl			;8ad2   ; HL otra vez, como en 0x8AC2
	exx			;8ad3   ; vuelve a los de antes
	pop af			;8ad4   ; A y banderas otra vez, como en 0x8AC0
	pop de			;8ad5   ; DE otra vez, como en 0x8ABF
	pop bc			;8ad6   ; BC otra vez, como en 0x8ABE
	pop hl			;8ad7   ; HL otra vez, como en 0x8ABD
	pop iy		;8ad8   ; IY otra vez, como en 0x8ABB
	pop ix		;8ada   ; IX otra vez, como en 0x8AB9
	ret			;8adc   ; fin de la_interrupcion
quita_gancho:		; Repone el gancho; nadie la llama
	di			;8add   ; sin interrupciones mientras: la rutina: sigue en cuenta_cuadros
	ld hl,cuenta_cuadros_1		;8ade   ; la rutina: sigue en cuenta_cuadros
	ld de,0fd9fh		;8ae1   ; H.TIMI: el gancho de la interrupcion
	ld bc,00005h		;8ae4   ; 5 bytes
	ldir		;8ae7   ; copia la rutina: sigue en cuenta_cuadros en: H.TIMI: el gancho de la interrupcion
	ret			;8ae9   ; fin de quita_gancho
en_cada_cuadro:		; El gancho: cuenta el cuadro y toca la musica
	ld a,(08db9h)		;8aea   ; cuadros desde que se espero
	inc a			;8aed   ; cuadros desde que se espero + 1
	ld (08db9h),a		;8aee   ; guarda cuadros desde que se espero
	ld a,(08dbah)		;8af1   ; cuadros que han pasado
	inc a			;8af4   ; cuadros que han pasado + 1
	ld (08dbah),a		;8af5   ; guarda cuadros que han pasado
	call toca		;8af8   ; un cuadro de musica
	jp cuenta_cuadros		;8afb   ; cuenta el cuadro y acaba la interrupcion
espera_cuadro:		; Espera al cuadro siguiente; nadie la llama
	ei			;8afe   ; vuelven las interrupciones, y con ellas la musica
	xor a			;8aff   ; A a cero, para cuadros desde que se espero
	ld (08db9h),a		;8b00   ; guarda cuadros desde que se espero
espera_cuadro_1:
	ld a,(08db9h)		;8b03   ; cuadros desde que se espero
	or a			;8b06   ; cuadros desde que se espero: es cero?
	jr z,espera_cuadro_1		;8b07   ; si: atras, a 0x8B03: cuadros desde que se espero
	ret			;8b09   ; fin de espera_cuadro
lee_mando:		; Teclas y mandos, en 0x8C4E
	ld hl,06798h		;8b0a   ; las ocho teclas
	call lee_teclas		;8b0d   ; C, las teclas de la lista HL
	push bc			;8b10   ; guarda BC mientras llama a lee_palancas
	call lee_palancas		;8b11   ; las dos palancas y el cursor
	pop bc			;8b14   ; BC otra vez: las teclas de ahora
	or c			;8b15   ; la palanca, junto con C
	ld (08da2h),a		;8b16   ; guarda las teclas de ahora
	ret			;8b19   ; fin de lee_mando
lee_teclas:		; C, las teclas de la lista HL
	ld c,000h		;8b1a
	ld b,(hl)			;8b1c
lee_teclas_1:
	inc hl			;8b1d   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8b1e   ; bit de la tecla para mira_tecla
	inc hl			;8b1f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8b20   ; lee el byte que toca
	rlc c		;8b21   ; C: gira a la izquierda
	push bc			;8b23   ; guarda BC mientras llama a mira_tecla
	push hl			;8b24   ; guarda HL mientras llama a mira_tecla
	call mira_tecla		;8b25   ; fila A del teclado, teclas E
	pop hl			;8b28   ; HL otra vez, como en 0x8B24
	pop bc			;8b29   ; BC otra vez, como en 0x8B23
	jr z,lee_teclas_2		;8b2a   ; si: adelante, a 0x8B2E
	set 0,c		;8b2c   ; pone el bit 0 de C
lee_teclas_2:
	djnz lee_teclas_1		;8b2e   ; repite desde 0x8B1D, B vueltas
	ld a,c			;8b30
	ret			;8b31   ; fin de lee_teclas
lee_palancas:		; Las dos palancas y el cursor
	ld b,003h		;8b32   ; 3 vueltas
	ld c,000h		;8b34
lee_palancas_1:
	ld a,b			;8b36   ; 3 vueltas, a A
	dec a			;8b37   ; 3 vueltas - 1
	push bc			;8b38   ; guarda BC mientras llama a llama_bios
	ld ix,000d5h		;8b39   ; GTSTCK: la palanca
	call llama_bios		;8b3d   ; la rutina IX de la BIOS
	pop bc			;8b40   ; BC otra vez: los bits de una direccion de la palanca
	or a			;8b41   ; sin acarreo
	call nz,suma_direccion		;8b42   ; los bits de una direccion de la palanca
	ld a,b			;8b45
	dec a			;8b46
	push bc			;8b47   ; guarda BC mientras llama a llama_bios
	ld ix,000d8h		;8b48   ; GTTRIG: el disparo
	call llama_bios		;8b4c   ; la rutina IX de la BIOS
	pop bc			;8b4f   ; BC otra vez, como en 0x8B47
	or a			;8b50   ; A es cero?
	jr z,lee_palancas_2		;8b51   ; si: adelante, a 0x8B55
	set 4,c		;8b53   ; pone el bit 4 de C
lee_palancas_2:
	djnz lee_palancas_1		;8b55   ; repite desde 0x8B36, 3 vueltas: la rutina IX de la BIOS
	ld a,c			;8b57
	ret			;8b58   ; fin de lee_palancas
suma_direccion:		; Los bits de una direccion de la palanca
	ld hl,l8b64h		;8b59
	add a,l			;8b5c
	ld l,a			;8b5d
	jr nc,suma_direccion_1		;8b5e   ; no: adelante, a 0x8B61
	inc h			;8b60
suma_direccion_1:
	ld a,(hl)			;8b61   ; lee el byte que toca
	or c			;8b62
	ld c,a			;8b63
L_8B64:
	ret			;8b64   ; fin de suma_direccion

; ----------------------------------------------------------------------
; DATOS palancas: Los bits de cada direccion de la palanca
;   0x8b65..0x8b6d  (8 bytes)
DATA_palancas:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; 8b65  ........

; ----------------------------------------------------------------------
; DATOS suelto_3: Un ret al que no llega nadie
;   0x8b6d..0x8b6e  (1 bytes)
DATA_suelto_3:
	defb 0c9h	; 8b6d

; ======================================================================
; CODIGO 0x8b6e..0x8d3f  (465 bytes)
; ======================================================================


mira_tecla:		; Fila A del teclado, teclas E
	ld ix,00141h		;8b6e   ; SNSMAT: una fila del teclado
	call llama_bios		;8b72   ; la rutina IX de la BIOS
	xor 0ffh		;8b75   ; A, con los bits de 0xFF del reves
	and e			;8b77
	ret			;8b78   ; fin de mira_tecla
pon_colores_bios:		; Fondo y borde negros
	ld a,000h		;8b79   ; 0, para BDRCLR: el color del borde
	ld (0f3ebh),a		;8b7b   ; guarda BDRCLR: el color del borde
	ld ix,00062h		;8b7e   ; CHGCLR: cambia los colores
	call llama_bios		;8b82   ; la rutina IX de la BIOS
	ret			;8b85   ; fin de pon_colores_bios
pon_pantalla:		; SCREEN 2, sprites de 16 y la VRAM a cero
	ld a,(0f3e0h)		;8b86   ; RG1SAV: el registro 1 del VDP
	or 002h		;8b89   ; RG1SAV: el registro 1 del VDP, con los bits de 2 puestos
	ld (0f3e0h),a		;8b8b   ; guarda RG1SAV: el registro 1 del VDP
	ld a,002h		;8b8e
	ld ix,0005fh		;8b90   ; CHGMOD: cambia de pantalla
	call llama_bios		;8b94   ; la rutina IX de la BIOS
	ld hl,00000h		;8b97   ; lo que recibe la BIOS: 0
	ld bc,01800h		;8b9a   ; cuantos bytes: 0x1800
	ld a,000h		;8b9d
	ld ix,00056h		;8b9f   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;8ba3   ; la rutina IX de la BIOS
	ld hl,02000h		;8ba6   ; lo que recibe la BIOS: 0x2000
	ld bc,01800h		;8ba9   ; cuantos bytes: 0x1800
	ld a,0e0h		;8bac
	ld ix,00056h		;8bae   ; FILVRM: llena un trozo de VRAM
	jp llama_bios		;8bb2   ; la rutina IX de la BIOS
al_registro:		; C al registro A del PSG
	out (0a0h),a		;8bb5   ; elige el registro del PSG
	push af			;8bb7   ; guarda A y banderas: hace falta para otra cosa (su valor)
	ld a,c			;8bb8
	out (0a1h),a		;8bb9   ; su valor
	pop af			;8bbb   ; A y banderas otra vez, como en 0x8BB7
	ret			;8bbc   ; fin de al_registro
llama_bios:		; La rutina IX de la BIOS
	ex af,af'			;8bbd   ; guarda A en el otro juego
	push af			;8bbe   ; guarda A y banderas mientras llama a la BIOS
	ex af,af'			;8bbf   ; recupera el A guardado: EXPTBL: la ranura de la BIOS
	push iy		;8bc0   ; guarda IY mientras llama a la BIOS
	ld iy,(0fcc0h)		;8bc2   ; EXPTBL: la ranura de la BIOS
	call 0001ch		;8bc6   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	pop iy		;8bc9   ; IY otra vez, como en 0x8BC0
	ex af,af'			;8bcb   ; guarda A en el otro juego
	pop af			;8bcc   ; A y banderas otra vez, como en 0x8BBE
	ex af,af'			;8bcd   ; recupera el A guardado
	ret			;8bce   ; fin de llama_bios
a_vram:		; A en la direccion HL de la VRAM
	di			;8bcf   ; sin interrupciones mientras: al VDP
	push af			;8bd0   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;8bd1
	out (099h),a		;8bd2   ; al VDP
	ld a,h			;8bd4
	and 03fh		;8bd5   ; solo 14 bits de direccion
	or 040h		;8bd7   ; bit 6: es para escribir
	out (099h),a		;8bd9   ; al VDP
	ex (sp),hl			;8bdb   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8bdc   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;8bdd   ; A y banderas otra vez: a la VRAM
	out (098h),a		;8bde   ; a la VRAM
	ei			;8be0   ; vuelven las interrupciones, y con ellas la musica
	ret			;8be1   ; fin de a_vram
de_vram:		; A, lo que hay en la direccion HL
	di			;8be2   ; sin interrupciones mientras: al VDP
	ld a,l			;8be3
	out (099h),a		;8be4   ; al VDP
	ld a,h			;8be6
	and 03fh		;8be7   ; solo 14 bits de direccion
	out (099h),a		;8be9   ; al VDP
	ex (sp),hl			;8beb   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8bec   ; tiempo muerto: el VDP no va mas deprisa
	in a,(098h)		;8bed   ; a la VRAM
	ei			;8bef   ; vuelven las interrupciones, y con ellas la musica
	ret			;8bf0   ; fin de de_vram
copia_a_vram:		; BC bytes de HL a la VRAM; nadie la llama
	di			;8bf1   ; sin interrupciones mientras: al VDP
	ld a,e			;8bf2   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8bf3   ; al VDP
	ld a,d			;8bf5   ; la direccion de la VRAM, byte alto
	and 03fh		;8bf6   ; solo 14 bits de direccion
	or 040h		;8bf8   ; bit 6: es para escribir
	out (099h),a		;8bfa   ; al VDP
	ex (sp),hl			;8bfc   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8bfd   ; tiempo muerto: el VDP no va mas deprisa
copia_a_vram_1:
	ld a,(hl)			;8bfe   ; lee el byte que toca: a la VRAM
	out (098h),a		;8bff   ; a la VRAM
	inc hl			;8c01   ; HL al byte siguiente, para la proxima
	dec bc			;8c02   ; BC, al byte de antes
	ld a,c			;8c03
	or b			;8c04
	jr nz,copia_a_vram_1		;8c05   ; no: atras, a 0x8BFE: a la VRAM
	ei			;8c07   ; vuelven las interrupciones, y con ellas la musica
	ret			;8c08   ; fin de copia_a_vram
prepara:		; Variables, pantalla y marcador
	ld hl,097c3h		;8c09   ; fin de las variables
	ld de,08d98h		;8c0c   ; la primera fila de la pieza, desde la columna que toca
	call borra_de_a		;8c0f   ; de DE a HL, a cero
	call prepara_pantalla		;8c12   ; colores, SCREEN 2 e interrupcion
	call pinta_marcador		;8c15   ; el marcador, de la tabla 0x9D74
	ret			;8c18   ; fin de prepara
prepara_pantalla:		; Colores, SCREEN 2 e interrupcion
	call pon_colores_bios		;8c19   ; fondo y borde negros
	call pon_pantalla		;8c1c   ; SCREEN 2, sprites de 16 y la VRAM a cero
	jp pon_interrupcion		;8c1f   ; pone los dos ganchos
borra_de_a:		; De DE a HL, a cero
	or a			;8c22   ; sin acarreo, para restar bien
	sbc hl,de		;8c23   ; HL - DE
	ld c,l			;8c25
	ld b,h			;8c26
	dec bc			;8c27   ; BC, al byte de antes
	push de			;8c28   ; DE pasa a HL
	pop hl			;8c29   ; y ya esta en HL
	ld (hl),000h		;8c2a
	inc de			;8c2c   ; DE al byte siguiente, para la proxima
	ldir		;8c2d   ; copia BC bytes de HL a DE
	ret			;8c2f   ; fin de borra_de_a
ocho_a_vram:		; Ocho bytes de HL a la VRAM
	di			;8c30   ; sin interrupciones mientras: al VDP
	ld a,e			;8c31   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8c32   ; al VDP
	ld a,d			;8c34   ; la direccion de la VRAM, byte alto
	and 03fh		;8c35   ; solo 14 bits de direccion
	or 040h		;8c37   ; bit 6: es para escribir
	out (099h),a		;8c39   ; al VDP
	ex (sp),hl			;8c3b   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8c3c   ; tiempo muerto: el VDP no va mas deprisa
	ld b,008h		;8c3d   ; 8 vueltas
ocho_a_vram_1:
	ld a,(hl)			;8c3f   ; lee el byte que toca: a la VRAM
	out (098h),a		;8c40   ; a la VRAM
	inc hl			;8c42   ; HL al byte siguiente, para la proxima
	djnz ocho_a_vram_1		;8c43   ; repite desde 0x8C3F, 8 vueltas: a la VRAM
	ei			;8c45   ; vuelven las interrupciones, y con ellas la musica
	ret			;8c46   ; fin de ocho_a_vram
linea_de_abajo:		; HL, la linea siguiente de la pantalla
	inc l			;8c47
	ld a,l			;8c48
	and 007h		;8c49   ; A: solo los bits de 7
	ret nz			;8c4b   ; sale de linea_de_abajo si no es cero
	dec l			;8c4c
	ld a,l			;8c4d
	and 0f8h		;8c4e   ; A: solo los bits de 0xF8
	ld l,a			;8c50
	inc h			;8c51
	ret			;8c52   ; fin de linea_de_abajo
pinta_losetas_de:		; 128 losetas de la lista HL
	ld b,080h		;8c53   ; 128 vueltas
pinta_losetas_de_1:
	push bc			;8c55   ; guarda BC mientras llama a a_vram
	push de			;8c56   ; guarda DE mientras llama a a_vram
	push hl			;8c57   ; guarda HL mientras llama a a_vram
	ld l,(hl)			;8c58
	ld h,000h		;8c59   ; H a cero, para multiplicar solo L
	add hl,hl			;8c5b   ; HL x 2, y quedan 3
	add hl,hl			;8c5c   ; HL x 2, y quedan 2
	add hl,hl			;8c5d   ; HL x 2, y quedan 1
	add hl,hl			;8c5e   ; HL x 2, y ya esta
	ld bc,098c3h		;8c5f   ; los dibujos y colores del marcador
	add hl,bc			;8c62   ; HL + los dibujos y colores del marcador
	ld b,008h		;8c63   ; 8 vueltas
	ex de,hl			;8c65   ; HL pasa a DE: 8 vueltas
	push hl			;8c66   ; guarda HL mientras llama a a_vram
pinta_losetas_de_2:
	ld a,(de)			;8c67   ; lee el byte que toca: A en la direccion HL de la VRAM
	call a_vram		;8c68   ; A en la direccion HL de la VRAM
	inc hl			;8c6b   ; HL al byte siguiente, para la proxima
	inc de			;8c6c   ; DE al byte siguiente, para la proxima
	djnz pinta_losetas_de_2		;8c6d   ; repite desde 0x8C67, 8 vueltas: A en la direccion HL de la VRAM
	pop hl			;8c6f   ; HL otra vez: 8 vueltas
	set 5,h		;8c70   ; pone el bit 5 de H
	ld b,008h		;8c72   ; 8 vueltas
pinta_losetas_de_3:
	ld a,(de)			;8c74   ; lee el byte que toca: A en la direccion HL de la VRAM
	call a_vram		;8c75   ; A en la direccion HL de la VRAM
	inc hl			;8c78   ; HL al byte siguiente, para la proxima
	inc de			;8c79   ; DE al byte siguiente, para la proxima
	djnz pinta_losetas_de_3		;8c7a   ; repite desde 0x8C74, 8 vueltas: A en la direccion HL de la VRAM
	pop hl			;8c7c   ; HL otra vez, como en 0x8C57
	inc hl			;8c7d   ; HL al byte siguiente, para la proxima
	pop de			;8c7e   ; DE otra vez, como en 0x8C56
	ld a,e			;8c7f
	add a,008h		;8c80   ; A + 8
	ld e,a			;8c82
	jr nc,pinta_losetas_de_4		;8c83   ; no: adelante, a 0x8C86
	inc d			;8c85
pinta_losetas_de_4:
	pop bc			;8c86   ; BC otra vez, como en 0x8C55
	djnz pinta_losetas_de_1		;8c87   ; repite desde 0x8C55, 128 vueltas
	ret			;8c89   ; fin de pinta_losetas_de
pinta_en_medias:		; Un dibujo de media loseta de ancho por paso
	ld b,(hl)			;8c8a
	inc hl			;8c8b   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8c8c
	inc hl			;8c8d   ; HL al byte siguiente, para la proxima
	ex de,hl			;8c8e   ; HL pasa a DE, y al reves
pinta_en_medias_1:
	push bc			;8c8f   ; guarda BC mientras llama a linea_de_medias y linea_de_abajo
	push de			;8c90   ; guarda DE mientras llama a linea_de_medias y linea_de_abajo
	push hl			;8c91   ; guarda HL mientras llama a linea_de_medias
	call linea_de_medias		;8c92   ; una linea de ese dibujo
	pop hl			;8c95   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8c96   ; HL, la linea siguiente de la pantalla
	pop de			;8c99   ; DE otra vez, como en 0x8C90
	pop bc			;8c9a   ; BC otra vez, como en 0x8C8F
	ld a,b			;8c9b
	add a,e			;8c9c
	ld e,a			;8c9d
	jr nc,pinta_en_medias_2		;8c9e   ; no: adelante, a 0x8CA1
	inc d			;8ca0
pinta_en_medias_2:
	dec c			;8ca1
	jr nz,pinta_en_medias_1		;8ca2   ; no: atras, a 0x8C8F: una linea de ese dibujo
	ret			;8ca4   ; fin de pinta_en_medias
linea_de_medias:		; Una linea de ese dibujo
	ld a,(08df1h)		;8ca5   ; el resto de la X, en medias losetas
	or a			;8ca8   ; el resto de la X, en medias losetas: es cero?
	jr z,linea_de_medias_2		;8ca9   ; si: adelante, a 0x8CC4: A, lo que hay en la direccion HL
linea_de_medias_1:
	ld a,(de)			;8cab   ; lee el byte que toca
	rlca			;8cac   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;8cad   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;8cae   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;8caf   ; el resto de la X, en medias losetas: gira a la izquierda
	and 00fh		;8cb0   ; el resto de la X, en medias losetas: solo los bits de 0x0F
	ld c,a			;8cb2   ; el resto de la X, en medias losetas, a C
	call de_vram		;8cb3   ; A, lo que hay en la direccion HL
	and 0f0h		;8cb6   ; lo que hay en la VRAM: solo los bits de 0xF0
	or c			;8cb8   ; lo que hay en la VRAM, junto con C
	call a_vram		;8cb9   ; A en la direccion HL de la VRAM
	ld a,l			;8cbc
	add a,008h		;8cbd   ; A + 8
	ld l,a			;8cbf
	inc de			;8cc0   ; DE al byte siguiente, para la proxima
	djnz linea_de_medias_2		;8cc1   ; el pixel doble siguiente, hasta acabar la fila
	ret			;8cc3   ; fin de linea_de_medias
linea_de_medias_2:
	ld a,(de)			;8cc4   ; lee el byte que toca
	and 0f0h		;8cc5   ; el resto de la X, en medias losetas: solo los bits de 0xF0
	ld c,a			;8cc7   ; el resto de la X, en medias losetas, a C
	call de_vram		;8cc8   ; A, lo que hay en la direccion HL
	and 00fh		;8ccb   ; lo que hay en la VRAM: solo los bits de 0x0F
	or c			;8ccd   ; lo que hay en la VRAM, junto con C
	call a_vram		;8cce   ; A en la direccion HL de la VRAM
	inc de			;8cd1   ; DE al byte siguiente, para la proxima
	djnz linea_de_medias_1		;8cd2   ; repite desde 0x8CAB, B vueltas
	ret			;8cd4   ; fin de linea_de_medias
pinta_losetas_lista:		; Un rectangulo de losetas con su mapa; nadie la llama
	ld (08d3fh),hl		;8cd5   ; guarda los dibujos que se usan
	ld (08d41h),de		;8cd8   ; guarda los colores que se usan
	call dir_vram		;8cdc   ; DE, la direccion de B y C en la pantalla
	ld b,(iy+000h)		;8cdf   ; la loseta
	ld c,(iy+001h)		;8ce2   ; filas
	inc iy		;8ce5   ; IY al byte siguiente
	inc iy		;8ce7   ; IY al byte siguiente
pinta_losetas_lista_1:
	push bc			;8ce9   ; guarda BC mientras llama a ocho_a_vram y linea_de_abajo
	push de			;8cea   ; guarda DE, que saldra en HL
	push ix		;8ceb   ; guarda IX mientras llama a ocho_a_vram
pinta_losetas_lista_2:
	push bc			;8ced   ; guarda BC mientras llama a ocho_a_vram
	push de			;8cee   ; guarda DE mientras llama a ocho_a_vram
	ld a,(iy+000h)		;8cef   ; la loseta
	ld l,a			;8cf2   ; la loseta, a L
	ld h,000h		;8cf3
	ld bc,(08d41h)		;8cf5   ; los colores que se usan
	add hl,bc			;8cf9   ; HL + los colores que se usan
	ld a,(hl)			;8cfa   ; lee el byte que toca: el color de esa celda
	ld (ix+000h),a		;8cfb   ; guarda el color de esa celda
	ld a,(iy+000h)		;8cfe   ; la loseta
	or a			;8d01   ; la loseta: es cero?
	ld l,a			;8d02   ; la loseta, a L
	ld h,000h		;8d03   ; H a cero, para multiplicar solo L
	add hl,hl			;8d05   ; x 8: la loseta
	add hl,hl			;8d06   ; x 8: la loseta
	add hl,hl			;8d07   ; x 8: la loseta
	ld bc,(08d3fh)		;8d08   ; los dibujos que se usan
	add hl,bc			;8d0c   ; HL + los dibujos que se usan
	call ocho_a_vram		;8d0d   ; ocho bytes de HL a la VRAM
	inc ix		;8d10   ; IX al byte siguiente
	inc iy		;8d12   ; IY al byte siguiente
	pop de			;8d14   ; DE otra vez, como en 0x8CEE
	pop bc			;8d15   ; BC otra vez, como en 0x8CED
	inc de			;8d16   ; DE al byte siguiente, para la proxima
	djnz pinta_losetas_lista_2		;8d17   ; repite desde 0x8CED, B vueltas: la loseta
	pop ix		;8d19   ; IX otra vez: HL, la linea siguiente de la pantalla
	ld bc,00020h		;8d1b   ; 32: una fila del mapa mas abajo
	add ix,bc		;8d1e   ; IX, 32 mas: a lo que sigue
	pop hl			;8d20   ; HL, con lo que habia en DE
	call linea_de_abajo		;8d21   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8d24   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8d27   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8d2a   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8d2d   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8d30   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8d33   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8d36   ; HL, la linea siguiente de la pantalla
	ex de,hl			;8d39   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop bc			;8d3a   ; BC otra vez, como en 0x8CE9
	dec c			;8d3b
	jr nz,pinta_losetas_lista_1		;8d3c   ; no: atras, a 0x8CE9
	ret			;8d3e   ; fin de pinta_losetas_lista

; ----------------------------------------------------------------------
; DATOS que_dibujos: Los dibujos y colores de la rutina de antes
;   0x8d3f..0x8d43  (4 bytes)
DATA_que_dibujos:
	defb 0ffh,0ffh,0ffh,0ffh	; 8d3f

; ======================================================================
; CODIGO 0x8d43..0x8d7c  (57 bytes)
; ======================================================================


pinta_marcador:		; El marcador, de la tabla 0x9D74
	ld de,01200h		;8d43   ; donde van: 0x1200
	ld hl,09e43h		;8d46   ; las losetas del marcador
	jp pinta_losetas_de		;8d49   ; 128 losetas de la lista HL
escribe_numero:		; HL, con las cifras que siguen a la E
	push ix		;8d4c   ; guarda IX mientras llama a a_decimal y escribe_cifras
	push bc			;8d4e   ; guarda BC mientras llama a a_decimal
	push de			;8d4f   ; guarda DE mientras llama a a_decimal
	call a_decimal		;8d50   ; HL en cinco cifras, en 0x8C67
	pop de			;8d53   ; DE otra vez: cifras de 0x8C67 hasta
	pop bc			;8d54   ; BC otra vez: cifras de 0x8C67 hasta
	add ix,de		;8d55   ; IX + DE
	call escribe_cifras		;8d57   ; cifras de 0x8C67 hasta 0xFF
	pop ix		;8d5a   ; IX otra vez, como en 0x8D4C
	ret			;8d5c   ; fin de escribe_numero
escribe_cifras:		; Cifras de 0x8C67 hasta 0xFF
	ld a,(ix+000h)		;8d5d   ; la cifra
	bit 7,a		;8d60   ; bit 7 de la cifra?
	ret nz			;8d62   ; sale de escribe_cifras si no es cero: la cifra
	add a,a			;8d63   ; x 2: la cifra
	ld hl,08d7ch		;8d64   ; donde esta cada cifra
	ld e,a			;8d67   ; la cifra + la cifra, a E
	ld d,000h		;8d68   ; D a cero: solo cuenta E
	add hl,de			;8d6a   ; donde esta cada cifra + DE
	ld e,(hl)			;8d6b   ; E, byte bajo de donde esta cada cifra
	inc hl			;8d6c   ; HL al byte siguiente de donde esta cada cifra
	ld d,(hl)			;8d6d   ; D, byte alto de donde esta cada cifra
	ex de,hl			;8d6e   ; HL pasa a DE: donde esta cada cifra
	push bc			;8d6f   ; guarda BC mientras llama a pinta_cifra
	call pinta_cifra		;8d70   ; el dibujo, en su sitio de la VRAM
	pop bc			;8d73   ; BC otra vez, como en 0x8D6F
	ld a,004h		;8d74
	add a,c			;8d76
	ld c,a			;8d77
	inc ix		;8d78   ; IX al byte siguiente
	jr escribe_cifras		;8d7a   ; cifras de 0x8C67 hasta 0xFF

; ----------------------------------------------------------------------
; DATOS tabla_cifras: Donde esta cada cifra
;   0x8d7c..0x8d90  (20 bytes)
DATA_tabla_cifras:
	defb 0b3h,074h,0e5h,074h,017h,075h,049h,075h,07bh,075h,0adh,075h,0dfh,075h,011h,076h	; 8d7c  .t.t.uIu{u.u.u.v
	defb 043h,076h,075h,076h	; 8d8c

; ======================================================================
; CODIGO 0x8d90..0x8d98  (8 bytes)
; ======================================================================


pinta_cifra:		; El dibujo, en su sitio de la VRAM
	push hl			;8d90   ; guarda HL mientras llama a dir_vram
	call dir_vram		;8d91   ; DE, la direccion de B y C en la pantalla
	pop hl			;8d94   ; HL otra vez, como en 0x8D90
	jp pinta_en_medias		;8d95   ; un dibujo de media loseta de ancho por paso

; ----------------------------------------------------------------------
; DATOS memoria: Las variables, las fichas y los mapas; en la cinta, 0xFF
;   0x8d98..0x97c3  (2603 bytes)
DATA_memoria:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8da8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8db8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8de8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8df8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ea8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8eb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ec8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ed8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ee8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ef8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fa8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fe8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ff8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9008  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9018  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9028  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9038  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9048  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9058  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9068  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9078  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9088  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9098  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9108  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9118  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9128  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9138  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9148  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9158  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9168  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9178  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9188  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9198  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9208  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9218  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9228  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9238  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9248  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9258  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9268  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9278  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9288  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9298  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9308  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9318  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9328  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9338  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9348  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9358  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9368  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9378  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9388  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9398  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9408  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9418  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9428  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9438  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9448  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9458  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9468  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9478  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9488  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9498  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9508  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9518  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9528  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9538  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9548  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9558  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9568  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9578  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9588  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9598  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9608  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9618  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9628  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9638  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9648  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9658  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9668  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9678  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9688  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9698  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9708  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9718  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9728  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9738  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9748  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9758  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9768  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9778  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9788  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9798  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97b8  ...........

; ----------------------------------------------------------------------
; DATOS memoria_2: Un hueco de 256 bytes, que tambien se borra
;   0x97c3..0x98c3  (256 bytes)
DATA_memoria_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9803  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9813  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9823  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9833  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9843  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9853  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9863  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9873  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9883  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9893  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98b3  ................

; ----------------------------------------------------------------------
; DATOS dibujos_marcador: Las losetas del marcador: dibujo y color, 16 bytes
;   cada una
;   0x98c3..0x9e43  (1408 bytes)
DATA_dibujos_marcador:
	defb 000h,000h,000h,000h,000h,000h,000h,003h,011h,011h,011h,011h,011h,011h,011h,061h	; 98c3  ...............a
	defb 000h,000h,000h,003h,00fh,03ch,0f0h,0c0h,011h,011h,011h,061h,061h,061h,061h,061h	; 98d3  .....<.....aaaaa
	defb 000h,000h,000h,0c0h,0f0h,0fch,0fch,0fch,011h,011h,011h,061h,061h,061h,061h,061h	; 98e3  ...........aaaaa
	defb 000h,000h,000h,003h,00fh,03fh,0f3h,0f3h,011h,011h,011h,061h,061h,061h,061h,061h	; 98f3  .....?.....aaaaa
	defb 000h,000h,000h,0c0h,0f3h,0f3h,0f3h,0f3h,011h,011h,011h,061h,061h,061h,061h,061h	; 9903  ...........aaaaa
	defb 000h,000h,000h,0c3h,003h,003h,033h,033h,011h,011h,011h,061h,061h,061h,061h,061h	; 9913  ......33...aaaaa
	defb 000h,000h,000h,000h,0c0h,0f0h,0f3h,0f3h,011h,011h,011h,011h,061h,061h,061h,061h	; 9923  ............aaaa
	defb 000h,000h,000h,00fh,03fh,0ffh,0cfh,0cfh,011h,011h,011h,061h,061h,061h,061h,061h	; 9933  ....?......aaaaa
	defb 000h,000h,000h,000h,0c0h,0c0h,0c3h,00fh,011h,011h,011h,011h,061h,061h,061h,061h	; 9943  ............aaaa
	defb 000h,000h,000h,00ch,03fh,0ffh,0ffh,03fh,011h,011h,011h,061h,061h,061h,061h,061h	; 9953  ....?..?...aaaaa
	defb 000h,007h,00ch,00ch,00ch,00ch,00ch,00ch,011h,051h,051h,051h,051h,051h,051h,051h	; 9963  .........QQQQQQQ
	defb 000h,01eh,033h,033h,033h,033h,033h,033h,011h,051h,051h,051h,051h,051h,051h,051h	; 9973  ..333333.QQQQQQQ
	defb 000h,03fh,033h,03ch,033h,030h,030h,000h,011h,051h,051h,051h,051h,051h,051h,011h	; 9983  .?3<300..QQQQQQ.
	defb 000h,03ch,030h,00ch,03ch,000h,000h,000h,011h,051h,051h,051h,051h,011h,011h,011h	; 9993  .<0.<....QQQQ...
	defb 000h,078h,0cch,0fch,0cch,000h,000h,000h,011h,051h,051h,051h,051h,011h,011h,011h	; 99a3  .x.......QQQQ...
	defb 000h,0fch,0cch,0f0h,0cch,000h,000h,000h,011h,051h,051h,051h,051h,011h,011h,011h	; 99b3  .........QQQQ...
	defb 000h,0c7h,0cch,0cch,0cch,0cch,00ch,00ch,011h,051h,051h,051h,051h,051h,051h,051h	; 99c3  .........QQQQQQQ
	defb 000h,087h,0cch,0cch,0cch,0c7h,0c3h,0c3h,011h,051h,051h,051h,051h,051h,051h,051h	; 99d3  .........QQQQQQQ
	defb 000h,000h,000h,000h,003h,00fh,03ch,030h,011h,011h,011h,011h,061h,061h,061h,061h	; 99e3  ......<0....aaaa
	defb 000h,000h,000h,0f0h,0fch,03fh,03fh,03fh,011h,011h,011h,061h,061h,061h,061h,061h	; 99f3  .....???...aaaaa
	defb 000h,000h,000h,000h,003h,00fh,03ch,03ch,011h,011h,011h,011h,061h,061h,061h,061h	; 9a03  ......<<....aaaa
	defb 000h,000h,000h,0f0h,0fch,0fch,0fch,0f0h,011h,011h,011h,061h,061h,061h,061h,061h	; 9a13  ...........aaaaa
	defb 000h,000h,000h,0c0h,0f0h,0f0h,0f3h,0f3h,011h,011h,011h,061h,061h,061h,061h,061h	; 9a23  ...........aaaaa
	defb 000h,000h,000h,00fh,03fh,0ffh,0cfh,0cch,011h,011h,011h,061h,061h,061h,061h,061h	; 9a33  ....?......aaaaa
	defb 000h,000h,000h,000h,0c0h,0c3h,00fh,00fh,011h,011h,011h,011h,061h,061h,061h,061h	; 9a43  ............aaaa
	defb 000h,000h,000h,03ch,0ffh,0ffh,03fh,03ch,011h,011h,011h,061h,061h,061h,061h,061h	; 9a53  ...<..?<...aaaaa
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,011h,011h,011h,011h,011h,011h	; 9a63  ................
	defb 000h,008h,000h,00ch,000h,00ch,03fh,0ffh,011h,0f1h,011h,0f1h,011h,0f1h,0f1h,0f1h	; 9a73  ......?.........
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,011h,011h,011h,011h,011h,011h,011h,0f1h	; 9a83  ................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,081h,081h,081h,081h,081h,081h,081h,081h	; 9a93  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c3h,081h,081h,081h,081h,081h,081h,081h,081h	; 9aa3  ................
	defb 0fch,0fch,0fch,0fch,0fch,0f0h,0c0h,000h,081h,081h,081h,081h,081h,081h,081h,011h	; 9ab3  ................
	defb 0f3h,0f3h,0f3h,0f3h,0f3h,03ch,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9ac3  .....<..........
	defb 0f3h,0f3h,0f3h,0c3h,003h,003h,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9ad3  ................
	defb 033h,033h,033h,033h,0cfh,08ch,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9ae3  3333............
	defb 0f3h,0f3h,0f3h,0c3h,003h,000h,000h,000h,081h,081h,081h,081h,081h,011h,011h,011h	; 9af3  ................
	defb 0cch,0f0h,0c0h,0c3h,0cch,0f0h,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9b03  ................
	defb 00fh,00fh,0cfh,00fh,00fh,00fh,00fh,00fh,081h,081h,081h,081h,081h,081h,081h,081h	; 9b13  ................
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03ch,03ch,081h,081h,081h,081h,081h,081h,081h,081h	; 9b23  ??????<<........
	defb 00ch,00ch,00ch,00ch,00ch,00fh,00ch,000h,041h,041h,041h,041h,041h,041h,041h,011h	; 9b33  ........AAAAAAA.
	defb 033h,033h,03ch,030h,0c0h,000h,000h,000h,041h,041h,041h,041h,041h,011h,011h,011h	; 9b43  33<0....AAAAA...
	defb 002h,00ch,01ch,01ch,03ch,07ch,0fch,0feh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9b53  ....<|..........
	defb 0c0h,083h,0c7h,08fh,0cfh,09fh,0dfh,09fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9b63  ................
	defb 0e0h,0fch,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9b73  ................
	defb 003h,033h,00ch,0c3h,03ch,07fh,0ffh,0ffh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9b83  .3..<...........
	defb 000h,000h,000h,000h,0c0h,030h,0cch,0f0h,011h,011h,011h,011h,0f1h,0f1h,0f1h,0f1h	; 9b93  .....0..........
	defb 0c3h,0c3h,053h,00fh,003h,000h,000h,000h,041h,041h,041h,041h,041h,011h,011h,011h	; 9ba3  ..S.....AAAAA...
	defb 030h,030h,030h,030h,030h,030h,030h,00ch,081h,081h,081h,081h,081h,081h,081h,081h	; 9bb3  0000000.........
	defb 03fh,03fh,03ch,030h,0c0h,000h,000h,000h,081h,081h,081h,081h,081h,011h,011h,011h	; 9bc3  ??<0............
	defb 03ch,03ch,03ch,03ch,03ch,01fh,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9bd3  <<<<<...........
	defb 0c0h,000h,00ch,030h,0c0h,000h,000h,000h,081h,011h,081h,081h,081h,011h,011h,011h	; 9be3  ...0............
	defb 0f0h,0cch,0c3h,0c3h,0c3h,0c3h,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9bf3  ................
	defb 00fh,00fh,00fh,0cfh,0cfh,003h,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9c03  ................
	defb 030h,0c0h,003h,00ch,030h,0c0h,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9c13  0...0...........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,0f1h,011h,011h,011h,011h,011h,011h,011h	; 9c23  ................
	defb 0ffh,0ffh,03fh,00ch,000h,00ch,000h,000h,0f1h,0f1h,0f1h,0f1h,011h,0f1h,011h,011h	; 9c33  ..?.............
	defb 0ffh,0c0h,000h,000h,000h,000h,000h,000h,0f1h,0f1h,011h,011h,011h,011h,011h,011h	; 9c43  ................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,0f1h,011h,011h,011h,011h,011h,011h,011h	; 9c53  ................
	defb 003h,003h,003h,003h,00fh,033h,003h,003h,081h,081h,081h,081h,081h,081h,081h,081h	; 9c63  .....3..........
	defb 0cch,0f0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,081h,081h,081h,081h,081h,081h,081h,081h	; 9c73  ................
	defb 003h,00ch,030h,030h,030h,030h,030h,030h,071h,071h,071h,071h,071h,071h,071h,071h	; 9c83  ..000000qqqqqqqq
	defb 0c0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,071h,071h,071h,071h,071h,071h,071h,071h	; 9c93  ........qqqqqqqq
	defb 00fh,00fh,00fh,00fh,03fh,0cfh,00fh,00fh,081h,081h,081h,081h,081h,081h,081h,081h	; 9ca3  ....?...........
	defb 030h,0c0h,030h,00ch,003h,003h,003h,003h,081h,081h,081h,081h,081h,081h,081h,081h	; 9cb3  0.0.............
	defb 000h,000h,000h,000h,003h,0c0h,0c0h,0c0h,011h,011h,011h,011h,081h,081h,081h,081h	; 9cc3  ................
	defb 003h,007h,00fh,0ffh,00fh,0c3h,030h,00ch,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9cd3  ......0.........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,03ch,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9ce3  .......<........
	defb 0dfh,08fh,0cfh,087h,0c3h,080h,0c0h,080h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9cf3  ................
	defb 0fch,0fch,0feh,0ffh,0ffh,0ffh,000h,00ch,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,011h,0f1h	; 9d03  ................
	defb 0ffh,0ffh,0ffh,07fh,03fh,0cfh,001h,000h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,011h	; 9d13  ....?...........
	defb 0f8h,0e0h,0c0h,0e0h,0f0h,0f8h,000h,000h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,011h,011h	; 9d23  ................
	defb 003h,000h,000h,000h,000h,000h,000h,000h,081h,011h,011h,011h,011h,011h,011h,011h	; 9d33  ................
	defb 000h,0c0h,030h,03ch,03fh,03fh,03fh,03fh,011h,081h,081h,081h,081h,081h,081h,081h	; 9d43  ..0<????........
	defb 003h,003h,003h,003h,003h,003h,00ch,030h,091h,091h,091h,091h,091h,091h,091h,091h	; 9d53  .......0........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,091h,091h,091h,091h,091h,011h,011h,011h	; 9d63  ................
	defb 030h,030h,030h,030h,030h,033h,00fh,000h,071h,071h,071h,071h,071h,071h,071h,011h	; 9d73  000003..qqqqqqq.
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0c0h,000h,000h,071h,071h,071h,071h,071h,071h,011h,011h	; 9d83  ........qqqqqq..
	defb 00fh,00fh,00fh,00fh,00fh,00ch,030h,0c0h,091h,091h,091h,091h,091h,091h,091h,091h	; 9d93  ......0.........
	defb 003h,003h,003h,003h,003h,003h,000h,000h,091h,091h,091h,091h,091h,091h,011h,011h	; 9da3  ................
	defb 003h,000h,000h,003h,000h,000h,000h,000h,081h,011h,011h,081h,011h,011h,011h,011h	; 9db3  ................
	defb 00ch,0c0h,007h,00fh,0f0h,00dh,00dh,002h,081h,081h,081h,081h,081h,081h,081h,081h	; 9dc3  ................
	defb 000h,00ch,0f3h,0ffh,000h,0ffh,056h,0ffh,011h,081h,081h,081h,011h,081h,081h,081h	; 9dd3  ......V.........
	defb 000h,0cfh,035h,0ffh,000h,0ffh,0aah,0ffh,011h,081h,081h,081h,011h,081h,081h,081h	; 9de3  ..5.............
	defb 0c3h,0f3h,053h,0f0h,003h,0ffh,0aah,0ffh,081h,081h,081h,081h,081h,081h,081h,081h	; 9df3  ..S.............
	defb 0fch,054h,0fch,000h,0f0h,0f0h,0c0h,000h,081h,081h,081h,011h,081h,081h,081h,011h	; 9e03  .T..............
	defb 000h,000h,040h,030h,00ch,003h,000h,000h,011h,011h,091h,091h,091h,091h,011h,011h	; 9e13  ..@0............
	defb 03fh,03fh,03fh,03ch,030h,0c0h,000h,000h,091h,091h,091h,091h,091h,091h,011h,011h	; 9e23  ???<0...........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0c0h,000h,000h,051h,051h,051h,051h,051h,051h,011h,011h	; 9e33  ........QQQQQQ..

; ----------------------------------------------------------------------
; DATOS marcador: El marcador: que loseta va en cada celda
;   0x9e43..0x9ec3  (128 bytes)
DATA_marcador:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 9e43  ................
	defb 010h,011h,012h,013h,014h,015h,003h,016h,017h,018h,019h,01ah,01ah,01bh,01ch,01ah	; 9e53  ................
	defb 01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,027h,028h,029h,02ah,02bh,02ch	; 9e63  ... !"#$%&'()*+,
	defb 02dh,02eh,02fh,030h,031h,032h,020h,023h,033h,034h,035h,01ah,036h,037h,038h,039h	; 9e73  -./012 #345.6789
	defb 03ah,03bh,03ch,03dh,03ch,03dh,03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,045h	; 9e83  :;<=<=<=>?@ABCDE
	defb 046h,01ah,047h,048h,03ch,03dh,03ch,03dh,03ch,03dh,03ch,03dh,03ch,03dh,03ch,03dh	; 9e93  F.GH<=<=<=<=<=<=
	defb 049h,04ah,04bh,04ch,04bh,04ch,04bh,04ch,04dh,04eh,04ah,04fh,050h,051h,052h,053h	; 9ea3  IJKLKLKLMNJOPQRS
	defb 054h,01ah,055h,056h,04bh,04ch,04bh,04ch,04bh,04ch,04bh,04ch,04bh,04ch,04bh,04ch	; 9eb3  T.UVKLKLKLKLKLKL

; ----------------------------------------------------------------------
; DATOS cuadro: Aqui se monta el cuadro, desde 0xA000; en la cinta, 0xFF
;   0x9ec3..0xb000  (4413 bytes)
DATA_cuadro:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ec3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ed3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ee3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ef3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fa3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fd3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fe3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ff3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a003  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a013  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a023  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a033  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a043  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a053  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a063  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a073  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a083  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a093  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a103  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a113  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a123  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a133  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a143  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a153  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a163  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a173  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a183  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a193  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a203  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a213  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a223  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a233  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a243  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a253  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a263  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a273  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a283  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a293  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a303  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a313  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a323  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a333  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a343  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a353  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a363  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a373  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a383  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a393  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a403  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a413  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a423  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a433  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a443  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a453  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a463  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a473  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a483  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a493  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a503  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a513  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a523  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a533  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a543  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a553  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a563  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a573  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a583  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a593  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a603  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a613  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a623  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a633  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a643  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a653  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a663  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a673  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a683  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a693  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a703  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a713  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a723  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a733  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a743  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a753  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a763  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a773  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a783  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a793  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a803  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a813  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a823  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a833  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a843  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a853  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a863  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a873  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a883  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a893  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a903  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a913  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a923  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a933  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a943  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a953  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a963  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a973  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a983  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a993  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaa3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aab3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aac3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aad3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aae3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaf3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aba3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abd3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abe3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abf3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aca3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acd3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ace3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acf3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ada3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; add3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ade3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adf3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aea3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aed3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aef3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afa3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afe3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aff3  .............
