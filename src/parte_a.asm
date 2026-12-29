; ==========================================================================
; CORSARIOS - MSX (Opera Soft) - la primera parte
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
l221eh:	equ 0x0221e
l88d6h:	equ 0x088d6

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
	ld sp,097f4h		;0104   ; los dibujos y colores del marcador
	call prepara		;0107   ; variables, pantalla y marcador
otra_partida:		; Aqui se vuelve al acabar: titulo o partida, segun 0x96C9
	ld sp,097f4h		;010a   ; los dibujos y colores del marcador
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
	defb 0d3h,011h	; 0119

; ----------------------------------------------------------------------
; DATOS pantallas: Donde empieza cada pantalla del nivel: 19 a lo ancho y 2 a
;   lo alto
;   0x011b..0x0167  (76 bytes)
DATA_pantallas:
	defb 067h,001h,03ah,002h,0e9h,002h,0eeh,003h,053h,004h,0bah,004h,013h,005h,07eh,005h	; 011b  g.:.....S.....~.
	defb 0e3h,005h,044h,006h,051h,006h,09ah,006h,0f3h,006h,052h,007h,09fh,007h,01ch,008h	; 012b  ..D.Q.....R.....
	defb 0b3h,008h,0d4h,008h,0e9h,008h,0f0h,008h,009h,009h,026h,009h,051h,009h,066h,009h	; 013b  ..........&.Q.f.
	defb 077h,009h,086h,009h,095h,009h,0c0h,009h,0f7h,009h,004h,00ah,063h,00ah,076h,00ah	; 014b  w...........c.v.
	defb 08fh,00ah,0aeh,00ah,0c3h,00ah,020h,00bh,04fh,00bh,082h,00bh	; 015b  ...... .O...

; ----------------------------------------------------------------------
; DATOS piezas: Las pantallas y las piezas: cuantas, y por cada una columna,
;   fila, a veces cuantas veces se repite, y la pieza con su ancho, su alto y
;   sus losetas
;   0x0167..0x1199  (4146 bytes)
DATA_piezas:
	defb 02ch,04eh,04ah,012h,008h,0f6h,00bh,040h,04fh,00fh,005h,0f6h,00bh,04eh,052h,012h	; 0167  ,NJ....@O....NR.
	defb 00eh,0ceh,00fh,049h,055h,006h,00bh,0ceh,00fh,01eh,01ch,06ah,00fh,01ah,01ah,06ah	; 0177  ...IU......j...j
	defb 00fh,016h,018h,06ah,00fh,012h,016h,06ah,00fh,00eh,014h,06ah,00fh,001h,003h,0e9h	; 0187  ...j...j...j....
	defb 00fh,000h,00fh,095h,00fh,004h,00dh,095h,00fh,010h,007h,095h,00fh,008h,00bh,095h	; 0197  ................
	defb 00fh,00ch,009h,095h,00fh,002h,00dh,050h,00fh,000h,00eh,08ch,00fh,007h,00dh,0e9h	; 01a7  .......P........
	defb 00fh,011h,000h,022h,00eh,00ch,008h,050h,00fh,007h,003h,0b5h,00bh,00ah,006h,0b2h	; 01b7  ..."...P........
	defb 00bh,00ah,046h,001h,004h,0b2h,00bh,017h,000h,0b5h,00bh,002h,000h,0e9h,00fh,042h	; 01c7  ..F............B
	defb 014h,008h,001h,06bh,00eh,006h,00ah,03ch,00fh,000h,055h,005h,00bh,0ceh,00fh,005h	; 01d7  ...k...<..U.....
	defb 055h,005h,006h,0ceh,00fh,050h,012h,010h,001h,06bh,00eh,04dh,05ah,003h,003h,0dfh	; 01e7  U....P...k.MZ...
	defb 00bh,000h,054h,002h,006h,0e9h,00fh,001h,019h,0e9h,00fh,000h,000h,0e9h,00fh,01ah	; 01f7  ..T.............
	defb 043h,001h,004h,0b2h,00bh,00ah,012h,06ah,00fh,04ch,00eh,002h,001h,0f6h,00bh,057h	; 0207  C......j.L.....W
	defb 007h,009h,003h,0ceh,00fh,057h,007h,009h,001h,06bh,00eh,01dh,005h,0ceh,00fh,05ch	; 0217  .....W...k.....\
	defb 005h,004h,001h,06bh,00eh,045h,05bh,004h,002h,0dfh,00bh,00ch,012h,0f6h,00bh,00ah	; 0227  ...k.E[.........
	defb 013h,0f6h,00bh,021h,050h,04dh,010h,005h,0f6h,00bh,0c0h,04ah,010h,008h,0f6h,00bh	; 0237  ...!PM.....J....
	defb 048h,05eh,018h,002h,0f6h,00bh,04dh,052h,00fh,00ch,0ceh,00fh,0c3h,052h,00bh,00eh	; 0247  H^....MR.....R..
	defb 0ceh,00fh,000h,01dh,06ah,00fh,082h,01ch,06ah,00fh,086h,01ah,06ah,00fh,056h,000h	; 0257  ....j...j...j.V.
	defb 00ah,001h,06bh,00eh,056h,041h,00ah,005h,0ceh,00fh,016h,044h,005h,009h,0ceh,00fh	; 0267  ..k.VA.....D....
	defb 000h,000h,0e9h,00fh,010h,000h,077h,00eh,00fh,000h,0e9h,00fh,014h,000h,0e9h,00fh	; 0277  ......w.........
	defb 015h,002h,0e9h,00fh,0c0h,012h,020h,001h,06bh,00eh,008h,053h,005h,004h,0ceh,00fh	; 0287  ...... .k..S....
	defb 040h,01ah,008h,001h,0dfh,00fh,04dh,01ah,00fh,001h,0dfh,00fh,01ch,053h,005h,004h	; 0297  @.....M......S..
	defb 0ceh,00fh,051h,057h,003h,003h,0dfh,00bh,008h,052h,002h,006h,0e9h,00fh,007h,01fh	; 02a7  ..QW.....R......
	defb 0f6h,00bh,0c4h,007h,014h,003h,0ceh,00fh,0c1h,007h,012h,001h,06bh,00eh,083h,005h	; 02b7  ............k...
	defb 0ceh,00fh,007h,005h,0ceh,00fh,0c0h,005h,002h,001h,06bh,00eh,046h,005h,006h,001h	; 02c7  ..........k.F...
	defb 06bh,00eh,009h,042h,001h,003h,0b2h,00bh,05ch,057h,004h,002h,0dfh,00bh,006h,000h	; 02d7  k..B....\W......
	defb 0b5h,00bh,036h,0c0h,04dh,00ah,005h,0f6h,00bh,0c0h,05eh,00fh,002h,0f6h,00bh,041h	; 02e7  ..6.M.....^....A
	defb 052h,00ah,00ch,0ceh,00fh,00ah,012h,066h,00eh,00fh,012h,066h,00eh,010h,012h,066h	; 02f7  R......f...f...f
	defb 00eh,016h,009h,0b5h,00bh,00bh,01ch,066h,00eh,0c0h,000h,001h,001h,06bh,00eh,003h	; 0307  .......f.....k..
	defb 000h,06bh,00eh,005h,00bh,06bh,00eh,00eh,00fh,06bh,00eh,0c0h,041h,005h,005h,0ceh	; 0317  .k...k...k..A...
	defb 00fh,00ah,00eh,026h,00fh,000h,045h,005h,008h,0ceh,00fh,001h,00ah,026h,00fh,009h	; 0327  ...&..E......&..
	defb 00eh,026h,00fh,005h,00ch,026h,00fh,005h,00ch,0b7h,00fh,001h,009h,00bh,010h,007h	; 0337  .&...&..........
	defb 006h,0b5h,00bh,00ah,049h,001h,004h,0b2h,00bh,00bh,01bh,010h,00fh,013h,01fh,010h	; 0347  ....I...........
	defb 00fh,04ch,052h,003h,001h,0fah,00eh,00bh,052h,004h,00ah,0fah,00eh,00fh,016h,010h	; 0357  .LR.....R.......
	defb 00fh,00fh,012h,0fah,00eh,00eh,010h,0b7h,00fh,00ah,00dh,00bh,010h,00eh,010h,0e9h	; 0367  ................
	defb 00fh,00dh,012h,0e9h,00fh,00ch,014h,0e9h,00fh,013h,053h,004h,00dh,0fah,00eh,017h	; 0377  ..........S.....
	defb 056h,004h,00ah,0fah,00eh,05ah,057h,005h,009h,0fah,00eh,016h,014h,0b7h,00fh,012h	; 0387  V....ZW.........
	defb 011h,00bh,010h,01ah,015h,00bh,010h,01eh,017h,06bh,00eh,016h,013h,06bh,00eh,019h	; 0397  .........k...k..
	defb 04ch,001h,009h,0b2h,00bh,018h,016h,0e9h,00fh,017h,019h,0e9h,00fh,018h,01ch,0e9h	; 03a7  L...............
	defb 00fh,01fh,05ah,001h,006h,0cbh,00fh,0c0h,012h,00bh,001h,06bh,00eh,084h,053h,005h	; 03b7  ..Z........k..S.
	defb 004h,0ceh,00fh,041h,01ah,00ah,001h,0dfh,00fh,045h,057h,003h,003h,0dfh,00bh,001h	; 03c7  ...A.....EW.....
	defb 040h,002h,005h,0e9h,00fh,005h,040h,002h,004h,0e9h,00fh,0c0h,057h,001h,002h,0dfh	; 03d7  @.....@.....W...
	defb 00bh,00fh,05ah,001h,006h,0cbh,00fh,014h,000h,01fh,0f9h,00bh,040h,05eh,020h,002h	; 03e7  ..Z.........@^ .
	defb 0f6h,00bh,01bh,015h,0b5h,00bh,016h,018h,05eh,00ch,008h,016h,0b5h,00bh,040h,01ch	; 03f7  ........^.....@.
	defb 020h,001h,01eh,00eh,000h,019h,06eh,00ch,018h,05ah,001h,003h,05bh,00ch,014h,019h	; 0407   .....n..Z..[...
	defb 0a9h,00ch,000h,015h,0b5h,00bh,040h,01dh,020h,001h,066h,00eh,058h,01eh,008h,004h	; 0417  ......@. .f.X...
	defb 09ch,00dh,041h,01eh,017h,001h,068h,00ch,003h,058h,001h,007h,0b2h,00bh,010h,014h	; 0427  ..A...h..X......
	defb 0b5h,00bh,013h,057h,001h,008h,0b2h,00bh,01eh,058h,001h,006h,0b2h,00bh,000h,01eh	; 0437  ...W.....X......
	defb 053h,010h,000h,01fh,0f9h,00bh,00bh,059h,001h,005h,0b2h,00bh,014h,0c0h,05eh,020h	; 0447  S......Y......^ 
	defb 002h,0f6h,00bh,085h,015h,0b5h,00bh,004h,019h,05eh,00ch,011h,017h,05eh,00ch,01ch	; 0457  .........^...^..
	defb 015h,0b5h,00bh,0c0h,01ch,020h,001h,01eh,00eh,014h,019h,06eh,00ch,08ch,019h,0a9h	; 0467  ..... .....n....
	defb 00ch,013h,059h,001h,004h,05bh,00ch,0c2h,01dh,022h,001h,066h,00eh,0c8h,01eh,01eh	; 0477  ..Y..[...".f....
	defb 004h,09ch,00dh,050h,01eh,009h,001h,068h,00ch,059h,01eh,007h,001h,068h,00ch,006h	; 0487  ...P...h.Y...h..
	defb 05bh,001h,003h,05bh,00ch,00ch,056h,001h,009h,0b2h,00bh,014h,014h,0b5h,00bh,017h	; 0497  [..[..V.........
	defb 057h,001h,007h,0b2h,00bh,01fh,058h,001h,007h,0b2h,00bh,009h,013h,0b5h,00bh,016h	; 04a7  W.....X.........
	defb 01fh,0f9h,00bh,012h,0c0h,05eh,020h,002h,0f6h,00bh,008h,018h,05eh,00ch,00dh,015h	; 04b7  .....^ .....^...
	defb 0b5h,00bh,016h,017h,05eh,00ch,084h,015h,0b5h,00bh,0c0h,01ch,020h,001h,01eh,00eh	; 04c7  ....^....... ...
	defb 08ch,019h,06eh,00ch,006h,019h,0a9h,00ch,00ah,05ah,001h,003h,05bh,00ch,0c1h,01dh	; 04d7  ..n......Z..[...
	defb 021h,001h,066h,00eh,008h,01eh,09ch,00dh,0c3h,01eh,00bh,001h,068h,00ch,010h,058h	; 04e7  !.f.........h..X
	defb 001h,006h,0b2h,00bh,018h,059h,001h,004h,05bh,00ch,01eh,056h,001h,009h,0b2h,00bh	; 04f7  .....Y..[..V....
	defb 002h,019h,0b3h,010h,01bh,013h,0b5h,00bh,08ah,01fh,0f9h,00bh,016h,0c0h,05eh,020h	; 0507  ..............^ 
	defb 002h,0f6h,00bh,000h,014h,0f6h,00bh,018h,014h,0f6h,00bh,003h,017h,05eh,00ch,007h	; 0517  .............^..
	defb 017h,05eh,00ch,00eh,015h,0b5h,00bh,01ch,018h,05eh,00ch,0c0h,01ch,020h,001h,01eh	; 0527  .^.......^... ..
	defb 00eh,09ah,019h,0a9h,00ch,006h,019h,06eh,00ch,01ah,019h,0a9h,00ch,005h,059h,001h	; 0537  .......n......Y.
	defb 004h,05bh,00ch,009h,059h,001h,004h,05bh,00ch,01eh,05ah,001h,003h,05bh,00ch,0c0h	; 0547  .[..Y..[..Z..[..
	defb 01dh,020h,001h,066h,00eh,018h,01eh,09ch,00dh,040h,01eh,019h,001h,068h,00ch,011h	; 0557  . .f.....@...h..
	defb 058h,001h,007h,0b2h,00bh,019h,056h,001h,009h,0b2h,00bh,085h,013h,0b5h,00bh,016h	; 0567  X.....V.........
	defb 013h,0b5h,00bh,000h,01fh,0f9h,00bh,014h,0c0h,05eh,020h,002h,0f6h,00bh,010h,014h	; 0577  .........^ .....
	defb 0f6h,00bh,001h,015h,0b5h,00bh,00ah,019h,05eh,00ch,017h,017h,05eh,00ch,01bh,016h	; 0587  ........^...^...
	defb 05eh,00ch,0c0h,01ch,020h,001h,01eh,00eh,086h,019h,0a9h,00ch,00ch,05bh,001h,002h	; 0597  ^... ........[..
	defb 05bh,00ch,019h,059h,001h,004h,05bh,00ch,01dh,058h,001h,005h,05bh,00ch,0c2h,01dh	; 05a7  [..Y..[..X..[...
	defb 022h,001h,066h,00eh,088h,01eh,09ch,00dh,050h,01eh,010h,001h,068h,00ch,004h,058h	; 05b7  ".f.....P...h..X
	defb 001h,006h,0b2h,00bh,00fh,014h,0b5h,00bh,012h,057h,001h,008h,0b2h,00bh,01fh,018h	; 05c7  .........W......
	defb 0bbh,010h,05ah,019h,006h,003h,06eh,00ch,010h,01fh,0f9h,00bh,012h,0c0h,05eh,00ch	; 05d7  ..Z...n.......^.
	defb 002h,0f6h,00bh,002h,015h,0b5h,00bh,0c0h,01ch,006h,001h,01eh,00eh,0c1h,01dh,007h	; 05e7  ................
	defb 001h,066h,00eh,0c0h,01eh,009h,001h,068h,00ch,005h,058h,001h,006h,0b2h,00bh,081h	; 05f7  .f.....h..X.....
	defb 018h,0bbh,010h,00ch,01eh,0f6h,00bh,0c6h,019h,00fh,003h,06eh,00ch,046h,01dh,007h	; 0607  ...........n.F..
	defb 001h,01eh,00eh,046h,01ch,003h,001h,0aah,010h,049h,01bh,004h,002h,076h,010h,007h	; 0617  ...F.....I...v..
	defb 01eh,041h,011h,04fh,01eh,011h,005h,06bh,011h,00dh,056h,001h,008h,0b2h,00bh,00ah	; 0627  .A.O...k..V.....
	defb 013h,0b5h,00bh,090h,01fh,0f9h,00bh,04eh,01bh,012h,003h,0f4h,00fh,002h,0c1h,01eh	; 0637  .......N........
	defb 021h,005h,06bh,011h,0c0h,01bh,020h,003h,0f4h,00fh,00eh,04fh,05eh,011h,002h,0f6h	; 0647  !.k... ....O^...
	defb 00bh,05eh,01bh,002h,003h,06fh,00eh,05dh,01eh,003h,001h,0e2h,00fh,05fh,01fh,001h	; 0657  .^...o.]....._..
	defb 001h,066h,00eh,01eh,01fh,053h,010h,018h,058h,006h,006h,06ah,00dh,0c1h,01eh,010h	; 0667  .f...S..X..j....
	defb 005h,06bh,011h,00fh,01eh,077h,011h,017h,01eh,0e3h,00eh,014h,013h,0b5h,00bh,017h	; 0677  .k...w..........
	defb 056h,001h,009h,0b2h,00bh,016h,01eh,059h,010h,0c2h,01bh,019h,003h,0f4h,00fh,01bh	; 0687  V......Y........
	defb 017h,05eh,00ch,011h,0c0h,05eh,020h,002h,0f6h,00bh,008h,014h,0f6h,00bh,0c0h,01bh	; 0697  .^...^ .........
	defb 020h,003h,06fh,00eh,0c3h,01eh,00fh,001h,0e2h,00fh,008h,01fh,0e2h,00fh,04dh,01eh	; 06a7   .o...........M.
	defb 013h,001h,0e2h,00fh,01ch,01fh,0e2h,00fh,04dh,01fh,00fh,001h,066h,00eh,0c1h,01fh	; 06b7  ........M...f...
	defb 00ah,001h,066h,00eh,000h,016h,0b5h,00bh,003h,059h,001h,006h,0b2h,00bh,009h,056h	; 06c7  ..f......Y.....V
	defb 001h,00ah,0b2h,00bh,00ah,019h,05eh,00ch,00ch,05bh,001h,004h,05bh,00ch,00eh,015h	; 06d7  ......^..[..[...
	defb 0b5h,00bh,011h,058h,001h,007h,0b2h,00bh,006h,013h,0b5h,00bh,012h,0c0h,05eh,020h	; 06e7  ...X..........^ 
	defb 002h,0f6h,00bh,0c0h,01bh,020h,003h,06fh,00eh,0c4h,01eh,005h,001h,0e2h,00fh,084h	; 06f7  ..... .o........
	defb 01fh,0e2h,00fh,041h,01eh,018h,001h,0e2h,00fh,013h,01fh,0e2h,00fh,058h,01eh,008h	; 0707  ...A.........X..
	defb 001h,0e2h,00fh,041h,01fh,012h,001h,066h,00eh,058h,01fh,008h,001h,066h,00eh,01ch	; 0717  ...A...f.X...f..
	defb 014h,0b5h,00bh,015h,016h,0b5h,00bh,01ch,019h,05eh,00ch,01fh,057h,001h,009h,0b2h	; 0727  .........^..W...
	defb 00bh,018h,059h,001h,006h,0b2h,00bh,01eh,05bh,001h,004h,05bh,00ch,006h,01fh,068h	; 0737  ..Y.....[..[...h
	defb 00ch,012h,019h,05eh,00ch,014h,05bh,001h,004h,05bh,00ch,00fh,0c0h,05eh,020h,002h	; 0747  ...^..[..[...^ .
	defb 0f6h,00bh,0c0h,01bh,020h,003h,06fh,00eh,0c3h,01eh,023h,001h,0e2h,00fh,0c2h,01fh	; 0757  .... .o...#.....
	defb 022h,001h,066h,00eh,084h,014h,0b5h,00bh,00ch,056h,001h,00ah,0b2h,00bh,008h,019h	; 0767  ".f......V......
	defb 05eh,00ch,00ah,05bh,001h,004h,05bh,00ch,00eh,019h,05eh,00ch,010h,05bh,001h,003h	; 0777  ^..[..[...^..[..
	defb 05bh,00ch,014h,014h,0b5h,00bh,017h,057h,001h,009h,0b2h,00bh,011h,01fh,068h,00ch	; 0787  [......W......h.
	defb 004h,01fh,068h,00ch,009h,013h,0b5h,00bh,019h,057h,01dh,009h,001h,0aah,010h,017h	; 0797  ..h......W......
	defb 01ah,082h,010h,0c0h,05eh,020h,002h,0f6h,00bh,0c0h,01bh,016h,003h,06fh,00eh,056h	; 07a7  ....^ .......o.V
	defb 01fh,00ah,001h,066h,00eh,0c0h,01eh,00fh,001h,0e2h,00fh,009h,01fh,0e2h,00fh,04eh	; 07b7  ...f...........N
	defb 01eh,008h,001h,0e2h,00fh,00ah,01bh,06fh,00eh,01bh,014h,0b5h,00bh,056h,01eh,00ah	; 07c7  .......o.....V..
	defb 001h,01eh,00eh,01fh,01ah,09fh,010h,0c1h,01fh,00ah,001h,066h,00eh,04eh,01fh,008h	; 07d7  ...........f.N..
	defb 001h,066h,00eh,01eh,057h,001h,009h,0b2h,00bh,00bh,056h,001h,00ah,0b2h,00bh,003h	; 07e7  .f..W.....V.....
	defb 019h,05eh,00ch,005h,05bh,001h,004h,05bh,00ch,01fh,01fh,068h,00ch,000h,01fh,068h	; 07f7  .^..[..[...h...h
	defb 00ch,008h,013h,0b5h,00bh,018h,018h,0bbh,010h,011h,019h,0feh,00dh,015h,019h,0b3h	; 0807  ................
	defb 010h,010h,018h,05eh,00ch,020h,0c0h,05eh,01eh,002h,0f6h,00bh,05ah,01fh,006h,009h	; 0817  ...^. .^....Z...
	defb 089h,00bh,01eh,01eh,0e1h,010h,0c1h,01fh,00fh,001h,066h,00eh,085h,014h,0b5h,00bh	; 0827  ..........f.....
	defb 002h,019h,05eh,00ch,002h,01ah,0c3h,010h,0c0h,01eh,013h,001h,01eh,00eh,081h,01ah	; 0837  ..^.............
	defb 09fh,010h,004h,05bh,001h,004h,05bh,00ch,040h,01dh,002h,001h,0aah,010h,008h,01bh	; 0847  ...[..[.@.......
	defb 09fh,010h,00ch,01ah,0c3h,010h,009h,019h,05eh,00ch,00bh,05bh,001h,004h,05bh,00ch	; 0857  ........^..[..[.
	defb 05dh,01bh,003h,003h,082h,010h,01dh,019h,0bbh,010h,00eh,01ah,0bbh,010h,000h,019h	; 0867  ]...............
	defb 0b3h,010h,007h,056h,001h,00ah,0b2h,00bh,00dh,01fh,068h,00ch,081h,01fh,068h,00ch	; 0877  ...V......h...h.
	defb 00fh,01fh,059h,010h,004h,013h,0b5h,00bh,053h,01dh,00dh,001h,01eh,00eh,016h,019h	; 0887  ..Y.....S.......
	defb 0c3h,010h,013h,01ah,09fh,010h,012h,019h,0bbh,010h,019h,019h,0b3h,010h,016h,017h	; 0897  ................
	defb 0c7h,00eh,013h,01eh,059h,010h,05ah,05fh,004h,001h,0f6h,00bh,006h,0c2h,01fh,022h	; 08a7  ....Y.Z_......."
	defb 009h,089h,00bh,082h,01eh,0e1h,010h,0c3h,01bh,006h,003h,082h,010h,0c1h,01dh,005h	; 08b7  ................
	defb 001h,01eh,00eh,044h,05eh,01ch,002h,0f7h,00eh,002h,01bh,0b3h,010h,004h,0c2h,01fh	; 08c7  ...D^...........
	defb 022h,009h,089h,00bh,013h,01fh,008h,011h,015h,01eh,008h,011h,0c0h,05eh,01ah,002h	; 08d7  "............^..
	defb 0f7h,00eh,001h,0c2h,01fh,022h,009h,089h,00bh,004h,040h,041h,020h,007h,0f6h,00bh	; 08e7  ....."....@A ...
	defb 04eh,0c2h,012h,003h,0ceh,00fh,049h,0c2h,006h,003h,0ceh,00fh,000h,0c2h,005h,003h	; 08f7  N.....I.........
	defb 0ceh,00fh,005h,048h,0c0h,018h,001h,0f6h,00bh,0c0h,041h,020h,007h,0f6h,00bh,0c3h	; 0907  ...H......A ....
	defb 0c2h,00bh,003h,0ceh,00fh,000h,083h,06ah,00fh,045h,000h,003h,001h,0f6h,00bh,008h	; 0917  .......j.E......
	defb 0c0h,0c0h,00fh,001h,0f6h,00bh,0c0h,041h,01eh,007h,0f6h,00bh,013h,081h,010h,00fh	; 0927  .......A........
	defb 017h,001h,010h,00fh,01bh,003h,010h,00fh,017h,0c0h,004h,001h,0fah,00eh,05ah,0c4h	; 0937  ..............Z.
	defb 005h,008h,0fah,00eh,01fh,0c0h,001h,008h,0cbh,00fh,004h,000h,081h,0f9h,00bh,040h	; 0947  ...............@
	defb 0c0h,020h,008h,0f6h,00bh,058h,082h,008h,004h,09ch,00dh,000h,081h,0f9h,00bh,003h	; 0957  . ...X..........
	defb 0c0h,0c0h,020h,008h,0f6h,00bh,0c8h,082h,01eh,004h,09ch,00dh,016h,081h,0f9h,00bh	; 0967  .. .............
	defb 003h,0c0h,0c0h,020h,008h,0f6h,00bh,008h,082h,09ch,00dh,08ah,081h,0f9h,00bh,003h	; 0977  ... ............
	defb 0c0h,0c0h,020h,008h,0f6h,00bh,018h,082h,09ch,00dh,000h,081h,0f9h,00bh,009h,0c0h	; 0987  .. .............
	defb 0c0h,020h,008h,0f6h,00bh,088h,082h,09ch,00dh,01fh,005h,042h,010h,01bh,046h,004h	; 0997  . .........B..F.
	defb 002h,042h,010h,01dh,004h,037h,010h,017h,007h,02eh,010h,015h,046h,003h,002h,037h	; 09a7  .B...7......F..7
	defb 010h,018h,006h,059h,010h,010h,081h,0f9h,00bh,00bh,0c0h,0c0h,00ch,008h,0f6h,00bh	; 09b7  ...Y............
	defb 002h,002h,037h,010h,007h,082h,041h,011h,04fh,082h,011h,005h,06bh,011h,047h,043h	; 09c7  ..7...A.O...k.GC
	defb 00ch,005h,042h,010h,003h,044h,004h,004h,042h,010h,081h,005h,042h,010h,000h,004h	; 09d7  ..B..D..B...B...
	defb 059h,010h,004h,003h,059h,010h,012h,042h,002h,005h,0e9h,00fh,090h,081h,0f9h,00bh	; 09e7  Y...Y..B........
	defb 002h,0c1h,082h,021h,005h,06bh,011h,004h,042h,002h,004h,0e9h,00fh,014h,01ah,046h	; 09f7  ...!.k..B......F
	defb 003h,002h,037h,010h,04fh,0c0h,011h,008h,0f6h,00bh,010h,007h,0f6h,00bh,01eh,000h	; 0a07  ..7.O...........
	defb 008h,00dh,01dh,003h,0f6h,00bh,0c1h,082h,010h,005h,06bh,011h,00fh,082h,077h,011h	; 0a17  ..........k...w.
	defb 017h,082h,0e3h,00eh,00eh,002h,059h,010h,00fh,044h,004h,004h,042h,010h,013h,005h	; 0a27  ......Y..D..B...
	defb 042h,010h,017h,046h,004h,002h,042h,010h,01bh,007h,02eh,010h,011h,003h,059h,010h	; 0a37  B..F..B.......Y.
	defb 047h,043h,008h,005h,042h,010h,005h,043h,002h,004h,0e9h,00fh,003h,007h,02eh,010h	; 0a47  GC..B..C........
	defb 014h,004h,059h,010h,019h,005h,059h,010h,01dh,006h,059h,010h,004h,0c0h,0c0h,020h	; 0a57  ..Y...Y...Y.... 
	defb 008h,0f6h,00bh,082h,000h,008h,00dh,016h,000h,09ch,00dh,016h,000h,09ch,00dh,005h	; 0a67  ................
	defb 0c0h,0c0h,020h,008h,0f6h,00bh,08ah,000h,09ch,00dh,00eh,000h,008h,00dh,01fh,0c0h	; 0a77  .. .............
	defb 001h,001h,0b2h,00bh,08ah,000h,09ch,00dh,006h,0c0h,0c0h,020h,008h,0f6h,00bh,092h	; 0a87  ........... ....
	defb 000h,008h,00dh,006h,000h,09ch,00dh,01eh,000h,008h,00dh,00ch,0c0h,001h,001h,0b2h	; 0a97  ................
	defb 00bh,017h,0c0h,001h,001h,0b2h,00bh,004h,0c0h,0c0h,020h,008h,0f6h,00bh,082h,000h	; 0aa7  .......... .....
	defb 008h,00dh,016h,000h,09ch,00dh,00bh,0c0h,001h,001h,0b2h,00bh,014h,0c0h,0c0h,01eh	; 0ab7  ................
	defb 008h,0f6h,00bh,05ah,081h,006h,009h,089h,00bh,01eh,082h,0e1h,010h,08ah,000h,09ch	; 0ac7  ...Z............
	defb 00dh,007h,0c0h,001h,001h,0b2h,00bh,01ch,003h,0f5h,010h,00fh,081h,059h,010h,011h	; 0ad7  .............Y..
	defb 005h,053h,010h,016h,003h,053h,010h,052h,005h,008h,003h,0d5h,00eh,012h,006h,0f5h	; 0ae7  .S...S.R........
	defb 010h,011h,007h,0f5h,010h,017h,005h,0f5h,010h,01ch,003h,0f5h,010h,05eh,001h,002h	; 0af7  .............^..
	defb 002h,0abh,00fh,016h,002h,042h,010h,012h,003h,042h,010h,05ah,0c0h,004h,001h,0f6h	; 0b07  .....B...B.Z....
	defb 00bh,01ah,001h,042h,010h,00eh,005h,042h,010h,009h,0c2h,081h,022h,009h,089h,00bh	; 0b17  ...B...B...."...
	defb 082h,082h,0e1h,010h,0c2h,001h,00ch,002h,0abh,00fh,006h,003h,008h,011h,00ah,001h	; 0b27  ................
	defb 008h,011h,046h,005h,006h,002h,0abh,00fh,054h,001h,00ch,002h,0abh,00fh,00ah,001h	; 0b37  ..F.....T.......
	defb 0fbh,010h,044h,0c0h,01ch,001h,0f7h,00eh,00ah,0c2h,081h,022h,009h,089h,00bh,0c2h	; 0b47  ..D........"....
	defb 001h,011h,002h,0abh,00fh,047h,047h,006h,001h,0abh,00fh,007h,045h,00ah,003h,008h	; 0b57  .....GG.....E...
	defb 011h,00bh,003h,008h,011h,00fh,001h,008h,011h,013h,081h,008h,011h,015h,082h,008h	; 0b67  ................
	defb 011h,00fh,001h,0fbh,010h,0c0h,0c0h,01ah,001h,0f7h,00eh,001h,0c2h,081h,022h,009h	; 0b77  ..............".
	defb 089h,00bh,004h,009h,070h,071h,070h,071h,070h,071h,070h,071h,070h,071h,070h,071h	; 0b87  ....pqpqpqpqpqpq
	defb 070h,071h,070h,071h,074h,075h,076h,077h,074h,075h,076h,077h,074h,075h,076h,077h	; 0b97  pqpqtuvwtuvwtuvw
	defb 074h,075h,076h,077h,078h,079h,07ah,07bh,001h,001h,0ffh,001h,001h,0c8h,008h,005h	; 0ba7  tuvwxyz{........
	defb 000h,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,000h,0e6h,0e7h,0e8h,0e9h,0eah,0ebh,0ech,000h	; 0bb7  ................
	defb 0edh,0eeh,0efh,086h,087h,088h,089h,050h,056h,051h,052h,000h,053h,054h,055h,000h	; 0bc7  .......PVQR.STU.
	defb 000h,056h,000h,000h,000h,057h,000h,000h,001h,001h,069h,006h,003h,02eh,01fh,020h	; 0bd7  .V...W....i.... 
	defb 021h,022h,023h,024h,025h,026h,027h,028h,029h,024h,02bh,02ch,02dh,001h,02ah,001h	; 0be7  !"#$%&'()$+,-.*.
	defb 001h,001h,018h,004h,00bh,009h,00ah,00ch,009h,00ah,008h,009h,00ah,008h,00dh,00ah	; 0bf7  ................
	defb 008h,00bh,00ah,008h,009h,00ch,008h,00dh,00ah,008h,00bh,00ah,00bh,00bh,001h,00bh	; 0c07  ................
	defb 00bh,00bh,00bh,007h,00ah,009h,007h,00bh,00bh,001h,00ah,00bh,00bh,001h,00bh,001h	; 0c17  ................
	defb 001h,00bh,00bh,00bh,001h,00ch,001h,001h,001h,001h,001h,00dh,00ah,007h,00dh,001h	; 0c27  ................
	defb 001h,00ch,001h,001h,001h,00bh,001h,001h,00ch,001h,001h,001h,001h,001h,001h,001h	; 0c37  ................
	defb 001h,001h,001h,00ah,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 0c47  ................
	defb 001h,001h,001h,001h,001h,001h,0cfh,004h,002h,000h,065h,068h,059h,09eh,09fh,0beh	; 0c57  ..........ehY...
	defb 0bfh,004h,001h,0a8h,0a6h,0a7h,0adh,013h,003h,090h,0cah,0cbh,000h,000h,096h,091h	; 0c67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,093h,0cah,0cbh,097h,092h,0cdh,000h	; 0c77  ................
	defb 096h,097h,092h,093h,091h,000h,000h,000h,000h,091h,000h,000h,093h,092h,0cdh,097h	; 0c87  ................
	defb 097h,097h,000h,097h,097h,097h,097h,097h,094h,092h,000h,093h,092h,090h,093h,097h	; 0c97  ................
	defb 097h,097h,01fh,003h,090h,091h,000h,000h,000h,000h,0cah,0cbh,000h,096h,000h,000h	; 0ca7  ................
	defb 000h,000h,0cah,0cbh,0cch,000h,000h,000h,000h,0cah,0cbh,0cch,000h,000h,000h,000h	; 0cb7  ................
	defb 000h,000h,091h,097h,092h,000h,096h,000h,000h,000h,0cdh,093h,097h,000h,090h,091h	; 0cc7  ................
	defb 0cah,0cbh,0cch,0ceh,000h,000h,000h,096h,094h,091h,0ceh,000h,091h,0cah,0cbh,0cch	; 0cd7  ................
	defb 096h,097h,097h,097h,094h,097h,000h,090h,096h,097h,097h,097h,000h,097h,090h,093h	; 0ce7  ................
	defb 0cdh,096h,090h,091h,000h,093h,097h,097h,097h,092h,000h,092h,094h,0cdh,093h,097h	; 0cf7  ................
	defb 097h,018h,004h,0adh,0f2h,0f0h,0adh,0f2h,0f0h,0f1h,0f2h,0f0h,0f1h,0adh,0f0h,0f1h	; 0d07  ................
	defb 0adh,0f0h,0f1h,0f2h,0adh,0f1h,0adh,0f0h,0f1h,0adh,0f0h,00bh,00bh,001h,00bh,00bh	; 0d17  ................
	defb 00bh,00bh,007h,00ah,009h,007h,00bh,00bh,001h,00ah,00bh,00bh,001h,00bh,001h,001h	; 0d27  ................
	defb 00bh,00bh,00bh,001h,00ch,001h,001h,001h,001h,001h,00dh,00ah,007h,00dh,001h,001h	; 0d37  ................
	defb 00ch,001h,001h,001h,00bh,001h,001h,00ch,001h,001h,001h,001h,001h,001h,001h,001h	; 0d47  ................
	defb 001h,001h,00ah,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 0d57  ................
	defb 001h,001h,001h,006h,008h,000h,000h,000h,000h,000h,000h,0cah,0cbh,0cch,000h,091h	; 0d67  ................
	defb 0cfh,0cch,091h,0ceh,096h,092h,0cfh,091h,093h,094h,097h,097h,0cfh,097h,097h,097h	; 0d77  ................
	defb 097h,097h,0cfh,097h,097h,097h,097h,097h,0cfh,097h,097h,090h,0dbh,0d8h,0cfh,0a0h	; 0d87  ................
	defb 0a1h,0dbh,0a7h,0adh,0cfh,018h,004h,0a6h,0a7h,0a8h,0a6h,0adh,0a8h,0a6h,0a7h,0a8h	; 0d97  ................
	defb 0a6h,0a7h,0a8h,0a6h,0a7h,0a8h,0a6h,0adh,0a8h,0a6h,0a7h,0a8h,0adh,0a7h,0adh,008h	; 0da7  ................
	defb 00bh,00ch,00bh,009h,00ah,008h,009h,008h,008h,00bh,00ch,00bh,00bh,00ah,008h,009h	; 0db7  ................
	defb 00ch,008h,009h,00ah,008h,00bh,00ah,00bh,00bh,001h,00bh,00bh,001h,00bh,007h,00ah	; 0dc7  ................
	defb 009h,007h,00bh,001h,00ch,00bh,001h,00bh,00bh,00bh,001h,00ch,00bh,00bh,001h,00ch	; 0dd7  ................
	defb 001h,001h,001h,001h,001h,001h,00dh,00ah,00ch,00dh,001h,001h,001h,001h,001h,001h	; 0de7  ................
	defb 00dh,001h,001h,00ch,001h,001h,001h,006h,005h,000h,000h,000h,000h,000h,000h,000h	; 0df7  ................
	defb 0cfh,000h,000h,000h,000h,096h,0cfh,090h,000h,096h,090h,000h,0cfh,097h,093h,097h	; 0e07  ................
	defb 097h,000h,0cfh,097h,097h,097h,097h,002h,001h,0a0h,0a1h,006h,00bh,000h,000h,09bh	; 0e17  ................
	defb 09ch,000h,000h,000h,09bh,09ah,07fh,09ch,000h,09bh,09ah,099h,07fh,07fh,09ch,08ah	; 0e27  ................
	defb 08bh,08dh,08bh,08dh,08ch,0d0h,0d1h,0d2h,0ach,0dch,0ddh,0a9h,0aah,0abh,08eh,098h	; 0e37  ................
	defb 0ach,0afh,0dch,0ddh,000h,000h,0ach,0d0h,0d1h,0d2h,000h,000h,0ach,05ch,0d0h,0d2h	; 0e47  .............\..
	defb 000h,000h,0ach,060h,0a9h,0abh,000h,000h,0ach,064h,0afh,0ach,000h,000h,000h,003h	; 0e57  ...`.....d......
	defb 001h,0a3h,0a4h,0a5h,002h,001h,085h,084h,002h,003h,000h,000h,081h,082h,083h,0d6h	; 0e67  ................
	defb 006h,00dh,000h,03ch,03bh,03ch,03dh,03eh,000h,040h,03fh,040h,041h,042h,000h,044h	; 0e77  ...<;<=>.@?@AB.D
	defb 03bh,03ch,03dh,03eh,000h,048h,03bh,03ch,03dh,03eh,000h,04ch,000h,098h,041h,042h	; 0e87  ;<=>.H;<=>.L..AB
	defb 000h,048h,000h,000h,045h,046h,000h,04ch,000h,000h,049h,04ah,04eh,03ch,000h,000h	; 0e97  .H..EF.L..IJN<..
	defb 04dh,04eh,03fh,040h,000h,000h,03dh,03eh,043h,044h,000h,000h,041h,042h,047h,04fh	; 0ea7  MN?@..=>CD..ABGO
	defb 000h,000h,045h,046h,001h,001h,000h,000h,049h,04ah,001h,001h,001h,001h,098h,04eh	; 0eb7  ..EF....IJ.....N
	defb 004h,003h,000h,065h,068h,059h,09eh,09fh,0beh,0bfh,000h,000h,0cfh,000h,004h,003h	; 0ec7  ...ehY..........
	defb 074h,075h,076h,077h,074h,075h,076h,077h,078h,079h,07ah,07bh,006h,003h,09fh,0a0h	; 0ed7  tuvwtuvwxyz{....
	defb 0dah,0dbh,0dah,0a7h,00bh,008h,009h,00ah,00bh,008h,001h,001h,008h,001h,001h,001h	; 0ee7  ................
	defb 001h,001h,01bh,004h,005h,03bh,03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,045h	; 0ef7  .....;<=>?@ABCDE
	defb 046h,047h,048h,049h,04ah,04bh,04ch,04dh,04eh,004h,005h,03bh,03ch,03dh,03eh,03fh	; 0f07  FGHIJKLMN..;<=>?
	defb 040h,041h,042h,043h,044h,045h,046h,047h,04fh,049h,04ah,000h,000h,098h,04eh,004h	; 0f17  @ABCDEFGOIJ...N.
	defb 005h,03bh,03ah,000h,000h,03fh,040h,041h,039h,043h,044h,045h,046h,047h,04fh,049h	; 0f27  .;:..?@A9CDEFGOI
	defb 04ah,000h,000h,098h,04eh,006h,003h,000h,000h,073h,0aeh,058h,09dh,073h,0aeh,058h	; 0f37  J...N....s.X.s.X
	defb 09dh,072h,000h,085h,084h,072h,000h,000h,000h,006h,004h,000h,000h,073h,0aeh,058h	; 0f47  .r...r.......s.X
	defb 09dh,073h,0aeh,058h,09dh,072h,000h,058h,09dh,072h,000h,000h,000h,072h,000h,000h	; 0f57  .s.X.r.X.r...r..
	defb 000h,000h,000h,008h,004h,000h,000h,011h,012h,00fh,01eh,000h,000h,011h,012h,00fh	; 0f67  ................
	defb 01eh,010h,012h,00fh,01eh,085h,084h,010h,012h,00fh,01eh,010h,000h,000h,000h,085h	; 0f77  ................
	defb 084h,010h,000h,000h,000h,002h,002h,058h,09dh,072h,05ah,001h,001h,0ffh,004h,005h	; 0f87  .......X.rZ.....
	defb 000h,000h,000h,05ah,05bh,05ch,05dh,05eh,05fh,060h,061h,062h,063h,064h,06bh,066h	; 0f97  ...Z[\]^_`abcdkf
	defb 067h,06ch,000h,000h,005h,002h,06ah,07eh,07eh,07eh,07eh,06eh,07ch,07ch,07ch,07ch	; 0fa7  gl....j~~~~n||||
	defb 006h,003h,035h,033h,037h,036h,000h,000h,000h,034h,035h,033h,037h,036h,000h,000h	; 0fb7  ..5376...45376..
	defb 000h,034h,035h,033h,001h,001h,038h,005h,003h,000h,0dch,0ddh,0deh,0dfh,0d0h,0d1h	; 0fc7  .453..8.........
	defb 0d2h,0d3h,0d4h,0a9h,0aah,0abh,0ach,0afh,001h,001h,0c9h,005h,001h,0d8h,0dbh,0dbh	; 0fd7  ................
	defb 0d8h,0a4h,002h,003h,0c4h,0c5h,0c2h,0c3h,0c0h,0c1h,001h,001h,000h,006h,003h,0cfh	; 0fe7  ................
	defb 02fh,030h,031h,032h,06fh,0cfh,000h,000h,000h,000h,000h,0cfh,000h,000h,000h,000h	; 0ff7  /012o...........
	defb 000h,001h,001h,0ffh,006h,004h,035h,033h,037h,036h,000h,000h,000h,034h,035h,033h	; 1007  ......5376...453
	defb 037h,036h,000h,000h,000h,034h,000h,000h,000h,000h,000h,000h,038h,000h,001h,001h	; 1017  76...4......8...
	defb 0ffh,001h,001h,0ffh,001h,001h,0ffh,004h,001h,0b0h,0b1h,0b2h,0b3h,001h,001h,0ffh	; 1027  ................
	defb 003h,003h,000h,000h,009h,000h,007h,000h,008h,000h,000h,004h,003h,0b0h,0b1h,0b2h	; 1037  ................
	defb 0b3h,0b4h,0b5h,0b6h,0b7h,0b8h,0b9h,0bah,0bch,001h,001h,0ffh,001h,001h,0adh,001h	; 1047  ................
	defb 001h,0ffh,003h,002h,007h,00ah,000h,000h,000h,008h,001h,001h,0ffh,001h,001h,0ffh	; 1057  ................
	defb 001h,001h,0ffh,001h,001h,0ffh,001h,001h,0ffh,002h,002h,000h,0a8h,0a7h,000h,005h	; 1067  ................
	defb 002h,093h,094h,000h,000h,000h,097h,097h,090h,091h,096h,009h,003h,000h,000h,096h	; 1077  ................
	defb 090h,091h,000h,000h,000h,000h,096h,094h,097h,097h,090h,091h,000h,091h,000h,097h	; 1087  ................
	defb 097h,097h,097h,097h,092h,096h,092h,093h,003h,003h,000h,000h,093h,000h,096h,093h	; 1097  ................
	defb 093h,097h,097h,001h,001h,097h,001h,001h,0ffh,001h,001h,0ffh,003h,002h,0cah,0cbh	; 10a7  ................
	defb 0cch,000h,0cdh,000h,003h,002h,0cah,0cbh,0cch,000h,000h,0ceh,007h,004h,091h,000h	; 10b7  ................
	defb 000h,000h,000h,000h,000h,092h,096h,092h,091h,000h,000h,000h,097h,097h,097h,093h	; 10c7  ................
	defb 092h,091h,000h,097h,097h,097h,097h,097h,097h,090h,006h,003h,001h,001h,001h,001h	; 10d7  ................
	defb 018h,019h,001h,001h,018h,019h,01bh,01bh,018h,019h,01bh,01bh,01bh,01bh,001h,001h	; 10e7  ................
	defb 07dh,001h,001h,0ffh,004h,002h,07eh,07eh,014h,015h,01dh,013h,000h,000h,001h,001h	; 10f7  }.....~~........
	defb 0ffh,00ah,004h,000h,000h,016h,017h,01bh,01bh,01bh,01bh,01ah,01ch,016h,017h,01bh	; 1107  ................
	defb 01bh,01bh,01bh,01ah,01ch,06dh,07ch,000h,000h,000h,000h,000h,000h,06dh,07ch,06eh	; 1117  .....m|......m|n
	defb 000h,000h,000h,000h,000h,000h,000h,06eh,000h,000h,000h,001h,001h,0ffh,001h,001h	; 1127  .......n........
	defb 0ffh,001h,001h,0ffh,001h,001h,0ffh,001h,001h,0ffh,008h,005h,000h,000h,000h,000h	; 1137  ................
	defb 000h,000h,002h,003h,000h,000h,000h,000h,002h,003h,004h,005h,000h,000h,002h,003h	; 1147  ................
	defb 004h,005h,004h,005h,002h,003h,004h,005h,004h,005h,004h,005h,0a2h,095h,0a2h,095h	; 1157  ................
	defb 0a2h,095h,0a2h,095h,002h,005h,004h,005h,004h,005h,004h,005h,004h,005h,0a2h,095h	; 1167  ................
	defb 008h,004h,004h,005h,004h,005h,004h,005h,00eh,006h,004h,005h,004h,005h,00eh,006h	; 1177  ................
	defb 000h,000h,004h,005h,00eh,006h,000h,000h,000h,000h,00eh,006h,000h,000h,000h,000h	; 1187  ................
	defb 000h,000h	; 1197

; ======================================================================
; CODIGO 0x1199..0x25cf  (5174 bytes)
; ======================================================================


empieza:		; Todo a cero, el nivel o el titulo, y la primera pantalla
	call variables_a_cero		;1199   ; las variables de la partida, y 60 de energia
	ld de,00000h		;119c   ; los puntos: 0
	call suma_puntos		;119f   ; suma DE a los puntos y los escribe
	ld e,000h		;11a2   ; la que quita: 0
	call quita_energia		;11a4   ; quita E de energia y la escribe
	call calla		;11a7   ; los tres canales, en silencio
	call elige_nivel		;11aa   ; el nivel, o el titulo si aun no se juega
	call borra_fichas		;11ad   ; las fichas de los personajes, a cero
	call prepara_cuadro		;11b0   ; las direcciones del cuadro y las rutinas de borrar
	xor a			;11b3   ; A a cero, para mira que cosas del nivel caen en la ventana
	call pon_en_juego		;11b4   ; mira que cosas del nivel caen en la ventana y crea sus fichas
	call guarda_sitio		;11b7   ; guarda donde esta, para volver ahi si cae
	ld iy,08d65h		;11ba   ; la ficha del heroe
	set 2,(iy+001h)		;11be   ; pone la marca: mira a la izquierda
	ld a,002h		;11c2   ; 2, para fila donde se quiere al heroe
	ld (073f3h),a		;11c4   ; guarda fila donde se quiere al heroe
	ld iy,(073c9h)		;11c7   ; las ventanas del nivel
	inc iy		;11cb   ; IY al byte siguiente
	call monta_ventana		;11cd   ; monta la ventana entera
	jp pinta_y_vuelca		;11d0   ; pinta las losetas y vuelca el cuadro
un_cuadro:		; Una vuelta: teclas, abandonar, el nivel y el truco
	ld a,(08c4eh)		;11d3   ; las teclas de ahora
	ld (08c4fh),a		;11d6   ; guarda las teclas de antes
	call lee_mando		;11d9   ; teclas y mandos, en 0x8C4E
	call mira_pausa		;11dc   ; mira si se abandona o se para la partida
	call dibuja_todo		;11df   ; un cuadro entero
	jp truco		;11e2   ; E y V a la vez
variables_a_cero:		; Las variables de la partida, y 60 de energia
	ld hl,096f3h		;11e5   ; por que lado sigue el camino
	ld de,096cah		;11e8   ; cuadros de respiro al reaparecer
	or a			;11eb   ; sin acarreo, para restar bien
	sbc hl,de		;11ec   ; por que lado sigue el camino - cuadros de respiro al reaparecer
	push hl			;11ee   ; HL pasa a BC
	pop bc			;11ef   ; y ya esta en BC
	ld hl,096cah		;11f0   ; cuadros de respiro al reaparecer
	ld (hl),000h		;11f3   ; 0, en cuadros de respiro al reaparecer
	inc de			;11f5   ; DE al byte siguiente de cuadros de respiro al reaparecer
	ldir		;11f6   ; copia cuadros de respiro al reaparecer en: cuadros de respiro al reaparecer
	ld a,032h		;11f8   ; 0x32, para cuenta atras que nadie mira
	ld (096d4h),a		;11fa   ; guarda cuenta atras que nadie mira
	ld a,03ch		;11fd   ; 0x3C, para la energia
	ld (096f2h),a		;11ff   ; guarda la energia
	ld iy,(073c9h)		;1202   ; las ventanas del nivel
	inc iy		;1206   ; IY al byte siguiente: cuantas ventanas
	ld (iy+000h),000h		;1208   ; cuantas ventanas, o hacia donde no corre, a cero
	ld hl,0002ch		;120c
	ld (iy+005h),l		;120f   ; guarda columna de la ventana
	ld (iy+006h),h		;1212   ; guarda columna, byte alto
	ld hl,00000h		;1215
	ld (iy+007h),l		;1218   ; guarda fila de la ventana
	ld (iy+008h),h		;121b   ; guarda fila, byte alto
	ld (iy+001h),004h		;121e   ; columna donde se quiere a quien sigue: 4
	ld (iy+002h),018h		;1222   ; la columna, yendo a la izquierda: 0x18
	ret			;1226   ; fin de variables_a_cero
borra_fichas:		; Las fichas de los personajes, a cero
	ld hl,08d4eh		;1227   ; las fichas, desde antes de la primera
	ld de,08d4fh		;122a   ; las fichas a cero
	ld (hl),000h		;122d   ; 0, en las fichas, desde antes de la primera
	ld bc,00159h		;122f   ; 345 bytes
	ldir		;1232   ; copia las fichas, desde antes de la primera en: las fichas a cero
	ld a,0ffh		;1234   ; 0xFF, para las fichas, desde antes de la primera
	ld (08d4eh),a		;1236   ; guarda las fichas, desde antes de la primera
	ld (08ea7h),a		;1239   ; guarda fin de las fichas
	ret			;123c   ; fin de borra_fichas
mira_pausa:		; Mira si se abandona o se para la partida
	ld a,(08c4eh)		;123d   ; las teclas de ahora
	bit 7,a		;1240   ; abandonar?
	jr z,mira_pausa_1		;1242   ; no: adelante, a 0x1247: espera a que suelten la pausa
	jp al_titulo		;1244   ; deja la partida y vuelve al titulo
mira_pausa_1:
	bit 6,a		;1247   ; parar?
	ret z			;1249   ; sale de mira_pausa si es cero
	call espera_soltar		;124a   ; espera a que suelten la pausa
	call espera_pulsar		;124d   ; espera a que la pulsen
espera_soltar:		; Espera a que suelten la pausa
	call lee_mando		;1250   ; teclas y mandos, en 0x8C4E
	bit 6,a		;1253   ; bit 6 de A?
	jr nz,espera_soltar		;1255   ; si: espera a que suelten la pausa
	ret			;1257   ; fin de espera_soltar
espera_pulsar:		; Espera a que la pulsen
	call lee_mando		;1258   ; teclas y mandos, en 0x8C4E
	bit 6,a		;125b   ; bit 6 de A?
	jr z,espera_pulsar		;125d   ; no: espera a que la pulsen
	ret			;125f   ; fin de espera_pulsar
calla:		; Los tres canales, en silencio
	ld hl,0833eh		;1260   ; una partitura callada
	ld de,0833eh		;1263   ; una partitura callada
	ld bc,0833eh		;1266
	jp pon_musica		;1269   ; HL, DE y BC, las tres partituras
musica_del_titulo:		; La musica del titulo, en tres canales
	ld hl,08116h		;126c   ; la musica del titulo, canal A
	ld de,08302h		;126f   ; la del canal B
	ld bc,08213h		;1272
	jp pon_musica		;1275   ; HL, DE y BC, las tres partituras
al_titulo:		; Deja la partida y vuelve al titulo
	xor a			;1278   ; A a cero, para si se juega, o el titulo
	ld (096c9h),a		;1279   ; guarda si se juega, o el titulo
	jp otra_partida		;127c   ; aqui se vuelve al acabar
elige_nivel:		; El nivel, o el titulo si aun no se juega
	ld e,000h		;127f
	ld hl,064bch		;1281   ; lo que hay en el nivel
	ld a,(096c9h)		;1284   ; si se juega, o el titulo
	or a			;1287   ; si se juega, o el titulo: es cero?
	jr nz,elige_nivel_1		;1288   ; no: adelante, a 0x1298: hacia donde no corre la ventana
	call musica_del_titulo		;128a   ; la musica del titulo, en tres canales
	ld hl,00000h		;128d
	ld (073f5h),hl		;1290   ; guarda columna de la ventana en el nivel
	ld hl,0669dh		;1293   ; lo mismo, para el titulo
	ld e,0c0h		;1296
elige_nivel_1:
	ld a,e			;1298
	ld (073f0h),a		;1299   ; guarda hacia donde no corre la ventana
	ld (073e1h),hl		;129c   ; guarda la lista de cosas del nivel
	ret			;129f   ; fin de elige_nivel
mira_agacharse:		; Las posturas de agacharse; acarreo si las hay
	bit 2,(ix+001h)		;12a0   ; mira a la izquierda?
	jr nz,mira_agacharse_1		;12a4   ; si: adelante, a 0x12B0
	cp 018h		;12a6   ; 0x18?
	jr z,mira_agacharse_2		;12a8   ; si: adelante, a 0x12BA: la postura A
	cp 014h		;12aa   ; 0x14?
	jr z,pon_postura_12_1		;12ac   ; si: adelante, a 0x12C3: marcas de lado y suelo
	or a			;12ae   ; sin acarreo; Z si A es cero
	ret			;12af   ; fin de mira_agacharse
mira_agacharse_1:
	cp 018h		;12b0   ; 0x18?
	jr z,pon_postura_12_1		;12b2   ; si: adelante, a 0x12C3: marcas de lado y suelo
	cp 014h		;12b4   ; 0x14?
	jr z,mira_agacharse_2		;12b6   ; si: adelante, a 0x12BA: la postura A
	or a			;12b8   ; sin acarreo; Z si A es cero
	ret			;12b9   ; fin de mira_agacharse
mira_agacharse_2:
	ld a,00ah		;12ba   ; postura con las manos, mirando a la derecha: 0x0A
	ld c,00bh		;12bc   ; y mirando a la izquierda: 0x0B
pon_postura_12:		; Pone la postura y avisa
	call pon_postura		;12be   ; la postura A, segun el arma y hacia donde mira
	scf			;12c1   ; acarreo: pon_postura_12 dice que no
	ret			;12c2   ; sale con acarreo de pon_postura_12
pon_postura_12_1:
	ld a,(ix+001h)		;12c3   ; marcas de lado y suelo
	xor 004h		;12c6   ; marcas de lado y suelo, con los bits de 4 del reves
	ld (ix+001h),a		;12c8   ; guarda marcas de lado y suelo
	ld a,00ah		;12cb
	ld c,00bh		;12cd
	jp pon_postura_12		;12cf   ; pone la postura y avisa
h_anda:		; El heroe quieto o andando: decide que hacer segun el mando
	call mira_suelo		;12d2   ; A, que hay debajo de los pies
	bit 6,a		;12d5   ; bit 6 de con que ha topado?
	jr z,h_anda_3		;12d7   ; no: adelante, a 0x132A: estado: 1
	ld a,(096d9h)		;12d9   ; las teclas recien apretadas
	or a			;12dc   ; las teclas recien apretadas: es cero?
	jr nz,h_anda_1		;12dd   ; no: adelante, a 0x12E6: las teclas recien apretadas
	ld a,000h		;12df   ; postura con las manos, mirando a la derecha: 0
	ld c,004h		;12e1   ; y mirando a la izquierda: 4
	jp pon_postura		;12e3   ; la postura A, segun el arma y hacia donde mira
h_anda_1:
	ld a,(096d9h)		;12e6   ; las teclas recien apretadas
	bit 4,a		;12e9   ; disparo?
	jp nz,h_dispara		;12eb   ; si: con el mosquete
	call guarda_sitio		;12ee   ; guarda donde esta, para volver ahi si cae
	ld a,(096d9h)		;12f1   ; las teclas recien apretadas
	call anda_hacia		;12f4   ; velocidad segun los bits del mando, y mira hacia ese lado
	ld de,00108h		;12f7   ; 264: para restarlo
	ld hl,(08d71h)		;12fa   ; la Y del heroe
	or a			;12fd   ; sin acarreo, para restar bien
	sbc hl,de		;12fe   ; la Y del heroe - 264: para restarlo
	jr c,h_anda_2		;1300   ; si: adelante, a 0x1306: A, que hay debajo de los pies
	ld (08d71h),de		;1302   ; guarda la Y del heroe
h_anda_2:
	call mira_suelo		;1306   ; A, que hay debajo de los pies
	bit 6,a		;1309   ; bit 6 de con que ha topado?
	jr nz,anima_andar		;130b   ; si: mueve las piernas segun lo que lleva en la mano
	bit 2,(ix+001h)		;130d   ; mira a la izquierda?
	jr z,h_anda_3		;1311   ; no: adelante, a 0x132A: estado: 1
	xor a			;1313   ; A a cero, para acarreo si esta sobre el agua o el foso
	or (ix+008h)		;1314   ; velocidad en X
	jr z,h_anda_3		;1317   ; si: adelante, a 0x132A: estado: 1
	call cae_al_agua		;1319   ; acarreo si esta sobre el agua o el foso
	jr nc,h_anda_3		;131c   ; no: adelante, a 0x132A: estado: 1
	ld hl,(08d71h)		;131e   ; la Y del heroe
	ld de,000e8h		;1321   ; 232: para restarlo
	or a			;1324   ; sin acarreo, para restar bien
	sbc hl,de		;1325   ; la Y del heroe - 232: para restarlo
	jp nc,vuelve_atras		;1327   ; no: la posicion anterior vuelve a ser la buena
h_anda_3:
	ld (ix+003h),001h		;132a   ; estado: 1
	ld (ix+005h),000h		;132e   ; cuenta, a cero
	jp h_cae		;1332   ; el heroe cae
anima_andar:		; Mueve las piernas segun lo que lleva en la mano
	ld hl,066d7h		;1335   ; las posturas de andar
	ld b,(ix+013h)		;1338   ; arma, o flancos
	ld a,003h		;133b
	call su_tabla		;133d   ; HL, el trozo de tabla de su arma y su lado
	push hl			;1340   ; HL pasa a IY
	pop iy		;1341   ; y ya esta en IY
	jp anima_y_anda		;1343   ; sigue una animacion
h_dispara:		; Con el mosquete: dispara; a los tres tiros lo tira
	ld a,(096d9h)		;1346   ; las teclas recien apretadas
	cp 010h		;1349   ; las teclas recien apretadas: 0x10?
	jp nz,h_salta_o_pega		;134b   ; no: mira si salta, y hacia donde
	ld a,008h		;134e   ; postura con las manos, mirando a la derecha: 8
	ld c,009h		;1350   ; y mirando a la izquierda: 9
	call pon_postura		;1352   ; la postura A, segun el arma y hacia donde mira
	ld a,(ix+013h)		;1355   ; arma, o flancos
	cp 002h		;1358   ; arma, o flancos: 2?
	ret nz			;135a   ; sale de h_dispara si no es igual (arma, o flancos)
	ld hl,066cbh		;135b   ; lo que nace al disparar
	bit 2,(ix+001h)		;135e   ; mira a la izquierda?
	jr z,h_dispara_1		;1362   ; no: adelante, a 0x1367: la ficha del letrero
	ld hl,066d1h		;1364   ; lo mismo, hacia la izquierda
h_dispara_1:
	ld iy,08e79h		;1367   ; la ficha del letrero
	ld b,001h		;136b   ; cuantas se miran: 1
	call suelta_algo		;136d   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;1370   ; sale de h_dispara si suelta_algo vuelve con C
	ld hl,08345h		;1371   ; los efectos de sonido
	xor a			;1374   ; A a cero, para el sonido del tiro
	call pon_canal		;1375   ; el sonido del tiro
	set 1,(iy+000h)		;1378   ; pone la marca: no se guarda al salir
	ld (iy+012h),010h		;137c   ; altura sobre el suelo: 0x10
	ld a,(096efh)		;1380   ; tiros que lleva el mosquete
	inc a			;1383   ; tiros que lleva el mosquete + 1
	ld (096efh),a		;1384   ; guarda tiros que lleva el mosquete
	cp 003h		;1387   ; a los tres tiros
	ret c			;1389   ; sale de h_dispara si es menor (a los tres tiros)
	ld (ix+013h),000h		;138a   ; tira el mosquete: vuelve a los punos
	ret			;138e   ; fin de h_dispara
h_salta_o_pega:		; Mira si salta, y hacia donde
	call mira_agacharse		;138f   ; las posturas de agacharse
	ret c			;1392   ; sale de h_salta_o_pega si mira_agacharse vuelve con C
	cp 012h		;1393   ; 0x12?
	jp z,h_agachado		;1395   ; si: agachado, y pegar agachado
h_salta_o_pega_1:
	ld (ix+005h),000h		;1398   ; cuenta, a cero
	ld b,000h		;139c
	cp 011h		;139e   ; 0x11?
	jp z,h_salto		;13a0   ; si: el salto, con la altura de la tabla 0x66E9
	ld b,018h		;13a3
	cp 019h		;13a5   ; 0x19?
	jp z,h_salto		;13a7   ; si: el salto, con la altura de la tabla 0x66E9
	ld b,0e8h		;13aa
	cp 015h		;13ac   ; 0x15?
	jp z,h_salto		;13ae   ; si: el salto, con la altura de la tabla 0x66E9
	ret			;13b1   ; fin de h_salta_o_pega
fuera_del_puente:		; Sin acarreo si pisa el puente, el que se cruza saltando
	ld hl,(08d71h)		;13b2   ; la Y del heroe
	ld de,00150h		;13b5   ; 336: para restarlo
	or a			;13b8   ; sin acarreo, para restar bien
	sbc hl,de		;13b9   ; la Y del heroe - 336: para restarlo
	jr nc,fuera_del_puente_1		;13bb   ; no: adelante, a 0x13BF: la X del heroe
	or a			;13bd   ; sin acarreo; Z si A es cero
	ret			;13be   ; fin de fuera_del_puente
fuera_del_puente_1:
	ld de,(08d73h)		;13bf   ; la X del heroe
	ld hl,00780h		;13c3
	or a			;13c6   ; sin acarreo, para restar bien
	sbc hl,de		;13c7   ; HL - la X del heroe
	ret nc			;13c9   ; sale de fuera_del_puente si no hay acarreo
	ld hl,00b28h		;13ca
	or a			;13cd   ; sin acarreo, para restar bien
	sbc hl,de		;13ce   ; HL - la X del heroe
	ccf			;13d0   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;13d1   ; sale con el acarreo del reves de fuera_del_puente
lleva_mucho:		; Acarreo si lleva mas de dos cuadros
	ld a,002h		;13d2
	cp (ix+005h)		;13d4   ; cuenta
	ret nc			;13d7   ; sale de lleva_mucho si es mayor o igual (cuenta)
cae_al_agua:		; Acarreo si esta sobre el agua o el foso
	ld de,(08d71h)		;13d8   ; la Y del heroe
	ld hl,000e8h		;13dc
	or a			;13df   ; sin acarreo, para restar bien
	sbc hl,de		;13e0   ; HL - la Y del heroe
	jr c,cae_al_agua_1		;13e2   ; si: adelante, a 0x13EF: la X del heroe
	ld de,(08d73h)		;13e4   ; la X del heroe
	ld hl,00fa0h		;13e8
	or a			;13eb   ; sin acarreo, para restar bien
	sbc hl,de		;13ec   ; HL - la X del heroe
	ret nc			;13ee   ; sale de cae_al_agua si no hay acarreo
cae_al_agua_1:
	ld de,(08d73h)		;13ef   ; la X del heroe
	ld hl,00ef8h		;13f3
	or a			;13f6   ; sin acarreo, para restar bien
	sbc hl,de		;13f7   ; HL - la X del heroe
	ret			;13f9   ; fin de cae_al_agua
h_cae:		; El heroe cae
	ld a,(ix+005h)		;13fa   ; cuenta
	or a			;13fd   ; cuenta: es cero?
	jr nz,h_cae_1		;13fe   ; no: adelante, a 0x1403: altura sobre el suelo
	call anima_andar		;1400   ; mueve las piernas segun lo que lleva en la mano
h_cae_1:
	ld a,(ix+012h)		;1403   ; altura sobre el suelo
	or a			;1406   ; altura sobre el suelo: es cero?
	jr z,h_cae_2		;1407   ; si: adelante, a 0x1419: cuenta, uno mas
	sub 008h		;1409   ; altura sobre el suelo - 8
	ld (ix+012h),a		;140b   ; guarda altura sobre el suelo
	ld (ix+008h),000h		;140e   ; velocidad en X, a cero
	ld (ix+009h),008h		;1412   ; velocidad en Y: 8
	jp suma_velocidad		;1416   ; suma la velocidad a la posicion
h_cae_2:
	inc (ix+005h)		;1419   ; cuenta, uno mas
	ld a,002h		;141c   ; hacia donde: 2
	call anda_hacia		;141e   ; velocidad segun los bits del mando, y mira hacia ese lado
	call fuera_del_puente		;1421   ; sin acarreo si pisa el puente, el que se cruza saltando
	jr c,h_cae_4		;1424   ; si: adelante, a 0x1441: estado: 4
	call lleva_mucho		;1426   ; acarreo si lleva mas de dos cuadros
	jr c,h_cae_4		;1429   ; si: adelante, a 0x1441: estado: 4
	call mira_suelo		;142b   ; A, que hay debajo de los pies
	bit 6,a		;142e   ; bit 6 de con que ha topado?
	jr nz,h_cae_3		;1430   ; si: adelante, a 0x1437: estado, a cero
	ld a,048h		;1432   ; postura: 0x48
	jp postura_y_lado		;1434   ; la postura A, o la siguiente si mira a la izquierda
h_cae_3:
	ld (ix+003h),000h		;1437   ; estado, a cero
	ld a,(ix+005h)		;143b   ; cuenta
	cp 006h		;143e   ; cuenta: 6?
	ret c			;1440   ; sale de h_cae si es menor (cuenta)
h_cae_4:
	ld (ix+003h),004h		;1441   ; estado: 4
	ld (ix+005h),000h		;1445   ; cuenta, a cero
	jp h_muere		;1449   ; el heroe cae al suelo
sobre_el_muro:		; Acarreo si esta sobre la muralla
	bit 2,(ix+001h)		;144c   ; mira a la izquierda?
	jr z,sobre_el_muro_1		;1450   ; no: adelante, a 0x1454: la Y del heroe
	or a			;1452   ; sin acarreo; Z si A es cero
	ret			;1453   ; fin de sobre_el_muro
sobre_el_muro_1:
	ld hl,(08d71h)		;1454   ; la Y del heroe
	ld e,(ix+012h)		;1457   ; altura sobre el suelo
	ld d,000h		;145a   ; D a cero: solo cuenta E
	add hl,de			;145c   ; la Y del heroe + DE
	ex de,hl			;145d   ; HL pasa a DE: la Y del heroe
	ld hl,00060h		;145e
	or a			;1461   ; sin acarreo, para restar bien
	sbc hl,de		;1462   ; HL - la Y del heroe
	ret nc			;1464   ; sale de sobre_el_muro si no hay acarreo
	ld hl,(08d73h)		;1465   ; la X del heroe
	ld de,00168h		;1468   ; 360: para restarlo
	or a			;146b   ; sin acarreo, para restar bien
	sbc hl,de		;146c   ; la X del heroe - 360: para restarlo
	ret			;146e   ; fin de sobre_el_muro
h_salto:		; El salto, con la altura de la tabla 0x66E9
	ld a,(ix+005h)		;146f   ; cuenta
	or a			;1472   ; cuenta: es cero?
	jr nz,h_salto_1		;1473   ; no: adelante, a 0x1480: lo que sube en cada cuadro
	ld (ix+008h),b		;1475   ; guarda velocidad en X
	ld (ix+012h),000h		;1478   ; altura sobre el suelo, a cero
	ld (ix+003h),002h		;147c   ; estado: 2
h_salto_1:
	ld e,a			;1480   ; cuenta, a E
	ld d,000h		;1481   ; D a cero: solo cuenta E
	ld hl,066e9h		;1483   ; lo que sube en cada cuadro
	add hl,de			;1486   ; lo que sube en cada cuadro + DE
	ld a,(hl)			;1487   ; lee lo que sube en cada cuadro
	ld (ix+009h),a		;1488   ; guarda velocidad en Y
	neg		;148b   ; lo que sube en cada cuadro, con el signo cambiado
	add a,(ix+012h)		;148d   ; altura sobre el suelo
	ld (ix+012h),a		;1490   ; guarda altura sobre el suelo
	call suma_velocidad		;1493   ; suma la velocidad a la posicion
	bit 0,(ix+015h)		;1496   ; la puerta ya pasada, o se cubre?
	jr nz,h_salto_2		;149a   ; si: adelante, a 0x14BA: cuenta, uno mas
	call sobre_el_muro		;149c   ; acarreo si esta sobre la muralla
	jr c,h_salto_2		;149f   ; si: adelante, a 0x14BA: cuenta, uno mas
	call mira_suelo		;14a1   ; A, que hay debajo de los pies
	bit 6,a		;14a4   ; bit 6 de con que ha topado?
	jr nz,h_salto_2		;14a6   ; si: adelante, a 0x14BA: cuenta, uno mas
	ld (ix+003h),001h		;14a8   ; estado: 1
	ld (ix+005h),000h		;14ac   ; cuenta, a cero
	bit 0,(ix+015h)		;14b0   ; la puerta ya pasada, o se cubre?
	ret nz			;14b4   ; si: sale de h_salto
	ld (ix+012h),000h		;14b5   ; altura sobre el suelo, a cero
	ret			;14b9   ; fin de h_salto
h_salto_2:
	inc (ix+005h)		;14ba   ; cuenta, uno mas
	ld a,(ix+005h)		;14bd   ; cuenta
	cp 004h		;14c0   ; cuenta: 4?
	jr nz,h_salto_3		;14c2   ; no: adelante, a 0x14C9: cuenta
	ld (ix+003h),000h		;14c4   ; estado, a cero
	ret			;14c8   ; fin de h_salto
h_salto_3:
	ld a,(ix+005h)		;14c9   ; cuenta
	cp 001h		;14cc   ; cuenta: 1?
	jr z,h_salto_4		;14ce   ; si: adelante, a 0x14D6: la postura A
	ld a,(ix+00ah)		;14d0   ; postura
	cp 048h		;14d3   ; postura: 0x48?
	ret nc			;14d5   ; sale de h_salto si es mayor o igual (postura)
h_salto_4:
	ld a,014h		;14d6   ; postura con las manos, mirando a la derecha: 0x14
	ld c,015h		;14d8   ; y mirando a la izquierda: 0x15
	call pon_postura		;14da   ; la postura A, segun el arma y hacia donde mira
	ld a,(096d9h)		;14dd   ; las teclas recien apretadas
	cp 019h		;14e0   ; las teclas recien apretadas: 0x19?
	jr nz,h_salto_6		;14e2   ; no: adelante, a 0x14EF: pone la marca: mira a la izquierda
	res 2,(ix+001h)		;14e4   ; quita la marca: mira a la izquierda
h_salto_5:
	ld a,016h		;14e8   ; postura con las manos, mirando a la derecha: 0x16
	ld c,017h		;14ea   ; y mirando a la izquierda: 0x17
	jp pon_postura		;14ec   ; la postura A, segun el arma y hacia donde mira
h_salto_6:
	cp 015h		;14ef   ; las teclas recien apretadas: 0x15?
	ret nz			;14f1   ; sale de h_salto si no es igual
	set 2,(ix+001h)		;14f2   ; pone la marca: mira a la izquierda
	jp h_salto_5		;14f6   ; atras, a 0x14E8
h_agachado:		; Agachado, y pegar agachado
	ld (ix+003h),003h		;14f9   ; estado: 3
	ld a,(096d9h)		;14fd   ; las teclas recien apretadas
	bit 4,a		;1500   ; disparo?
	jr nz,h_agachado_1		;1502   ; si: adelante, a 0x150F: quita la marca
	xor a			;1504   ; A a cero, para las teclas recien apretadas
	ld (096d9h),a		;1505   ; guarda las teclas recien apretadas
	ld (ix+003h),000h		;1508   ; estado, a cero
	jp h_anda		;150c   ; el heroe quieto o andando
h_agachado_1:
	cp 010h		;150f   ; las teclas recien apretadas: 0x10?
	jr z,h_agachado_2		;1511   ; si: adelante, a 0x1517: quita la marca
	cp 012h		;1513   ; las teclas recien apretadas: 0x12?
	jr nz,h_agachado_4		;1515   ; no: adelante, a 0x1522: el disparo ya estaba apretado
h_agachado_2:
	res 6,(ix+002h)		;1517   ; quita la marca: el disparo ya estaba apretado
h_agachado_3:
	ld a,00eh		;151b   ; postura con las manos, mirando a la derecha: 0x0E
	ld c,00fh		;151d   ; y mirando a la izquierda: 0x0F
	jp pon_postura		;151f   ; la postura A, segun el arma y hacia donde mira
h_agachado_4:
	bit 6,(ix+002h)		;1522   ; el disparo ya estaba apretado?
	jp nz,h_agachado_3		;1526   ; si: atras, a 0x151B
	set 6,(ix+002h)		;1529   ; pone la marca: el disparo ya estaba apretado
	ld a,(096d9h)		;152d   ; las teclas recien apretadas
	cp 018h		;1530   ; las teclas recien apretadas: 0x18?
	jr nz,suelto_1		;1532   ; no: adelante, a 0x1540: pone la marca: mira a la izquierda
	res 2,(ix+001h)		;1534   ; quita la marca: mira a la izquierda
h_agachado_5:
	ld a,010h		;1538   ; postura con las manos, mirando a la derecha: 0x10
	ld c,011h		;153a   ; y mirando a la izquierda: 0x11
	jp pon_postura		;153c   ; la postura A, segun el arma y hacia donde mira
suelto:		; Un ret al que no llega nadie
	ret			;153f   ; nada que hacer aqui
suelto_1:
	cp 014h		;1540   ; las teclas recien apretadas: 0x14?
	jr nz,suelto_3		;1542   ; no: adelante, a 0x154B: quita la marca: mira a la izquierda
	set 2,(ix+001h)		;1544   ; pone la marca: mira a la izquierda
	jp h_agachado_5		;1548   ; atras, a 0x1538
suelto_3:
	cp 01ah		;154b   ; las teclas recien apretadas: 0x1A?
	jr nz,suelto_5		;154d   ; no: adelante, a 0x155A: pone la marca: mira a la izquierda
	res 2,(ix+001h)		;154f   ; quita la marca: mira a la izquierda
suelto_4:
	ld a,012h		;1553   ; postura con las manos, mirando a la derecha: 0x12
	ld c,013h		;1555   ; y mirando a la izquierda: 0x13
	jp pon_postura		;1557   ; la postura A, segun el arma y hacia donde mira
suelto_5:
	cp 016h		;155a   ; las teclas recien apretadas: 0x16?
	jp nz,h_salta_o_pega_1		;155c   ; no: atras, a 0x1398: cuenta, a cero
	set 2,(ix+001h)		;155f   ; pone la marca: mira a la izquierda
	jp suelto_4		;1563   ; atras, a 0x1553
h_muere:		; El heroe cae al suelo; con energia se levanta donde estaba
	ld (ix+013h),000h		;1566   ; arma, o flancos, a cero
	ld a,(ix+012h)		;156a   ; altura sobre el suelo
	or a			;156d   ; altura sobre el suelo: es cero?
	jr z,h_muere_1		;156e   ; si: adelante, a 0x1580: cuenta
	sub 008h		;1570   ; altura sobre el suelo - 8
	ld (ix+012h),a		;1572   ; guarda altura sobre el suelo
	ld (ix+008h),000h		;1575   ; velocidad en X, a cero
	ld (ix+009h),008h		;1579   ; velocidad en Y: 8
	jp suma_velocidad		;157d   ; suma la velocidad a la posicion
h_muere_1:
	ld a,(ix+005h)		;1580   ; cuenta
	or a			;1583   ; cuenta: es cero?
	jr nz,h_muere_3		;1584   ; no: adelante, a 0x15A7: la postura A
	ld e,00ah		;1586   ; la que quita: 0x0A
	call quita_energia		;1588   ; quita E de energia y la escribe
	call mira_suelo		;158b   ; A, que hay debajo de los pies
	bit 6,a		;158e   ; bit 6 de con que ha topado?
	jr nz,h_muere_2		;1590   ; si: adelante, a 0x15A0: la partitura HL en el canal A
	call cae_al_agua		;1592   ; acarreo si esta sobre el agua o el foso
	jr nc,h_muere_2		;1595   ; no: adelante, a 0x15A0: la partitura HL en el canal A
	ld hl,0837fh		;1597   ; la partitura: 0x837F
	xor a			;159a   ; A a cero, para la partitura HL en el canal A
	call pon_canal		;159b   ; la partitura HL en el canal A
	jr h_muere_3		;159e   ; adelante, a 0x15A7: la postura A
h_muere_2:
	ld hl,083b9h		;15a0   ; la partitura: 0x83B9
	xor a			;15a3   ; A a cero, para la partitura HL en el canal A
	call pon_canal		;15a4   ; la partitura HL en el canal A
h_muere_3:
	ld a,04ah		;15a7   ; postura: 0x4A
	call postura_y_lado		;15a9   ; la postura A, o la siguiente si mira a la izquierda
	call mira_suelo		;15ac   ; A, que hay debajo de los pies
	bit 6,a		;15af   ; bit 6 de con que ha topado?
	jr nz,h_muere_4		;15b1   ; si: adelante, a 0x15D9: cuenta, uno mas
	call cae_al_agua		;15b3   ; acarreo si esta sobre el agua o el foso
	jr nc,h_muere_4		;15b6   ; no: adelante, a 0x15D9: cuenta, uno mas
	set 5,(ix+000h)		;15b8   ; pone la marca: no se pinta
	ld a,(ix+005h)		;15bc   ; cuenta
	cp 003h		;15bf   ; cuenta: 3?
	jr nc,h_muere_4		;15c1   ; no: adelante, a 0x15D9: cuenta, uno mas
	res 5,(ix+000h)		;15c3   ; quita la marca: no se pinta
	ld a,(ix+001h)		;15c7   ; marcas de lado y suelo
	xor 004h		;15ca   ; marcas de lado y suelo, con los bits de 4 del reves
	ld (ix+001h),a		;15cc   ; guarda marcas de lado y suelo
	ld a,04ch		;15cf   ; postura: 0x4C
	call postura_y_lado		;15d1   ; la postura A, o la siguiente si mira a la izquierda
	ld a,070h		;15d4   ; 0x70, para el color de cada tipo
	ld (0646ah),a		;15d6   ; el color de cada tipo
h_muere_4:
	inc (ix+005h)		;15d9   ; cuenta, uno mas
	ld a,(ix+005h)		;15dc   ; cuenta
	cp 00ah		;15df   ; cuenta: 0x0A?
	ret c			;15e1   ; sale de h_muere si es menor (cuenta)
	ld a,002h		;15e2   ; 2, para el heroe toma el color de la zona
	ld (0646ah),a		;15e4   ; el heroe toma el color de la zona
	ld a,(096f2h)		;15e7   ; la energia
	or a			;15ea   ; la energia: es cero?
	jr nz,h_muere_5		;15eb   ; con energia, se levanta donde guardo el sitio
	ld (ix+003h),007h		;15ed   ; estado: 7
	ld hl,06783h		;15f1   ; la flecha del camino
	ld iy,08d7ch		;15f4   ; la ficha de la flecha
	jp crea_ficha		;15f8   ; llena la ficha IY con los datos de HL
h_muere_5:
	res 5,(ix+000h)		;15fb   ; quita la marca: no se pinta
	ld (ix+003h),000h		;15ff   ; estado, a cero
	ld (ix+012h),000h		;1603   ; altura sobre el suelo, a cero
	ld a,000h		;1607   ; postura con las manos, mirando a la derecha: 0
	ld c,004h		;1609   ; y mirando a la izquierda: 4
	call pon_postura		;160b   ; la postura A, segun el arma y hacia donde mira
	ld hl,(096cbh)		;160e   ; X donde vuelve el heroe
	ld (08d73h),hl		;1611   ; guarda la X del heroe
	ld hl,(096cdh)		;1614   ; Y donde vuelve el heroe
	ld (08d71h),hl		;1617   ; guarda la Y del heroe
	ld hl,(096cfh)		;161a   ; columna de la ventana al volver
	ld (073f5h),hl		;161d   ; guarda columna de la ventana en el nivel
	ld hl,(096d1h)		;1620   ; fila de la ventana al volver
	ld (073f7h),hl		;1623   ; guarda fila de la ventana en el nivel
	ld a,(096d3h)		;1626   ; hacia donde no corria la ventana, al volver
	ld (073f0h),a		;1629   ; guarda hacia donde no corre la ventana
	ld a,0ffh		;162c   ; 0xFF, para se monta la ventana entera
	ld (08c91h),a		;162e   ; guarda se monta la ventana entera
	ld (08c54h),a		;1631   ; guarda se deja a medias la vuelta por las fichas
	ld a,(096e9h)		;1634   ; el paso esta cerrado
	or a			;1637   ; el paso esta cerrado: es cero?
	ret z			;1638   ; sale de h_muere si es cero: el paso esta cerrado
	ld a,005h		;1639   ; 5, para cuadros de respiro al reaparecer
	ld (096cah),a		;163b   ; guarda cuadros de respiro al reaparecer
	ret			;163e   ; fin de h_muere
h_entra:		; Pasa por la puerta de la muralla: 15 cuadros andando solo y sin que se le vea
	xor a			;163f   ; A a cero, para fila donde se quiere al heroe
	ld (073f3h),a		;1640   ; guarda fila donde se quiere al heroe
	set 0,(ix+015h)		;1643   ; pone la marca: la puerta ya pasada, o se cubre
	ld a,008h		;1647   ; hacia donde: 8
	call anda_hacia		;1649   ; velocidad segun los bits del mando, y mira hacia ese lado
	set 5,(ix+000h)		;164c   ; pone la marca: no se pinta
	inc (ix+005h)		;1650   ; cuenta, uno mas
	ld a,(ix+005h)		;1653   ; cuenta
	cp 015h		;1656   ; cuenta: 0x15?
	ret c			;1658   ; sale de h_entra si es menor (cuenta)
	ld (ix+003h),000h		;1659   ; estado, a cero
	res 5,(ix+000h)		;165d   ; quita la marca: no se pinta
	ret			;1661   ; fin de h_entra
h_sube_a_la_barca:		; Anda solo hacia la barca
	set 5,(ix+000h)		;1662   ; pone la marca: no se pinta
	ld a,008h		;1666   ; hacia donde: 8
	jp anda_hacia		;1668   ; velocidad segun los bits del mando, y mira hacia ese lado
h_mando:		; Del mando, si se ha apretado el disparo ahora mismo
	ld a,(096cah)		;166b   ; cuadros de respiro al reaparecer
	or a			;166e   ; cuadros de respiro al reaparecer: es cero?
	jr z,h_mando_1		;166f   ; si: adelante, a 0x1675: la energia
	dec a			;1671   ; cuadros de respiro al reaparecer - 1
	ld (096cah),a		;1672   ; guarda cuadros de respiro al reaparecer
h_mando_1:
	ld a,(096f2h)		;1675   ; la energia
	or a			;1678   ; la energia: es cero?
	jr nz,h_mando_2		;1679   ; no: adelante, a 0x168A: las teclas de ahora
	ld a,(ix+00ah)		;167b   ; postura
	cp 048h		;167e   ; postura: 0x48?
	jr nc,h_mando_2		;1680   ; no: adelante, a 0x168A: las teclas de ahora
	ld (ix+003h),004h		;1682   ; estado: 4
	ld (ix+005h),000h		;1686   ; cuenta, a cero
h_mando_2:
	ld a,(08c4eh)		;168a   ; las teclas de ahora
	and 01fh		;168d   ; las teclas de ahora: solo los bits de 0x1F
	ld b,a			;168f   ; las teclas de ahora, a B
	ld a,(ix+003h)		;1690   ; estado
	cp 003h		;1693   ; estado: agachado?
	jr z,h_mando_5		;1695   ; si: adelante, a 0x16B1: las teclas recien apretadas
	bit 4,b		;1697   ; disparo?
	jr z,h_mando_4		;1699   ; no: adelante, a 0x16AD: quita la marca
	bit 6,(ix+002h)		;169b   ; el disparo ya estaba apretado?
	jr nz,h_mando_3		;169f   ; si: adelante, a 0x16A8
	set 6,(ix+002h)		;16a1   ; pone la marca: el disparo ya estaba apretado
	jp h_mando_5		;16a5   ; adelante, a 0x16B1: las teclas recien apretadas
h_mando_3:
	ld b,000h		;16a8
	jp h_mando_5		;16aa   ; adelante, a 0x16B1: las teclas recien apretadas
h_mando_4:
	res 6,(ix+002h)		;16ad   ; quita la marca: el disparo ya estaba apretado
h_mando_5:
	ld a,b			;16b1   ; las teclas de ahora, a A
	ld (096d9h),a		;16b2   ; guarda las teclas recien apretadas
	ret			;16b5   ; fin de h_mando
limites:		; No deja salir de la zona, ni pasar mientras haya a quien salvar
	ld a,(096e9h)		;16b6   ; el paso esta cerrado
	or a			;16b9   ; el paso esta cerrado: es cero?
	jr nz,limites_1		;16ba   ; no: adelante, a 0x16F3: se monta la ventana entera
	ld (096ech),a		;16bc   ; guarda ya se ha marcado hasta donde
	ld (096deh),a		;16bf   ; guarda los flancos ocupados
	ld a,(08d68h)		;16c2   ; estado del heroe
	or a			;16c5   ; estado del heroe: es cero?
	jr nz,limites_3		;16c6   ; no: adelante, a 0x172C: estado del heroe
	ld a,(08d66h)		;16c8   ; hacia donde mira el heroe
	bit 2,a		;16cb   ; mira a la izquierda?
	jr nz,limites_3		;16cd   ; si: adelante, a 0x172C: estado del heroe
	ld hl,(08d73h)		;16cf   ; la X del heroe
	ld de,00278h		;16d2   ; la X de la puerta de la muralla, 632
	or a			;16d5   ; sin acarreo, para restar bien
	sbc hl,de		;16d6   ; la X del heroe - la X de la puerta de la muralla, 632
	jp nz,limites_3		;16d8   ; no: adelante, a 0x172C: estado del heroe
	ld hl,(08d71h)		;16db   ; la Y del heroe
	ld de,000e0h		;16de   ; y su altura, 224
	or a			;16e1   ; sin acarreo, para restar bien
	sbc hl,de		;16e2   ; la Y del heroe - y su altura, 224
	jp nz,limites_3		;16e4   ; no: adelante, a 0x172C: estado del heroe
	ld a,005h		;16e7   ; pasa por la puerta: deja de verse y anda solo
	ld (08d68h),a		;16e9   ; guarda estado del heroe
	xor a			;16ec   ; A a cero, para cuenta del heroe
	ld (08d6ah),a		;16ed   ; guarda cuenta del heroe
	jp limites_3		;16f0   ; adelante, a 0x172C: estado del heroe
limites_1:
	ld a,(08c91h)		;16f3   ; se monta la ventana entera
	cp 0ffh		;16f6   ; es 0xFF? (se monta la ventana entera)
	jp z,limites_3		;16f8   ; si: adelante, a 0x172C: estado del heroe
	ld hl,(096eah)		;16fb   ; la X que no se puede pasar
	push hl			;16fe   ; guarda HL: hace falta para otra cosa (la X del heroe)
	ld de,(08d73h)		;16ff   ; la X del heroe
	ex de,hl			;1703   ; HL pasa a DE: la X que no se puede pasar
	or a			;1704   ; sin acarreo, para restar bien
	sbc hl,de		;1705   ; la X del heroe - la X que no se puede pasar
	jr nc,limites_2		;1707   ; no: adelante, a 0x1714
	pop hl			;1709   ; HL otra vez: la X del heroe
	ld (08d73h),hl		;170a   ; guarda la X del heroe
	xor a			;170d   ; A a cero, para velocidad en X del heroe
	ld (08d6dh),a		;170e   ; guarda velocidad en X del heroe
	jp limites_3		;1711   ; adelante, a 0x172C: estado del heroe
limites_2:
	pop hl			;1714   ; saca HL, que se guardo antes de llegar aqui
	ld de,00090h		;1715   ; 144: para sumarlo
	add hl,de			;1718   ; HL + 144: para sumarlo
	push hl			;1719   ; HL pasa a BC
	pop bc			;171a   ; y ya esta en BC
	ld de,(08d73h)		;171b   ; la X del heroe
	or a			;171f   ; sin acarreo, para restar bien
	sbc hl,de		;1720   ; 144: para sumarlo - la X del heroe
	jr nc,limites_3		;1722   ; no: adelante, a 0x172C: estado del heroe
	ld (08d73h),bc		;1724   ; guarda la X del heroe
	xor a			;1728   ; A a cero, para velocidad en X del heroe
	ld (08d6dh),a		;1729   ; guarda velocidad en X del heroe
limites_3:
	ld a,(08d68h)		;172c   ; estado del heroe
	cp 004h		;172f   ; estado del heroe: por el suelo?
	ret nc			;1731   ; sale de limites si es mayor o igual (estado del heroe)
	ld a,(08d7ah)		;1732   ; el heroe ya ha pasado la puerta
	bit 0,a		;1735   ; bit 0 del heroe ya ha pasado la puerta?
	jr nz,limites_5		;1737   ; si: adelante, a 0x175F: la X del heroe
	ld hl,(08d73h)		;1739   ; la X del heroe
	ld de,00040h		;173c   ; 64: para restarlo
	or a			;173f   ; sin acarreo, para restar bien
	sbc hl,de		;1740   ; la X del heroe - 64: para restarlo
	jr nc,limites_4		;1742   ; no: adelante, a 0x174C: la X del heroe
	ld (08d73h),de		;1744   ; guarda la X del heroe
	xor a			;1748   ; A a cero, para velocidad en X del heroe
	ld (08d6dh),a		;1749   ; guarda velocidad en X del heroe
limites_4:
	ld hl,(08d73h)		;174c   ; la X del heroe
	ld de,002c0h		;174f   ; 704: para restarlo
	or a			;1752   ; sin acarreo, para restar bien
	sbc hl,de		;1753   ; la X del heroe - 704: para restarlo
	ret c			;1755   ; sale de limites si hay acarreo
	ld (08d73h),de		;1756   ; guarda la X del heroe
	xor a			;175a   ; A a cero, para velocidad en X del heroe
	ld (08d6dh),a		;175b   ; guarda velocidad en X del heroe
	ret			;175e   ; fin de limites
limites_5:
	ld hl,(08d73h)		;175f   ; la X del heroe
	ld de,00308h		;1762   ; 776: para restarlo
	or a			;1765   ; sin acarreo, para restar bien
	sbc hl,de		;1766   ; la X del heroe - 776: para restarlo
	ret nc			;1768   ; sale de limites si no hay acarreo
	ld (08d73h),de		;1769   ; guarda la X del heroe
	xor a			;176d   ; A a cero, para velocidad en X del heroe
	ld (08d6dh),a		;176e   ; guarda velocidad en X del heroe
	ret			;1771   ; fin de limites
x_de_ventana:		; HL, la X del mundo que cae en DE dentro de la ventana
	ld hl,(073f5h)		;1772   ; columna de la ventana en el nivel
x_de_ventana_1:
	add hl,hl			;1775   ; columna de la ventana en el nivel x 2, y quedan 2
	add hl,hl			;1776   ; columna de la ventana en el nivel x 2, y quedan 1
	add hl,hl			;1777   ; columna de la ventana en el nivel x 2, y ya esta
	add hl,de			;1778   ; columna de la ventana en el nivel + DE
	ret			;1779   ; fin de x_de_ventana
y_de_ventana:		; HL, la Y del mundo que cae en DE dentro de la ventana
	ld hl,(073f7h)		;177a   ; fila de la ventana en el nivel
	jp x_de_ventana_1		;177d   ; atras, a 0x1775
t_flecha:		; La flecha y el GO! que dicen por donde seguir
	ld de,00070h		;1780   ; puntos desde el borde de la ventana: 0x0070
	call x_de_ventana		;1783   ; HL, la X del mundo que cae en DE dentro de la ventana
	ld (08d8ah),hl		;1786   ; guarda Y de la flecha
	ld de,00008h		;1789   ; puntos desde el borde de la ventana: 8
	call y_de_ventana		;178c   ; HL, la Y del mundo que cae en DE dentro de la ventana
	ld (08d88h),hl		;178f   ; guarda X de la flecha
	ld a,(096e9h)		;1792   ; el paso esta cerrado
	or a			;1795   ; el paso esta cerrado: es cero?
	jr nz,t_flecha_4		;1796   ; no: adelante, a 0x17ED: por que lado sigue el camino
	ld a,(08d68h)		;1798   ; estado del heroe
	cp 007h		;179b   ; estado del heroe: 7?
	jr nc,t_flecha_4		;179d   ; no: adelante, a 0x17ED: por que lado sigue el camino
	ld hl,(08d71h)		;179f   ; la Y del heroe
	ld de,(08d77h)		;17a2   ; altura del salto del heroe
	ld d,000h		;17a6   ; D a cero: solo cuenta E
	add hl,de			;17a8   ; la Y del heroe + DE
	ld de,00068h		;17a9   ; 104: para restarlo
	or a			;17ac   ; sin acarreo, para restar bien
	sbc hl,de		;17ad   ; la Y del heroe - 104: para restarlo
	jr nc,t_flecha_2		;17af   ; no: adelante, a 0x17CB: por que lado sigue el camino
t_flecha_1:
	ld a,(096f3h)		;17b1   ; por que lado sigue el camino
	cp 002h		;17b4   ; por que lado sigue el camino: 2?
	jr z,t_flecha_2		;17b6   ; si: adelante, a 0x17CB: por que lado sigue el camino
	ld a,001h		;17b8   ; 1, para por que lado sigue el camino
	ld (096f3h),a		;17ba   ; guarda por que lado sigue el camino
	ld a,(073f1h)		;17bd   ; columna donde se quiere al heroe, yendo a la derecha
	cp 016h		;17c0   ; columna donde se quiere al heroe: 0x16?
	jr nc,t_flecha_3		;17c2   ; no: adelante, a 0x17E2: marcas
	inc a			;17c4   ; columna donde se quiere al heroe + 1
	ld (073f1h),a		;17c5   ; guarda columna donde se quiere al heroe, yendo a la derecha
	jp t_flecha_3		;17c8   ; adelante, a 0x17E2: marcas
t_flecha_2:
	ld a,(096f3h)		;17cb   ; por que lado sigue el camino
	cp 001h		;17ce   ; por que lado sigue el camino: 1?
	jr z,t_flecha_1		;17d0   ; si: atras, a 0x17B1: por que lado sigue el camino
	ld a,002h		;17d2   ; 2, para por que lado sigue el camino
	ld (096f3h),a		;17d4   ; guarda por que lado sigue el camino
	ld a,(073f2h)		;17d7   ; columna donde se quiere al heroe, yendo a la izquierda
	cp 005h		;17da   ; columna donde se quiere al heroe: 5?
	jr c,t_flecha_3		;17dc   ; si: adelante, a 0x17E2: marcas
	dec a			;17de   ; columna donde se quiere al heroe - 1
	ld (073f2h),a		;17df   ; guarda columna donde se quiere al heroe, yendo a la izquierda
t_flecha_3:
	ld a,(ix+000h)		;17e2   ; marcas
	xor 020h		;17e5   ; marcas, con los bits de 0x20 del reves
	ld (ix+000h),a		;17e7   ; guarda marcas
	jp t_flecha_5		;17ea   ; adelante, a 0x17FF: el paso esta cerrado
t_flecha_4:
	xor a			;17ed   ; A a cero, para por que lado sigue el camino
	ld (096f3h),a		;17ee   ; guarda por que lado sigue el camino
	set 5,(ix+000h)		;17f1   ; pone la marca: no se pinta
	ld a,004h		;17f5   ; 4, para columna donde se quiere al heroe
	ld (073f1h),a		;17f7   ; guarda columna donde se quiere al heroe, yendo a la derecha
	ld a,016h		;17fa   ; 0x16, para columna donde se quiere al heroe
	ld (073f2h),a		;17fc   ; guarda columna donde se quiere al heroe, yendo a la izquierda
t_flecha_5:
	xor a			;17ff   ; A a cero, para el paso esta cerrado
	ld (096e9h),a		;1800   ; guarda el paso esta cerrado
	ret			;1803   ; fin de t_flecha
guarda_sitio:		; Guarda donde esta, para volver ahi si cae
	ld hl,(08d73h)		;1804   ; la X del heroe
	ld (096cbh),hl		;1807   ; guarda X donde vuelve el heroe
	ld hl,(08d71h)		;180a   ; la Y del heroe
	ld (096cdh),hl		;180d   ; guarda Y donde vuelve el heroe
	ld hl,(073f5h)		;1810   ; columna de la ventana en el nivel
	ld (096cfh),hl		;1813   ; guarda columna de la ventana al volver
	ld hl,(073f7h)		;1816   ; fila de la ventana en el nivel
	ld (096d1h),hl		;1819   ; guarda fila de la ventana al volver
	ld a,(073f0h)		;181c   ; hacia donde no corre la ventana
	ld (096d3h),a		;181f   ; guarda hacia donde no corria la ventana, al volver
	ret			;1822   ; fin de guarda_sitio
suma_puntos:		; Suma DE a los puntos y los escribe
	ld hl,(096f0h)		;1823   ; los puntos
	add hl,de			;1826   ; los puntos + DE
	ld (096f0h),hl		;1827   ; guarda los puntos
	ld de,00000h		;182a   ; desde que cifra: 0
	ld b,0b0h		;182d   ; 176 vueltas
	ld c,028h		;182f   ; columna: 0x28
	jp escribe_numero		;1831   ; HL, con las cifras que siguen a la E
quita_energia:		; Quita E de energia y la escribe
	ld a,(096f2h)		;1834   ; la energia
	or a			;1837   ; la energia: es cero?
	ret z			;1838   ; sale de quita_energia si es cero: la energia
	sub e			;1839   ; la energia - E
	jr nc,pon_energia		;183a   ; no: pone A de energia y la escribe
	xor a			;183c   ; A a cero, para la energia
pon_energia:		; Pone A de energia y la escribe
	ld (096f2h),a		;183d   ; guarda la energia
	ld h,000h		;1840
	ld l,a			;1842
	ld de,00003h		;1843   ; desde que cifra: 3
	ld b,0b0h		;1846   ; 176 vueltas
	ld c,004h		;1848   ; columna: 4
	jp escribe_numero		;184a   ; HL, con las cifras que siguen a la E
anda_hacia:		; Velocidad segun los bits del mando, y mira hacia ese lado
	ld bc,00000h		;184d
	bit 3,a		;1850   ; bit 3 de hacia donde: 8?
	jr z,anda_hacia_1		;1852   ; no: adelante, a 0x185A: pone la marca: mira a la izquierda
	ld c,008h		;1854
	res 2,(ix+001h)		;1856   ; quita la marca: mira a la izquierda
anda_hacia_1:
	bit 2,a		;185a   ; bit 2 de hacia donde: 8?
	jr z,anda_hacia_2		;185c   ; no: adelante, a 0x1864: 248 vueltas
	ld c,0f8h		;185e
	set 2,(ix+001h)		;1860   ; pone la marca: mira a la izquierda
anda_hacia_2:
	bit 0,a		;1864   ; bit 0 de hacia donde: 8?
	jr z,anda_hacia_3		;1866   ; no: adelante, a 0x186A: 8 vueltas
	ld b,0f8h		;1868   ; 248 vueltas
anda_hacia_3:
	bit 1,a		;186a   ; bit 1 de hacia donde: 8?
	jr z,pon_velocidad		;186c   ; no: C y B, la velocidad en X y en Y
	ld b,008h		;186e   ; 8 vueltas
pon_velocidad:		; C y B, la velocidad en X y en Y
	ld (ix+008h),c		;1870   ; guarda velocidad en X
	ld (ix+009h),b		;1873   ; guarda velocidad en Y
	jp suma_velocidad		;1876   ; suma la velocidad a la posicion
pon_postura:		; La postura A, segun el arma y hacia donde mira
	bit 2,(ix+001h)		;1879   ; mira a la izquierda?
	jr nz,pon_postura_1		;187d   ; si: adelante, a 0x1880: arma, o flancos
	ld c,a			;187f   ; postura con las manos, mirando a la derecha: 0, a C
pon_postura_1:
	xor a			;1880   ; A a cero, y sin acarreo
	ld b,(ix+013h)		;1881   ; arma, o flancos
	or b			;1884   ; A, junto con arma, o flancos
	jr z,pon_postura_3		;1885   ; si: adelante, a 0x188C: postura
	xor a			;1887   ; A a cero, para postura
pon_postura_2:
	add a,018h		;1888   ; A + 0x18
	djnz pon_postura_2		;188a   ; repite desde 0x1888, B vueltas: postura
pon_postura_3:
	add a,c			;188c   ; A + postura con las manos
	ld (ix+00ah),a		;188d   ; guarda postura
	ret			;1890   ; fin de pon_postura
su_tabla:		; HL, el trozo de tabla de su arma y su lado
	ld d,000h		;1891   ; D a cero: solo cuenta E
	ld e,a			;1893
	bit 2,(ix+001h)		;1894   ; mira a la izquierda?
	jr z,su_tabla_1		;1898   ; no: adelante, a 0x189B
	add hl,de			;189a   ; HL + DE
su_tabla_1:
	xor a			;189b   ; A a cero, y sin acarreo
	or b			;189c
	ret z			;189d   ; sale de su_tabla si es cero
	sla e		;189e   ; E: x 2
su_tabla_2:
	add hl,de			;18a0   ; HL + DE
	djnz su_tabla_2		;18a1   ; repite desde 0x18A0, B vueltas
	ret			;18a3   ; fin de su_tabla
elige_flanco:		; Reparte a los enemigos: por donde ataca cada uno
	ld a,(096deh)		;18a4   ; los flancos ocupados
	ld c,(ix+013h)		;18a7   ; arma, o flancos
	bit 4,c		;18aa   ; bit 4 de arma, o flancos?
	jr z,elige_flanco_6		;18ac   ; no: adelante, a 0x18DF
	bit 3,a		;18ae   ; bit 3 de los flancos ocupados?
	jr nz,elige_flanco_3		;18b0   ; si: adelante, a 0x18BF
	set 3,c		;18b2   ; pone el bit 3 de arma, o flancos
	set 3,a		;18b4   ; pone el bit 3 de los flancos ocupados
elige_flanco_1:
	res 4,c		;18b6   ; quita el bit 4 de arma, o flancos
elige_flanco_2:
	ld (ix+013h),c		;18b8   ; guarda arma, o flancos
	ld (096deh),a		;18bb   ; guarda los flancos ocupados
	ret			;18be   ; fin de elige_flanco
elige_flanco_3:
	bit 2,a		;18bf   ; bit 2 de los flancos ocupados?
	jr nz,elige_flanco_4		;18c1   ; si: adelante, a 0x18CA
	set 2,c		;18c3   ; pone el bit 2 de arma, o flancos
	set 2,a		;18c5   ; pone el bit 2 de los flancos ocupados
	jp elige_flanco_1		;18c7   ; atras, a 0x18B6: arma, o flancos
elige_flanco_4:
	bit 0,a		;18ca   ; bit 0 de los flancos ocupados?
	jr nz,elige_flanco_5		;18cc   ; si: adelante, a 0x18D5
	set 0,c		;18ce   ; pone el bit 0 de arma, o flancos
	set 0,a		;18d0   ; pone el bit 0 de los flancos ocupados
	jp elige_flanco_1		;18d2   ; atras, a 0x18B6: arma, o flancos
elige_flanco_5:
	bit 1,a		;18d5   ; bit 1 de los flancos ocupados?
	ret nz			;18d7   ; sale de elige_flanco si no es cero
	set 1,c		;18d8   ; pone el bit 1 de arma, o flancos
	set 1,a		;18da   ; pone el bit 1 de los flancos ocupados
	jp elige_flanco_1		;18dc   ; atras, a 0x18B6: arma, o flancos
elige_flanco_6:
	bit 0,c		;18df   ; bit 0 de arma, o flancos?
	jr z,elige_flanco_9		;18e1   ; no: adelante, a 0x18FC
	bit 3,a		;18e3   ; bit 3 de los flancos ocupados?
	jr nz,elige_flanco_8		;18e5   ; si: adelante, a 0x18F2
	set 3,c		;18e7   ; pone el bit 3 de arma, o flancos
	set 3,a		;18e9   ; pone el bit 3 de los flancos ocupados
elige_flanco_7:
	res 0,c		;18eb   ; quita el bit 0 de arma, o flancos
	res 0,a		;18ed   ; quita el bit 0 de los flancos ocupados
	jp elige_flanco_2		;18ef   ; atras, a 0x18B8: arma, o flancos
elige_flanco_8:
	bit 2,a		;18f2   ; bit 2 de los flancos ocupados?
	ret nz			;18f4   ; sale de elige_flanco si no es cero
	set 2,c		;18f5   ; pone el bit 2 de arma, o flancos
	set 2,a		;18f7   ; pone el bit 2 de los flancos ocupados
	jp elige_flanco_7		;18f9   ; atras, a 0x18EB
elige_flanco_9:
	bit 1,c		;18fc   ; bit 1 de arma, o flancos?
	jr z,elige_flanco_12		;18fe   ; no: adelante, a 0x1919: pone la marca: espera un flanco
	bit 3,a		;1900   ; bit 3 de los flancos ocupados?
	jr nz,elige_flanco_11		;1902   ; si: adelante, a 0x190F
	set 3,c		;1904   ; pone el bit 3 de arma, o flancos
	set 3,a		;1906   ; pone el bit 3 de los flancos ocupados
elige_flanco_10:
	res 1,c		;1908   ; quita el bit 1 de arma, o flancos
	res 1,a		;190a   ; quita el bit 1 de los flancos ocupados
	jp elige_flanco_2		;190c   ; atras, a 0x18B8: arma, o flancos
elige_flanco_11:
	bit 2,a		;190f   ; bit 2 de los flancos ocupados?
	ret nz			;1911   ; sale de elige_flanco si no es cero
	set 2,c		;1912   ; pone el bit 2 de arma, o flancos
	set 2,a		;1914   ; pone el bit 2 de los flancos ocupados
	jp elige_flanco_10		;1916   ; atras, a 0x1908
elige_flanco_12:
	bit 3,c		;1919   ; bit 3 de arma, o flancos?
	ret nz			;191b   ; sale de elige_flanco si no es cero
	bit 2,c		;191c   ; bit 2 de arma, o flancos?
	ret nz			;191e   ; sale de elige_flanco si no es cero
	set 4,(ix+013h)		;191f   ; pone la marca: espera un flanco
	ret			;1923   ; fin de elige_flanco
deja_flanco:		; Deja libre el flanco que tenia
	ld b,(ix+013h)		;1924   ; arma, o flancos
	ld (ix+013h),000h		;1927   ; arma, o flancos, a cero
	bit 4,b		;192b   ; bit 4 de arma, o flancos?
	ret nz			;192d   ; sale de deja_flanco si no es cero: arma, o flancos, a cero
	ld a,(096deh)		;192e   ; los flancos ocupados
	ld c,a			;1931   ; los flancos ocupados, a C
	ld a,b			;1932   ; arma, o flancos, a A
	and 00fh		;1933   ; arma, o flancos: solo los bits de 0x0F
	xor c			;1935   ; arma, o flancos, comparado, bit a bit, con los flancos ocupados
	ld (096deh),a		;1936   ; guarda los flancos ocupados
	ret			;1939   ; fin de deja_flanco
deja_flanco_1:
	xor a			;193a   ; A a cero y Z
	ret			;193b   ; sale con A a cero y Z de deja_flanco
a_por_el_heroe:		; Hacia donde tiene que ir para ponerse en su flanco
	xor a			;193c   ; A a cero, para un numero al azar en A
	bit 4,(ix+013h)		;193d   ; espera un flanco?
	ret nz			;1941   ; si: sale de a_por_el_heroe
	call azar		;1942   ; un numero al azar en A
	cp (ix+016h)		;1945   ; es enemigo
	jr c,deja_flanco_1		;1948   ; si: atras, a 0x193A
	xor a			;194a   ; A a cero, y sin acarreo
	ld hl,(08d73h)		;194b   ; la X del heroe
	ld e,(ix+00eh)		;194e   ; X
	ld d,(ix+00fh)		;1951   ; X, byte alto
	ld bc,00020h		;1954
	bit 2,(ix+013h)		;1957   ; ocupa el flanco 2?
	jr nz,a_por_el_heroe_1		;195b   ; si: adelante, a 0x1974: compara HL y DE
	bit 3,(ix+013h)		;195d   ; ocupa el flanco 3?
	jr nz,a_por_el_heroe_2		;1961   ; si: adelante, a 0x1987: compara HL y DE
	call resta_x		;1963   ; compara HL y DE
	jp z,a_por_el_heroe_3		;1966   ; si: adelante, a 0x1998: tipo
	set 3,a		;1969   ; pone el bit 3 de A
	jr nc,a_por_el_heroe_3		;196b   ; no: adelante, a 0x1998: tipo
	res 3,a		;196d   ; quita el bit 3 de A
	set 2,a		;196f   ; pone el bit 2 de A
	jp a_por_el_heroe_3		;1971   ; adelante, a 0x1998: tipo
a_por_el_heroe_1:
	ex de,hl			;1974   ; HL pasa a DE, y al reves
	add hl,bc			;1975   ; HL + BC
	ex de,hl			;1976   ; HL pasa a DE, y al reves
	call resta_x		;1977   ; compara HL y DE
	jp z,a_por_el_heroe_3		;197a   ; si: adelante, a 0x1998: tipo
	set 2,a		;197d   ; pone el bit 2 de A
	ret c			;197f   ; sale de a_por_el_heroe si hay acarreo
	res 2,a		;1980   ; quita el bit 2 de A
	set 3,a		;1982   ; pone el bit 3 de A
	jp a_por_el_heroe_3		;1984   ; adelante, a 0x1998: tipo
a_por_el_heroe_2:
	add hl,bc			;1987   ; la X del heroe + BC
	call resta_x		;1988   ; compara HL y DE
	jp z,a_por_el_heroe_3		;198b   ; si: adelante, a 0x1998: tipo
	set 3,a		;198e   ; pone el bit 3 de A
	ret nc			;1990   ; sale de a_por_el_heroe si no hay acarreo
	res 3,a		;1991   ; quita el bit 3 de A
	set 2,a		;1993   ; pone el bit 2 de A
	jp a_por_el_heroe_3		;1995   ; adelante, a 0x1998: tipo
a_por_el_heroe_3:
	push af			;1998   ; guarda A y banderas mientras llama a medidas
	ld a,(ix+00bh)		;1999   ; tipo
	call medidas		;199c   ; BC, las medidas para chocar del tipo A
	pop af			;199f   ; A y banderas otra vez: Y
	ld b,000h		;19a0   ; B a cero: solo cuenta C
	ld l,(ix+00ch)		;19a2   ; Y
	ld h,(ix+00dh)		;19a5   ; Y, byte alto
	add hl,bc			;19a8   ; HL + BC
	push hl			;19a9   ; guarda HL, que saldra en DE
	ld hl,(08d71h)		;19aa   ; la Y del heroe
	ld de,(08d77h)		;19ad   ; altura del salto del heroe
	ld d,000h		;19b1   ; D a cero: solo cuenta E
	add hl,de			;19b3   ; la Y del heroe + DE
	ld e,028h		;19b4
	add hl,de			;19b6   ; la Y del heroe + DE
	ld de,00018h		;19b7   ; 24: para restarlo
	bit 0,(ix+013h)		;19ba   ; ocupa el flanco 0?
	jr z,a_por_el_heroe_4		;19be   ; no: adelante, a 0x19C6: ocupa el flanco 1
	or a			;19c0   ; sin acarreo, para restar bien
	sbc hl,de		;19c1   ; la Y del heroe - 24: para restarlo
	jp a_por_el_heroe_5		;19c3   ; adelante, a 0x19CD: compara HL y DE
a_por_el_heroe_4:
	bit 1,(ix+013h)		;19c6   ; ocupa el flanco 1?
	jr z,a_por_el_heroe_5		;19ca   ; no: adelante, a 0x19CD: compara HL y DE
	add hl,de			;19cc   ; la Y del heroe + 24: para restarlo
a_por_el_heroe_5:
	pop de			;19cd   ; DE, con lo que habia en HL
	call resta_x		;19ce   ; compara HL y DE
	ret z			;19d1   ; sale de a_por_el_heroe si resta_x vuelve con Z
	set 0,a		;19d2   ; pone el bit 0 de A
	ret c			;19d4   ; sale de a_por_el_heroe si hay acarreo
	res 0,a		;19d5   ; quita el bit 0 de A
	set 1,a		;19d7   ; pone el bit 1 de A
	ret			;19d9   ; fin de a_por_el_heroe
vuelve_atras:		; La posicion anterior vuelve a ser la buena
	ld hl,(08c5ah)		;19da   ; su X, antes de moverse
	ld (ix+00eh),l		;19dd   ; guarda X
	ld (ix+00fh),h		;19e0   ; guarda X, byte alto
	ld hl,(08c5ch)		;19e3   ; su Y, antes de moverse
	ld (ix+00ch),l		;19e6   ; guarda Y
	ld (ix+00dh),h		;19e9   ; guarda Y, byte alto
	ret			;19ec   ; fin de vuelve_atras
misma_linea:		; Z si los pies de los dos estan a la misma altura
	ld a,(ix+00bh)		;19ed   ; tipo
	call medidas		;19f0   ; BC, las medidas para chocar del tipo A
	ld (096dfh),bc		;19f3   ; guarda alto del primero
	ld l,(ix+00ch)		;19f7   ; Y
	ld h,(ix+00dh)		;19fa   ; Y, byte alto
	ld b,000h		;19fd   ; B a cero: solo cuenta C
	add hl,bc			;19ff   ; HL + BC
	ld c,(ix+012h)		;1a00   ; altura sobre el suelo
	add hl,bc			;1a03   ; HL + BC
	push hl			;1a04   ; guarda HL mientras llama a medidas
	ld a,(iy+00bh)		;1a05   ; tipo
	call medidas		;1a08   ; BC, las medidas para chocar del tipo A
	ld (096e1h),bc		;1a0b   ; guarda alto del segundo
	ld l,(iy+00ch)		;1a0f   ; Y
	ld h,(iy+00dh)		;1a12   ; Y, byte alto
	ld b,000h		;1a15   ; B a cero: solo cuenta C
	add hl,bc			;1a17   ; HL + BC
	ld c,(iy+012h)		;1a18   ; altura sobre el suelo
	add hl,bc			;1a1b   ; HL + BC
	ex de,hl			;1a1c   ; HL pasa a DE: altura sobre el suelo
	pop hl			;1a1d   ; HL otra vez, como en 0x1A04
	jp resta_x		;1a1e   ; compara HL y DE
se_tocan:		; Acarreo si se cortan a lo ancho
	ld a,(096e0h)		;1a21   ; ancho del primero
	add a,c			;1a24   ; ancho del primero + C
	ld (096e3h),a		;1a25   ; guarda ancho del primero, con su golpe
	ld l,(ix+00eh)		;1a28   ; X
	ld h,(ix+00fh)		;1a2b   ; X, byte alto
	bit 2,(ix+001h)		;1a2e   ; mira a la izquierda?
	jr z,se_tocan_1		;1a32   ; no: adelante, a 0x1A3A: X del primero
	ld e,c			;1a34
	ld d,000h		;1a35
	or a			;1a37   ; sin acarreo, para restar bien
	sbc hl,de		;1a38   ; HL - DE
se_tocan_1:
	ld (096e5h),hl		;1a3a   ; guarda X del primero
	ld a,(096e2h)		;1a3d   ; ancho del segundo
	add a,b			;1a40   ; ancho del segundo + B
	ld (096e4h),a		;1a41   ; guarda ancho del segundo, con su golpe
	ld l,(iy+00eh)		;1a44   ; X
	ld h,(iy+00fh)		;1a47   ; X, byte alto
	bit 2,(iy+001h)		;1a4a   ; mira a la izquierda?
	jr z,se_tocan_2		;1a4e   ; no: adelante, a 0x1A56: X del segundo
	ld e,b			;1a50
	ld d,000h		;1a51
	or a			;1a53   ; sin acarreo, para restar bien
	sbc hl,de		;1a54   ; HL - DE
se_tocan_2:
	ld (096e7h),hl		;1a56   ; guarda X del segundo
	ld a,(096e4h)		;1a59   ; ancho del segundo, con su golpe
	ld c,a			;1a5c   ; ancho del segundo, con su golpe, a C
	ld a,(096e3h)		;1a5d   ; ancho del primero, con su golpe
	ld hl,(096e5h)		;1a60   ; X del primero
	ld e,a			;1a63   ; ancho del primero, con su golpe, a E
	ld d,000h		;1a64   ; D a cero: solo cuenta E
	add hl,de			;1a66   ; X del primero + DE
	ld de,(096e7h)		;1a67   ; X del segundo
	sbc hl,de		;1a6b   ; X del primero - X del segundo
	jr c,se_tocan_3		;1a6d   ; si: adelante, a 0x1A79
	ld l,c			;1a6f   ; ancho del segundo, con su golpe, a L
	ld h,000h		;1a70
	add hl,de			;1a72   ; HL + X del segundo
	ld de,(096e5h)		;1a73   ; X del primero
	sbc hl,de		;1a77   ; X del segundo - X del primero
se_tocan_3:
	ccf			;1a79   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;1a7a   ; sale con el acarreo del reves de se_tocan
le_mira:		; Acarreo si el heroe mira hacia el
	call lado_del_heroe		;1a7b   ; acarreo segun a que lado esta el heroe
	ld a,(08d66h)		;1a7e   ; hacia donde mira el heroe
	jr c,le_mira_1		;1a81   ; si: adelante, a 0x1A89
	or a			;1a83   ; sin acarreo: entra un cero en el bit 0
	bit 2,a		;1a84   ; mira a la izquierda?
	ret z			;1a86   ; sale de le_mira si es cero
	scf			;1a87   ; acarreo: le_mira dice que no
	ret			;1a88   ; sale con acarreo de le_mira
le_mira_1:
	or a			;1a89   ; sin acarreo: entra un cero en el bit 0
	bit 2,a		;1a8a   ; mira a la izquierda?
	ret nz			;1a8c   ; sale de le_mira si no es cero
	scf			;1a8d   ; acarreo: le_mira dice que no
	ret			;1a8e   ; sale con acarreo de le_mira
mira_al_heroe:		; Se vuelve hacia el heroe
	res 2,(ix+001h)		;1a8f   ; quita la marca: mira a la izquierda
	call lado_del_heroe		;1a93   ; acarreo segun a que lado esta el heroe
	ret nc			;1a96   ; sale de mira_al_heroe si lado_del_heroe vuelve con NC
	set 2,(ix+001h)		;1a97   ; pone la marca: mira a la izquierda
	ret			;1a9b   ; fin de mira_al_heroe
lee_golpe:		; De la tabla HL: a que altura pega o para la postura A, y su alcance
	ld b,000h		;1a9c   ; B a cero: solo cuenta C
	ld c,a			;1a9e
	add hl,bc			;1a9f   ; HL + BC
	ld a,(hl)			;1aa0   ; lee el byte que toca
	ld c,(hl)			;1aa1
	and 01fh		;1aa2   ; A: solo los bits de 0x1F
	ld b,a			;1aa4
	ld a,c			;1aa5
	and 0e0h		;1aa6   ; A: solo los bits de 0xE0
	ret			;1aa8   ; fin de lee_golpe
postura_y_lado:		; La postura A, o la siguiente si mira a la izquierda
	ld (ix+00ah),a		;1aa9   ; guarda postura
	bit 2,(ix+001h)		;1aac   ; mira a la izquierda?
	ret z			;1ab0   ; no: sale de postura_y_lado
	inc a			;1ab1   ; postura: 0x48 + 1
	ld (ix+00ah),a		;1ab2   ; guarda postura
	ret			;1ab5   ; fin de postura_y_lado
hiere_al_heroe:		; Un golpe al heroe: energia, postura y grito
	push ix		;1ab6   ; guarda IX mientras llama a quita_energia y azar
	ld a,001h		;1ab8
	bit 2,(ix+015h)		;1aba   ; pega por cuatro mas?
	jr z,hiere_al_heroe_1		;1abe   ; no: adelante, a 0x1AC2: pega por dos mas
	add a,004h		;1ac0   ; A + 4
hiere_al_heroe_1:
	bit 1,(ix+015h)		;1ac2   ; pega por dos mas?
	jr z,hiere_al_heroe_2		;1ac6   ; no: adelante, a 0x1ACA: quita E de energia y la escribe
	add a,002h		;1ac8   ; A + 2
hiere_al_heroe_2:
	ld e,a			;1aca   ; la que quita para quita_energia
	call quita_energia		;1acb   ; quita E de energia y la escribe
	ld ix,08d65h		;1ace   ; la ficha del heroe
	call azar		;1ad2   ; un numero al azar en A
	bit 7,a		;1ad5   ; bit 7 de numero al azar?
	ld a,04ah		;1ad7
	jr z,hiere_al_heroe_3		;1ad9   ; si: adelante, a 0x1ADD: la postura A
	ld a,048h		;1adb   ; postura: 0x48
hiere_al_heroe_3:
	call postura_y_lado		;1add   ; la postura A, o la siguiente si mira a la izquierda
	pop ix		;1ae0   ; IX otra vez, como en 0x1AB6
	ld hl,0835fh		;1ae2   ; la partitura: 0x835F
	ld a,001h		;1ae5   ; en que canal: 1
	jp pon_canal		;1ae7   ; la partitura HL en el canal A
hiere_al_heroe_4:
	scf			;1aea   ; acarreo: hiere_al_heroe dice que no
	ret			;1aeb   ; sale con acarreo de hiere_al_heroe
golpe_entra:		; Acarreo si el golpe de uno entra por donde el otro no se cubre
	ld c,a			;1aec
	ld a,b			;1aed
	ld (096edh),a		;1aee   ; guarda el golpe del que pega
	ld a,c			;1af1   ; postura para lee_golpe
	call lee_golpe		;1af2   ; de la tabla HL
	ld c,a			;1af5   ; donde pega, a C
	ld a,b			;1af6   ; lo que alcanza, a A
	or a			;1af7   ; lo que alcanza: es cero?
	ret z			;1af8   ; sale de golpe_entra si es cero
	ld a,c			;1af9   ; donde pega, a A
	cp 020h		;1afa   ; donde pega: 0x20?
	jr z,hiere_al_heroe_4		;1afc   ; si: atras, a 0x1AEA
	ex de,hl			;1afe   ; HL pasa a DE, y al reves
	ld e,a			;1aff   ; donde pega, a E
	ld a,(096edh)		;1b00   ; el golpe del que pega
	call lee_golpe		;1b03   ; de la tabla HL
	cp 020h		;1b06   ; donde pega: 0x20?
	jr z,hiere_al_heroe_4		;1b08   ; si: atras, a 0x1AEA
	ld d,a			;1b0a   ; donde pega, a D
	ld a,e			;1b0b
	or a			;1b0c   ; A es cero?
	jr nz,golpe_entra_1		;1b0d   ; no: adelante, a 0x1B18
	ld a,d			;1b0f   ; donde pega, a A
	cp 040h		;1b10   ; donde pega: 0x40?
	jr z,hiere_al_heroe_4		;1b12   ; si: atras, a 0x1AEA
	or a			;1b14   ; donde pega: es cero?
	jr z,hiere_al_heroe_4		;1b15   ; si: atras, a 0x1AEA
	ret			;1b17   ; fin de golpe_entra
golpe_entra_1:
	cp 080h		;1b18   ; 0x80?
	jr nz,golpe_entra_2		;1b1a   ; no: adelante, a 0x1B25
	ld a,d			;1b1c   ; donde pega, a A
	cp 080h		;1b1d   ; donde pega: 0x80?
	jr z,hiere_al_heroe_4		;1b1f   ; si: atras, a 0x1AEA
	or a			;1b21   ; donde pega: es cero?
	jr z,hiere_al_heroe_4		;1b22   ; si: atras, a 0x1AEA
	ret			;1b24   ; fin de golpe_entra
golpe_entra_2:
	ld a,d			;1b25   ; donde pega, a A
	cp 040h		;1b26   ; donde pega: 0x40?
	jr z,hiere_al_heroe_4		;1b28   ; si: atras, a 0x1AEA
	or a			;1b2a   ; donde pega: es cero?
	jr z,hiere_al_heroe_4		;1b2b   ; si: atras, a 0x1AEA
	ret			;1b2d   ; fin de golpe_entra
cierra_el_paso:		; No se puede seguir hasta acabar con este
	ld a,001h		;1b2e   ; 1, para el paso esta cerrado
	ld (096e9h),a		;1b30   ; guarda el paso esta cerrado
	ld a,(096ech)		;1b33   ; ya se ha marcado hasta donde
	or a			;1b36   ; ya se ha marcado hasta donde: es cero?
	ret nz			;1b37   ; sale de cierra_el_paso si no es cero: ya se ha marcado hasta donde
	inc a			;1b38   ; ya se ha marcado hasta donde + 1
	ld (096ech),a		;1b39   ; guarda ya se ha marcado hasta donde
	ld de,00020h		;1b3c   ; puntos desde el borde de la ventana: 0x0020
	call x_de_ventana		;1b3f   ; HL, la X del mundo que cae en DE dentro de la ventana
	ld (096eah),hl		;1b42   ; guarda la X que no se puede pasar
	ret			;1b45   ; fin de cierra_el_paso
e_anda:		; El enemigo va a su flanco
	ld a,(08d68h)		;1b46   ; estado del heroe
	cp 004h		;1b49   ; estado del heroe: por el suelo?
	jp z,e_anda_5		;1b4b   ; si: adelante, a 0x1BB4: se vuelve hacia el heroe
	cp 001h		;1b4e   ; estado del heroe: cayendo?
	jp z,e_anda_5		;1b50   ; si: adelante, a 0x1BB4: se vuelve hacia el heroe
	call bajo_la_ventana		;1b53   ; acarreo si queda por encima de la ventana
	jr nc,e_anda_5		;1b56   ; no: adelante, a 0x1BB4: se vuelve hacia el heroe
	call elige_flanco		;1b58   ; reparte a los enemigos
	call a_por_el_heroe		;1b5b   ; hacia donde tiene que ir para ponerse en su flanco
	bit 7,(ix+002h)		;1b5e   ; siempre con suelo?
	jr z,e_anda_1		;1b62   ; no: adelante, a 0x1B74: velocidad segun los bits del mando
	ld hl,00110h		;1b64
	ld e,(ix+00ch)		;1b67   ; Y
	ld d,(ix+00dh)		;1b6a   ; Y, byte alto
	or a			;1b6d   ; sin acarreo, para restar bien
	sbc hl,de		;1b6e   ; HL - DE
	jr c,e_anda_1		;1b70   ; si: adelante, a 0x1B74: velocidad segun los bits del mando
	and 00ch		;1b72   ; A: solo los bits de 0x0C
e_anda_1:
	call anda_hacia		;1b74   ; velocidad segun los bits del mando, y mira hacia ese lado
	call mira_suelo		;1b77   ; A, que hay debajo de los pies
	bit 6,a		;1b7a   ; bit 6 de con que ha topado?
	jr nz,e_anda_2		;1b7c   ; si: adelante, a 0x1B84: velocidad en X
	call deja_flanco		;1b7e   ; deja libre el flanco que tenia
	jp vuelve_atras		;1b81   ; la posicion anterior vuelve a ser la buena
e_anda_2:
	ld l,(ix+008h)		;1b84   ; velocidad en X
	ld h,(ix+009h)		;1b87   ; velocidad en Y
	ld a,l			;1b8a   ; velocidad en X, a A
	or h			;1b8b   ; velocidad en X, junto con velocidad en Y
	jp z,e_anda_5		;1b8c   ; si: adelante, a 0x1BB4: se vuelve hacia el heroe
	ld hl,066d7h		;1b8f   ; las posturas de andar
	bit 6,(ix+015h)		;1b92   ; tumba de un golpe?
	jr z,e_anda_3		;1b96   ; no: adelante, a 0x1B9E: dispara
	ld hl,0673bh		;1b98   ; las posturas de andar
	jp e_anda_4		;1b9b   ; adelante, a 0x1BA7: HL, el trozo de tabla de su arma y su lado
e_anda_3:
	bit 5,(ix+015h)		;1b9e   ; dispara?
	jr z,e_anda_4		;1ba2   ; no: adelante, a 0x1BA7: HL, el trozo de tabla de su arma y su lado
	ld hl,06741h		;1ba4   ; las mismas, agachado
e_anda_4:
	ld b,000h		;1ba7
	ld a,003h		;1ba9
	call su_tabla		;1bab   ; HL, el trozo de tabla de su arma y su lado
	push hl			;1bae   ; HL pasa a IY
	pop iy		;1baf   ; y ya esta en IY
	jp anima_y_anda		;1bb1   ; sigue una animacion
e_anda_5:
	call mira_al_heroe		;1bb4   ; se vuelve hacia el heroe
	ld bc,00400h		;1bb7
	bit 6,(ix+015h)		;1bba   ; tumba de un golpe?
	jr z,e_anda_6		;1bbe   ; no: adelante, a 0x1BC6: dispara
	ld bc,01814h		;1bc0
	jp e_anda_7		;1bc3   ; adelante, a 0x1BCF: postura
e_anda_6:
	bit 5,(ix+015h)		;1bc6   ; dispara?
	jr z,e_anda_7		;1bca   ; no: adelante, a 0x1BCF: postura
	ld bc,l221eh		;1bcc
e_anda_7:
	ld (ix+00ah),c		;1bcf   ; guarda postura
	bit 2,(ix+001h)		;1bd2   ; mira a la izquierda?
	ret z			;1bd6   ; no: sale de e_anda
	ld (ix+00ah),b		;1bd7   ; guarda postura
	ret			;1bda   ; fin de e_anda
e_pega:		; El enemigo pega, tira algo o dispara
	inc (ix+005h)		;1bdb   ; cuenta, uno mas
	ld a,(ix+005h)		;1bde   ; cuenta
	cp 002h		;1be1   ; cuenta: 2?
	jr c,e_ataca_de_lejos		;1be3   ; si: segun su clase
	cp 003h		;1be5   ; cuenta: 3?
	jp c,e_anda_5		;1be7   ; si: atras, a 0x1BB4: se vuelve hacia el heroe
	ld (ix+003h),000h		;1bea   ; estado, a cero
	ret			;1bee   ; fin de e_pega
e_ataca_de_lejos:		; Segun su clase: tira un sable, dispara, tira una bomba o un barril, o pega
	bit 7,(ix+015h)		;1bef   ; tira sables?
	jr z,e_ataca_de_lejos_3		;1bf3   ; no: adelante, a 0x1C1A: tumba de un golpe
	ld hl,0674dh		;1bf5   ; el sable, al tirarlo
	bit 2,(ix+001h)		;1bf8   ; mira a la izquierda?
	jr z,e_ataca_de_lejos_1		;1bfc   ; no: adelante, a 0x1C01: la ficha de los barriles
	ld hl,06753h		;1bfe   ; lo mismo, hacia la izquierda
e_ataca_de_lejos_1:
	ld iy,08e4bh		;1c01   ; la ficha de los barriles
	ld b,001h		;1c05   ; cuantas se miran: 1
	call suelta_algo		;1c07   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;1c0a   ; sale de e_ataca_de_lejos si suelta_algo vuelve con C
	set 1,(iy+000h)		;1c0b   ; pone la marca: no se guarda al salir
	ld (iy+012h),020h		;1c0f   ; altura sobre el suelo: 0x20
	ld a,008h		;1c13   ; postura: 8
e_ataca_de_lejos_2:
	call postura_y_lado		;1c15   ; la postura A, o la siguiente si mira a la izquierda
	jr e_ataca_de_lejos_7		;1c18   ; adelante, a 0x1C74
e_ataca_de_lejos_3:
	bit 6,(ix+015h)		;1c1a   ; tumba de un golpe?
	jr z,e_ataca_de_lejos_4		;1c1e   ; no: adelante, a 0x1C24: dispara
	ld a,01ch		;1c20
	jr e_ataca_de_lejos_2		;1c22   ; atras, a 0x1C15: la postura A
e_ataca_de_lejos_4:
	bit 5,(ix+015h)		;1c24   ; dispara?
	jr z,e_ataca_de_lejos_6		;1c28   ; no: adelante, a 0x1C56: la postura A
	call azar		;1c2a   ; un numero al azar en A
	bit 5,a		;1c2d   ; bit 5 de numero al azar?
	ret z			;1c2f   ; sale de e_ataca_de_lejos si es cero: un numero al azar en A
	ld hl,06759h		;1c30   ; la bala de un enemigo
	bit 2,(ix+001h)		;1c33   ; mira a la izquierda?
	jr z,e_ataca_de_lejos_5		;1c37   ; no: adelante, a 0x1C3C: la ficha de la bala
	ld hl,0675fh		;1c39   ; lo mismo, hacia la izquierda
e_ataca_de_lejos_5:
	ld iy,08e34h		;1c3c   ; la ficha de la bala
	ld b,003h		;1c40   ; cuantas se miran: 3
	call suelta_algo		;1c42   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;1c45   ; sale de e_ataca_de_lejos si suelta_algo vuelve con C
	set 1,(iy+000h)		;1c46   ; pone la marca: no se guarda al salir
	ld (iy+012h),010h		;1c4a   ; altura sobre el suelo: 0x10
	ld hl,08345h		;1c4e   ; los efectos de sonido
	ld a,002h		;1c51   ; en que canal: 2
	jp pon_canal		;1c53   ; la partitura HL en el canal A
e_ataca_de_lejos_6:
	ld a,008h		;1c56   ; postura: 8
	call postura_y_lado		;1c58   ; la postura A, o la siguiente si mira a la izquierda
	bit 4,(ix+015h)		;1c5b   ; tira bombas o barriles?
	ret z			;1c5f   ; no: sale de e_ataca_de_lejos
	ld a,(ix+00bh)		;1c60   ; tipo
	cp 009h		;1c63   ; tipo: el que tira bombas?
	jr nz,e_ataca_de_lejos_8		;1c65   ; no: adelante, a 0x1C7C: el barril, al tirarlo
	ld hl,0677dh		;1c67   ; la bomba
	ld iy,08e90h		;1c6a   ; la ficha del humo
	ld b,001h		;1c6e   ; cuantas se miran: 1
	call suelta_algo		;1c70   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;1c73   ; sale de e_ataca_de_lejos si suelta_algo vuelve con C
e_ataca_de_lejos_7:
	ld hl,083c4h		;1c74   ; la partitura: 0x83C4
	ld a,002h		;1c77   ; en que canal: 2
	jp pon_canal		;1c79   ; la partitura HL en el canal A
e_ataca_de_lejos_8:
	ld hl,06765h		;1c7c   ; el barril, al tirarlo
	bit 2,(ix+001h)		;1c7f   ; mira a la izquierda?
	jr z,e_ataca_de_lejos_9		;1c83   ; no: adelante, a 0x1C88: la ficha de lo que tiran
	ld hl,0676bh		;1c85   ; lo mismo, hacia la izquierda
e_ataca_de_lejos_9:
	ld iy,08e1dh		;1c88   ; la ficha de lo que tiran
	ld b,001h		;1c8c   ; cuantas se miran: 1
	call suelta_algo		;1c8e   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;1c91   ; sale de e_ataca_de_lejos si suelta_algo vuelve con C
	ld (iy+007h),003h		;1c92   ; cuenta propia: 3
	jp e_ataca_de_lejos_7		;1c96   ; atras, a 0x1C74
e_se_cubre:		; El enemigo se cubre
	ld a,00ah		;1c99   ; postura: 0x0A
	call postura_y_lado		;1c9b   ; la postura A, o la siguiente si mira a la izquierda
	inc (ix+005h)		;1c9e   ; cuenta, uno mas
	ld a,(ix+005h)		;1ca1   ; cuenta
	cp 003h		;1ca4   ; cuenta: 3?
	ret c			;1ca6   ; sale de e_se_cubre si es menor (cuenta)
	cp 004h		;1ca7   ; cuenta: 4?
	jr nc,e_se_cubre_1		;1ca9   ; no: adelante, a 0x1CB0: estado, a cero
	ld a,00ch		;1cab   ; postura: 0x0C
	jp postura_y_lado		;1cad   ; la postura A, o la siguiente si mira a la izquierda
e_se_cubre_1:
	ld (ix+003h),000h		;1cb0   ; estado, a cero
	jp e_anda		;1cb4   ; el enemigo va a su flanco
e_salta:		; El enemigo salta
	ld a,00eh		;1cb7   ; postura: 0x0E
	call postura_y_lado		;1cb9   ; la postura A, o la siguiente si mira a la izquierda
	ld a,(ix+005h)		;1cbc   ; cuenta
	or a			;1cbf   ; cuenta: es cero?
	jr nz,e_salta_1		;1cc0   ; no: adelante, a 0x1CD4: cuenta, uno mas
	inc (ix+005h)		;1cc2   ; cuenta, uno mas
	ld (ix+012h),020h		;1cc5   ; altura sobre el suelo: 0x20
	ld (ix+009h),0e0h		;1cc9   ; velocidad en Y: 0xE0
	ld (ix+008h),000h		;1ccd   ; velocidad en X, a cero
	jp suma_velocidad		;1cd1   ; suma la velocidad a la posicion
e_salta_1:
	inc (ix+005h)		;1cd4   ; cuenta, uno mas
	cp 002h		;1cd7   ; cuenta: 2?
	jr nc,e_salta_2		;1cd9   ; no: adelante, a 0x1CE0: estado, a cero
	ld a,010h		;1cdb   ; postura: 0x10
	jp postura_y_lado		;1cdd   ; la postura A, o la siguiente si mira a la izquierda
e_salta_2:
	ld (ix+003h),000h		;1ce0   ; estado, a cero
	ld (ix+012h),000h		;1ce4   ; altura sobre el suelo, a cero
	ld (ix+009h),020h		;1ce8   ; velocidad en Y: 0x20
	call suma_velocidad		;1cec   ; suma la velocidad a la posicion
	jp e_anda		;1cef   ; el enemigo va a su flanco
e_cae:		; El enemigo cae; si no le quedan golpes, desaparece
	ld a,(ix+005h)		;1cf2   ; cuenta
	or a			;1cf5   ; cuenta: es cero?
	jr nz,e_cae_1		;1cf6   ; no: adelante, a 0x1D03: mira el bit 7: golpes que le quedan
	inc (ix+005h)		;1cf8   ; cuenta, uno mas
	ld hl,083b9h		;1cfb   ; la partitura: 0x83B9
	ld a,000h		;1cfe   ; en que canal: 0
	call pon_canal		;1d00   ; la partitura HL en el canal A
e_cae_1:
	ld a,012h		;1d03
	bit 7,(ix+014h)		;1d05   ; mira el bit 7: golpes que le quedan
	jr z,e_cae_2		;1d09   ; si: adelante, a 0x1D11: la postura A
	ld a,026h		;1d0b   ; postura: 0x26
	set 1,(ix+000h)		;1d0d   ; pone la marca: no se guarda al salir
e_cae_2:
	call postura_y_lado		;1d11   ; la postura A, o la siguiente si mira a la izquierda
	ld a,(ix+012h)		;1d14   ; altura sobre el suelo
	or a			;1d17   ; altura sobre el suelo: es cero?
	jr z,e_cae_3		;1d18   ; si: adelante, a 0x1D2A: cuenta, uno mas
	sub 008h		;1d1a   ; altura sobre el suelo - 8
	ld (ix+012h),a		;1d1c   ; guarda altura sobre el suelo
	ld (ix+008h),000h		;1d1f   ; velocidad en X, a cero
	ld (ix+009h),008h		;1d23   ; velocidad en Y: 8
	jp suma_velocidad		;1d27   ; suma la velocidad a la posicion
e_cae_3:
	inc (ix+005h)		;1d2a   ; cuenta, uno mas
	ld a,(ix+005h)		;1d2d   ; cuenta
	cp 006h		;1d30   ; cuenta: 6?
	ret c			;1d32   ; sale de e_cae si es menor (cuenta)
	bit 7,(ix+014h)		;1d33   ; mira el bit 7: golpes que le quedan
	jr nz,e_cae_4		;1d37   ; no: adelante, a 0x1D3E: cuenta
	ld (ix+003h),000h		;1d39   ; estado, a cero
	ret			;1d3d   ; fin de e_cae
e_cae_4:
	ld a,(ix+005h)		;1d3e   ; cuenta
	cp 00fh		;1d41   ; cuenta: 0x0F?
	jr nc,e_cae_5		;1d43   ; no: adelante, a 0x1D50: pone la marca: hay que quitarla
	ld a,(ix+000h)		;1d45   ; marcas
	xor 020h		;1d48   ; marcas, con los bits de 0x20 del reves
	ld (ix+000h),a		;1d4a   ; guarda marcas
	jp deja_flanco		;1d4d   ; deja libre el flanco que tenia
e_cae_5:
	set 2,(ix+000h)		;1d50   ; pone la marca: hay que quitarla
	call deja_flanco		;1d54   ; deja libre el flanco que tenia
	ld a,(08d68h)		;1d57   ; estado del heroe
	cp 004h		;1d5a   ; estado del heroe: por el suelo?
	ret nc			;1d5c   ; sale de e_cae si es mayor o igual (estado del heroe)
	bit 3,(ix+015h)		;1d5d   ; suelta un sable al caer?
	jr z,e_cae_6		;1d61   ; no: adelante, a 0x1D6F: tipo
	ld hl,06747h		;1d63   ; el sable que suelta el que cae
	ld iy,08e1dh		;1d66   ; la ficha de lo que tiran
	ld b,002h		;1d6a   ; cuantas se miran: 2
	jp suelta_algo		;1d6c   ; crea una ficha en un hueco de los que hay desde IY
e_cae_6:
	ld a,(ix+00bh)		;1d6f   ; tipo
	cp 00ah		;1d72   ; tipo: el del mosquete?
	ret nz			;1d74   ; sale de e_cae si no es igual (tipo)
	ld hl,06771h		;1d75   ; el mosquete que suelta el que cae
	ld iy,08e1dh		;1d78   ; la ficha de lo que tiran
	ld b,003h		;1d7c   ; cuantas se miran: 3
	call suelta_algo		;1d7e   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;1d81   ; sale de e_cae si suelta_algo vuelve con C
	set 1,(iy+000h)		;1d82   ; pone la marca: no se guarda al salir
	ld (iy+012h),010h		;1d86   ; altura sobre el suelo: 0x10
	ret			;1d8a   ; fin de e_cae
e_piensa:		; Lo que hacen todos los enemigos: acercarse, pegar y recibir
	bit 7,(ix+002h)		;1d8b   ; siempre con suelo?
	call nz,mira_al_heroe		;1d8f   ; se vuelve hacia el heroe
	ld a,(ix+003h)		;1d92   ; estado
	cp 004h		;1d95   ; estado: por el suelo?
	ret z			;1d97   ; sale de e_piensa si es igual (estado)
	ld iy,08d65h		;1d98   ; la ficha del heroe
	ld a,(iy+00ah)		;1d9c   ; postura
	cp 048h		;1d9f   ; postura: 0x48?
	ret nc			;1da1   ; sale de e_piensa si es mayor o igual (postura)
	call misma_linea_2		;1da2   ; lo mismo, si no se acaba de levantar
	ret nz			;1da5   ; sale de e_piensa si misma_linea_2 vuelve con NZ
	ld a,(ix+003h)		;1da6   ; estado
	or a			;1da9   ; estado: es cero?
	jr nz,e_piensa_1		;1daa   ; no: adelante, a 0x1DC5: postura
	ld a,(ix+015h)		;1dac   ; clase de enemigo
	and 0f0h		;1daf   ; clase de enemigo: solo los bits de 0xF0
	jr z,e_piensa_1		;1db1   ; si: adelante, a 0x1DC5: postura
	call azar		;1db3   ; un numero al azar en A
	and 003h		;1db6   ; numero al azar: solo los bits de 3
	jr nz,e_piensa_1		;1db8   ; no: adelante, a 0x1DC5: postura
	call mira_al_heroe		;1dba   ; se vuelve hacia el heroe
	ld (ix+003h),001h		;1dbd   ; estado: 1
	ld (ix+005h),000h		;1dc1   ; cuenta, a cero
e_piensa_1:
	ld a,(iy+00ah)		;1dc5   ; postura
	ld hl,066edh		;1dc8   ; lo que alcanza y donde pega cada postura del heroe
	call lee_golpe		;1dcb   ; de la tabla HL
	push bc			;1dce   ; guarda BC mientras llama a lee_golpe
	ld a,(ix+00ah)		;1dcf   ; postura
	ld hl,0678fh		;1dd2   ; lo que alcanza y donde pega cada postura de los enemigos
	call lee_golpe		;1dd5   ; de la tabla HL
	ld a,b			;1dd8   ; lo que alcanza, a A
	pop bc			;1dd9   ; BC otra vez: acarreo si se cortan a lo ancho
	ld c,a			;1dda   ; lo que alcanza, a C
	call se_tocan		;1ddb   ; acarreo si se cortan a lo ancho
	ret nc			;1dde   ; sale de e_piensa si se_tocan vuelve con NC
	call le_mira		;1ddf   ; acarreo si el heroe mira hacia el
	jr nc,e_piensa_6		;1de2   ; no: adelante, a 0x1E52: postura
	ld a,(iy+00ah)		;1de4   ; postura
	ld b,(ix+00ah)		;1de7   ; postura
	ld hl,066edh		;1dea   ; lo que alcanza y donde pega cada postura del heroe
	ld de,0678fh		;1ded   ; lo que alcanza y donde pega cada postura de los enemigos
	call golpe_entra		;1df0   ; acarreo si el golpe de uno entra por donde el otro no se cubre
	jr nc,e_piensa_6		;1df3   ; no: adelante, a 0x1E52: postura
	call deja_flanco		;1df5   ; deja libre el flanco que tenia
	ld a,(iy+003h)		;1df8   ; estado
	cp 003h		;1dfb   ; estado: agachado?
	jr nz,e_piensa_2		;1dfd   ; no: adelante, a 0x1E05: suma DE a los puntos y los escribe
	bit 0,(ix+015h)		;1dff   ; la puerta ya pasada, o se cubre?
	jr nz,e_piensa_3		;1e03   ; si: adelante, a 0x1E16: siempre con suelo
e_piensa_2:
	ld de,00001h		;1e05   ; los puntos: 1
	call suma_puntos		;1e08   ; suma DE a los puntos y los escribe
	dec (ix+014h)		;1e0b   ; golpes que le quedan, uno menos
	ld (ix+003h),004h		;1e0e   ; estado: 4
	ld (ix+005h),000h		;1e12   ; cuenta, a cero
e_piensa_3:
	bit 7,(ix+002h)		;1e16   ; siempre con suelo?
	jr nz,e_piensa_5		;1e1a   ; si: adelante, a 0x1E39: la puerta ya pasada, o se cubre
	ld (ix+009h),000h		;1e1c   ; velocidad en Y, a cero
	ld (ix+008h),010h		;1e20   ; velocidad en X: 0x10
	bit 2,(ix+001h)		;1e24   ; mira a la izquierda?
	jr nz,e_piensa_4		;1e28   ; si: adelante, a 0x1E2E: suma la velocidad a la posicion
	ld (ix+008h),0f0h		;1e2a   ; velocidad en X: 0xF0
e_piensa_4:
	call suma_velocidad		;1e2e   ; suma la velocidad a la posicion
	call mira_suelo		;1e31   ; A, que hay debajo de los pies
	bit 6,a		;1e34   ; bit 6 de con que ha topado?
	call z,vuelve_atras		;1e36   ; la posicion anterior vuelve a ser la buena
e_piensa_5:
	bit 0,(ix+015h)		;1e39   ; la puerta ya pasada, o se cubre?
	ret nz			;1e3d   ; si: sale de e_piensa
	ld a,(ix+012h)		;1e3e   ; altura sobre el suelo
	or a			;1e41   ; altura sobre el suelo: es cero?
	ret nz			;1e42   ; sale de e_piensa si no es cero: altura sobre el suelo
	ld (ix+008h),000h		;1e43   ; velocidad en X, a cero
	ld (ix+012h),010h		;1e47   ; altura sobre el suelo: 0x10
	ld (ix+009h),0f0h		;1e4b   ; velocidad en Y: 0xF0
	jp suma_velocidad		;1e4f   ; suma la velocidad a la posicion
e_piensa_6:
	ld a,(ix+00ah)		;1e52   ; postura
	ld hl,0678fh		;1e55   ; lo que alcanza y donde pega cada postura de los enemigos
	call lee_golpe		;1e58   ; de la tabla HL
	xor a			;1e5b   ; A a cero, para se vuelve hacia el heroe
	or b			;1e5c   ; A, junto con lo que alcanza
	jr nz,e_piensa_9		;1e5d   ; no: adelante, a 0x1E85: se vuelve hacia el heroe
	ld a,(ix+003h)		;1e5f   ; estado
	or a			;1e62   ; estado: es cero?
	ret nz			;1e63   ; sale de e_piensa si no es cero: estado
	call mira_al_heroe		;1e64   ; se vuelve hacia el heroe
	ld (ix+005h),000h		;1e67   ; cuenta, a cero
	ld a,(ix+007h)		;1e6b   ; cuenta propia
	or a			;1e6e   ; cuenta propia: es cero?
	jr z,e_piensa_8		;1e6f   ; si: adelante, a 0x1E75: estado
e_piensa_7:
	ld (ix+003h),a		;1e71   ; guarda estado
	ret			;1e74   ; fin de e_piensa
e_piensa_8:
	ld a,(iy+003h)		;1e75   ; estado
	dec a			;1e78   ; estado - 1
	cp 002h		;1e79   ; estado: saltando?
	jr z,e_piensa_7		;1e7b   ; si: atras, a 0x1E71: estado
	call azar		;1e7d   ; un numero al azar en A
	and 003h		;1e80   ; numero al azar: solo los bits de 3
	jp e_piensa_7		;1e82   ; atras, a 0x1E71: estado
e_piensa_9:
	call mira_al_heroe		;1e85   ; se vuelve hacia el heroe
	ld a,(ix+00ah)		;1e88   ; postura
	ld b,(iy+00ah)		;1e8b   ; postura
	ld hl,0678fh		;1e8e   ; lo que alcanza y donde pega cada postura de los enemigos
	ld de,066edh		;1e91   ; lo que alcanza y donde pega cada postura del heroe
	call golpe_entra		;1e94   ; acarreo si el golpe de uno entra por donde el otro no se cubre
	ret nc			;1e97   ; sale de e_piensa si golpe_entra vuelve con NC
	bit 6,(ix+015h)		;1e98   ; tumba de un golpe?
	jp z,hiere_al_heroe		;1e9c   ; no: un golpe al heroe
	ld (iy+003h),004h		;1e9f   ; estado: 4
	ld (iy+005h),000h		;1ea3   ; cuenta, a cero
	ret			;1ea7   ; fin de e_piensa
e_llega:		; Entra por un lado, y se queda
	ld a,(ix+007h)		;1ea8   ; cuenta propia
	or a			;1eab   ; cuenta propia: es cero?
	jr z,e_llega_1		;1eac   ; si: adelante, a 0x1EBE: marcas de lado y suelo
	dec (ix+007h)		;1eae   ; cuenta propia, uno menos
	call suma_velocidad		;1eb1   ; suma la velocidad a la posicion
	call mira_suelo		;1eb4   ; A, que hay debajo de los pies
	bit 6,a		;1eb7   ; bit 6 de con que ha topado?
	jr nz,e_llega_1		;1eb9   ; si: adelante, a 0x1EBE: marcas de lado y suelo
	call vuelve_atras		;1ebb   ; la posicion anterior vuelve a ser la buena
e_llega_1:
	ld a,(ix+001h)		;1ebe   ; marcas de lado y suelo
	xor 004h		;1ec1   ; marcas de lado y suelo, con los bits de 4 del reves
	ld (ix+001h),a		;1ec3   ; guarda marcas de lado y suelo
	ld a,000h		;1ec6   ; postura: 0
	call postura_y_lado		;1ec8   ; la postura A, o la siguiente si mira a la izquierda
	inc (ix+005h)		;1ecb   ; cuenta, uno mas
	ld a,(ix+005h)		;1ece   ; cuenta
	cp 014h		;1ed1   ; cuenta: 0x14?
	ret c			;1ed3   ; sale de e_llega si es menor (cuenta)
	ld (ix+003h),001h		;1ed4   ; estado: 1
	ld (ix+005h),000h		;1ed8   ; cuenta, a cero
	ld (ix+00ah),002h		;1edc   ; postura: 2
	ld hl,083d4h		;1ee0   ; la partitura: 0x83D4
	ld a,002h		;1ee3   ; en que canal: 2
	jp pon_canal		;1ee5   ; la partitura HL en el canal A
t_barril:		; El barril: rueda si le dan y tumba a quien pille
	set 1,(ix+000h)		;1ee8   ; pone la marca: no se guarda al salir
	ld a,(ix+003h)		;1eec   ; estado
	or a			;1eef   ; estado: es cero?
	jr nz,t_barril_1		;1ef0   ; no: adelante, a 0x1F2E: la ficha del heroe
	ld iy,08d65h		;1ef2   ; la ficha del heroe
	ld a,(iy+00ah)		;1ef6   ; postura
	cp 048h		;1ef9   ; postura: 0x48?
	ret nc			;1efb   ; sale de t_barril si es mayor o igual (postura)
	call misma_linea_2		;1efc   ; lo mismo, si no se acaba de levantar
	ret nz			;1eff   ; sale de t_barril si misma_linea_2 vuelve con NZ
	ld a,(iy+00ah)		;1f00   ; postura
	ld hl,066edh		;1f03   ; lo que alcanza y donde pega cada postura del heroe
	call lee_golpe		;1f06   ; de la tabla HL
	ld (096edh),bc		;1f09   ; guarda el golpe del que pega
	ld c,000h		;1f0d   ; lo que alcanza el primero: 0
	call se_tocan		;1f0f   ; acarreo si se cortan a lo ancho
	ret nc			;1f12   ; sale de t_barril si se_tocan vuelve con NC
	call le_mira		;1f13   ; acarreo si el heroe mira hacia el
	ret nc			;1f16   ; sale de t_barril si le_mira vuelve con NC
	ld a,(096eeh)		;1f17   ; el heroe esta pegando
	or a			;1f1a   ; el heroe esta pegando: es cero?
	ret z			;1f1b   ; sale de t_barril si es cero: el heroe esta pegando
	ld (ix+007h),003h		;1f1c   ; cuenta propia: 3
	ld (ix+008h),010h		;1f20   ; velocidad en X: 0x10
	bit 2,(iy+001h)		;1f24   ; mira a la izquierda?
	ret z			;1f28   ; no: sale de t_barril
	ld (ix+008h),0f0h		;1f29   ; velocidad en X: 0xF0
	ret			;1f2d   ; fin de t_barril
t_barril_1:
	ld iy,08d65h		;1f2e   ; la ficha del heroe
	ld b,009h		;1f32   ; 9 vueltas
t_barril_2:
	push bc			;1f34   ; guarda BC mientras llama a misma_linea_2 y se_tocan
	bit 7,(iy+000h)		;1f35   ; viva?
	jr z,t_barril_5		;1f39   ; no: adelante, a 0x1F71
	call misma_linea_2		;1f3b   ; lo mismo, si no se acaba de levantar
	jr nz,t_barril_5		;1f3e   ; no: adelante, a 0x1F71
	ld c,010h		;1f40   ; lo que alcanza el primero: 0x10
	ld b,000h		;1f42   ; lo que alcanza el segundo: 0
	call se_tocan		;1f44   ; acarreo si se cortan a lo ancho
	jr nc,t_barril_5		;1f47   ; no: adelante, a 0x1F71
	ld a,(iy+00bh)		;1f49   ; tipo
	cp 000h		;1f4c   ; tipo: el heroe?
	jr nz,t_barril_3		;1f4e   ; no: adelante, a 0x1F59: es enemigo
	ld a,(iy+00ah)		;1f50   ; postura
	cp 048h		;1f53   ; postura: 0x48?
	jr c,t_barril_4		;1f55   ; si: adelante, a 0x1F69: estado: 4
	jr t_barril_5		;1f57   ; adelante, a 0x1F71
t_barril_3:
	ld a,(iy+016h)		;1f59   ; es enemigo
	or a			;1f5c   ; es enemigo: es cero?
	jr z,t_barril_5		;1f5d   ; si: adelante, a 0x1F71
	ld a,(iy+003h)		;1f5f   ; estado
	cp 004h		;1f62   ; estado: por el suelo?
	jr z,t_barril_5		;1f64   ; si: adelante, a 0x1F71
	dec (iy+014h)		;1f66   ; golpes que le quedan, uno menos
t_barril_4:
	ld (iy+003h),004h		;1f69   ; estado: 4
	ld (iy+005h),000h		;1f6d   ; cuenta, a cero
t_barril_5:
	ld de,00017h		;1f71   ; 23: para sumarlo
	add iy,de		;1f74   ; IY, 23 mas: a lo que sigue
	pop bc			;1f76   ; BC otra vez, como en 0x1F34
	djnz t_barril_2		;1f77   ; repite desde 0x1F34, 9 vueltas: viva
	ret			;1f79   ; fin de t_barril
barril_se_rompe:		; El barril se hace trozos
	inc (ix+00ah)		;1f7a   ; postura, uno mas
	inc (ix+005h)		;1f7d   ; cuenta, uno mas
	ld a,(ix+005h)		;1f80   ; cuenta
	cp 003h		;1f83   ; cuenta: 3?
	ret c			;1f85   ; sale de barril_se_rompe si es menor (cuenta)
	set 2,(ix+000h)		;1f86   ; pone la marca: hay que quitarla
	ret			;1f8a   ; fin de barril_se_rompe
misma_linea_2:		; Lo mismo, si no se acaba de levantar
	ld a,(096cah)		;1f8b   ; cuadros de respiro al reaparecer
	or a			;1f8e   ; cuadros de respiro al reaparecer: es cero?
	jp z,misma_linea		;1f8f   ; si: Z si los pies de los dos estan a la misma altura
	ret			;1f92   ; fin de misma_linea_2
bajo_la_ventana:		; Acarreo si queda por encima de la ventana
	ld de,00000h		;1f93   ; puntos desde el borde de la ventana: 0
	call y_de_ventana		;1f96   ; HL, la Y del mundo que cae en DE dentro de la ventana
	ld e,(ix+00ch)		;1f99   ; Y
	ld d,(ix+00dh)		;1f9c   ; Y, byte alto
	or a			;1f9f   ; sin acarreo, para restar bien
	sbc hl,de		;1fa0   ; la Y en el nivel - DE
	ret			;1fa2   ; fin de bajo_la_ventana
solo_se_mueve:		; Se mueve sin mas
	jp suma_velocidad		;1fa3   ; suma la velocidad a la posicion
sable_cae:		; El sable que sale volando cae y parpadea
	ld a,(ix+012h)		;1fa6   ; altura sobre el suelo
	or a			;1fa9   ; altura sobre el suelo: es cero?
	jr z,sable_cae_1		;1faa   ; si: adelante, a 0x1FB8: marcas
	sub 008h		;1fac   ; altura sobre el suelo - 8
	ld (ix+012h),a		;1fae   ; guarda altura sobre el suelo
	ld (ix+009h),008h		;1fb1   ; velocidad en Y: 8
	jp suma_velocidad		;1fb5   ; suma la velocidad a la posicion
sable_cae_1:
	ld a,(ix+000h)		;1fb8   ; marcas
	xor 020h		;1fbb   ; marcas, con los bits de 0x20 del reves
	ld (ix+000h),a		;1fbd   ; guarda marcas
	inc (ix+005h)		;1fc0   ; cuenta, uno mas
	ld a,(ix+005h)		;1fc3   ; cuenta
	cp 00ah		;1fc6   ; cuenta: 0x0A?
	ret c			;1fc8   ; sale de sable_cae si es menor (cuenta)
	set 2,(ix+000h)		;1fc9   ; pone la marca: hay que quitarla
	ret			;1fcd   ; fin de sable_cae
t_sable:		; El sable del suelo: se coge, y da el arma
	ld iy,08d65h		;1fce   ; la ficha del heroe
	ld a,(iy+00ah)		;1fd2   ; postura
	cp 048h		;1fd5   ; postura: 0x48?
	ret nc			;1fd7   ; sale de t_sable si es mayor o igual (postura)
	ld a,(ix+003h)		;1fd8   ; estado
	cp 001h		;1fdb   ; estado: cayendo?
	jr nz,t_sable_1		;1fdd   ; no: adelante, a 0x1FFF: lo mismo, si no se acaba de levantar
	xor a			;1fdf   ; A a cero, para lo mismo, si no se acaba de levantar
	cp (ix+012h)		;1fe0   ; altura sobre el suelo
	ret nz			;1fe3   ; sale de t_sable si no es igual (altura sobre el suelo)
	call misma_linea_2		;1fe4   ; lo mismo, si no se acaba de levantar
	ret nz			;1fe7   ; sale de t_sable si misma_linea_2 vuelve con NZ
	ld bc,00000h		;1fe8   ; lo que alcanza el segundo 0, lo que alcanza el primero 0
	call se_tocan		;1feb   ; acarreo si se cortan a lo ancho
	ret nc			;1fee   ; sale de t_sable si se_tocan vuelve con NC
	set 2,(ix+000h)		;1fef   ; pone la marca: hay que quitarla
	ld (iy+013h),001h		;1ff3   ; arma, o flancos: 1
	ld hl,083eeh		;1ff7   ; la partitura: 0x83EE
	ld a,001h		;1ffa   ; en que canal: 1
	jp pon_canal		;1ffc   ; la partitura HL en el canal A
t_sable_1:
	call misma_linea_2		;1fff   ; lo mismo, si no se acaba de levantar
	ret nz			;2002   ; sale de t_sable si misma_linea_2 vuelve con NZ
	ld a,(iy+00ah)		;2003   ; postura
	ld hl,066edh		;2006   ; lo que alcanza y donde pega cada postura del heroe
	call lee_golpe		;2009   ; de la tabla HL
	cp 080h		;200c   ; donde pega: 0x80?
	ret z			;200e   ; sale de t_sable si es igual (de la tabla HL)
	ld (096edh),a		;200f   ; guarda el golpe del que pega
	ld c,000h		;2012   ; lo que alcanza el primero: 0
	call se_tocan		;2014   ; acarreo si se cortan a lo ancho
	ret nc			;2017   ; sale de t_sable si se_tocan vuelve con NC
	call le_mira		;2018   ; acarreo si el heroe mira hacia el
	jr nc,t_sable_2		;201b   ; no: adelante, a 0x204B: el golpe del que pega
	ld a,(iy+00ah)		;201d   ; postura
	ld b,(ix+00ah)		;2020   ; postura
	ld hl,066edh		;2023   ; lo que alcanza y donde pega cada postura del heroe
	ld de,067b7h		;2026   ; que arma da cada sable
	call golpe_entra		;2029   ; acarreo si el golpe de uno entra por donde el otro no se cubre
	jr nc,t_sable_2		;202c   ; no: adelante, a 0x204B: el golpe del que pega
	ld (ix+003h),001h		;202e   ; estado: 1
	ld hl,083b9h		;2032   ; la partitura: 0x83B9
	xor a			;2035   ; A a cero, para la partitura HL en el canal A
	call pon_canal		;2036   ; la partitura HL en el canal A
	ld (ix+005h),000h		;2039   ; cuenta, a cero
	ld (ix+008h),010h		;203d   ; velocidad en X: 0x10
	bit 2,(iy+001h)		;2041   ; mira a la izquierda?
	ret z			;2045   ; no: sale de t_sable
	ld (ix+008h),0f0h		;2046   ; velocidad en X: 0xF0
	ret			;204a   ; fin de t_sable
t_sable_2:
	ld a,(096edh)		;204b   ; el golpe del que pega
	or a			;204e   ; el golpe del que pega: es cero?
	ret nz			;204f   ; sale de t_sable si no es cero: el golpe del que pega
	ld (iy+003h),004h		;2050   ; estado: 4
	ld (iy+005h),000h		;2054   ; cuenta, a cero
	ld (ix+005h),000h		;2058   ; cuenta, a cero
	ld (ix+008h),000h		;205c   ; velocidad en X, a cero
	ld (ix+003h),001h		;2060   ; estado: 1
	ret			;2064   ; fin de t_sable
go_aparece:		; El letrero aparece
	ld de,00060h		;2065   ; puntos desde el borde de la ventana: 0x0060
	call x_de_ventana		;2068   ; HL, la X del mundo que cae en DE dentro de la ventana
	ld (08d8ah),hl		;206b   ; guarda Y de la flecha
	ld de,00028h		;206e   ; puntos desde el borde de la ventana: 0x0028
	call y_de_ventana		;2071   ; HL, la Y del mundo que cae en DE dentro de la ventana
	ld (08d88h),hl		;2074   ; guarda X de la flecha
	ld (ix+003h),001h		;2077   ; estado: 1
	ld iy,08e79h		;207b   ; la ficha del letrero
	ld hl,06789h		;207f   ; el letrero GO!
	call crea_ficha		;2082   ; llena la ficha IY con los datos de HL
	ld hl,(08e85h)		;2085   ; Y del letrero
	ld de,0000ch		;2088   ; 12: para restarlo
	or a			;208b   ; sin acarreo, para restar bien
	sbc hl,de		;208c   ; Y del letrero - 12: para restarlo
	ld (08e85h),hl		;208e   ; guarda Y del letrero
	ld a,001h		;2091   ; en que canal: 1
	ld hl,0839ch		;2093   ; la partitura: 0x839C
	jp pon_canal		;2096   ; la partitura HL en el canal A
go_baja:		; Baja siete pasos
	ld a,(ix+005h)		;2099   ; cuenta
	cp 007h		;209c   ; cuenta: 7?
	jr c,go_baja_1		;209e   ; si: adelante, a 0x20A9: cuenta, uno mas
	ld (ix+003h),002h		;20a0   ; estado: 2
	ld (ix+009h),0f8h		;20a4   ; velocidad en Y: 0xF8
	ret			;20a8   ; fin de go_baja
go_baja_1:
	inc (ix+005h)		;20a9   ; cuenta, uno mas
	inc (ix+007h)		;20ac   ; cuenta propia, uno mas
	ld (ix+009h),008h		;20af   ; velocidad en Y: 8
	jp suma_velocidad		;20b3   ; suma la velocidad a la posicion
go_se_va:		; Sube y desaparece
	inc (ix+005h)		;20b6   ; cuenta, uno mas
	ld a,(ix+005h)		;20b9   ; cuenta
	cp 014h		;20bc   ; cuenta: 0x14?
	ret c			;20be   ; sale de go_se_va si es menor (cuenta)
	dec (ix+007h)		;20bf   ; cuenta propia, uno menos
	jp nz,suma_velocidad		;20c2   ; no: suma la velocidad a la posicion
	jp al_titulo		;20c5   ; deja la partida y vuelve al titulo
t_bala:		; La bala de un enemigo
	ld a,(ix+003h)		;20c8   ; estado
	or a			;20cb   ; estado: es cero?
	ret nz			;20cc   ; sale de t_bala si no es cero: estado
	ld iy,08d65h		;20cd   ; la ficha del heroe
	ld a,(iy+00ah)		;20d1   ; postura
	cp 048h		;20d4   ; postura: 0x48?
	ret nc			;20d6   ; sale de t_bala si es mayor o igual (postura)
	call misma_linea_2		;20d7   ; lo mismo, si no se acaba de levantar
	ret nz			;20da   ; sale de t_bala si misma_linea_2 vuelve con NZ
	ld a,(iy+00ah)		;20db   ; postura
	ld hl,066edh		;20de   ; lo que alcanza y donde pega cada postura del heroe
	call lee_golpe		;20e1   ; de la tabla HL
	cp 040h		;20e4   ; donde pega: 0x40?
	ret z			;20e6   ; sale de t_bala si es igual (de la tabla HL)
	ld c,000h		;20e7   ; lo que alcanza el primero: 0
	call se_tocan		;20e9   ; acarreo si se cortan a lo ancho
	ret nc			;20ec   ; sale de t_bala si se_tocan vuelve con NC
	ld (ix+003h),001h		;20ed   ; estado: 1
	ld (ix+005h),000h		;20f1   ; cuenta, a cero
	ld hl,(08d73h)		;20f5   ; la X del heroe
	ld de,00008h		;20f8   ; 8: para sumarlo
	add hl,de			;20fb   ; la X del heroe + 8: para sumarlo
	ld (ix+00eh),l		;20fc   ; guarda X
	ld (ix+00fh),h		;20ff   ; guarda X, byte alto
	ld (ix+008h),000h		;2102   ; velocidad en X, a cero
	ld (ix+009h),008h		;2106   ; velocidad en Y: 8
	call suma_velocidad		;210a   ; suma la velocidad a la posicion
	ld (iy+003h),004h		;210d   ; estado: 4
	ld (iy+005h),000h		;2111   ; cuenta, a cero
	ret			;2115   ; fin de t_bala
bala_estalla:		; La bala ha dado
	ld (ix+00ah),002h		;2116   ; postura: 2
	inc (ix+005h)		;211a   ; cuenta, uno mas
	ld a,(ix+005h)		;211d   ; cuenta
	cp 002h		;2120   ; cuenta: 2?
	ret c			;2122   ; sale de bala_estalla si es menor (cuenta)
	set 2,(ix+000h)		;2123   ; pone la marca: hay que quitarla
	ret			;2127   ; fin de bala_estalla
t_bala_heroe:		; La bala del heroe: busca a quien darle
	ld a,(ix+003h)		;2128   ; estado
	or a			;212b   ; estado: es cero?
	ret nz			;212c   ; sale de t_bala_heroe si no es cero: estado
	ld iy,08d93h		;212d   ; las siete fichas de los enemigos
	ld b,009h		;2131   ; 9 vueltas
t_bala_heroe_1:
	push bc			;2133   ; guarda BC mientras llama a misma_linea_2 y se_tocan
	bit 7,(iy+000h)		;2134   ; viva?
	jr z,t_bala_heroe_2		;2138   ; no: adelante, a 0x2185
	ld a,(iy+016h)		;213a   ; es enemigo
	or a			;213d   ; es enemigo: es cero?
	jr z,t_bala_heroe_2		;213e   ; si: adelante, a 0x2185
	ld a,(iy+003h)		;2140   ; estado
	cp 004h		;2143   ; estado: por el suelo?
	jr z,t_bala_heroe_2		;2145   ; si: adelante, a 0x2185
	call misma_linea_2		;2147   ; lo mismo, si no se acaba de levantar
	jr nz,t_bala_heroe_2		;214a   ; no: adelante, a 0x2185
	ld bc,00000h		;214c   ; lo que alcanza el segundo 0, lo que alcanza el primero 0
	call se_tocan		;214f   ; acarreo si se cortan a lo ancho
	jr nc,t_bala_heroe_2		;2152   ; no: adelante, a 0x2185
	ld (ix+003h),001h		;2154   ; estado: 1
	ld (ix+005h),000h		;2158   ; cuenta, a cero
	ld l,(iy+00eh)		;215c   ; X
	ld h,(iy+00fh)		;215f   ; X, byte alto
	ld de,00008h		;2162   ; 8: para sumarlo
	add hl,de			;2165   ; HL + 8: para sumarlo
	ld (ix+00eh),l		;2166   ; guarda X
	ld (ix+00fh),h		;2169   ; guarda X, byte alto
	ld (ix+008h),000h		;216c   ; velocidad en X, a cero
	ld (ix+009h),008h		;2170   ; velocidad en Y: 8
	call suma_velocidad		;2174   ; suma la velocidad a la posicion
	ld (iy+014h),0ffh		;2177   ; golpes que le quedan: 0xFF
	ld (iy+003h),004h		;217b   ; estado: 4
	ld (iy+005h),000h		;217f   ; cuenta, a cero
	pop bc			;2183   ; BC otra vez, como en 0x2133
	ret			;2184   ; fin de t_bala_heroe
t_bala_heroe_2:
	ld de,00017h		;2185   ; 23: para sumarlo
	add iy,de		;2188   ; IY, 23 mas: a lo que sigue
	pop bc			;218a   ; saca BC, que se guardo antes de llegar aqui
	djnz t_bala_heroe_1		;218b   ; repite desde 0x2133, 9 vueltas: viva
	ret			;218d   ; fin de t_bala_heroe
t_mosquete:		; El mosquete del suelo: se coge, y da tres tiros
	ld iy,08d65h		;218e   ; la ficha del heroe
	ld a,(iy+00ah)		;2192   ; postura
	cp 048h		;2195   ; postura: 0x48?
	ret nc			;2197   ; sale de t_mosquete si es mayor o igual (postura)
	xor a			;2198   ; A a cero, para lo mismo, si no se acaba de levantar
	cp (ix+012h)		;2199   ; altura sobre el suelo
	ret nz			;219c   ; sale de t_mosquete si no es igual (altura sobre el suelo)
	call misma_linea_2		;219d   ; lo mismo, si no se acaba de levantar
	ret nz			;21a0   ; sale de t_mosquete si misma_linea_2 vuelve con NZ
	ld bc,00000h		;21a1   ; lo que alcanza el segundo 0, lo que alcanza el primero 0
	call se_tocan		;21a4   ; acarreo si se cortan a lo ancho
	ret nc			;21a7   ; sale de t_mosquete si se_tocan vuelve con NC
	set 2,(ix+000h)		;21a8   ; pone la marca: hay que quitarla
	ld (iy+013h),002h		;21ac   ; arma, o flancos: 2
	xor a			;21b0   ; A a cero, para tiros que lleva el mosquete
	ld (096efh),a		;21b1   ; guarda tiros que lleva el mosquete
	ld hl,083eeh		;21b4   ; la partitura: 0x83EE
	ld a,001h		;21b7   ; en que canal: 1
	jp pon_canal		;21b9   ; la partitura HL en el canal A
barca_se_mece:		; La barca, arriba y abajo
	inc (ix+005h)		;21bc   ; cuenta, uno mas
	ld a,(ix+005h)		;21bf   ; cuenta
	cp 008h		;21c2   ; cuenta: 8?
	jr nc,barca_se_mece_1		;21c4   ; no: adelante, a 0x21CD: velocidad en X:
	ld (ix+008h),008h		;21c6   ; velocidad en X: 8
	jp suma_velocidad		;21ca   ; suma la velocidad a la posicion
barca_se_mece_1:
	cp 00fh		;21cd   ; cuenta: 0x0F?
	jr nc,barca_se_mece_2		;21cf   ; no: adelante, a 0x21D8: cuenta, a cero
	ld (ix+008h),0f8h		;21d1   ; velocidad en X: 0xF8
	jp suma_velocidad		;21d5   ; suma la velocidad a la posicion
barca_se_mece_2:
	ld (ix+005h),000h		;21d8   ; cuenta, a cero
	ret			;21dc   ; fin de barca_se_mece
barca_sale:		; La barca se aleja con el heroe
	ld (ix+00ah),001h		;21dd   ; postura: 1
	inc (ix+005h)		;21e1   ; cuenta, uno mas
	ld a,(ix+005h)		;21e4   ; cuenta
	cp 032h		;21e7   ; cuenta: 0x32?
	jr c,barca_sale_1		;21e9   ; si: adelante, a 0x21F5: velocidad en X: 8
	ld (ix+003h),002h		;21eb   ; estado: 2
	ld a,007h		;21ef   ; 7, para estado del heroe
	ld (08d68h),a		;21f1   ; guarda estado del heroe
	ret			;21f4   ; fin de barca_sale
barca_sale_1:
	ld (ix+008h),008h		;21f5   ; velocidad en X: 8
	jp suma_velocidad		;21f9   ; suma la velocidad a la posicion
barca_fin:		; Fin de la primera parte: al titulo
	jp al_titulo		;21fc   ; deja la partida y vuelve al titulo
t_barca:		; La barca del final: acaba la primera parte
	set 3,(ix+000h)		;21ff   ; pone la marca: se queda donde estaba
	ld a,(ix+003h)		;2203   ; estado
	or a			;2206   ; estado: es cero?
	ret nz			;2207   ; sale de t_barca si no es cero: estado
	ld iy,08d65h		;2208   ; la ficha del heroe
	ld a,(iy+003h)		;220c   ; estado
	cp 004h		;220f   ; estado: por el suelo?
	ret z			;2211   ; sale de t_barca si es igual (estado)
	xor a			;2212   ; A a cero, para lo mismo, si no se acaba de levantar
	or (iy+012h)		;2213   ; altura sobre el suelo
	ret z			;2216   ; sale de t_barca si es cero: altura sobre el suelo
	call misma_linea_2		;2217   ; lo mismo, si no se acaba de levantar
	ret nz			;221a   ; sale de t_barca si misma_linea_2 vuelve con NZ
	ld bc,00000h		;221b   ; lo que alcanza el segundo 0, lo que alcanza el primero 0
L_221E:
	call se_tocan		;221e   ; acarreo si se cortan a lo ancho
	ret nc			;2221   ; sale de t_barca si se_tocan vuelve con NC
	ld (ix+003h),001h		;2222   ; estado: 1
	ld (ix+005h),000h		;2226   ; cuenta, a cero
	ld a,006h		;222a   ; 6, para estado del heroe
	ld (08d68h),a		;222c   ; guarda estado del heroe
	ret			;222f   ; fin de t_barca
t_cofre:		; El cofre: 20 de energia
	ld iy,08d65h		;2230   ; la ficha del heroe
	ld a,(iy+00ah)		;2234   ; postura
	cp 048h		;2237   ; postura: 0x48?
	ret nc			;2239   ; sale de t_cofre si es mayor o igual (postura)
	call misma_linea_2		;223a   ; lo mismo, si no se acaba de levantar
	ret nz			;223d   ; sale de t_cofre si misma_linea_2 vuelve con NZ
	ld bc,00000h		;223e   ; lo que alcanza el segundo 0, lo que alcanza el primero 0
	call se_tocan		;2241   ; acarreo si se cortan a lo ancho
	ret nc			;2244   ; sale de t_cofre si se_tocan vuelve con NC
	set 2,(ix+000h)		;2245   ; pone la marca: hay que quitarla
	ld hl,0836ah		;2249   ; la partitura: 0x836A
	ld a,001h		;224c   ; en que canal: 1
	call pon_canal		;224e   ; la partitura HL en el canal A
	ld a,(096f2h)		;2251   ; la energia
	cp 046h		;2254   ; la energia: 0x46?
	ld a,063h		;2256   ; la energia: 0x63
	jp nc,pon_energia		;2258   ; no: pone A de energia y la escribe
	ld a,(096f2h)		;225b   ; la energia
	add a,014h		;225e   ; la energia + 0x14
	jp pon_energia		;2260   ; pone A de energia y la escribe
nada:		; Un ret: no hace nada
	ret			;2263   ; nada que hacer aqui
canon_dispara:		; El canon retrocede y suelta la explosion
	inc (ix+00ah)		;2264   ; postura, uno mas
	inc (ix+005h)		;2267   ; cuenta, uno mas
	ld a,(ix+005h)		;226a   ; cuenta
	cp 004h		;226d   ; cuenta: 4?
	ret nz			;226f   ; sale de canon_dispara si no es igual (cuenta)
	ld (ix+003h),000h		;2270   ; estado, a cero
	ld (ix+00ah),000h		;2274   ; postura, a cero
	ld hl,06777h		;2278   ; la explosion donde da el canon
	ld iy,08e90h		;227b   ; la ficha del humo
	ld b,001h		;227f   ; cuantas se miran: 1
	call suelta_algo		;2281   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;2284   ; sale de canon_dispara si suelta_algo vuelve con C
	set 1,(iy+000h)		;2285   ; pone la marca: no se guarda al salir
	ld l,(ix+00ch)		;2289   ; Y
	ld h,(ix+00dh)		;228c   ; Y, byte alto
	ld (iy+00ch),l		;228f   ; guarda Y
	ld (iy+00dh),h		;2292   ; guarda Y, byte alto
	ld hl,(08d73h)		;2295   ; la X del heroe
	ld (iy+00eh),l		;2298   ; guarda X
	ld (iy+00fh),h		;229b   ; guarda X, byte alto
	ret			;229e   ; fin de canon_dispara
t_canon:		; El canon de ruedas: dispara si el heroe esta en su linea
	xor a			;229f   ; A a cero, para acarreo segun a que lado esta el heroe
	cp (ix+003h)		;22a0   ; estado
	ret nz			;22a3   ; sale de t_canon si no es igual (estado)
	call lado_del_heroe		;22a4   ; acarreo segun a que lado esta el heroe
	ret nc			;22a7   ; sale de t_canon si lado_del_heroe vuelve con NC
	ld de,00030h		;22a8   ; 48: para restarlo
	or a			;22ab   ; sin acarreo, para restar bien
	sbc hl,de		;22ac   ; HL - 48: para restarlo
	ret c			;22ae   ; sale de t_canon si hay acarreo
	ld iy,08e90h		;22af   ; la ficha del humo
	ld b,001h		;22b3   ; cuantas se miran: 1
	ld a,012h		;22b5   ; tipo: la explosion
	call hay_uno_asi		;22b7   ; acarreo si no hay ninguno de ese tipo
	ret nc			;22ba   ; sale de t_canon si hay_uno_asi vuelve con NC
	ld iy,08d65h		;22bb   ; la ficha del heroe
	ld a,(iy+00ah)		;22bf   ; postura
	cp 048h		;22c2   ; postura: 0x48?
	ret nc			;22c4   ; sale de t_canon si es mayor o igual (postura)
	call misma_linea_2		;22c5   ; lo mismo, si no se acaba de levantar
	ret nz			;22c8   ; sale de t_canon si misma_linea_2 vuelve con NZ
	ld (ix+003h),001h		;22c9   ; estado: 1
	ld (ix+005h),000h		;22cd   ; cuenta, a cero
	ret			;22d1   ; fin de t_canon
humo:		; El humo del canon
	xor a			;22d2   ; A a cero, y sin acarreo
	or (ix+005h)		;22d3   ; cuenta
	jr nz,humo_1		;22d6   ; no: adelante, a 0x22E0: postura, uno mas
	ld hl,083d4h		;22d8   ; la partitura: 0x83D4
	ld a,002h		;22db   ; en que canal: 2
	call pon_canal		;22dd   ; la partitura HL en el canal A
humo_1:
	inc (ix+00ah)		;22e0   ; postura, uno mas
	inc (ix+005h)		;22e3   ; cuenta, uno mas
	ld a,(ix+005h)		;22e6   ; cuenta
	cp 003h		;22e9   ; cuenta: 3?
	ret c			;22eb   ; sale de humo si es menor (cuenta)
	set 2,(ix+000h)		;22ec   ; pone la marca: hay que quitarla
	ret			;22f0   ; fin de humo
t_explosion:		; La explosion del canon tumba al heroe
	ld iy,08d65h		;22f1   ; la ficha del heroe
	ld a,(iy+00ah)		;22f5   ; postura
	cp 048h		;22f8   ; postura: 0x48?
	ret nc			;22fa   ; sale de t_explosion si es mayor o igual (postura)
	call misma_linea_2		;22fb   ; lo mismo, si no se acaba de levantar
	ret nz			;22fe   ; sale de t_explosion si misma_linea_2 vuelve con NZ
	ld bc,00010h		;22ff   ; lo que alcanza el segundo 0, lo que alcanza el primero 16
	call se_tocan		;2302   ; acarreo si se cortan a lo ancho
	ret nc			;2305   ; sale de t_explosion si se_tocan vuelve con NC
	ld (iy+003h),004h		;2306   ; estado: 4
	ld (iy+005h),000h		;230a   ; cuenta, a cero
	ret			;230e   ; fin de t_explosion
nada_2:		; Un ret: no hace nada
	ret			;230f   ; nada que hacer aqui
chica_anda:		; La chica anda sola unos pasos
	ld a,(ix+005h)		;2310   ; cuenta
	cp 006h		;2313   ; cuenta: 6?
	ret nc			;2315   ; sale de chica_anda si es mayor o igual (cuenta)
	inc (ix+005h)		;2316   ; cuenta, uno mas
	ld a,001h		;2319   ; hacia donde: 1
	call anda_hacia		;231b   ; velocidad segun los bits del mando, y mira hacia ese lado
	ret			;231e   ; fin de chica_anda
t_chica:		; La chica atada: espera a que caigan sus guardianes
	set 3,(ix+000h)		;231f   ; pone la marca: se queda donde estaba
	ld a,(096e9h)		;2323   ; el paso esta cerrado
	or a			;2326   ; el paso esta cerrado: es cero?
	ret nz			;2327   ; sale de t_chica si no es cero: el paso esta cerrado
	ld (ix+003h),001h		;2328   ; estado: 1
	ret			;232c   ; fin de t_chica
chica_se_va:		; Libre, corre hacia la izquierda
	set 1,(ix+000h)		;232d   ; pone la marca: no se guarda al salir
	ld iy,066d7h		;2331   ; las posturas de andar
	call anima_y_anda		;2335   ; sigue una animacion
	ld (ix+008h),0f8h		;2338   ; velocidad en X: 0xF8
	jp suma_velocidad		;233c   ; suma la velocidad a la posicion
t_chica_libre:		; Da energia al heroe mientras la toca
	call cierra_el_paso		;233f   ; no se puede seguir hasta acabar con este
	ld iy,08d65h		;2342   ; la ficha del heroe
	ld a,(iy+00ah)		;2346   ; postura
	cp 048h		;2349   ; postura: 0x48?
	ret nc			;234b   ; sale de t_chica_libre si es mayor o igual (postura)
	call misma_linea_2		;234c   ; lo mismo, si no se acaba de levantar
	ret nz			;234f   ; sale de t_chica_libre si misma_linea_2 vuelve con NZ
	ld bc,00000h		;2350   ; lo que alcanza el segundo 0, lo que alcanza el primero 0
	call se_tocan		;2353   ; acarreo si se cortan a lo ancho
	ret nc			;2356   ; sale de t_chica_libre si se_tocan vuelve con NC
	ld hl,0836ah		;2357   ; la partitura: 0x836A
	ld a,001h		;235a   ; en que canal: 1
	call pon_canal		;235c   ; la partitura HL en el canal A
	ld a,(096f2h)		;235f   ; la energia
	cp 05fh		;2362   ; la energia: 0x5F?
	ld a,063h		;2364   ; la energia: 0x63
	jp nc,pon_energia		;2366   ; no: pone A de energia y la escribe
	ld a,(096f2h)		;2369   ; la energia
	inc a			;236c   ; la energia + 1
	jp pon_energia		;236d   ; pone A de energia y la escribe
chica_salta:		; Va dando saltos
	set 1,(ix+000h)		;2370   ; pone la marca: no se guarda al salir
	ld a,(ix+005h)		;2374   ; cuenta
	or a			;2377   ; cuenta: es cero?
	jr nz,chica_salta_1		;2378   ; no: adelante, a 0x237D: cuenta
	call mira_al_heroe		;237a   ; se vuelve hacia el heroe
chica_salta_1:
	ld b,0f8h		;237d
	ld a,(ix+005h)		;237f   ; cuenta
	cp 002h		;2382   ; cuenta: 2?
	jr c,chica_salta_2		;2384   ; si: adelante, a 0x23A3: velocidad en X:
	ld b,008h		;2386
	cp 005h		;2388   ; cuenta: 5?
	jr c,chica_salta_2		;238a   ; si: adelante, a 0x23A3: velocidad en X:
	ld (ix+008h),000h		;238c   ; velocidad en X, a cero
	cp 007h		;2390   ; cuenta: 7?
	jr c,chica_salta_3		;2392   ; si: adelante, a 0x23B2: velocidad en Y
	ld (ix+00bh),012h		;2394   ; tipo: 0x12
	ld (ix+005h),000h		;2398   ; cuenta, a cero
	ld (ix+009h),0f0h		;239c   ; velocidad en Y: 0xF0
	jp suma_velocidad		;23a0   ; suma la velocidad a la posicion
chica_salta_2:
	ld (ix+008h),010h		;23a3   ; velocidad en X: 0x10
	bit 2,(ix+001h)		;23a7   ; mira a la izquierda?
	jp z,chica_salta_3		;23ab   ; no: adelante, a 0x23B2: velocidad en Y
	ld (ix+008h),0f0h		;23ae   ; velocidad en X: 0xF0
chica_salta_3:
	ld (ix+009h),b		;23b2   ; guarda velocidad en Y
	inc (ix+005h)		;23b5   ; cuenta, uno mas
	jp suma_velocidad		;23b8   ; suma la velocidad a la posicion
e_entra:		; La primera vez, cierra el paso; luego, a pensar
	call cierra_el_paso		;23bb   ; no se puede seguir hasta acabar con este
	bit 3,(ix+001h)		;23be   ; ya ha empezado?
	jr nz,e_entra_1		;23c2   ; si: adelante, a 0x23CD
	set 3,(ix+001h)		;23c4   ; pone la marca: ya ha empezado
	set 7,(ix+002h)		;23c8   ; pone la marca: siempre con suelo
	ret			;23cc   ; fin de e_entra
e_entra_1:
	pop af			;23cd   ; saca A y banderas, que se guardo antes de llegar aqui
	jp e_piensa		;23ce   ; lo que hacen todos los enemigos
clase_1:		; El soldado: aguanta 5 golpes y ataca a menudo
	ld (ix+014h),005h		;23d1   ; golpes que le quedan: 5
	ld (ix+016h),003h		;23d5   ; es enemigo: 3
	ld (ix+007h),000h		;23d9   ; cuenta propia, a cero
	ret			;23dd   ; fin de clase_1
t_soldado:		; El soldado corriente
	call e_entra		;23de   ; la primera vez, cierra el paso
	call clase_1		;23e1   ; el soldado
	jp e_piensa		;23e4   ; lo que hacen todos los enemigos
clase_2:		; El fuerte: 15 golpes, y pega por cinco
	ld (ix+014h),00fh		;23e7   ; golpes que le quedan: 0x0F
	ld (ix+016h),014h		;23eb   ; es enemigo: 0x14
	ld (ix+007h),001h		;23ef   ; cuenta propia: 1
	set 2,(ix+015h)		;23f3   ; pone la marca: pega por cuatro mas
	set 0,(ix+015h)		;23f7   ; pone la marca: la puerta ya pasada, o se cubre
	ret			;23fb   ; fin de clase_2
t_fuerte:		; El fuerte
	call e_entra		;23fc   ; la primera vez, cierra el paso
	call clase_2		;23ff   ; el fuerte
	jp e_piensa		;2402   ; lo que hacen todos los enemigos
clase_3:		; El de las bombas: 10 golpes
	ld (ix+014h),00ah		;2405   ; golpes que le quedan: 0x0A
	ld (ix+016h),032h		;2409   ; es enemigo: 0x32
	ld (ix+007h),001h		;240d   ; cuenta propia: 1
	set 4,(ix+015h)		;2411   ; pone la marca: tira bombas o barriles
	set 0,(ix+015h)		;2415   ; pone la marca: la puerta ya pasada, o se cubre
	ret			;2419   ; fin de clase_3
t_bombardero:		; El que tira bombas
	call e_entra		;241a   ; la primera vez, cierra el paso
	call clase_3		;241d   ; el de las bombas
	jp e_piensa		;2420   ; lo que hacen todos los enemigos
clase_4:		; El del mosquete: 10 golpes
	ld (ix+014h),00ah		;2423   ; golpes que le quedan: 0x0A
	ld (ix+016h),00ah		;2427   ; es enemigo: 0x0A
	ld (ix+007h),001h		;242b   ; cuenta propia: 1
	set 5,(ix+015h)		;242f   ; pone la marca: dispara
	set 0,(ix+015h)		;2433   ; pone la marca: la puerta ya pasada, o se cubre
	ret			;2437   ; fin de clase_4
t_mosquetero:		; El del mosquete
	call e_entra		;2438   ; la primera vez, cierra el paso
	call clase_4		;243b   ; el del mosquete
	jp e_piensa		;243e   ; lo que hacen todos los enemigos
clase_5:		; El que tira sables: 10 golpes
	ld (ix+014h),00ah		;2441   ; golpes que le quedan: 0x0A
	ld (ix+016h),014h		;2445   ; es enemigo: 0x14
	ld (ix+007h),001h		;2449   ; cuenta propia: 1
	set 7,(ix+015h)		;244d   ; pone la marca: tira sables
	set 0,(ix+015h)		;2451   ; pone la marca: la puerta ya pasada, o se cubre
	ret			;2455   ; fin de clase_5
t_tira_sables:		; El que tira sables
	call e_entra		;2456   ; la primera vez, cierra el paso
	call clase_5		;2459   ; el que tira sables
	jp e_piensa		;245c   ; lo que hacen todos los enemigos
clase_6:		; El duro: 15 golpes, y pega por tres
	ld (ix+014h),00fh		;245f   ; golpes que le quedan: 0x0F
	ld (ix+016h),003h		;2463   ; es enemigo: 3
	ld (ix+007h),000h		;2467   ; cuenta propia, a cero
	set 1,(ix+015h)		;246b   ; pone la marca: pega por dos mas
	ret			;246f   ; fin de clase_6
t_duro:		; El duro
	call e_entra		;2470   ; la primera vez, cierra el paso
	call clase_6		;2473   ; el duro
	jp e_piensa		;2476   ; lo que hacen todos los enemigos
clase_7:		; El espadachin: 10 golpes, y de un tajo tumba
	ld (ix+014h),00ah		;2479   ; golpes que le quedan: 0x0A
	ld (ix+016h),00ah		;247d   ; es enemigo: 0x0A
	ld (ix+007h),001h		;2481   ; cuenta propia: 1
	set 6,(ix+015h)		;2485   ; pone la marca: tumba de un golpe
	set 0,(ix+015h)		;2489   ; pone la marca: la puerta ya pasada, o se cubre
	ret			;248d   ; fin de clase_7
t_espadachin:		; El del sable
	call e_entra		;248e   ; la primera vez, cierra el paso
	call clase_7		;2491   ; el espadachin
	jp e_piensa		;2494   ; lo que hacen todos los enemigos
clase_8:		; El jefe: 20 golpes, tira barriles, pega por cinco y al caer suelta un sable
	ld (ix+014h),014h		;2497   ; golpes que le quedan: 0x14
	ld (ix+016h),014h		;249b   ; es enemigo: 0x14
	ld (ix+007h),001h		;249f   ; cuenta propia: 1
	ld a,01dh		;24a3   ; 0x1D, para clase de enemigo
	ld (ix+015h),a		;24a5   ; guarda clase de enemigo
	ret			;24a8   ; fin de clase_8
t_jefe:		; El jefe
	call e_entra		;24a9   ; la primera vez, cierra el paso
	call clase_8		;24ac   ; el jefe
	jp e_piensa		;24af   ; lo que hacen todos los enemigos
letras_salen:		; Las letras del titulo, a su sitio
	ld (ix+003h),001h		;24b2   ; estado: 1
	ld iy,08e79h		;24b6   ; la ficha del letrero
	ld hl,06789h		;24ba   ; el letrero GO!
	call crea_ficha		;24bd   ; llena la ficha IY con los datos de HL
	ld hl,(08e85h)		;24c0   ; Y del letrero
	ld de,0000ch		;24c3   ; 12: para restarlo
	or a			;24c6   ; sin acarreo, para restar bien
	sbc hl,de		;24c7   ; Y del letrero - 12: para restarlo
	ld (08e85h),hl		;24c9   ; guarda Y del letrero
	ret			;24cc   ; fin de letras_salen
espera_fuego:		; En el titulo: con el fuego, empieza la partida
	ld a,001h		;24cd   ; 1, para cuenta del letrero
	ld (08e7eh),a		;24cf   ; guarda cuenta del letrero
	ld a,(ix+005h)		;24d2   ; cuenta
	cp 0ffh		;24d5   ; es 0xFF? (cuenta)
	jr z,espera_fuego_1		;24d7   ; si: adelante, a 0x24E3: cuenta propia, uno menos
	ld a,(08c4eh)		;24d9   ; las teclas de ahora
	bit 4,a		;24dc   ; disparo?
	ret z			;24de   ; sale de espera_fuego si es cero: las teclas de ahora
	ld (ix+005h),0ffh		;24df   ; cuenta: 0xFF
espera_fuego_1:
	dec (ix+007h)		;24e3   ; cuenta propia, uno menos
	jp nz,suma_velocidad		;24e6   ; no: suma la velocidad a la posicion
	ld a,001h		;24e9   ; 1, para si se juega, o el titulo
	ld (096c9h),a		;24eb   ; guarda si se juega, o el titulo
	jp otra_partida		;24ee   ; aqui se vuelve al acabar
t_letra:		; Las letras de CORSARIOS, que suben y bajan
	set 5,(ix+000h)		;24f1   ; pone la marca: no se pinta
	ld a,(08e7eh)		;24f5   ; cuenta del letrero
	or a			;24f8   ; cuenta del letrero: es cero?
	jr z,t_letra_1		;24f9   ; si: adelante, a 0x24FF: ya ha empezado
	res 5,(ix+000h)		;24fb   ; quita la marca: no se pinta
t_letra_1:
	bit 3,(ix+001h)		;24ff   ; ya ha empezado?
	jr nz,t_letra_2		;2503   ; si: adelante, a 0x2510: la curva de las letras
	set 3,(ix+001h)		;2505   ; pone la marca: ya ha empezado
	ld iy,067e5h		;2509   ; por donde empieza la curva cada letra del titulo, y su dibujo
	call busca_su_letra		;250d   ; que letra es, segun donde nacio
t_letra_2:
	ld iy,06810h		;2510   ; la curva de las letras
	jp sigue_la_curva		;2514   ; un paso de la tabla IY
al_son:		; Las letras saltan con el volumen de cada canal
	ld hl,02622h		;2517   ; altura de las letras, por el volumen del canal A
	ld b,009h		;251a   ; 9 vueltas
	ld de,00005h		;251c   ; 5: para sumarlo
al_son_1:
	ld (hl),000h		;251f   ; 0, en altura de las letras, por el volumen del canal A
	add hl,de			;2521   ; altura de las letras + 5: para sumarlo
	djnz al_son_1		;2522   ; repite desde 0x251F, 9 vueltas: volumen del canal A
	ld a,(08cd6h)		;2524   ; volumen del canal A
	add a,a			;2527   ; x 2: volumen del canal A
	neg		;2528   ; volumen del canal A + volumen del canal A, con el signo cambiado
	ld c,a			;252a   ; volumen del canal A + volumen del canal A, a C
	ld a,(08cf0h)		;252b   ; volumen del canal B
	add a,a			;252e   ; x 2: volumen del canal B
	neg		;252f   ; volumen del canal B + volumen del canal B, con el signo cambiado
	ld b,a			;2531   ; volumen del canal B + volumen del canal B, a B
	ld a,(08d0ah)		;2532   ; volumen del canal C
	add a,a			;2535   ; x 2: volumen del canal C
	neg		;2536   ; volumen del canal C + volumen del canal C, con el signo cambiado
	ld e,a			;2538   ; volumen del canal C + volumen del canal C, a E
	ld a,c			;2539   ; volumen del canal A + volumen del canal A, a A
	ld (02622h),a		;253a   ; guarda altura de las letras, por el volumen del canal A
	ld a,b			;253d   ; volumen del canal B + volumen del canal B, a A
	ld (02627h),a		;253e   ; guarda altura de las letras, por el volumen del canal B
	ld a,e			;2541   ; volumen del canal C + volumen del canal C, a A
	ld (0262ch),a		;2542   ; guarda altura de las letras, por el volumen del canal C
	ld a,c			;2545   ; volumen del canal A + volumen del canal A, a A
	ld (02631h),a		;2546   ; guarda altura de otra letra, canal A
	ld a,b			;2549   ; volumen del canal B + volumen del canal B, a A
	ld (02636h),a		;254a   ; guarda altura de otra letra, canal B
	ld a,e			;254d   ; volumen del canal C + volumen del canal C, a A
	ld (0263bh),a		;254e   ; guarda altura de otra letra, canal C
	ld a,c			;2551   ; volumen del canal A + volumen del canal A, a A
	ld (02640h),a		;2552   ; guarda altura de otra letra mas, canal A
	ld a,b			;2555   ; volumen del canal B + volumen del canal B, a A
	ld (02645h),a		;2556   ; guarda altura de otra letra mas, canal B
	ld a,e			;2559   ; volumen del canal C + volumen del canal C, a A
	ld (0264ah),a		;255a   ; guarda altura de otra letra mas, canal C
	ret			;255d   ; fin de al_son
sigue_la_curva:		; Un paso de la tabla IY
	ld c,(iy+000h)		;255e   ; de la curva: velocidad en Y
	inc iy		;2561   ; IY al byte siguiente: cuenta
	ld b,(ix+005h)		;2563   ; cuenta
	xor a			;2566   ; A a cero, y sin acarreo
	or b			;2567   ; A, junto con cuenta
	jr z,sigue_la_curva_2		;2568   ; si: adelante, a 0x2571: cuenta, uno mas
	ld de,00003h		;256a   ; 3: para sumarlo
sigue_la_curva_1:
	add iy,de		;256d   ; IY, 3 mas: a lo que sigue
	djnz sigue_la_curva_1		;256f   ; repite desde 0x256D, B vueltas: cuenta, uno mas
sigue_la_curva_2:
	inc (ix+005h)		;2571   ; cuenta, uno mas
	ld a,c			;2574   ; de la curva: velocidad en Y, a A
	cp (ix+005h)		;2575   ; cuenta
	jr nc,sigue_la_curva_3		;2578   ; no: adelante, a 0x257E: de la curva: velocidad en Y
	ld (ix+005h),000h		;257a   ; cuenta, a cero
sigue_la_curva_3:
	ld a,(iy+000h)		;257e   ; de la curva: velocidad en Y
	ld (ix+009h),a		;2581   ; guarda velocidad en Y
	ld a,(iy+001h)		;2584   ; de la curva: velocidad en X
	ld (ix+008h),a		;2587   ; guarda velocidad en X
	ld a,(iy+002h)		;258a   ; de la curva: altura
	ld (ix+012h),a		;258d   ; guarda altura sobre el suelo
	jp suma_velocidad		;2590   ; suma la velocidad a la posicion
busca_su_letra:		; Que letra es, segun donde nacio
	ld a,0ffh		;2593
	cp (iy+000h)		;2595   ; por donde empieza
	ret z			;2598   ; sale de busca_su_letra si es igual (por donde empieza)
	ld l,(iy+001h)		;2599   ; la Y de esta letra
	ld h,(iy+002h)		;259c   ; la Y, byte alto
	ld e,(ix+00ch)		;259f   ; Y
	ld d,(ix+00dh)		;25a2   ; Y, byte alto
	or a			;25a5   ; sin acarreo, para restar bien
	sbc hl,de		;25a6   ; HL - DE
	jr nz,busca_su_letra_1		;25a8   ; no: adelante, a 0x25C8
	ld l,(iy+003h)		;25aa   ; la X de esta letra
	ld h,(iy+004h)		;25ad   ; la X, byte alto
	ld e,(ix+00eh)		;25b0   ; X
	ld d,(ix+00fh)		;25b3   ; X, byte alto
	or a			;25b6   ; sin acarreo, para restar bien
	sbc hl,de		;25b7   ; HL - DE
	jr nz,busca_su_letra_1		;25b9   ; no: adelante, a 0x25C8
	ld a,(iy+000h)		;25bb   ; por donde empieza
	ld (ix+005h),a		;25be   ; guarda cuenta
	ld a,(iy+005h)		;25c1   ; su dibujo
	ld (ix+00ah),a		;25c4   ; guarda postura
	ret			;25c7   ; fin de busca_su_letra
busca_su_letra_1:
	ld de,00006h		;25c8   ; 6: para sumarlo
	add iy,de		;25cb   ; IY, 6 mas: a lo que sigue
	jr busca_su_letra		;25cd   ; que letra es, segun donde nacio

; ----------------------------------------------------------------------
; DATOS dibujos: Los dibujos de los personajes: cuatro puntos por byte, tinta
;   en los bits altos y mascara en los bajos; y las partes de las figuras
;   compuestas
;   0x25cf..0x56d9  (12554 bytes)
DATA_dibujos:
	defb 080h,02fh,050h,0d4h,025h,0f8h,002h,000h,031h,051h,0f0h,002h,000h,031h,051h,0e8h	; 25cf  ./P.%...1Q...1Q.
	defb 002h,000h,087h,052h,0e0h,002h,000h,015h,052h,0d8h,002h,000h,0a3h,051h,0d0h,002h	; 25df  ...R....R....Q..
	defb 000h,031h,051h,0c8h,002h,000h,031h,051h,080h,02fh,050h,0fch,025h,0f8h,002h,000h	; 25ef  .1Q...1Q./P.%...
	defb 031h,051h,0f0h,002h,000h,031h,051h,0e8h,002h,000h,0ddh,053h,0e0h,002h,000h,06bh	; 25ff  1Q...1Q....S...k
	defb 053h,0d8h,002h,000h,0f9h,052h,0d0h,002h,000h,031h,051h,0c8h,002h,000h,031h,051h	; 260f  S....R...1Q...1Q
	defb 089h,022h,026h,000h,000h,000h,075h,056h,000h,006h,000h,0a7h,056h,000h,00ch,000h	; 261f  ."&...uV....V...
	defb 0dfh,055h,000h,012h,000h,011h,056h,000h,018h,000h,043h,056h,000h,01eh,000h,0dfh	; 262f  .U....V...CV....
	defb 055h,000h,024h,000h,0adh,055h,000h,02ah,000h,0a7h,056h,000h,030h,000h,011h,056h	; 263f  U.$..U.*..V.0..V
	defb 082h,052h,026h,000h,000h,000h,0efh,02ah,014h,000h,000h,0bbh,02fh,082h,05fh,026h	; 264f  .R&....*..../._&
	defb 000h,000h,000h,0efh,02ah,014h,000h,000h,035h,030h,082h,06ch,026h,000h,000h,000h	; 265f  ....*...50.l&...
	defb 0efh,02ah,014h,000h,000h,0afh,030h,082h,079h,026h,000h,000h,0fch,0cdh,02ch,014h	; 266f  .*....0.y&....,.
	defb 000h,000h,0bbh,02fh,082h,086h,026h,000h,000h,000h,059h,033h,000h,006h,0fch,04bh	; 267f  .../..&...Y3...K
	defb 034h,082h,093h,026h,008h,000h,000h,0efh,02ah,01ch,000h,000h,029h,031h,082h,0a0h	; 268f  4..&....*...)1..
	defb 026h,008h,000h,0fch,0cdh,02ch,01ch,000h,000h,029h,031h,082h,0adh,026h,008h,000h	; 269f  &....,...)1..&..
	defb 000h,0efh,02ah,01ch,000h,0fch,073h,031h,082h,0bah,026h,000h,000h,000h,0efh,02ah	; 26af  ..*...s1..&....*
	defb 014h,000h,000h,0dfh,032h,082h,0c7h,026h,000h,000h,000h,0efh,02ah,014h,0feh,0fch	; 26bf  ....2..&....*...
	defb 0edh,031h,082h,0d4h,026h,0f4h,000h,000h,00bh,02ch,014h,000h,000h,0bbh,02fh,082h	; 26cf  .1..&....,..../.
	defb 0e1h,026h,0f4h,000h,000h,00bh,02ch,014h,000h,000h,035h,030h,082h,0eeh,026h,0f4h	; 26df  .&....,...50..&.
	defb 000h,000h,00bh,02ch,014h,000h,000h,0afh,030h,083h,0fbh,026h,000h,00ah,0f6h,0adh	; 26ef  ...,....0..&....
	defb 034h,000h,000h,0fch,0cdh,02ch,014h,000h,000h,0bbh,02fh,082h,00dh,027h,0fch,000h	; 26ff  4....,..../..'..
	defb 000h,00bh,02ch,01ch,000h,000h,029h,031h,082h,01ah,027h,0fch,000h,000h,00bh,02ch	; 270f  ..,...)1..'....,
	defb 01ch,000h,0fch,073h,031h,082h,027h,027h,0f4h,000h,000h,00bh,02ch,014h,000h,000h	; 271f  ...s1.''....,...
	defb 0dfh,032h,082h,034h,027h,0f4h,000h,000h,00bh,02ch,014h,0feh,0fch,0edh,031h,082h	; 272f  .2.4'....,....1.
	defb 041h,027h,000h,000h,0feh,069h,02bh,014h,000h,000h,0bbh,02fh,082h,04eh,027h,000h	; 273f  A'...i+..../.N'.
	defb 000h,0feh,069h,02bh,014h,000h,000h,035h,030h,082h,05bh,027h,000h,000h,0feh,069h	; 274f  ..i+...50.['...i
	defb 02bh,014h,000h,000h,0afh,030h,082h,068h,027h,008h,000h,0feh,069h,02bh,01ch,000h	; 275f  +....0.h'...i+..
	defb 000h,029h,031h,082h,075h,027h,008h,000h,0feh,069h,02bh,01ch,000h,0fch,073h,031h	; 276f  .)1.u'...i+...s1
	defb 082h,082h,027h,000h,000h,0feh,069h,02bh,014h,000h,000h,0dfh,032h,082h,08fh,027h	; 277f  ..'...i+....2..'
	defb 000h,000h,0feh,069h,02bh,014h,0feh,0fch,0edh,031h,081h,09ch,027h,018h,000h,0f8h	; 278f  ...i+....1..'...
	defb 0d9h,02eh,082h,0a4h,027h,0f8h,000h,000h,0dfh,034h,010h,002h,000h,0c5h,036h,082h	; 279f  ....'....4....6.
	defb 0b1h,027h,0f8h,000h,000h,0dfh,034h,010h,002h,002h,057h,037h,082h,0beh,027h,0f8h	; 27af  .'....4...W7..'.
	defb 000h,000h,0dfh,034h,010h,002h,000h,0b9h,037h,082h,0cbh,027h,0f8h,000h,000h,0a1h	; 27bf  ...4....7..'....
	defb 035h,010h,002h,000h,0b9h,037h,082h,0d8h,027h,000h,000h,000h,0dfh,034h,018h,000h	; 27cf  5....7..'....4..
	defb 000h,04bh,038h,082h,0e5h,027h,000h,000h,000h,0dfh,034h,018h,000h,0feh,0cdh,038h	; 27df  .K8..'....4....8
	defb 082h,0f2h,027h,010h,000h,000h,063h,036h,010h,004h,0fah,06fh,039h,082h,0ffh,027h	; 27ef  ..'...c6...o9..'
	defb 0f8h,000h,000h,001h,03ah,010h,002h,002h,0c5h,036h,082h,00ch,028h,0f8h,000h,000h	; 27ff  ....:....6..(...
	defb 001h,03ah,010h,002h,004h,057h,037h,082h,019h,028h,0f8h,000h,000h,001h,03ah,010h	; 280f  .:...W7..(....:.
	defb 002h,002h,0b9h,037h,082h,026h,028h,0f8h,002h,0fch,0f3h,03ah,010h,002h,002h,0c5h	; 281f  ...7.&(....:....
	defb 036h,082h,033h,028h,0f8h,000h,000h,015h,03ch,010h,000h,002h,0c5h,036h,082h,040h	; 282f  6.3(....<....6.@
	defb 028h,0f8h,000h,000h,0cdh,03eh,010h,000h,000h,0c5h,036h,082h,04dh,028h,0f8h,000h	; 283f  (....>....6.M(..
	defb 000h,0cdh,03eh,010h,001h,001h,057h,037h,082h,05ah,028h,0f8h,000h,000h,0cdh,03eh	; 284f  ..>...W7.Z(....>
	defb 010h,000h,000h,0b9h,037h,082h,067h,028h,0f8h,000h,000h,05fh,03fh,010h,002h,000h	; 285f  ....7.g(..._?...
	defb 0b9h,037h,082h,074h,028h,0f8h,000h,000h,021h,040h,010h,000h,000h,0b9h,037h,082h	; 286f  .7.t(...!@....7.
	defb 081h,028h,0f8h,000h,000h,0d7h,03ch,010h,002h,002h,0c5h,036h,082h,08eh,028h,0f8h	; 287f  .(....<....6..(.
	defb 000h,000h,0d7h,03ch,010h,002h,004h,057h,037h,082h,09bh,028h,0f8h,000h,000h,0d7h	; 288f  ...<...W7..(....
	defb 03ch,010h,002h,002h,0b9h,037h,082h,0a8h,028h,0f8h,000h,000h,0c9h,03dh,010h,002h	; 289f  <....7..(....=..
	defb 002h,0b9h,037h,082h,0b5h,028h,0f8h,000h,000h,079h,041h,010h,002h,000h,0c5h,036h	; 28af  ..7..(...yA....6
	defb 082h,0c2h,028h,0f8h,000h,000h,079h,041h,010h,003h,001h,057h,037h,082h,0cfh,028h	; 28bf  ..(...yA...W7..(
	defb 0f8h,000h,000h,079h,041h,010h,002h,000h,0b9h,037h,082h,0dch,028h,0f8h,000h,000h	; 28cf  ...yA....7..(...
	defb 03bh,042h,010h,002h,002h,0b9h,037h,082h,0e9h,028h,0f8h,000h,000h,02dh,043h,010h	; 28df  ;B....7..(...-C.
	defb 000h,002h,0b9h,037h,082h,0f6h,028h,0f8h,000h,000h,011h,045h,010h,003h,0ffh,0c5h	; 28ef  ...7..(....E....
	defb 036h,082h,003h,029h,0f8h,000h,000h,011h,045h,010h,003h,001h,057h,037h,082h,010h	; 28ff  6..)....E...W7..
	defb 029h,0f8h,000h,000h,011h,045h,010h,003h,0ffh,0b9h,037h,083h,01dh,029h,0f8h,00eh	; 290f  )....E....7..)..
	defb 0f8h,0d3h,045h,0f8h,002h,0fch,0efh,043h,010h,002h,002h,0b9h,037h,082h,02fh,029h	; 291f  ..E....C....7./)
	defb 000h,000h,000h,011h,045h,018h,000h,000h,04bh,038h,083h,03ch,029h,000h,010h,0f8h	; 292f  ....E...K8.<)...
	defb 0d3h,045h,000h,004h,0fch,0efh,043h,018h,002h,002h,04bh,038h,082h,04eh,029h,010h	; 293f  .E....C...K8.N).
	defb 000h,000h,0f5h,045h,010h,006h,0fah,06fh,039h,082h,05bh,029h,0f8h,000h,000h,087h	; 294f  ...E...o9.[)....
	defb 046h,010h,002h,000h,0c5h,036h,082h,068h,029h,0f8h,000h,000h,087h,046h,010h,002h	; 295f  F....6.h)....F..
	defb 002h,057h,037h,082h,075h,029h,0f8h,000h,000h,087h,046h,010h,002h,000h,0b9h,037h	; 296f  .W7.u)....F....7
	defb 083h,082h,029h,000h,00ch,0f6h,0adh,034h,0f8h,002h,0fch,00bh,048h,010h,002h,000h	; 297f  ..)....4....H...
	defb 0b9h,037h,082h,094h,029h,0f8h,0feh,002h,049h,047h,010h,002h,000h,0c5h,036h,081h	; 298f  .7..)...IG....6.
	defb 0a1h,029h,0f8h,000h,000h,0bbh,03eh,081h,0a9h,029h,0f0h,000h,000h,083h,04dh,08ch	; 299f  .)....>..)....M.
	defb 0b1h,029h,000h,000h,000h,00dh,050h,010h,000h,000h,00dh,050h,020h,000h,000h,00dh	; 29af  .)....P....P ...
	defb 050h,004h,002h,000h,00dh,050h,014h,002h,000h,00dh,050h,024h,002h,000h,00dh,050h	; 29bf  P....P....P$...P
	defb 008h,004h,000h,00dh,050h,018h,004h,000h,00dh,050h,028h,004h,000h,00dh,050h,00ch	; 29cf  ....P....P(...P.
	defb 006h,000h,00dh,050h,01ch,006h,000h,00dh,050h,02ch,006h,000h,00dh,050h,082h,0f0h	; 29df  ...P....P,...P..
	defb 029h,000h,002h,002h,077h,04eh,008h,000h,000h,0e5h,04dh,082h,0fdh,029h,000h,002h	; 29ef  )...wN....M..)..
	defb 002h,077h,0ceh,008h,000h,000h,0e5h,04dh,086h,00ah,02ah,000h,000h,000h,053h,0cbh	; 29ff  .w.....M..*...S.
	defb 000h,002h,000h,075h,04bh,000h,004h,000h,075h,04bh,000h,006h,000h,075h,04bh,000h	; 2a0f  ...uK...uK...uK.
	defb 008h,000h,075h,04bh,000h,00ah,000h,053h,04bh,0f0h,004h,000h,0efh,02ah,087h,00ah	; 2a1f  ..uK...SK....*..
	defb 02ah,081h,033h,02ah,008h,000h,000h,0fdh,048h,081h,03bh,02ah,010h,000h,000h,0ffh	; 2a2f  *.3*....H.;*....
	defb 049h,082h,043h,02ah,008h,000h,000h,089h,0ceh,000h,0fch,0fch,0f5h,040h,082h,050h	; 2a3f  I.C*.........@.P
	defb 02ah,008h,000h,000h,089h,0ceh,008h,0fch,0fch,037h,041h,082h,05dh,02ah,008h,000h	; 2a4f  *........7A.]*..
	defb 000h,089h,0ceh,000h,0fch,0fch,0f5h,040h,081h,06ah,02ah,008h,000h,000h,089h,0ceh	; 2a5f  .......@.j*.....
	defb 089h,078h,02ah,08fh,078h,02ah,084h,078h,02ah,014h,000h,000h,0f5h,040h,014h,004h	; 2a6f  .x*.x*.x*....@..
	defb 004h,037h,041h,008h,004h,004h,0f5h,040h,00ah,001h,001h,037h,041h,010h,0fbh,0fbh	; 2a7f  .7A....@...7A...
	defb 0f5h,040h,010h,009h,009h,037h,041h,0fah,006h,006h,037h,041h,0fch,0feh,0feh,0f5h	; 2a8f  .@...7A...7A....
	defb 040h,002h,002h,002h,037h,041h,0eeh,008h,008h,0f5h,040h,0f1h,0fbh,0fbh,037h,041h	; 2a9f  @...7A....@...7A
	defb 0eeh,000h,000h,0f5h,040h,0f4h,003h,003h,037h,041h,0eah,004h,004h,0f5h,040h,0e4h	; 2aaf  ....@...7A....@.
	defb 000h,000h,037h,041h,083h,0c6h,02ah,008h,000h,000h,097h,04bh,018h,000h,000h,0f9h	; 2abf  ..7A..*....K....
	defb 04bh,0f8h,000h,0f8h,0ffh,0cch,082h,0d8h,02ah,008h,000h,000h,097h,04bh,018h,000h	; 2acf  K.......*....K..
	defb 002h,05bh,04ch,082h,0e5h,02ah,008h,000h,000h,097h,04bh,018h,000h,000h,09dh,04ch	; 2adf  .[L..*....K....L
	defb 006h,014h,000h,000h,000h,016h,0d2h,008h,000h,000h,000h,078h,0f0h,084h,000h,000h	; 2aef  ...........x....
	defb 000h,078h,087h,008h,000h,000h,001h,0f0h,078h,008h,000h,000h,00dh,0a5h,02dh,000h	; 2aff  .x......x.....-.
	defb 000h,005h,0c3h,05ah,0b4h,008h,000h,05ah,0d2h,00fh,096h,008h,000h,034h,03ch,03ch	; 2b0f  ...Z...Z.....4<<
	defb 0e1h,000h,000h,007h,0b4h,096h,087h,000h,000h,03ch,0d2h,0a5h,0e1h,000h,001h,0f0h	; 2b1f  .........<......
	defb 0c3h,087h,00fh,006h,001h,03ch,0e1h,03ch,03ch,02dh,012h,0c3h,096h,087h,04bh,078h	; 2b2f  .....<.<<-....Kx
	defb 034h,0c3h,03ch,0b4h,0d2h,078h,034h,00fh,03ch,0b4h,096h,03ch,007h,0e1h,0b4h,069h	; 2b3f  4.<..x4.<..<...i
	defb 03ch,00fh,034h,0e1h,087h,0e1h,003h,0f0h,034h,0e1h,03ch,0c2h,034h,0e1h,012h,0c3h	; 2b4f  <.4.....4.<.4...
	defb 03ch,084h,012h,0c2h,001h,01eh,04bh,00ch,001h,00ch,008h,014h,000h,000h,000h,016h	; 2b5f  <.....K.........
	defb 0d2h,008h,000h,000h,000h,000h,000h,078h,0f0h,084h,000h,000h,000h,000h,000h,078h	; 2b6f  .......x.......x
	defb 087h,008h,000h,000h,000h,000h,001h,0f0h,078h,008h,000h,000h,000h,000h,00dh,0a5h	; 2b7f  ........x.......
	defb 02dh,000h,000h,000h,000h,005h,0c3h,05ah,0b4h,008h,000h,000h,000h,05ah,0d2h,00fh	; 2b8f  -......Z.....Z..
	defb 096h,008h,000h,000h,000h,007h,03ch,03ch,0e1h,000h,000h,000h,000h,03ch,0b4h,096h	; 2b9f  ......<<.....<..
	defb 086h,000h,000h,000h,001h,0f0h,0d2h,0a5h,0e1h,000h,000h,000h,012h,0f0h,0c3h,087h	; 2baf  ................
	defb 00fh,000h,000h,000h,003h,078h,0e1h,03ch,03ch,008h,000h,001h,012h,0a5h,0f0h,0c3h	; 2bbf  .....x.<<.......
	defb 078h,008h,000h,012h,034h,0c3h,0f0h,03ch,00fh,00fh,00fh,03ch,034h,00fh,078h,00fh	; 2bcf  x...4..<...<4.x.
	defb 0f0h,0f0h,0f0h,0f0h,078h,0d2h,00fh,0d2h,087h,0c3h,03ch,078h,078h,0d2h,0d2h,0c3h	; 2bdf  ....x.....<xx...
	defb 0f0h,0b4h,00bh,034h,034h,01eh,0d2h,0f0h,00fh,03ch,008h,012h,012h,0c3h,01eh,0c3h	; 2bef  ...44....<......
	defb 01eh,0c3h,000h,001h,001h,00fh,00fh,00fh,00fh,00ch,000h,000h,006h,020h,000h,006h	; 2bff  ............. ..
	defb 000h,000h,000h,000h,000h,069h,008h,000h,000h,000h,000h,034h,084h,000h,000h,000h	; 2c0f  .....i.....4....
	defb 000h,034h,0c2h,000h,000h,000h,000h,012h,0e1h,000h,000h,000h,000h,001h,0e1h,000h	; 2c1f  .4..............
	defb 000h,000h,000h,001h,0f0h,008h,000h,000h,000h,001h,0f0h,008h,000h,000h,000h,000h	; 2c2f  ................
	defb 078h,008h,000h,000h,000h,000h,078h,008h,000h,000h,000h,000h,078h,008h,000h,000h	; 2c3f  x.....x.....x...
	defb 000h,000h,078h,009h,00dh,000h,000h,000h,034h,096h,0d2h,008h,000h,000h,034h,0b4h	; 2c4f  ..x.....4.....4.
	defb 0f0h,084h,000h,000h,034h,0b4h,087h,008h,000h,000h,012h,0b4h,078h,008h,000h,000h	; 2c5f  ....4.......x...
	defb 01eh,0a5h,02dh,000h,000h,005h,0d2h,096h,0b4h,008h,000h,05ah,0d2h,087h,096h,008h	; 2c6f  ..-........Z....
	defb 000h,034h,01eh,0b4h,0e1h,000h,000h,003h,096h,096h,086h,000h,000h,03ch,087h,00fh	; 2c7f  .4...........<..
	defb 0e1h,000h,001h,0f0h,078h,0e1h,00fh,003h,001h,03ch,00fh,00fh,078h,02dh,012h,0c3h	; 2c8f  ....x....<..x-..
	defb 096h,096h,0c3h,078h,034h,0c3h,03ch,0b4h,0d2h,078h,034h,00fh,03ch,0b4h,096h,03ch	; 2c9f  ...x4.<..x4.<..<
	defb 003h,0e1h,0b4h,069h,03ch,00fh,034h,0e1h,087h,0e1h,003h,0f0h,034h,0e1h,03ch,0c2h	; 2caf  ...i<.4.....4.<.
	defb 034h,0e1h,012h,0c3h,03ch,084h,012h,0c2h,001h,01eh,04bh,008h,001h,00ch,00ah,014h	; 2cbf  4...<.....K.....
	defb 000h,000h,000h,000h,03ch,0c3h,000h,000h,000h,000h,000h,000h,000h,001h,0f0h,0f0h	; 2ccf  ....<...........
	defb 008h,000h,000h,000h,000h,000h,000h,012h,03ch,0f0h,008h,000h,000h,000h,000h,000h	; 2cdf  ........<.......
	defb 004h,034h,0f0h,0e1h,000h,000h,000h,00ch,000h,000h,04bh,034h,0f0h,0c2h,000h,000h	; 2cef  .4........K4....
	defb 001h,0c2h,000h,00eh,034h,03ch,0f0h,00ch,000h,000h,01eh,0e1h,001h,0e1h,003h,0c3h	; 2cff  ....4<..........
	defb 04bh,0c3h,007h,003h,0b4h,0e1h,012h,0e1h,01eh,096h,0f0h,0b4h,078h,03ch,0d2h,0c2h	; 2d0f  K...........x<..
	defb 003h,0c3h,0c3h,078h,0f0h,078h,0b4h,0f0h,0c3h,00ch,034h,03ch,0e1h,0f0h,0e1h,078h	; 2d1f  ...x.x....4<...x
	defb 078h,0f0h,084h,000h,069h,078h,0d2h,0f0h,0e1h,0f0h,078h,0d2h,008h,000h,0d2h,0b4h	; 2d2f  x...ix....x.....
	defb 0d2h,0f0h,0f0h,069h,00fh,00dh,000h,000h,0f0h,0d2h,0d2h,0f0h,0f0h,086h,000h,000h	; 2d3f  ...i............
	defb 000h,000h,0f0h,0d2h,0b4h,0f0h,0f0h,069h,000h,000h,000h,000h,0f0h,0b4h,0b4h,0f0h	; 2d4f  .......i........
	defb 0e1h,006h,000h,000h,000h,000h,04bh,01ah,0b4h,0f0h,0c2h,000h,000h,000h,000h,000h	; 2d5f  ......K.........
	defb 000h,001h,0b4h,0f0h,084h,000h,000h,000h,000h,000h,000h,001h,0b4h,0f0h,008h,000h	; 2d6f  ................
	defb 000h,000h,000h,000h,000h,000h,03ch,0c3h,000h,000h,000h,000h,000h,000h,000h,001h	; 2d7f  ......<.........
	defb 0c3h,00eh,000h,000h,000h,000h,000h,000h,008h,028h,000h,034h,0c3h,000h,04ah,000h	; 2d8f  .........(.4..J.
	defb 000h,000h,002h,078h,03ch,008h,025h,000h,000h,000h,025h,0d2h,0e1h,084h,03ch,008h	; 2d9f  ...x<.%...%...<.
	defb 000h,000h,012h,02dh,0f0h,0c3h,0e1h,000h,000h,000h,001h,025h,03ch,096h,0c2h,000h	; 2daf  ...-.......%<...
	defb 000h,000h,000h,078h,0a5h,085h,00ch,000h,000h,000h,000h,034h,0d2h,00dh,004h,000h	; 2dbf  ...x.......4....
	defb 000h,000h,000h,003h,0f0h,05ah,04bh,000h,000h,000h,000h,034h,0c3h,05ah,0f0h,00eh	; 2dcf  .....ZK....4.Z..
	defb 000h,000h,000h,01eh,087h,04bh,0d2h,0e1h,00ch,000h,001h,0c3h,078h,05ah,096h,0d2h	; 2ddf  .....K......xZ..
	defb 0c3h,000h,000h,03ch,078h,0b4h,0c3h,0b4h,03ch,008h,003h,0c3h,087h,05ah,0c2h,00bh	; 2def  ...<x...<....Z..
	defb 078h,084h,034h,0e1h,0b4h,0d2h,0e1h,001h,0f0h,0c2h,078h,0e1h,078h,0f0h,0e1h,001h	; 2dff  x.4.......x.x...
	defb 087h,0c2h,04bh,0c3h,0a5h,0f0h,0f0h,008h,008h,04ah,0f0h,00ch,05ah,0f0h,0f0h,008h	; 2e0f  ..K......J..Z...
	defb 000h,004h,0f0h,0c2h,025h,078h,0c3h,008h,000h,000h,078h,0e1h,003h,0b4h,03ch,084h	; 2e1f  ....%x....x...<.
	defb 000h,000h,016h,0d2h,008h,00fh,0f0h,0c3h,000h,000h,001h,03ch,084h,034h,0f0h,0f0h	; 2e2f  ...........<.4..
	defb 00ch,000h,000h,012h,0c2h,034h,0f0h,0b4h,0c2h,000h,000h,012h,0e1h,034h,0d2h,078h	; 2e3f  .....4.......4.x
	defb 0e1h,000h,000h,001h,0e1h,012h,0f0h,078h,0f0h,008h,000h,001h,0c2h,001h,0f0h,03ch	; 2e4f  .......x.......<
	defb 0f0h,084h,000h,001h,084h,001h,0f0h,00bh,0d2h,0c2h,000h,000h,008h,001h,0f0h,008h	; 2e5f  ................
	defb 03ch,0c2h,000h,000h,000h,001h,0f0h,008h,03ch,0c2h,000h,000h,000h,001h,0f0h,009h	; 2e6f  <.......<.......
	defb 0d2h,084h,000h,000h,000h,001h,078h,01ah,0e1h,008h,000h,000h,000h,01ah,0f0h,03ch	; 2e7f  ......x........<
	defb 0f0h,084h,000h,000h,001h,0b4h,0f0h,03ch,0f0h,008h,000h,000h,001h,0d2h,0e1h,003h	; 2e8f  .......<........
	defb 0f0h,008h,000h,000h,012h,0e1h,04ah,034h,02dh,000h,000h,000h,034h,0f0h,084h,078h	; 2e9f  ......J4-...4..x
	defb 00ah,000h,000h,000h,016h,0f0h,009h,0f0h,084h,000h,000h,000h,069h,0e1h,001h,0f0h	; 2eaf  ............i...
	defb 0c3h,000h,000h,001h,0f0h,00eh,001h,0c3h,0f0h,008h,000h,001h,0f0h,0c3h,000h,00ch	; 2ebf  ................
	defb 00fh,000h,000h,001h,0b4h,0f0h,008h,000h,000h,000h,00eh,010h,012h,0f0h,00eh,000h	; 2ecf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0f0h,069h,008h,000h,000h	; 2edf  ............i...
	defb 000h,000h,002h,000h,000h,000h,000h,000h,012h,0c3h,0f0h,084h,000h,000h,000h,000h	; 2eef  ................
	defb 025h,007h,00bh,008h,000h,000h,034h,096h,0f0h,04ah,000h,001h,00eh,000h,034h,078h	; 2eff  %.....4..J....4x
	defb 0b4h,087h,000h,000h,034h,01ah,0e1h,0e1h,00fh,016h,0e1h,009h,05ah,0b4h,0c3h,03ch	; 2f0f  ....4.......Z..<
	defb 00bh,000h,025h,007h,0d2h,0f0h,0f0h,03ch,0d2h,096h,0e1h,0d2h,03ch,0d2h,0b4h,00ch	; 2f1f  ..%....<....<...
	defb 002h,069h,00fh,0f0h,0e1h,0f0h,0b4h,0b4h,0f0h,04bh,0c3h,0e1h,0b4h,04ah,001h,0e1h	; 2f2f  .i.......K...J..
	defb 034h,01eh,0d2h,0f0h,0b4h,078h,0f0h,0b4h,0f0h,0f0h,00fh,0e1h,012h,0f0h,078h,0c2h	; 2f3f  4....x........x.
	defb 034h,0f0h,0b4h,05ah,0e1h,04bh,0f0h,0f0h,00fh,078h,034h,0e1h,0f0h,00eh,078h,0f0h	; 2f4f  4..Z.K...x4...x.
	defb 0b4h,03ch,0d2h,0e1h,078h,0f0h,00fh,03ch,078h,087h,0e1h,0e1h,0f0h,0f0h,00bh,05ah	; 2f5f  .<..x..<x......Z
	defb 078h,0f0h,00fh,0f0h,096h,0d2h,069h,008h,069h,0f0h,0f0h,0c3h,000h,025h,096h,0f0h	; 2f6f  x.....i.i....%..
	defb 0b4h,02dh,02dh,0e1h,069h,000h,034h,078h,0f0h,00ch,000h,002h,05ah,0f0h,0b4h,0d2h	; 2f7f  .--.i.4x....Z...
	defb 0f0h,078h,006h,000h,003h,0f0h,0c3h,000h,000h,000h,005h,0f0h,03ch,0f0h,069h,025h	; 2f8f  .x..........<.i%
	defb 000h,000h,000h,03ch,00ch,000h,000h,000h,000h,02dh,078h,0f0h,0c2h,04ah,000h,000h	; 2f9f  ...<.....-x..J..
	defb 000h,003h,000h,000h,000h,000h,000h,002h,007h,0f0h,00ch,004h,006h,014h,000h,012h	; 2faf  ................
	defb 0f0h,084h,000h,000h,000h,034h,0f0h,084h,000h,000h,000h,034h,0f0h,0c2h,000h,000h	; 2fbf  .....4.....4....
	defb 000h,003h,0f0h,0e1h,000h,000h,000h,034h,03ch,0f0h,008h,000h,000h,034h,0d2h,0f0h	; 2fcf  .......4<....4..
	defb 084h,000h,000h,034h,0c3h,0f0h,0c2h,000h,000h,034h,0c2h,078h,0e1h,000h,000h,034h	; 2fdf  ...4.....4.x...4
	defb 084h,016h,0f0h,008h,000h,016h,084h,001h,03ch,008h,000h,078h,084h,000h,078h,008h	; 2fef  ........<..x..x.
	defb 003h,0f0h,008h,001h,0c3h,084h,034h,04bh,000h,000h,03ch,084h,078h,0e1h,000h,001h	; 2fff  ......4K..<.x...
	defb 0f0h,0c2h,078h,0c2h,000h,000h,078h,0c2h,007h,0c2h,000h,000h,069h,00ch,078h,00ch	; 300f  ..x...x.....i.x.
	defb 000h,000h,016h,008h,0f0h,008h,000h,000h,034h,084h,03ch,084h,000h,000h,078h,0c3h	; 301f  ........4.<...x.
	defb 012h,0c2h,000h,000h,05ah,0f0h,006h,014h,000h,001h,0f0h,0c2h,000h,000h,000h,012h	; 302f  ....Z...........
	defb 0d2h,084h,000h,000h,000h,012h,0f0h,04ah,000h,000h,000h,012h,0f0h,0a5h,000h,000h	; 303f  .......J........
	defb 000h,001h,0f0h,096h,008h,000h,000h,000h,078h,0d2h,008h,000h,000h,000h,078h,0d2h	; 304f  ........x.....x.
	defb 008h,000h,000h,000h,034h,0e1h,084h,000h,000h,000h,012h,0e1h,084h,000h,000h,000h	; 305f  ....4...........
	defb 001h,069h,084h,000h,000h,000h,012h,0e1h,008h,000h,000h,000h,016h,0d2h,008h,000h	; 306f  .i..............
	defb 000h,000h,069h,04bh,000h,000h,000h,001h,0f0h,0a5h,000h,000h,000h,001h,0f0h,086h	; 307f  ..iK............
	defb 000h,000h,000h,000h,078h,069h,000h,000h,000h,000h,007h,078h,00ch,000h,000h,000h	; 308f  ....xi.....x....
	defb 069h,03ch,0c2h,000h,000h,000h,078h,087h,00ch,000h,000h,000h,05ah,0e1h,000h,000h	; 309f  i<....x.....Z...
	defb 006h,014h,000h,034h,0f0h,0c2h,000h,000h,000h,034h,0f0h,0c2h,000h,000h,000h,034h	; 30af  ...4.....4.....4
	defb 0b4h,069h,000h,000h,000h,012h,0c3h,0f0h,008h,000h,000h,012h,0e1h,0f0h,084h,000h	; 30bf  .i..............
	defb 000h,012h,0e1h,0f0h,0c2h,000h,000h,012h,0e1h,078h,0c2h,000h,000h,012h,0e1h,034h	; 30cf  .........x.....4
	defb 0e1h,000h,000h,012h,0e1h,003h,0f0h,008h,000h,007h,0e1h,000h,03ch,008h,001h,069h	; 30df  ............<..i
	defb 0c2h,000h,078h,008h,012h,078h,0c2h,001h,0c3h,008h,03ch,096h,00ch,000h,03ch,084h	; 30ef  ..x..x....<...<.
	defb 0f0h,0e1h,000h,001h,0f0h,084h,03ch,0c2h,000h,001h,0f0h,0c2h,016h,084h,000h,000h	; 30ff  ......<.........
	defb 078h,084h,069h,084h,000h,000h,04bh,008h,0f0h,00ch,000h,000h,034h,084h,0f0h,0c3h	; 310f  x.i...K.....4...
	defb 000h,000h,078h,0c3h,096h,0f0h,008h,000h,05ah,0f0h,006h,00ch,003h,0c3h,0f0h,0f0h	; 311f  ..x.....Z.......
	defb 0e1h,00ch,034h,0f0h,078h,0f0h,0f0h,0c2h,034h,0f0h,03ch,0f0h,0f0h,0e1h,034h,0f0h	; 312f  ..4.x...4.<...4.
	defb 04bh,078h,0e1h,0f0h,012h,0c3h,0e1h,00fh,01eh,0f0h,001h,01eh,0f0h,008h,069h,069h	; 313f  Kx............ii
	defb 000h,078h,0e1h,001h,0f0h,086h,000h,034h,087h,000h,078h,0c2h,000h,003h,078h,00bh	; 314f  .x.....4..x...x.
	defb 0b4h,084h,000h,000h,03ch,03ch,0c3h,000h,000h,003h,0c3h,034h,0f0h,00ch,000h,034h	; 315f  ....<<.....4...4
	defb 0f0h,00bh,078h,0c2h,00ah,00ch,003h,0c3h,0f0h,0d2h,0f0h,0c3h,03ch,0c3h,000h,000h	; 316f  ..x.........<...
	defb 034h,0f0h,078h,0f0h,0f0h,0f0h,069h,0f0h,00fh,00eh,034h,0f0h,03ch,078h,0f0h,0f0h	; 317f  4.x...i...4.<x..
	defb 078h,078h,078h,0e1h,034h,0f0h,04bh,0f0h,0f0h,0c3h,0f0h,078h,078h,0f0h,012h,0c3h	; 318f  xxx.4.K....xx...
	defb 0e1h,01eh,0f0h,00ch,069h,0e1h,016h,0f0h,001h,01eh,0f0h,009h,00fh,000h,016h,0c2h	; 319f  ....i...........
	defb 000h,069h,000h,078h,0e1h,000h,000h,000h,001h,00ch,000h,006h,000h,034h,087h,000h	; 31af  .i.x.........4..
	defb 000h,000h,000h,000h,000h,000h,000h,003h,078h,008h,000h,000h,000h,000h,000h,000h	; 31bf  ........x.......
	defb 000h,000h,03ch,008h,000h,000h,000h,000h,000h,000h,000h,003h,0c3h,000h,000h,000h	; 31cf  ..<.............
	defb 000h,000h,000h,000h,000h,034h,0e1h,000h,000h,000h,000h,000h,000h,000h,00ch,014h	; 31df  .....4..........
	defb 000h,000h,007h,0f0h,0f0h,0f0h,087h,00ch,01eh,0c3h,001h,00eh,000h,001h,078h,0f0h	; 31ef  ..............x.
	defb 0f0h,0f0h,0f0h,0c3h,0e1h,0f0h,01eh,0e1h,000h,016h,0f0h,0d2h,0c3h,0f0h,0f0h,0f0h	; 31ff  ................
	defb 078h,078h,069h,0f0h,000h,078h,0f0h,0e1h,0b4h,0f0h,0f0h,0f0h,078h,078h,069h,0e1h	; 320f  xxi..x......xxi.
	defb 001h,0f0h,078h,0c2h,00fh,03ch,0f0h,0c3h,00fh,0f0h,00eh,00eh,001h,0f0h,087h,00ch	; 321f  ..x..<..........
	defb 000h,003h,00fh,00ch,034h,0c3h,000h,000h,001h,0f0h,02dh,000h,000h,000h,000h,000h	; 322f  ....4.....-.....
	defb 003h,00ch,000h,000h,000h,069h,0d2h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; 323f  .....i..........
	defb 000h,016h,0e1h,084h,000h,000h,000h,000h,000h,000h,000h,000h,000h,034h,0f0h,008h	; 324f  .............4..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,0c3h,000h,000h,000h,000h,000h	; 325f  ................
	defb 000h,000h,000h,000h,000h,001h,0b4h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; 326f  ................
	defb 000h,000h,03ch,0c2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,0a5h	; 327f  ..<.............
	defb 008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,03ch,084h,000h,000h,000h	; 328f  ...........<....
	defb 000h,000h,000h,000h,000h,000h,000h,078h,0c2h,000h,000h,000h,000h,000h,000h,000h	; 329f  .......x........
	defb 000h,000h,000h,078h,084h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,034h	; 32af  ...x...........4
	defb 008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h	; 32bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32cf  ................
	defb 006h,014h,000h,003h,0f0h,00ch,000h,000h,000h,034h,01eh,0c2h,000h,000h,000h,078h	; 32df  .........4.....x
	defb 0e1h,069h,000h,000h,000h,078h,0f0h,069h,000h,000h,003h,0b4h,0f0h,00eh,000h,000h	; 32ef  .i...x.i........
	defb 034h,0d2h,0e1h,0c2h,000h,000h,078h,0c3h,0b4h,0c2h,000h,000h,0c3h,0c3h,0f0h,0e1h	; 32ff  4.....x.........
	defb 000h,000h,0f0h,00ch,078h,0c2h,000h,000h,0e1h,0c2h,03ch,00fh,000h,000h,01eh,0e1h	; 330f  ....x.....<.....
	defb 003h,0f0h,00ch,000h,078h,0f0h,009h,0f0h,0c2h,000h,03ch,0c3h,000h,078h,0c2h,000h	; 331f  ....x.....<..x..
	defb 034h,00eh,000h,034h,0c2h,000h,003h,069h,008h,034h,084h,000h,000h,034h,084h,003h	; 332f  4..4...i.4...4..
	defb 008h,000h,000h,003h,0c2h,000h,000h,000h,000h,012h,0e1h,000h,000h,000h,000h,001h	; 333f  ................
	defb 0e1h,000h,000h,000h,000h,001h,0c2h,000h,000h,000h,006h,028h,000h,000h,03ch,0c2h	; 334f  ...........(..<.
	defb 000h,000h,000h,003h,0f0h,0e1h,000h,000h,000h,034h,0e1h,03ch,008h,000h,000h,034h	; 335f  .........4.<...4
	defb 0d2h,0c3h,087h,000h,000h,034h,087h,087h,03ch,00ah,000h,034h,069h,0c3h,0f0h,02dh	; 336f  .....4..<..4i..-
	defb 000h,01eh,0e1h,01eh,0c3h,078h,003h,0c3h,0f0h,0d2h,00fh,0f0h,034h,0c3h,078h,01eh	; 337f  .....x......4.x.
	defb 01eh,0f0h,078h,0a5h,0b4h,0c3h,0e1h,0c3h,034h,078h,04bh,02dh,0f0h,00ch,003h,0f0h	; 338f  ..x.....4xK-....
	defb 0b4h,0a5h,0e1h,084h,034h,0f0h,0c3h,078h,01eh,085h,007h,03ch,0b4h,0f0h,0f0h,096h	; 339f  ....4..x...<....
	defb 034h,03ch,03ch,0f0h,0f0h,0b4h,04bh,0b4h,02dh,0b4h,0f0h,078h,0f0h,0c3h,012h,05ah	; 33af  4<<...K.-..x...Z
	defb 0e1h,0d2h,0f0h,0c2h,001h,025h,0c3h,0d2h,03ch,0e1h,00ch,003h,03ch,0c3h,003h,0d2h	; 33bf  .....%..<...<...
	defb 0c2h,012h,0e1h,04ah,000h,03ch,0e1h,012h,0f0h,00ch,000h,025h,0e1h,012h,0f0h,008h	; 33cf  ...J.<.....%....
	defb 000h,012h,0c2h,034h,0e1h,000h,000h,001h,00ch,034h,0e1h,000h,000h,000h,000h,078h	; 33df  ...4.....4.....x
	defb 0c2h,000h,000h,000h,000h,078h,084h,000h,000h,000h,000h,078h,008h,000h,000h,000h	; 33ef  .....x.....x....
	defb 000h,078h,084h,000h,000h,000h,000h,034h,0c2h,000h,000h,000h,000h,034h,0a5h,000h	; 33ff  .x.....4.....4..
	defb 000h,000h,000h,003h,069h,000h,000h,000h,000h,034h,0f0h,008h,000h,000h,000h,034h	; 340f  ....i....4.....4
	defb 0f0h,008h,000h,000h,000h,034h,0e1h,000h,000h,000h,000h,012h,096h,008h,000h,000h	; 341f  .....4..........
	defb 000h,001h,03ch,084h,000h,000h,000h,000h,025h,0c2h,000h,000h,000h,001h,078h,0c2h	; 342f  ..<.....%.....x.
	defb 000h,000h,000h,012h,0e1h,084h,000h,000h,000h,001h,00eh,008h,004h,018h,000h,000h	; 343f  ................
	defb 001h,0f0h,000h,000h,012h,0f0h,000h,001h,012h,0f0h,000h,012h,03ch,0e1h,000h,012h	; 344f  ............<...
	defb 0b4h,086h,000h,034h,0c3h,008h,008h,034h,0e1h,000h,008h,05ah,0f0h,008h,009h,0e1h	; 345f  ...4...4...Z....
	defb 0e1h,000h,001h,0f0h,04ah,000h,016h,05ah,00ch,000h,078h,0b4h,008h,000h,0f0h,0c3h	; 346f  ....J..Z..x.....
	defb 000h,000h,0f0h,084h,000h,000h,0f0h,008h,000h,000h,0e1h,000h,000h,000h,0c2h,000h	; 347f  ................
	defb 000h,000h,084h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 348f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,008h	; 349f  ................
	defb 000h,000h,000h,000h,000h,002h,008h,000h,000h,000h,00fh,03ch,084h,000h,000h,00fh	; 34af  ...........<....
	defb 078h,0e0h,085h,00fh,00fh,0f0h,0f0h,0c2h,096h,0f0h,0f0h,0f0h,0f0h,00ch,085h,078h	; 34bf  x..............x
	defb 0f0h,0f0h,087h,000h,084h,00fh,00fh,00fh,008h,000h,008h,000h,000h,000h,000h,000h	; 34cf  ................
	defb 008h,018h,000h,000h,000h,001h,0e1h,008h,000h,000h,000h,000h,000h,012h,0f0h,084h	; 34df  ................
	defb 000h,000h,000h,000h,008h,025h,0c3h,00ch,000h,000h,000h,001h,086h,016h,0b4h,0c2h	; 34ef  .....%..........
	defb 000h,000h,000h,000h,069h,034h,04bh,084h,000h,000h,000h,000h,034h,03ch,078h,04ah	; 34ff  ....i4K.....4<xJ
	defb 000h,000h,000h,000h,003h,0c3h,0b4h,02dh,000h,000h,000h,000h,012h,085h,0c3h,00eh	; 350f  .......-........
	defb 000h,000h,000h,000h,034h,00fh,069h,0c2h,000h,000h,000h,000h,003h,069h,0a5h,0c2h	; 351f  ....4.i......i..
	defb 000h,000h,000h,000h,003h,0e1h,0d2h,084h,000h,000h,000h,000h,03ch,069h,087h,008h	; 352f  ............<i..
	defb 000h,000h,000h,003h,0f0h,03ch,02dh,084h,000h,000h,000h,03ch,0f0h,0b4h,01eh,04ah	; 353f  .....<-....<...J
	defb 000h,000h,001h,0f0h,0a5h,0c3h,0b4h,04ah,000h,000h,012h,0d2h,0d2h,0f0h,02dh,04ah	; 354f  .......J......-J
	defb 000h,000h,034h,0e1h,096h,0f0h,0d2h,069h,000h,000h,034h,0e1h,009h,0b4h,0f0h,078h	; 355f  ..4....i..4....x
	defb 008h,000h,034h,04ah,000h,078h,0f0h,078h,00ch,000h,003h,00ch,001h,0b4h,0d2h,069h	; 356f  ..4J.x.x.......i
	defb 0c3h,000h,012h,084h,003h,00fh,00fh,03ch,0d2h,00ch,034h,0c2h,025h,0f0h,078h,03ch	; 357f  .......<..4.%.x<
	defb 0c3h,0c2h,034h,04ah,034h,0f0h,05ah,01ah,096h,0e1h,034h,084h,007h,00fh,078h,009h	; 358f  ..4J4.Z...4...x.
	defb 01ah,096h,008h,018h,000h,000h,000h,001h,0e1h,008h,003h,008h,000h,000h,000h,012h	; 359f  ................
	defb 0f0h,084h,034h,084h,000h,000h,000h,025h,0f0h,084h,025h,0c2h,000h,000h,000h,012h	; 35af  ..4....%..%.....
	defb 0f0h,04ah,012h,0c2h,000h,000h,000h,025h,0f0h,04ah,001h,04ah,000h,000h,000h,012h	; 35bf  .J.....%.J.J....
	defb 0c3h,00eh,001h,00ch,000h,000h,002h,025h,087h,0e1h,012h,0c2h,000h,000h,025h,04bh	; 35cf  .......%......%K
	defb 02dh,096h,02dh,0e1h,000h,000h,012h,0c3h,05ah,00dh,012h,0e1h,000h,000h,007h,085h	; 35df  -.-.....Z.......
	defb 0b4h,04ah,03ch,0c2h,000h,000h,069h,00ch,00fh,00fh,0c3h,0c2h,000h,003h,0f0h,0c3h	; 35ef  .J<...i.........
	defb 0f0h,0f0h,0f0h,084h,000h,03ch,0e1h,0d2h,078h,0f0h,0d2h,008h,001h,0f0h,05ah,0a5h	; 35ff  .....<..x.....Z.
	defb 0f0h,0e1h,0a5h,000h,012h,0f0h,0d2h,0b4h,0f0h,0d2h,00ah,000h,034h,0b4h,01eh,078h	; 360f  ............4..x
	defb 0f0h,0a5h,000h,000h,034h,0c3h,012h,078h,0f0h,0c2h,000h,000h,034h,0c2h,012h,078h	; 361f  ....4..x....4..x
	defb 0f0h,084h,000h,000h,003h,0c2h,012h,078h,02dh,008h,000h,000h,034h,00ch,001h,03ch	; 362f  .......x-...4..<
	defb 0d2h,000h,000h,000h,034h,084h,000h,00fh,00fh,000h,000h,000h,025h,0c2h,001h,0f0h	; 363f  ....4.......%...
	defb 0d2h,008h,000h,000h,034h,0c2h,001h,0f0h,0d2h,008h,000h,000h,003h,00ch,000h,00fh	; 364f  ....4...........
	defb 00fh,000h,000h,000h,004h,018h,000h,001h,078h,00ch,001h,016h,0f0h,0c2h,012h,03ch	; 365f  ........x......<
	defb 0e1h,00ch,012h,03ch,0d2h,0c2h,001h,096h,03ch,0c2h,012h,04bh,04bh,084h,012h,0a5h	; 366f  ...<....<..KK...
	defb 069h,084h,025h,00bh,0a5h,04ah,002h,002h,069h,00ch,000h,02dh,02dh,0c2h,001h,0e1h	; 367f  i.%..J..i..--...
	defb 0d2h,0a5h,012h,0f0h,02dh,02dh,012h,0f0h,0d2h,0d2h,034h,0a5h,0f0h,0e1h,078h,0c3h	; 368f  ....--....4...x.
	defb 0b4h,0f0h,078h,03ch,05ah,0e1h,034h,0f0h,0a5h,0e1h,012h,0f0h,0d2h,069h,001h,0f0h	; 369f  ..x<Z.4......i..
	defb 087h,02dh,001h,0f0h,078h,087h,000h,069h,078h,04ah,000h,006h,034h,0a5h,000h,000h	; 36af  .-..x..ixJ..4...
	defb 003h,04ah,000h,000h,000h,004h,006h,018h,001h,0b4h,0f0h,084h,000h,000h,000h,078h	; 36bf  .J.............x
	defb 0f0h,084h,000h,000h,001h,0b4h,0d2h,0c2h,000h,000h,001h,0f0h,0e1h,0c2h,000h,000h	; 36cf  ................
	defb 000h,078h,0d2h,0e1h,000h,000h,000h,052h,0d2h,0e1h,000h,000h,000h,034h,0c3h,0f0h	; 36df  .x.....R.....4..
	defb 008h,000h,000h,034h,0c2h,078h,008h,000h,000h,012h,0c2h,078h,084h,000h,000h,03ch	; 36ef  ...4.x.....x...<
	defb 0c2h,016h,084h,000h,003h,0f0h,0c2h,034h,0c2h,000h,034h,0f0h,0c2h,052h,0c2h,000h	; 36ff  .......4..4..R..
	defb 070h,0f0h,086h,034h,0c2h,000h,034h,0f0h,008h,052h,0c2h,000h,003h,0f0h,008h,034h	; 370f  p..4..4..R.....4
	defb 0c2h,000h,025h,0e1h,000h,070h,0e1h,000h,04bh,02dh,000h,043h,00eh,000h,0d2h,00eh	; 371f  ..%..p..K-.C....
	defb 000h,016h,084h,000h,0c3h,00ch,000h,034h,084h,000h,0f0h,084h,000h,025h,0c3h,008h	; 372f  .......4.....%..
	defb 0b4h,086h,000h,025h,03ch,087h,01eh,0e1h,000h,034h,0f0h,0f0h,001h,0e1h,000h,034h	; 373f  ...%<....4.....4
	defb 01eh,0e1h,000h,00eh,000h,003h,001h,00eh,004h,018h,012h,078h,084h,000h,001h,0f0h	; 374f  ...........x....
	defb 084h,000h,012h,0f0h,084h,000h,001h,078h,084h,000h,000h,0b4h,084h,000h,000h,078h	; 375f  .......x.......x
	defb 0c2h,000h,000h,034h,0c2h,000h,000h,034h,0c2h,000h,000h,078h,084h,000h,000h,03ch	; 376f  ...4...4...x...<
	defb 0c2h,000h,000h,05ah,0c2h,000h,000h,078h,0c2h,000h,001h,0b4h,0c2h,000h,016h,078h	; 377f  ...Z...x.......x
	defb 0c2h,000h,025h,0f0h,0c2h,000h,034h,078h,0c2h,000h,01eh,0d2h,084h,000h,0c3h,00fh	; 378f  ..%...4x........
	defb 008h,000h,0c2h,069h,008h,000h,069h,0d2h,086h,000h,007h,0c3h,069h,00ch,001h,0f0h	; 379f  ...i..i.....i...
	defb 0f0h,0c2h,001h,0c3h,0f0h,084h,000h,00ch,00fh,008h,006h,018h,001h,0f0h,0f0h,084h	; 37af  ................
	defb 000h,000h,001h,0f0h,0f0h,084h,000h,000h,000h,078h,0f0h,0c2h,000h,000h,001h,096h	; 37bf  .........x......
	defb 0f0h,0c2h,000h,000h,000h,069h,0b4h,0e1h,000h,000h,000h,04bh,05ah,0e1h,000h,000h	; 37cf  .....i.....KZ...
	defb 000h,034h,02dh,0f0h,008h,000h,000h,025h,096h,0f0h,084h,000h,000h,012h,0c3h,0b4h	; 37df  .4-....%........
	defb 084h,000h,000h,02dh,0c2h,078h,0c2h,000h,003h,0b4h,0c2h,034h,0c2h,000h,034h,05ah	; 37ef  ...-.x.....4..4Z
	defb 0c2h,05ah,0c2h,000h,069h,0f0h,084h,034h,0c2h,000h,034h,0e1h,008h,05ah,0c2h,000h	; 37ff  .Z..i..4..4..Z..
	defb 003h,0f0h,008h,034h,0e1h,000h,025h,0e1h,000h,078h,0e1h,000h,04bh,02dh,000h,04bh	; 380f  ...4..%..x..K-.K
	defb 01eh,008h,0d2h,00ah,000h,01eh,0a5h,000h,0c3h,008h,000h,012h,086h,000h,0f0h,084h	; 381f  ................
	defb 000h,025h,0c3h,008h,096h,086h,000h,025h,03ch,087h,009h,0e1h,000h,034h,0f0h,0f0h	; 382f  .%.....%<....4..
	defb 000h,00eh,000h,034h,01eh,0e1h,000h,000h,000h,007h,001h,00eh,008h,010h,000h,001h	; 383f  ...4............
	defb 03ch,0f0h,0f0h,0e1h,008h,000h,000h,012h,0f0h,0b4h,0e1h,078h,086h,000h,000h,03ch	; 384f  <..........x...<
	defb 0f0h,0d2h,0d2h,0f0h,0e1h,000h,001h,0f0h,0f0h,0c3h,03ch,0f0h,0f0h,008h,012h,0f0h	; 385f  ..........<.....
	defb 0f0h,00ch,003h,0f0h,0f0h,084h,034h,0f0h,0e1h,000h,000h,01eh,0f0h,0c2h,034h,0f0h	; 386f  ......4.......4.
	defb 086h,000h,000h,001h,078h,0c2h,034h,0e1h,069h,008h,000h,012h,096h,0c2h,012h,0f0h	; 387f  ....x.4.i.......
	defb 0f0h,084h,000h,034h,0f0h,084h,001h,0f0h,0f0h,0c2h,000h,078h,0f0h,008h,000h,034h	; 388f  ...4.......x...4
	defb 0f0h,00eh,001h,01eh,0e1h,000h,000h,003h,0e1h,0e1h,01ah,0c3h,0e1h,000h,000h,000h	; 389f  ................
	defb 069h,078h,096h,0e1h,02dh,000h,000h,000h,007h,0f0h,085h,078h,00ah,000h,000h,000h	; 38af  ix..-......x....
	defb 012h,0e1h,008h,078h,084h,000h,000h,000h,034h,0c2h,000h,034h,0c2h,000h,00ah,010h	; 38bf  ...x....4..4....
	defb 000h,001h,03ch,0f0h,0f0h,0e1h,000h,000h,000h,000h,000h,012h,0f0h,0b4h,0e1h,078h	; 38cf  ..<............x
	defb 00ch,000h,000h,000h,000h,03ch,0f0h,0d2h,03ch,0f0h,0c2h,000h,000h,000h,001h,0f0h	; 38df  .....<..<.......
	defb 0f0h,0c3h,078h,0f0h,0e1h,000h,000h,000h,012h,0f0h,0f0h,00ch,034h,0f0h,0e1h,008h	; 38ef  ..x.........4...
	defb 000h,000h,034h,0f0h,0e1h,000h,003h,078h,05ah,084h,000h,000h,034h,0f0h,086h,000h	; 38ff  ..4....xZ...4...
	defb 000h,016h,0f0h,086h,000h,000h,034h,0e1h,069h,008h,000h,001h,078h,0e1h,008h,000h	; 390f  ......4.i...x...
	defb 012h,0f0h,0f0h,084h,000h,000h,034h,0f0h,084h,000h,001h,0f0h,0f0h,0c2h,000h,000h	; 391f  ......4.........
	defb 034h,0f0h,0c2h,000h,000h,03ch,0f0h,00eh,000h,000h,034h,0f0h,0c2h,000h,000h,003h	; 392f  4....<....4.....
	defb 0e1h,0e1h,008h,000h,012h,0f0h,00ch,000h,000h,000h,069h,078h,084h,000h,001h,069h	; 393f  ..........ix...i
	defb 0c3h,008h,000h,000h,007h,0f0h,084h,000h,000h,04bh,0f0h,086h,000h,000h,012h,0e1h	; 394f  .........K......
	defb 008h,000h,000h,005h,0f0h,0e1h,000h,000h,034h,0c2h,000h,000h,000h,001h,0d2h,0f0h	; 395f  ........4.......
	defb 006h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 396f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 397f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,007h,000h,000h,000h,003h,0c2h,078h	; 398f  ...............x
	defb 008h,000h,000h,034h,0e1h,0f0h,084h,000h,000h,078h,0e1h,03ch,0c2h,000h,001h,0f0h	; 399f  ...4.....x.<....
	defb 0f0h,05ah,0e1h,000h,012h,0d2h,0b4h,01eh,0f0h,008h,034h,0e1h,0f0h,0a5h,0f0h,084h	; 39af  .Z........4.....
	defb 034h,0e1h,078h,0d2h,0e1h,084h,078h,0c3h,0b4h,0e1h,0c3h,008h,0f0h,0a5h,078h,0d2h	; 39bf  4.x...x.......x.
	defb 087h,000h,0f0h,0c3h,0b4h,00dh,03ch,008h,0f0h,04ah,069h,0c2h,069h,086h,0f0h,085h	; 39cf  ......<..Ji.i...
	defb 096h,0c3h,078h,0e1h,0f0h,008h,009h,0d2h,025h,078h,00fh,000h,012h,0e1h,0c3h,007h	; 39df  ..x.....%x......
	defb 000h,000h,034h,0f0h,0f0h,008h,000h,000h,034h,03ch,0f0h,008h,000h,000h,003h,003h	; 39ef  ..4.....4<......
	defb 007h,000h,00ah,018h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h,000h	; 39ff  ................
	defb 000h,000h,001h,078h,0c2h,000h,000h,000h,000h,000h,000h,000h,012h,0e1h,069h,000h	; 3a0f  ...x..........i.
	defb 000h,000h,000h,000h,000h,000h,016h,0e1h,087h,000h,000h,000h,000h,000h,000h,000h	; 3a1f  ................
	defb 069h,078h,078h,00ch,000h,000h,000h,000h,000h,000h,069h,069h,096h,084h,000h,000h	; 3a2f  ixx.......ii....
	defb 000h,000h,000h,000h,025h,03ch,0e1h,008h,000h,000h,000h,000h,003h,00ch,007h,069h	; 3a3f  ....%<.........i
	defb 078h,084h,001h,00eh,000h,000h,034h,0c2h,069h,078h,00fh,008h,012h,0e1h,000h,000h	; 3a4f  x.....4.ix......
	defb 078h,0e1h,01eh,096h,0f0h,084h,034h,0e1h,000h,001h,0f0h,0f0h,0e1h,087h,0f0h,00ch	; 3a5f  x.....4.........
	defb 034h,0f0h,000h,001h,0f0h,0f0h,0f0h,03ch,00fh,0c2h,012h,0f0h,000h,001h,0f0h,0c3h	; 3a6f  4......<........
	defb 0f0h,0c3h,02dh,0e1h,001h,0a5h,000h,001h,0f0h,0d2h,0f0h,0f0h,03ch,069h,000h,069h	; 3a7f  ..-.........<i.i
	defb 000h,034h,00fh,00fh,0f0h,0f0h,03ch,087h,001h,087h,000h,078h,0f0h,00fh,0f0h,0f0h	; 3a8f  .4....<....x....
	defb 03ch,0b4h,01ah,0e1h,001h,0f0h,0f0h,00fh,01eh,0f0h,03ch,0f0h,00bh,0c2h,000h,00fh	; 3a9f  <.........<.....
	defb 02dh,01eh,0c3h,069h,03ch,078h,0b4h,00eh,001h,0f0h,00fh,03ch,0e1h,01eh,0c3h,0b4h	; 3aaf  -..i<x.....<....
	defb 0b4h,0c2h,001h,0f0h,0b4h,0b4h,0f0h,069h,069h,0c3h,0f0h,0c2h,012h,0f0h,0b4h,0b4h	; 3abf  .......ii.......
	defb 0f0h,01eh,0c3h,0f0h,0f0h,084h,012h,0f0h,0b4h,0b4h,0f0h,078h,084h,078h,0f0h,084h	; 3acf  ...........x.x..
	defb 001h,078h,00fh,04bh,0e1h,0f0h,008h,034h,0f0h,008h,000h,007h,000h,078h,01eh,0e1h	; 3adf  .x.K...4.....x..
	defb 000h,012h,0c3h,000h,00ch,018h,000h,000h,000h,000h,003h,00ch,000h,000h,000h,000h	; 3aef  ................
	defb 000h,000h,000h,000h,000h,000h,03ch,0c3h,000h,000h,000h,000h,000h,000h,000h,000h	; 3aff  ......<.........
	defb 000h,001h,0f0h,03ch,008h,000h,000h,000h,000h,000h,000h,003h,00ch,003h,0f0h,04bh	; 3b0f  ...<...........K
	defb 008h,000h,000h,000h,000h,000h,000h,03ch,0c3h,034h,078h,0b4h,084h,000h,000h,000h	; 3b1f  .......<.4x.....
	defb 000h,000h,001h,0b4h,0f0h,03ch,078h,04bh,0c2h,000h,000h,000h,000h,000h,012h,0c3h	; 3b2f  .....<xK........
	defb 00fh,01eh,00fh,0f0h,084h,000h,000h,000h,000h,000h,034h,096h,0d2h,0c3h,03ch,03ch	; 3b3f  ..........4...<<
	defb 0c2h,000h,000h,000h,001h,008h,078h,03ch,0b4h,0e1h,0f0h,0c3h,00ch,000h,000h,000h	; 3b4f  ......x<........
	defb 012h,084h,0e1h,078h,078h,0f0h,0f0h,0e1h,087h,008h,000h,000h,034h,0c2h,0c3h,0e1h	; 3b5f  ...xx.......4...
	defb 0f0h,0d2h,0f0h,0f0h,03ch,086h,000h,000h,078h,0e1h,0c3h,0d2h,0f0h,0c3h,0f0h,0f0h	; 3b6f  ....<...x.......
	defb 03ch,0e1h,003h,007h,078h,0e1h,00fh,0b4h,0f0h,0e1h,0f0h,0c3h,0f0h,0f0h,03ch,078h	; 3b7f  <...x.........<x
	defb 078h,0a5h,00fh,0b4h,0f0h,0f0h,0f0h,03ch,0f0h,0c3h,0f0h,078h,0b4h,04ah,0c3h,0b4h	; 3b8f  x......<...x.J..
	defb 0f0h,0c3h,0c3h,0f0h,0c3h,03ch,0f0h,0b4h,0c3h,004h,0e1h,0b4h,0f0h,096h,0d2h,00fh	; 3b9f  .....<..........
	defb 0f0h,0e1h,0f0h,0b4h,00ch,000h,069h,0b4h,0f0h,0b4h,0b4h,008h,01eh,0f0h,0f0h,087h	; 3baf  ......i.........
	defb 000h,000h,025h,0b4h,0f0h,0f0h,03ch,008h,001h,03ch,087h,008h,000h,000h,003h,0b4h	; 3bbf  ..%...<..<......
	defb 0f0h,0f0h,069h,000h,000h,003h,008h,000h,000h,000h,000h,03ch,0f0h,0e1h,04ah,000h	; 3bcf  ..i........<..J.
	defb 000h,000h,000h,000h,000h,000h,000h,034h,0f0h,096h,0c2h,000h,000h,000h,000h,000h	; 3bdf  .......4........
	defb 000h,000h,000h,034h,0f0h,078h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,012h	; 3bef  ...4.x..........
	defb 0e1h,0e1h,084h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0d2h,0d2h,008h,000h	; 3bff  ................
	defb 000h,000h,000h,000h,000h,000h,008h,018h,000h,000h,078h,086h,000h,000h,000h,000h	; 3c0f  ..........x.....
	defb 000h,001h,0f0h,0e1h,000h,000h,000h,000h,000h,012h,0f0h,03ch,008h,000h,000h,000h	; 3c1f  ...........<....
	defb 000h,001h,0f0h,04bh,008h,000h,000h,000h,000h,034h,078h,0b4h,084h,000h,000h,000h	; 3c2f  ...K.....4x.....
	defb 000h,034h,078h,0c3h,0c2h,002h,000h,000h,000h,01eh,03ch,0f0h,00ch,025h,000h,000h	; 3c3f  .4x.......<..%..
	defb 001h,0c3h,01eh,0f0h,0c3h,00ah,000h,000h,012h,0c3h,0c3h,0f0h,085h,084h,004h,000h	; 3c4f  ................
	defb 034h,0f0h,0e1h,0f0h,0c2h,00bh,04ah,000h,078h,0f0h,0f0h,03ch,085h,034h,02dh,000h	; 3c5f  4.....J.x..<.4-.
	defb 0e1h,0f0h,0f0h,00bh,01ah,00bh,003h,000h,0e1h,0f0h,0f0h,008h,001h,084h,012h,008h	; 3c6f  ................
	defb 0c3h,078h,0f0h,008h,000h,008h,001h,000h,0e1h,01eh,0c3h,00ah,00eh,007h,00ch,000h	; 3c7f  .x..............
	defb 0c3h,04bh,03ch,0a5h,0e1h,078h,0c2h,000h,0e1h,078h,0f0h,087h,0e1h,0f0h,0a5h,000h	; 3c8f  .K<..x...x......
	defb 0e1h,02dh,078h,0d2h,0c3h,0c3h,05ah,008h,0f0h,096h,0b4h,087h,00ch,02dh,05ah,008h	; 3c9f  .-x...Z......-Z.
	defb 0f0h,087h,0f0h,03ch,00ch,003h,00dh,000h,0f0h,0c3h,03ch,0f0h,0c3h,03ch,0c2h,000h	; 3caf  ...<......<..<..
	defb 0f0h,0e1h,03ch,0f0h,0d2h,0d2h,0e1h,000h,078h,0f0h,01eh,0f0h,0d2h,0e1h,0f0h,008h	; 3cbf  ..<.....x.......
	defb 034h,0f0h,00fh,078h,0d2h,087h,03ch,008h,00ah,018h,000h,000h,000h,012h,0f0h,008h	; 3ccf  4..x..<.........
	defb 000h,000h,000h,000h,000h,000h,000h,034h,0f0h,084h,000h,000h,000h,000h,000h,000h	; 3cdf  .......4........
	defb 000h,03ch,078h,084h,000h,000h,000h,000h,000h,000h,001h,0d2h,03ch,00ch,000h,000h	; 3cef  .<x.........<...
	defb 000h,000h,000h,000h,001h,0a5h,0f0h,084h,000h,000h,000h,000h,000h,003h,00fh,05ah	; 3cff  ...............Z
	defb 01eh,084h,000h,000h,000h,000h,000h,034h,0b4h,01eh,0e1h,04bh,008h,000h,000h,000h	; 3d0f  .......4...K....
	defb 000h,078h,0d2h,0d2h,0f0h,0e1h,084h,000h,000h,000h,001h,0f0h,0d2h,0e1h,0c3h,069h	; 3d1f  .x.............i
	defb 0c2h,000h,000h,000h,001h,0f0h,0d2h,0f0h,03ch,0c3h,0c2h,000h,000h,000h,001h,0f0h	; 3d2f  ........<.......
	defb 0a5h,0f0h,0c3h,02dh,0c2h,000h,000h,000h,001h,0f0h,01eh,0f0h,0f0h,0f0h,069h,008h	; 3d3f  ...-..........i.
	defb 000h,000h,003h,00fh,02dh,0f0h,0f0h,0f0h,078h,008h,000h,001h,012h,0e1h,05ah,0f0h	; 3d4f  ....-...x.....Z.
	defb 0f0h,0f0h,0b4h,008h,000h,012h,012h,069h,078h,04bh,0f0h,0f0h,0b4h,008h,000h,034h	; 3d5f  .......ixK.....4
	defb 034h,087h,03ch,02dh,00fh,00fh,00fh,00fh,00fh,078h,034h,0f0h,04bh,04bh,0d2h,0f0h	; 3d6f  4.<-.....x4.KK..
	defb 069h,0f0h,0f0h,0f0h,034h,0e1h,0e1h,0c3h,0c3h,00fh,069h,03ch,05ah,078h,016h,0e1h	; 3d7f  i...4.....i<Zx..
	defb 0e1h,0e1h,078h,0f0h,0f0h,0c3h,0a5h,0b4h,025h,00fh,00fh,0f0h,0b4h,0f0h,0f0h,00fh	; 3d8f  ..x.....%.......
	defb 0a5h,096h,034h,0f0h,0f0h,01eh,0c3h,00fh,00fh,069h,00ah,009h,034h,0f0h,0e1h,00fh	; 3d9f  ..4......i..4...
	defb 03ch,0c3h,078h,04ah,000h,000h,012h,0f0h,00fh,0f0h,0b4h,00eh,007h,00ch,000h,000h	; 3daf  <.xJ............
	defb 001h,00fh,03ch,0f0h,0b4h,0c2h,000h,000h,000h,000h,00ah,018h,000h,000h,000h,012h	; 3dbf  ..<.............
	defb 0f0h,008h,004h,000h,000h,000h,000h,000h,000h,034h,0f0h,084h,04ah,008h,000h,000h	; 3dcf  .........4..J...
	defb 000h,000h,000h,03ch,078h,085h,00dh,084h,000h,000h,000h,000h,001h,0d2h,01eh,00ah	; 3ddf  ...<x...........
	defb 0c3h,0c2h,000h,000h,000h,000h,001h,0a5h,0f0h,0a5h,00fh,00ch,000h,000h,000h,003h	; 3def  ................
	defb 00bh,05ah,01eh,087h,02dh,000h,000h,000h,000h,034h,0b4h,01eh,0e1h,05ah,0c2h,000h	; 3dff  .Z..-....4...Z..
	defb 000h,000h,000h,078h,0d2h,0d2h,096h,0e1h,0e1h,008h,000h,000h,001h,0f0h,0d2h,0e1h	; 3e0f  ...x............
	defb 087h,02dh,069h,084h,000h,000h,001h,0f0h,0d2h,0e1h,0c3h,05ah,0d2h,0c3h,000h,000h	; 3e1f  .-i........Z....
	defb 003h,0f0h,0a5h,0f0h,03ch,096h,0b4h,0d2h,008h,000h,025h,0f0h,01eh,0f0h,087h,069h	; 3e2f  ....<.....%....i
	defb 01ah,0b4h,084h,000h,034h,00fh,03ch,0f0h,0f0h,0e1h,003h,03ch,04ah,000h,078h,0d2h	; 3e3f  ....4.<....<J.x.
	defb 078h,0f0h,0f0h,0e1h,000h,012h,0e1h,000h,069h,0d2h,0d2h,0f0h,0d2h,0c2h,000h,001h	; 3e4f  x.......i.......
	defb 00fh,001h,0e1h,01eh,0b4h,0f0h,0f0h,0c2h,000h,012h,0e1h,012h,0f0h,0d2h,078h,0f0h	; 3e5f  ..............x.
	defb 0f0h,084h,000h,025h,05ah,03ch,069h,069h,0b4h,0c3h,00fh,00fh,00fh,00fh,00fh,078h	; 3e6f  ...%Z<ii.......x
	defb 016h,0f0h,01eh,01eh,0d2h,0f0h,069h,0f0h,0f0h,0f0h,001h,02dh,0e1h,078h,0c3h,00fh	; 3e7f  ......i....-.x..
	defb 069h,03ch,0f0h,0f0h,000h,012h,0f0h,0b4h,0f0h,0f0h,0f0h,0c3h,00fh,03ch,000h,001h	; 3e8f  i<...........<..
	defb 0a5h,04bh,03ch,0f0h,0f0h,00ch,000h,012h,000h,001h,096h,01eh,087h,00fh,00fh,000h	; 3e9f  .K<.............
	defb 000h,001h,000h,000h,009h,0f0h,0b4h,0c3h,000h,000h,000h,000h,002h,008h,001h,008h	; 3eaf  ................
	defb 012h,084h,034h,04ah,078h,0c3h,078h,0a5h,034h,04ah,012h,084h,001h,008h,006h,018h	; 3ebf  ..4Jx.x.4J......
	defb 000h,000h,000h,000h,000h,000h,000h,003h,069h,00ch,000h,000h,000h,034h,096h,0c3h	; 3ecf  ........i....4..
	defb 000h,000h,000h,034h,01eh,0f0h,008h,000h,000h,04bh,04bh,00fh,000h,000h,001h,087h	; 3edf  ...4.....KK.....
	defb 078h,0b4h,009h,00ch,001h,0a5h,0b4h,0c3h,001h,0c2h,001h,05ah,0c3h,0f0h,00fh,0c2h	; 3eef  x..........Z....
	defb 000h,02dh,0f0h,00fh,0e1h,084h,000h,078h,03ch,0f0h,00eh,008h,001h,0f0h,087h,0e1h	; 3eff  .-.....x<.......
	defb 001h,00ch,001h,0f0h,0d2h,00eh,012h,0c2h,001h,078h,0e1h,0e1h,034h,0e1h,001h,03ch	; 3f0f  .........x..4..<
	defb 0e1h,03ch,078h,0d2h,001h,096h,0d2h,087h,078h,0e1h,001h,0c3h,0f0h,0c3h,096h,0d2h	; 3f1f  .<x.....x.......
	defb 001h,0a5h,0e1h,01eh,0e1h,069h,001h,069h,03ch,0d2h,0d2h,0b4h,001h,0e1h,087h,00fh	; 3f2f  .....i.i<.......
	defb 01eh,0c2h,001h,069h,078h,0f0h,096h,0e1h,001h,00fh,03ch,0d2h,085h,0d2h,001h,0f0h	; 3f3f  ...ix.....<.....
	defb 00fh,00fh,00ch,04bh,000h,078h,0f0h,0a5h,084h,004h,000h,007h,00fh,00fh,00ch,000h	; 3f4f  ...K.x..........
	defb 008h,018h,096h,03ch,000h,000h,000h,000h,000h,000h,069h,0e1h,003h,0e1h,00ch,000h	; 3f5f  ...<......i.....
	defb 000h,000h,03ch,0c2h,034h,01eh,0c3h,000h,000h,000h,003h,00ch,078h,01eh,0f0h,008h	; 3f6f  ..<.4.......x...
	defb 000h,000h,012h,084h,04bh,04bh,00fh,000h,000h,000h,012h,0c3h,087h,078h,03ch,008h	; 3f7f  ....KK.......x<.
	defb 00ch,000h,012h,0c3h,087h,0b4h,0c3h,001h,0c2h,000h,012h,0c3h,069h,0c3h,0f0h,00fh	; 3f8f  ............i...
	defb 0c2h,000h,012h,0f0h,087h,078h,00fh,0e1h,084h,000h,001h,0d2h,0e1h,03ch,0f0h,00eh	; 3f9f  .....x.......<..
	defb 008h,000h,000h,03ch,04bh,0c3h,0e1h,000h,000h,000h,000h,012h,0f0h,0f0h,00fh,003h	; 3faf  ...<K...........
	defb 00fh,000h,000h,001h,0d2h,0f0h,0b4h,01eh,0d2h,008h,000h,000h,069h,0f0h,0b4h,087h	; 3fbf  ............i...
	defb 0e1h,084h,000h,000h,025h,0f0h,096h,0d2h,0f0h,04ah,000h,000h,034h,03ch,0a5h,00fh	; 3fcf  ....%....J..4<..
	defb 0f0h,0a5h,000h,000h,034h,0c3h,03ch,0d2h,0f0h,069h,000h,000h,012h,0e1h,078h,0e1h	; 3fdf  ....4.<..i....x.
	defb 0f0h,0c3h,000h,000h,012h,0d2h,0f0h,0e1h,0f0h,069h,000h,000h,034h,0d2h,0f0h,0e1h	; 3fef  .........i..4...
	defb 0d2h,086h,000h,000h,003h,0c3h,0e1h,0d2h,0e1h,0c2h,000h,000h,034h,00fh,00fh,00fh	; 3fff  ............4...
	defb 05ah,00ch,000h,000h,012h,0f0h,0a5h,084h,00dh,000h,000h,000h,001h,00fh,00fh,008h	; 400f  Z...............
	defb 000h,000h,006h,018h,000h,000h,006h,000h,000h,000h,000h,003h,069h,00ch,000h,000h	; 401f  ............i...
	defb 000h,034h,096h,0c3h,000h,000h,000h,034h,01eh,0f0h,008h,000h,000h,04bh,04bh,00fh	; 402f  .4.....4.....KK.
	defb 000h,008h,001h,087h,078h,0b4h,009h,084h,001h,0a5h,0b4h,0c3h,012h,008h,000h,05ah	; 403f  ....x..........Z
	defb 0c3h,03ch,03ch,02dh,000h,025h,0e1h,00fh,007h,000h,000h,078h,03ch,00eh,069h,084h	; 404f  .<<-.%.....x<.i.
	defb 001h,0f0h,087h,0e1h,006h,008h,001h,0f0h,0d2h,00eh,001h,084h,012h,078h,0e1h,0c2h	; 405f  .............x..
	defb 000h,008h,034h,03ch,0e1h,069h,003h,008h,034h,096h,0d2h,078h,03ch,084h,078h,04bh	; 406f  ..4<.i..4..x<.xK
	defb 0f0h,0b4h,03ch,04ah,069h,0e1h,0f0h,0c3h,00fh,0a5h,078h,0f0h,03ch,0a5h,00ch,02dh	; 407f  ..<Ji.....x.<..-
	defb 034h,0f0h,0c3h,069h,0c2h,002h,034h,0f0h,0f0h,00fh,0e1h,000h,003h,00fh,0f0h,04bh	; 408f  4..i..4........K
	defb 0e1h,000h,001h,0f0h,00fh,00eh,05ah,008h,000h,078h,0f0h,0a5h,016h,008h,000h,007h	; 409f  ......Z..x......
	defb 00fh,00eh,001h,000h,004h,010h,000h,000h,006h,004h,000h,000h,069h,04ah,000h,001h	; 40af  ............iJ..
	defb 096h,04ah,000h,016h,00dh,084h,001h,03ch,087h,008h,003h,0f0h,069h,008h,016h,0f0h	; 40bf  .J.....<....i...
	defb 0d2h,00ch,034h,0f0h,0e1h,084h,034h,0f0h,0d2h,00ch,034h,0f0h,0e1h,084h,034h,0f0h	; 40cf  ..4...4...4...4.
	defb 0f0h,00ch,034h,0f0h,0e1h,084h,016h,0f0h,0d2h,00ch,003h,0f0h,069h,008h,001h,03ch	; 40df  ..4.........i..<
	defb 087h,000h,000h,007h,00ch,000h,004h,010h,000h,000h,007h,000h,003h,000h,069h,000h	; 40ef  ..............i.
	defb 034h,00dh,0d2h,00ch,069h,085h,0f0h,04ah,0f0h,084h,03ch,0c2h,03ch,0c2h,012h,084h	; 40ff  4...i..J..<.<...
	defb 034h,00eh,001h,008h,003h,069h,001h,00ch,000h,078h,01ah,0c2h,000h,03ch,03ch,0a5h	; 410f  4....i...x...<<.
	defb 003h,0c3h,078h,0c2h,034h,0e1h,025h,069h,012h,0e1h,00eh,006h,001h,0c3h,0c2h,000h	; 411f  ..x.4.%i........
	defb 000h,00fh,0a5h,000h,000h,000h,00bh,000h,004h,010h,000h,000h,000h,000h,000h,00ch	; 412f  ................
	defb 003h,008h,003h,0c3h,034h,087h,034h,0f0h,078h,0e1h,034h,0f0h,0b4h,0e1h,078h,0e1h	; 413f  ....4.4.x.4...x.
	defb 078h,0e1h,078h,0f0h,0f0h,0c2h,034h,0f0h,0c3h,00ch,003h,0f0h,0f0h,0c2h,034h,0f0h	; 414f  x.x...4.......4.
	defb 0f0h,0e1h,078h,0f0h,0b4h,0e1h,078h,0f0h,0e1h,0c2h,03ch,0f0h,0e1h,00ch,003h,0f0h	; 415f  ..x...x...<.....
	defb 0e1h,000h,000h,01eh,0c2h,000h,000h,001h,00eh,000h,008h,018h,00fh,087h,00fh,00fh	; 416f  ................
	defb 01eh,00ch,000h,000h,0e1h,0b4h,0f0h,0f0h,0b4h,04bh,000h,000h,0e1h,0b4h,0f0h,0e1h	; 417f  .........K......
	defb 03ch,0d2h,008h,000h,00fh,087h,078h,01eh,087h,0b4h,086h,000h,001h,085h,007h,0f0h	; 418f  <.....x.........
	defb 0c3h,03ch,0a5h,000h,000h,01eh,00fh,0b4h,03ch,01ah,078h,008h,000h,001h,0c3h,069h	; 419f  .<......<.x....i
	defb 0c3h,00dh,078h,084h,000h,000h,069h,0a5h,03ch,0c2h,03ch,0c3h,000h,000h,087h,069h	; 41af  ..x...i.<.<....i
	defb 0f0h,00fh,078h,0c3h,000h,001h,078h,00fh,0c3h,0d2h,0b4h,084h,000h,012h,0b4h,04bh	; 41bf  ..x...x........K
	defb 03ch,0e1h,0d2h,008h,000h,016h,0d2h,078h,0c3h,01eh,0e1h,000h,000h,069h,0e1h,00fh	; 41cf  <......x.....i..
	defb 00fh,01eh,00eh,000h,001h,0f0h,04bh,0f0h,0f0h,0e1h,000h,000h,001h,0d2h,00dh,00fh	; 41df  ......K.........
	defb 00fh,00eh,000h,000h,012h,0e1h,001h,0f0h,0f0h,0c2h,000h,000h,012h,0f0h,009h,00fh	; 41ef  ................
	defb 00fh,00eh,000h,000h,001h,0f0h,087h,0f0h,0f0h,0c2h,000h,000h,000h,03ch,069h,0f0h	; 41ff  .............<i.
	defb 0f0h,0c2h,000h,000h,000h,003h,0f0h,00fh,00fh,00eh,000h,000h,000h,001h,0b4h,078h	; 420f  ...............x
	defb 0f0h,0c2h,000h,000h,000h,000h,069h,00fh,00fh,00eh,000h,000h,000h,000h,007h,0f0h	; 421f  ......i.........
	defb 0f0h,0c2h,000h,000h,000h,000h,001h,00fh,00fh,00eh,000h,000h,00ah,018h,000h,001h	; 422f  ................
	defb 000h,000h,00eh,000h,000h,000h,000h,000h,000h,012h,00ch,007h,0e1h,000h,000h,000h	; 423f  ................
	defb 000h,000h,000h,001h,0c2h,034h,0f0h,00ch,000h,000h,000h,000h,000h,000h,00fh,034h	; 424f  .....4.........4
	defb 0c3h,0c2h,000h,000h,000h,000h,000h,000h,03ch,078h,03ch,00fh,008h,000h,000h,000h	; 425f  ........<x<.....
	defb 000h,001h,087h,078h,04bh,0f0h,008h,000h,000h,000h,000h,000h,00ah,025h,0f0h,0c3h	; 426f  ...xK........%..
	defb 000h,000h,000h,000h,000h,000h,025h,00bh,03ch,03ch,008h,000h,000h,000h,000h,003h	; 427f  ......%.<<......
	defb 078h,087h,0c3h,0f0h,084h,000h,000h,000h,000h,034h,0b4h,096h,00fh,00fh,00fh,000h	; 428f  x........4......
	defb 000h,000h,000h,025h,0d2h,078h,0c3h,0e1h,0f0h,00ch,000h,000h,000h,016h,069h,00fh	; 429f  ...%.x........i.
	defb 00fh,00fh,0e1h,0c3h,00fh,00ch,001h,069h,087h,0f0h,0f0h,0e1h,096h,0e1h,0e1h,0c2h	; 42af  .......i........
	defb 012h,0e1h,009h,00fh,00fh,00fh,009h,0e1h,0c3h,0e1h,001h,0f0h,009h,078h,0f0h,0c2h	; 42bf  .............x..
	defb 000h,00fh,00dh,0f0h,001h,0f0h,009h,0b4h,0f0h,0c2h,000h,000h,001h,0b4h,000h,04bh	; 42cf  ...............K
	defb 009h,00fh,00fh,00eh,000h,000h,001h,02dh,000h,034h,009h,0f0h,0f0h,0c2h,000h,000h	; 42df  .......-.4......
	defb 000h,002h,000h,007h,009h,00fh,00fh,00eh,000h,000h,000h,000h,000h,078h,009h,0b4h	; 42ef  .............x..
	defb 0f0h,0c2h,000h,000h,000h,000h,001h,0f0h,009h,00fh,00fh,00eh,000h,000h,000h,000h	; 42ff  ................
	defb 001h,0e1h,001h,0b4h,0f0h,0c2h,000h,000h,000h,000h,012h,086h,001h,00fh,00fh,00eh	; 430f  ................
	defb 000h,000h,000h,000h,003h,008h,001h,0f0h,0f0h,0c2h,000h,000h,000h,000h,008h,018h	; 431f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 432f  ................
	defb 000h,000h,000h,003h,00ch,000h,000h,000h,000h,000h,000h,034h,0c3h,000h,000h,000h	; 433f  ...........4....
	defb 000h,002h,000h,078h,087h,000h,004h,000h,000h,025h,00dh,0f0h,078h,009h,04ah,000h	; 434f  ...x.....%..x.J.
	defb 000h,012h,0c3h,0f0h,0c3h,00eh,004h,000h,000h,001h,069h,0e1h,0d2h,0c2h,04ah,004h	; 435f  ..........i...J.
	defb 000h,001h,04ah,061h,03ch,00eh,004h,04ah,000h,001h,084h,00fh,0e1h,02dh,002h,004h	; 436f  ..Ja<..J.....-..
	defb 000h,001h,00bh,0c3h,03ch,0e1h,025h,000h,000h,000h,01eh,0f0h,00fh,0c2h,002h,000h	; 437f  ....<.%.........
	defb 000h,001h,0f0h,0d2h,0a5h,00ch,000h,000h,000h,001h,03ch,0a5h,0c3h,00ch,000h,000h	; 438f  ..........<.....
	defb 000h,012h,096h,05ah,069h,084h,000h,000h,000h,034h,04bh,02dh,096h,086h,000h,000h	; 439f  ...Zi....4K-....
	defb 000h,078h,0f0h,04bh,01eh,0c3h,008h,000h,001h,096h,0f0h,078h,04bh,0d2h,087h,000h	; 43af  .x.K.......xK...
	defb 012h,02dh,00fh,0a5h,078h,05ah,0b4h,008h,003h,0c3h,0e1h,0c2h,069h,087h,03ch,084h	; 43bf  .-..xZ......i.<.
	defb 034h,03ch,03ch,04ah,016h,04bh,04bh,04ah,007h,0c3h,0c3h,086h,001h,004h,04ah,04ah	; 43cf  4<<J.KKJ......JJ
	defb 078h,03ch,03ch,008h,000h,000h,004h,004h,007h,0c3h,0c3h,000h,000h,000h,000h,000h	; 43df  x<<.............
	defb 00ch,018h,000h,000h,000h,000h,001h,00fh,000h,000h,000h,000h,000h,000h,000h,000h	; 43ef  ................
	defb 000h,000h,007h,0f0h,00ch,000h,000h,000h,000h,000h,001h,00fh,008h,000h,03ch,0f0h	; 43ff  ..............<.
	defb 0c2h,000h,000h,000h,000h,000h,003h,0f0h,00fh,00ch,04bh,01eh,0e1h,000h,000h,000h	; 440f  ..........K.....
	defb 000h,000h,012h,0f0h,0f0h,0c3h,0f0h,0e1h,02dh,000h,000h,000h,000h,000h,012h,0f0h	; 441f  ........-.......
	defb 0f0h,096h,078h,078h,0c2h,000h,000h,000h,000h,000h,003h,078h,0e1h,078h,087h,00fh	; 442f  ..xx.......x.x..
	defb 00ch,000h,000h,000h,000h,000h,000h,00fh,096h,087h,01eh,078h,00eh,000h,000h,000h	; 443f  ...........x....
	defb 000h,000h,000h,012h,0e1h,05ah,0f0h,0b4h,0c3h,000h,000h,000h,003h,000h,000h,007h	; 444f  .....Z..........
	defb 096h,0b4h,0f0h,01eh,0f0h,008h,000h,000h,034h,00ch,003h,069h,03ch,078h,0f0h,0b4h	; 445f  ........4..i<x..
	defb 0f0h,086h,000h,000h,078h,0c2h,012h,083h,069h,0f0h,0f0h,0f0h,0f0h,02dh,008h,007h	; 446f  ....x...i....-..
	defb 0f0h,0c2h,001h,008h,078h,0f0h,0f0h,0f0h,0e1h,078h,087h,078h,078h,0c2h,000h,000h	; 447f  ....x....x.xx...
	defb 05ah,0f0h,0f0h,0e1h,01eh,0f0h,0d2h,0f0h,0b4h,00ch,000h,000h,05ah,0f0h,0e1h,03ch	; 448f  Z...........Z..<
	defb 0d2h,0f0h,0f0h,0f0h,00bh,000h,000h,000h,05ah,0f0h,01eh,0b4h,087h,078h,0f0h,0e1h	; 449f  ........Z....x..
	defb 000h,000h,000h,000h,05ah,0c3h,078h,0c3h,00ch,007h,0f0h,0c2h,000h,000h,000h,000h	; 44af  ....Z.x.........
	defb 03ch,0f0h,0f0h,086h,000h,001h,01eh,00ch,000h,000h,000h,001h,078h,0f0h,0e1h,008h	; 44bf  <...........x...
	defb 000h,000h,001h,000h,000h,000h,000h,01eh,096h,0f0h,086h,000h,000h,000h,000h,000h	; 44cf  ................
	defb 000h,000h,000h,05ah,0e1h,00fh,008h,000h,000h,000h,000h,000h,000h,000h,000h,069h	; 44df  ...Z...........i
	defb 0f0h,087h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03ch,03ch,0c2h,000h,000h	; 44ef  ...........<<...
	defb 000h,000h,000h,000h,000h,000h,000h,034h,0d2h,0c2h,000h,000h,000h,000h,000h,000h	; 44ff  .......4........
	defb 000h,000h,008h,018h,034h,084h,000h,000h,03ch,00ch,000h,000h,034h,0c2h,000h,003h	; 450f  ....4...<...4...
	defb 0f0h,0c3h,000h,000h,078h,0c2h,000h,034h,078h,0e1h,000h,000h,087h,00eh,000h,069h	; 451f  ....x..4x......i
	defb 04bh,078h,008h,000h,04bh,0c2h,003h,05ah,0b4h,02dh,000h,000h,01eh,0c2h,034h,05ah	; 452f  Kx..K..Z.-....4Z
	defb 0c3h,078h,008h,000h,05ah,0c2h,078h,02dh,0b4h,0c3h,084h,000h,096h,0c3h,00fh,00fh	; 453f  .x..Z.x-........
	defb 04bh,078h,0c2h,000h,05ah,0f0h,0c3h,078h,0b4h,087h,04ah,000h,00fh,0e1h,0e1h,0b4h	; 454f  Kx..Z..x..J.....
	defb 0c3h,0f0h,086h,000h,04ah,03ch,01eh,00fh,03ch,00fh,069h,000h,0a5h,034h,0f0h,03ch	; 455f  ....J<..<.i..4.<
	defb 0f0h,096h,03ch,008h,04ah,04bh,0f0h,0d2h,0f0h,0d2h,0b4h,008h,00fh,084h,01eh,0e1h	; 456f  ..<.JK..........
	defb 0f0h,0d2h,0d2h,008h,04bh,084h,001h,0b4h,078h,096h,0d2h,008h,0a5h,008h,001h,0d2h	; 457f  ....K...x.......
	defb 078h,096h,0c3h,084h,04ah,000h,001h,069h,0b4h,096h,096h,0c2h,000h,000h,000h,03ch	; 458f  x...J..i.......<
	defb 0c3h,069h,01eh,0c2h,000h,000h,000h,034h,0f0h,0f0h,01eh,0c2h,000h,000h,000h,016h	; 459f  .i.....4........
	defb 0e1h,05ah,087h,084h,000h,000h,000h,003h,0c3h,0d2h,00fh,008h,000h,000h,000h,001h	; 45af  .Z..............
	defb 0d2h,0a5h,012h,086h,000h,000h,000h,001h,00fh,00fh,012h,0e1h,000h,000h,000h,001h	; 45bf  ................
	defb 0e1h,0c3h,02dh,05ah,004h,008h,000h,000h,000h,000h,00ah,00ah,00ah,00ah,0a5h,0a5h	; 45cf  ..-Z............
	defb 0a5h,0a5h,05ah,05ah,05ah,05ah,0a5h,0a5h,0a5h,0a5h,00ah,00ah,00ah,00ah,000h,000h	; 45df  ..ZZZZ..........
	defb 000h,000h,000h,000h,000h,000h,006h,018h,000h,000h,007h,00ch,000h,000h,000h,001h	; 45ef  ................
	defb 078h,0c3h,000h,000h,000h,034h,0b4h,0f0h,008h,000h,000h,034h,04bh,0e1h,000h,000h	; 45ff  x....4.....4K...
	defb 000h,069h,0f0h,04bh,000h,000h,001h,0d2h,0c3h,0f0h,008h,000h,001h,0c3h,0f0h,0c3h	; 460f  .i.K............
	defb 084h,000h,001h,0c3h,04bh,0f0h,084h,000h,001h,02dh,03ch,00fh,084h,000h,001h,0f0h	; 461f  ....K....-<.....
	defb 00fh,0f0h,00ch,000h,012h,0f0h,078h,00fh,00eh,000h,012h,0e1h,078h,0e1h,069h,000h	; 462f  ......x.....x.i.
	defb 012h,0e1h,03ch,0e1h,0f0h,00fh,003h,00fh,0c3h,01eh,0c3h,0d2h,034h,0c3h,0f0h,0f0h	; 463f  ..<.........4...
	defb 096h,0b4h,034h,0c2h,069h,0f0h,03ch,078h,05ah,00ch,016h,0f0h,069h,0f0h,078h,0c3h	; 464f  ..4.i.<xZ...i.x.
	defb 001h,02dh,0d2h,0f0h,078h,0f0h,00fh,00bh,0b4h,0f0h,034h,0e1h,078h,084h,03ch,0f0h	; 465f  .-..x.....4.x.<.
	defb 003h,00fh,0f0h,0c2h,007h,0d2h,000h,000h,03ch,0c2h,000h,00fh,000h,000h,003h,0c2h	; 466f  ........<.......
	defb 000h,000h,000h,000h,000h,00ch,000h,000h,008h,018h,000h,000h,003h,0f0h,0c3h,000h	; 467f  ................
	defb 000h,000h,000h,000h,03ch,0f0h,0f0h,008h,000h,000h,000h,001h,0d2h,0f0h,0f0h,084h	; 468f  ....<...........
	defb 000h,000h,000h,012h,078h,0f0h,0f0h,0c2h,000h,000h,000h,025h,0f0h,00fh,03ch,0c2h	; 469f  ....x......%..<.
	defb 000h,000h,000h,05ah,069h,0f0h,0d2h,0c2h,000h,000h,001h,0a5h,0e1h,0c3h,01eh,084h	; 46af  ...Zi...........
	defb 000h,000h,001h,0d2h,0f0h,00fh,085h,008h,000h,000h,000h,02dh,0c3h,04bh,04bh,084h	; 46bf  ...........-.KK.
	defb 003h,008h,000h,003h,00fh,03ch,0b4h,008h,034h,008h,000h,000h,025h,00fh,00fh,000h	; 46cf  .....<..4...%...
	defb 078h,008h,000h,00fh,069h,02dh,0c3h,00dh,0f0h,008h,001h,0e1h,0e1h,00fh,00fh,0d2h	; 46df  x...i-..........
	defb 0f0h,008h,012h,0e1h,0e1h,00fh,04bh,03ch,0e1h,000h,034h,0e1h,0d2h,00fh,0c3h,078h	; 46ef  ......K<..4....x
	defb 0c2h,000h,078h,0c3h,03ch,087h,0c3h,0f0h,084h,000h,0e1h,087h,03ch,0d2h,03ch,0f0h	; 46ff  ..x.<.......<.<.
	defb 008h,002h,0f0h,00fh,00fh,0c3h,078h,0c3h,00eh,025h,0f0h,0f0h,01eh,01eh,0f0h,03ch	; 470f  ......x..%.....<
	defb 0e1h,012h,078h,0e1h,00fh,0b4h,0c3h,0f0h,087h,01eh,034h,0d2h,0e1h,04bh,00fh,0e1h	; 471f  ..x.......4..K..
	defb 03ch,01eh,012h,0d2h,0f0h,02dh,0e1h,078h,087h,0e1h,001h,0d2h,0f0h,01eh,0e1h,03ch	; 472f  <....-.x.......<
	defb 0e0h,00eh,000h,00fh,0e1h,078h,0c2h,007h,00eh,000h,008h,018h,025h,000h,000h,000h	; 473f  .....x......%...
	defb 000h,00ch,000h,000h,069h,000h,000h,001h,00dh,0c2h,000h,000h,069h,000h,000h,01eh	; 474f  ....i.......i...
	defb 0c3h,069h,000h,000h,069h,000h,003h,0f0h,03ch,0b4h,00ch,000h,0e1h,000h,03ch,0f0h	; 475f  .i..i...<.....<.
	defb 0c3h,078h,0c2h,000h,0e1h,001h,0b4h,0f0h,0f0h,078h,0e1h,000h,0e1h,012h,070h,0f0h	; 476f  .x.......x....p.
	defb 0f0h,0b4h,0f0h,008h,0e1h,024h,0b0h,00fh,03ch,087h,0b4h,084h,0e1h,034h,0e1h,0f0h	; 477f  .....$..<....4..
	defb 0d2h,0c3h,078h,0c2h,0e1h,058h,061h,0c3h,01eh,0c3h,0f0h,084h,0e1h,078h,0c3h,00fh	; 478f  ..x..Xa......x..
	defb 096h,05ah,0f0h,008h,0e1h,016h,096h,04bh,04bh,096h,0f0h,008h,0e1h,007h,00fh,03ch	; 479f  .Z.....KK......<
	defb 0b4h,03ch,0e1h,000h,0e1h,03ch,03ch,00fh,00fh,078h,0e1h,000h,0e1h,03ch,0c3h,02dh	; 47af  .<...<<..x...<.-
	defb 0c3h,0b4h,0c2h,000h,069h,0f0h,03ch,0c3h,00fh,0d2h,084h,000h,069h,03ch,0c3h,0f0h	; 47bf  ....i.<.....i<..
	defb 0c3h,0b4h,008h,000h,02dh,00fh,03ch,096h,0f0h,02dh,000h,000h,0f0h,0b4h,0b4h,0f0h	; 47cf  ....-.<..-......
	defb 00fh,078h,008h,000h,00fh,01eh,087h,0b4h,0c3h,069h,00ch,000h,0f0h,078h,008h,069h	; 47df  .x.......i...x.i
	defb 0f0h,01eh,0c2h,000h,0e1h,02dh,000h,016h,078h,0e1h,0c2h,000h,0e1h,04ah,000h,003h	; 47ef  .....-..x....J..
	defb 0b4h,0e1h,0e1h,000h,0c3h,084h,000h,016h,05ah,0e1h,0e1h,000h,00ah,018h,000h,000h	; 47ff  ........Z.......
	defb 000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,008h,03ch,008h,000h,000h,000h	; 480f  ...........<....
	defb 000h,000h,000h,003h,087h,0c3h,084h,00fh,00eh,000h,000h,000h,000h,03ch,0c3h,00dh	; 481f  .............<..
	defb 00bh,0f0h,069h,008h,000h,000h,001h,0f0h,0e1h,012h,03ch,0f0h,096h,008h,000h,000h	; 482f  ..i.......<.....
	defb 012h,087h,0c2h,012h,0f0h,0f0h,0c3h,084h,000h,000h,034h,0f0h,00eh,012h,0f0h,0f0h	; 483f  ..........4.....
	defb 0e1h,0c2h,000h,000h,034h,0f0h,0e1h,001h,078h,0f0h,0e1h,0c2h,000h,000h,012h,0f0h	; 484f  ....4...x.......
	defb 0f0h,00fh,0d2h,0f0h,0e1h,0c2h,000h,000h,001h,078h,0c3h,0e1h,078h,078h,0e1h,069h	; 485f  .........x..xx.i
	defb 000h,000h,000h,034h,0d2h,0d2h,087h,096h,0f0h,03ch,008h,000h,000h,003h,03ch,0d2h	; 486f  ...4.....<....<.
	defb 0f0h,02dh,078h,0c3h,008h,000h,000h,000h,069h,03ch,0e1h,0f0h,00fh,00ch,000h,00ch	; 487f  .-x.....i<......
	defb 000h,001h,0c3h,0f0h,0e1h,0f0h,087h,000h,00fh,0c3h,000h,012h,0d2h,0f0h,0e1h,0f0h	; 488f  ................
	defb 0e1h,007h,0c3h,0f0h,000h,034h,0b4h,0f0h,0e1h,0d2h,0f0h,03ch,0c3h,0f0h,000h,078h	; 489f  .....4.....<...x
	defb 03ch,0f0h,0d2h,05ah,078h,0f0h,0c3h,0f0h,000h,069h,069h,0e1h,0a5h,069h,0f0h,0f0h	; 48af  <..Zx....ii..i..
	defb 0c3h,0e1h,001h,0c3h,0f0h,096h,05ah,00eh,05ah,05ah,0b4h,00eh,003h,096h,0f0h,04bh	; 48bf  ......Z.ZZ.....K
	defb 0a5h,000h,034h,0a5h,0e1h,000h,034h,078h,0f0h,0b4h,04ah,000h,003h,00fh,00eh,000h	; 48cf  ..4...4x..J.....
	defb 025h,0f0h,0f0h,05ah,00ch,000h,000h,000h,000h,000h,078h,0f0h,0e1h,0a5h,000h,000h	; 48df  %..Z......x.....
	defb 000h,000h,000h,000h,078h,0f0h,0f0h,04ah,000h,000h,000h,000h,000h,000h,008h,020h	; 48ef  ....x..J....... 
	defb 000h,000h,00fh,008h,001h,078h,084h,000h,000h,003h,0f0h,086h,016h,0e1h,04ah,000h	; 48ff  .....x........J.
	defb 000h,034h,0f0h,0e1h,078h,0c3h,00ch,000h,000h,04bh,01eh,0f0h,0f0h,0f0h,0c2h,000h	; 490f  .4..x....K......
	defb 000h,00ch,034h,0c3h,00fh,0f0h,0e1h,000h,001h,084h,078h,0f0h,03ch,0e1h,078h,008h	; 491f  ..4.......x.<.x.
	defb 001h,085h,0f0h,0f0h,0f0h,0f0h,01eh,084h,000h,01ah,0e1h,0f0h,0f0h,078h,087h,084h	; 492f  .............x..
	defb 000h,016h,0d2h,0f0h,0f0h,0b4h,085h,084h,000h,078h,01eh,0f0h,078h,0c3h,0c2h,00ch	; 493f  .........x..x...
	defb 001h,0c3h,03ch,0c3h,03ch,0c3h,087h,000h,001h,084h,069h,03ch,01eh,0e1h,069h,004h	; 494f  ..<.<.....i<..i.
	defb 000h,008h,069h,0f0h,0c3h,069h,02dh,04ah,000h,000h,069h,0e1h,0f0h,03ch,02dh,004h	; 495f  ..i..i-J..i..<-.
	defb 003h,000h,04ah,03ch,0f0h,01eh,00bh,000h,016h,009h,004h,078h,0e1h,016h,008h,000h	; 496f  ..J<.......x....
	defb 001h,012h,008h,034h,086h,000h,004h,000h,003h,001h,000h,034h,0a5h,000h,04bh,000h	; 497f  ...4.......4..K.
	defb 012h,00bh,000h,034h,0c2h,000h,004h,001h,001h,034h,008h,034h,0c2h,000h,000h,016h	; 498f  ...4.....4.4....
	defb 000h,007h,000h,034h,0a5h,000h,002h,001h,000h,000h,000h,034h,02dh,000h,025h,000h	; 499f  ...4.......4-.%.
	defb 000h,000h,000h,034h,0a5h,000h,003h,000h,000h,000h,000h,034h,0e1h,000h,000h,000h	; 49af  ...4.......4....
	defb 000h,000h,000h,078h,0d2h,00ch,000h,000h,000h,000h,000h,078h,0f0h,084h,000h,000h	; 49bf  ...x.......x....
	defb 000h,000h,001h,0f0h,087h,084h,000h,000h,000h,000h,012h,078h,0f0h,0c3h,000h,000h	; 49cf  ...........x....
	defb 008h,001h,03ch,0f0h,0f0h,0b4h,00ch,003h,084h,01eh,0a5h,03ch,0b4h,0c3h,0c2h,03ch	; 49df  ..<........<...<
	defb 0c3h,0a5h,078h,0f0h,0f0h,0f0h,0c3h,0e1h,0f0h,0a5h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 49ef  ..x.............
	defb 008h,018h,000h,002h,034h,008h,000h,001h,000h,000h,000h,02dh,003h,000h,002h,012h	; 49ff  ....4......-....
	defb 008h,002h,000h,002h,000h,008h,025h,001h,000h,025h,004h,003h,003h,084h,002h,004h	; 4a0f  ......%..%......
	defb 003h,002h,04ah,034h,02dh,00ch,000h,04ah,034h,00ch,004h,04bh,003h,04bh,000h,025h	; 4a1f  ..J4-..J4..K.K.%
	defb 003h,0c2h,001h,084h,012h,03ch,008h,034h,008h,069h,012h,008h,034h,00bh,084h,034h	; 4a2f  .....<.4.i..4..4
	defb 008h,03ch,034h,008h,034h,009h,0c2h,078h,086h,03ch,034h,008h,078h,009h,0c3h,0d2h	; 4a3f  .<4.4..x.<4.x...
	defb 04ah,025h,078h,009h,0f0h,009h,0e1h,0f0h,0c2h,034h,0b4h,01eh,0d2h,085h,0e1h,0e1h	; 4a4f  J%x......4......
	defb 0e1h,078h,0f0h,03ch,0e1h,0d2h,0f0h,03ch,0b4h,069h,0b4h,078h,078h,04bh,0f0h,00fh	; 4a5f  .x.<...<.i.xxK..
	defb 00fh,0f0h,0f0h,03ch,0e1h,087h,0b4h,0c3h,03ch,0f0h,0f0h,0b4h,078h,0b4h,0f0h,0f0h	; 4a6f  ...<....<...x...
	defb 0b4h,0b4h,0e1h,0c3h,0d2h,03ch,0f0h,0b4h,0f0h,0f0h,0f0h,0f0h,00fh,078h,0f0h,0f0h	; 4a7f  .....<.......x..
	defb 03ch,0e1h,078h,096h,0c3h,0f0h,0e1h,0f0h,0e1h,0e1h,034h,0d2h,03ch,0a5h,0f0h,0e1h	; 4a8f  <.x.......4.<...
	defb 0f0h,0c2h,034h,0f0h,0f0h,0e1h,0f0h,0f0h,01ch,0c2h,012h,0b4h,0f0h,04bh,0d2h,0e1h	; 4a9f  ..4..........K..
	defb 078h,084h,001h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,008h,000h,03ch,0d2h,0f0h,0f0h,0a5h	; 4aaf  x..........<....
	defb 0c3h,000h,006h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4abf  ................
	defb 000h,000h,030h,02dh,000h,000h,000h,000h,0c3h,0e1h,000h,000h,000h,030h,03ch,02dh	; 4acf  ..0-.........0<-
	defb 000h,000h,000h,0c3h,0c3h,02dh,000h,000h,030h,03ch,00fh,02dh,000h,000h,061h,0c3h	; 4adf  .....-..0<.-..a.
	defb 02dh,0a5h,000h,000h,0e1h,0c3h,00fh,00fh,00fh,00eh,0e1h,0c3h,04bh,0b4h,0f0h,0e1h	; 4aef  -...........K...
	defb 0e1h,0d2h,02dh,096h,00fh,0d2h,0e1h,0c3h,05ah,04bh,03ch,01eh,069h,0d2h,069h,096h	; 4aff  ..-.....ZK<.i.i.
	defb 0c3h,0d2h,034h,00fh,087h,03ch,03ch,0d2h,003h,0f0h,0f0h,0c3h,0f0h,0d2h,001h,087h	; 4b0f  ..4..<<.........
	defb 00fh,05ah,0f0h,0d2h,001h,0b4h,0f0h,05ah,0f0h,02dh,001h,0b4h,0f0h,05ah,0c3h,0c2h	; 4b1f  .Z.....Z.-...Z..
	defb 001h,0b4h,0f0h,05ah,03ch,00ch,001h,0b4h,0f0h,04bh,0c3h,000h,001h,087h,00fh,078h	; 4b2f  ...Z<....K.....x
	defb 00ch,000h,001h,0f0h,0f0h,0c3h,000h,000h,001h,00fh,00fh,00ch,000h,000h,000h,000h	; 4b3f  ................
	defb 000h,000h,000h,000h,002h,010h,000h,001h,00ch,016h,0c3h,01eh,03ch,096h,0c3h,01eh	; 4b4f  ............<...
	defb 0f0h,05ah,00fh,096h,0f0h,05ah,00fh,0d2h,0f0h,0a5h,0f0h,02dh,00fh,04bh,0f0h,04ah	; 4b5f  .Z...Z.....-.K.J
	defb 0e1h,084h,01eh,008h,0e1h,000h,002h,010h,000h,000h,00fh,00fh,0f0h,0f0h,00fh,00fh	; 4b6f  ................
	defb 0f0h,0f0h,0f0h,0f0h,00fh,00fh,0f0h,0f0h,00fh,00fh,0f0h,0f0h,0f0h,0f0h,00fh,00fh	; 4b7f  ................
	defb 0f0h,0f0h,0f0h,0f0h,00fh,00fh,0f0h,0f0h,006h,010h,000h,000h,078h,0c2h,000h,000h	; 4b8f  ............x...
	defb 000h,001h,0e1h,0e1h,000h,002h,000h,001h,096h,0a5h,000h,025h,000h,001h,0b4h,0f0h	; 4b9f  ...........%....
	defb 008h,04bh,000h,000h,03ch,078h,009h,0f0h,000h,000h,01eh,0e1h,003h,0c3h,000h,000h	; 4baf  .K..<x..........
	defb 078h,078h,03ch,00eh,000h,000h,078h,087h,069h,069h,000h,000h,03ch,0e1h,0c3h,086h	; 4bbf  xx<...x.ii..<...
	defb 000h,000h,04bh,0f0h,096h,04ah,000h,000h,078h,03ch,00dh,004h,000h,000h,034h,087h	; 4bcf  ..K..J..x<....4.
	defb 084h,000h,000h,000h,034h,0f0h,008h,000h,000h,000h,012h,0f0h,008h,000h,000h,000h	; 4bdf  ....4...........
	defb 001h,0e1h,000h,000h,000h,000h,012h,0e1h,000h,000h,006h,010h,000h,000h,012h,0f0h	; 4bef  ................
	defb 086h,000h,000h,000h,003h,078h,0e1h,000h,000h,000h,012h,0b4h,0f0h,008h,000h,000h	; 4bff  .....x..........
	defb 012h,0d2h,0f0h,084h,000h,000h,012h,0e1h,078h,0c2h,000h,000h,012h,0c2h,016h,0c2h	; 4c0f  ........x.......
	defb 000h,000h,01eh,0c2h,001h,0c2h,001h,009h,0c3h,0c2h,012h,084h,012h,096h,0e1h,0c2h	; 4c1f  ................
	defb 034h,084h,012h,078h,0f0h,084h,034h,084h,012h,087h,00fh,008h,012h,084h,034h,008h	; 4c2f  4..x..4.......4.
	defb 000h,000h,012h,084h,025h,000h,000h,000h,001h,084h,025h,000h,000h,000h,012h,04ah	; 4c3f  ....%.....%....J
	defb 002h,000h,000h,000h,012h,0e1h,000h,000h,000h,000h,001h,03ch,004h,010h,000h,001h	; 4c4f  ...........<....
	defb 0f0h,084h,000h,001h,0f0h,084h,000h,000h,078h,0c2h,000h,000h,034h,0c2h,000h,000h	; 4c5f  ........x...4...
	defb 012h,0e1h,000h,000h,001h,0e1h,000h,000h,000h,078h,000h,000h,003h,0b4h,000h,000h	; 4c6f  .........x......
	defb 034h,069h,000h,000h,069h,0e1h,000h,000h,04bh,0c2h,000h,001h,00fh,084h,000h,012h	; 4c7f  4i..i...K.......
	defb 096h,008h,000h,012h,096h,084h,000h,001h,03ch,0c2h,000h,000h,003h,069h,006h,010h	; 4c8f  ........<....i..
	defb 000h,000h,034h,069h,086h,000h,000h,000h,034h,0e1h,0e1h,000h,000h,000h,012h,0e1h	; 4c9f  ..4i....4.......
	defb 0f0h,008h,000h,000h,012h,0e1h,0f0h,084h,000h,000h,003h,0e1h,078h,0c2h,000h,000h	; 4caf  ............x...
	defb 012h,0c2h,016h,0c2h,000h,000h,01eh,0c2h,001h,0c2h,001h,009h,0c3h,0c2h,012h,084h	; 4cbf  ................
	defb 012h,096h,0e1h,0c2h,034h,084h,012h,078h,0f0h,084h,034h,084h,012h,087h,00fh,008h	; 4ccf  ....4..x..4.....
	defb 012h,084h,034h,008h,000h,000h,012h,084h,025h,000h,000h,000h,001h,084h,025h,000h	; 4cdf  ..4.....%.....%.
	defb 000h,000h,012h,04ah,002h,000h,000h,000h,012h,0e1h,000h,000h,000h,000h,001h,03ch	; 4cef  ...J...........<
	defb 008h,008h,006h,005h,00fh,003h,000h,007h,009h,0c2h,069h,05ah,0f0h,03ch,008h,078h	; 4cff  ..........iZ.<.x
	defb 085h,0c2h,069h,05ah,087h,034h,008h,069h,04bh,0c2h,078h,0d2h,086h,034h,008h,069h	; 4d0f  ..iZ.4.iK.x..4.i
	defb 04bh,0c2h,078h,0d2h,0e1h,034h,008h,078h,085h,0c2h,069h,05ah,087h,034h,00eh,069h	; 4d1f  K.x..4.x..iZ.4.i
	defb 009h,0c2h,069h,05ah,0f0h,03ch,0e1h,069h,000h,00ch,006h,005h,00fh,003h,00eh,006h	; 4d2f  ..iZ.<.i........
	defb 001h,0c2h,008h,008h,000h,001h,0c2h,000h,000h,000h,000h,001h,000h,000h,02dh,000h	; 4d3f  ..............-.
	defb 000h,000h,000h,012h,000h,000h,007h,00fh,00eh,00fh,00fh,03ch,00fh,00eh,052h,078h	; 4d4f  ...........<..Rx
	defb 0e1h,0b4h,0f0h,0f0h,0a5h,0a5h,096h,00fh,00fh,096h,0f0h,0f0h,05ah,05ah,0f0h,0f0h	; 4d5f  ............ZZ..
	defb 0f0h,0c3h,00fh,03ch,0f0h,0e1h,02dh,00fh,00fh,00ch,000h,012h,0f0h,0c3h,0c2h,000h	; 4d6f  ...<..-.........
	defb 000h,000h,000h,001h,006h,010h,004h,000h,001h,084h,000h,02dh,04bh,000h,001h,084h	; 4d7f  ...........-K...
	defb 001h,0c2h,034h,00ch,012h,0c2h,016h,084h,003h,0c3h,03ch,0e1h,078h,084h,001h,0f0h	; 4d8f  ..4.......<.x...
	defb 0f0h,0f0h,0f0h,008h,000h,069h,069h,0a5h,0d2h,008h,000h,02dh,0a5h,0a5h,05ah,087h	; 4d9f  .....ii....-..Z.
	defb 007h,0e1h,069h,0a5h,096h,0f0h,078h,0e1h,0a5h,0a5h,096h,087h,007h,0e1h,078h,069h	; 4daf  ..i...x.......xi
	defb 0c3h,008h,000h,03ch,0f0h,0f0h,0f0h,008h,000h,012h,0f0h,0f0h,0f0h,084h,000h,034h	; 4dbf  ...<...........4
	defb 0c3h,0f0h,01eh,0c2h,000h,078h,00ch,069h,001h,069h,001h,0c3h,000h,025h,000h,016h	; 4dcf  .....x.i.i...%..
	defb 001h,00ch,000h,025h,000h,001h,006h,018h,001h,069h,0f0h,0f0h,069h,00ch,012h,096h	; 4ddf  ...%.....i..i...
	defb 0f0h,0f0h,096h,084h,012h,087h,0f0h,0c3h,01eh,084h,012h,096h,00fh,03ch,096h,084h	; 4def  .............<..
	defb 025h,096h,0e1h,078h,096h,04ah,069h,01eh,0e1h,078h,087h,04ah,078h,096h,0e1h,078h	; 4dff  %..x.Ji..x.Jx..x
	defb 096h,0c2h,025h,0e1h,00fh,00fh,078h,04ah,016h,0f0h,0f0h,0f0h,0f0h,086h,025h,078h	; 4e0f  ..%...xJ......%x
	defb 0f0h,078h,0e1h,04ah,016h,0b4h,0f0h,0f0h,096h,0c2h,034h,087h,00fh,00fh,01eh,0c2h	; 4e1f  .x.J......4.....
	defb 016h,096h,0e1h,078h,096h,0c2h,034h,096h,0e1h,078h,096h,0c2h,016h,096h,0e1h,078h	; 4e2f  ...x..4..x.....x
	defb 096h,0c2h,034h,096h,0e1h,078h,096h,0c2h,05ah,096h,0e1h,078h,087h,00eh,025h,01eh	; 4e3f  ..4..x..Z..x..%.
	defb 0e1h,078h,096h,0c2h,034h,087h,00fh,00fh,078h,04ah,012h,078h,0f0h,0f0h,0f0h,084h	; 4e4f  .x..4...xJ.x....
	defb 025h,0f0h,0e1h,0f0h,0e1h,008h,025h,01eh,0f0h,0f0h,096h,084h,012h,087h,00fh,00fh	; 4e5f  %.....%.........
	defb 01eh,008h,001h,069h,0f0h,096h,0e1h,000h,002h,008h,003h,008h,03ch,084h,04bh,04ah	; 4e6f  ...i........<.KJ
	defb 004h,02dh,001h,0c2h,012h,00fh,01eh,069h,0c3h,0b4h,00eh,018h,000h,000h,000h,000h	; 4e7f  .-.....i........
	defb 007h,034h,00bh,00fh,00fh,003h,000h,000h,003h,008h,000h,000h,000h,000h,078h,03ch	; 4e8f  .4............x<
	defb 03ch,0f0h,0f0h,03ch,00bh,00fh,03ch,008h,000h,000h,000h,00dh,0f0h,03ch,03ch,0f0h	; 4e9f  <..<..<......<<.
	defb 0f0h,03ch,03ch,0f0h,096h,008h,000h,000h,001h,0c3h,0f0h,03ch,03ch,0f0h,0f0h,03ch	; 4eaf  .<<........<<..<
	defb 03ch,0f0h,0b4h,008h,000h,000h,001h,0a5h,0f0h,03ch,03ch,0d2h,0f0h,03ch,02dh,0f0h	; 4ebf  <........<<..<-.
	defb 0b4h,008h,000h,000h,001h,0c3h,0b4h,03ch,03ch,0b4h,0e1h,02dh,01eh,05ah,03ch,008h	; 4ecf  .......<<..-.Z<.
	defb 000h,000h,000h,00ch,05ah,03ch,01eh,05ah,05ah,03ch,02dh,0a5h,096h,008h,000h,000h	; 4edf  ....Z<.ZZ<-.....
	defb 000h,000h,00fh,01eh,02dh,0a5h,0b4h,01eh,00ah,00ah,03ch,008h,000h,000h,000h,001h	; 4eef  ....-.....<.....
	defb 00fh,03ch,00fh,00fh,00fh,02dh,00fh,00ch,003h,008h,000h,000h,000h,012h,0f0h,0f0h	; 4eff  .<...-..........
	defb 0f0h,087h,078h,0f0h,0f0h,084h,000h,000h,000h,000h,000h,012h,0c3h,00fh,00fh,00fh	; 4f0f  ..x.............
	defb 00fh,00fh,00fh,00ch,000h,000h,000h,000h,007h,01eh,0d2h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4f1f  ................
	defb 0f0h,0c2h,000h,000h,000h,000h,078h,0f0h,0d2h,087h,00fh,00fh,00fh,00fh,00fh,0c2h	; 4f2f  ......x.........
	defb 000h,000h,000h,000h,078h,00fh,01eh,0b4h,0f0h,0f0h,0f0h,0f0h,0a5h,0c2h,000h,000h	; 4f3f  ....x...........
	defb 000h,000h,078h,078h,0f0h,0b4h,0f0h,0f0h,0f0h,0f0h,0c3h,0c2h,000h,000h,000h,000h	; 4f4f  ..xx............
	defb 078h,069h,00fh,03ch,0f0h,0f0h,0f0h,0f0h,0a5h,0c2h,000h,000h,001h,00fh,078h,069h	; 4f5f  xi.<..........xi
	defb 03ch,0f0h,0f0h,0f0h,0c3h,078h,0c3h,0c2h,000h,000h,012h,0f0h,0f0h,05ah,0d2h,0f0h	; 4f6f  <....x.......Z..
	defb 0f0h,0f0h,0b4h,0b4h,0a5h,0c2h,000h,000h,012h,0c3h,00fh,03ch,0e1h,0f0h,0f0h,0f0h	; 4f7f  ...........<....
	defb 078h,0d2h,04bh,0c2h,000h,000h,012h,096h,0f0h,078h,078h,078h,0f0h,0e1h,0e1h,0e1h	; 4f8f  x.K......xxx....
	defb 0a5h,0c2h,000h,000h,003h,01eh,05ah,069h,03ch,05ah,05ah,04bh,0c3h,069h,0c3h,0c2h	; 4f9f  ......Zi<ZZK.i..
	defb 000h,000h,001h,0a5h,0a5h,078h,078h,02dh,0a5h,0a5h,0e1h,0e1h,0a5h,0c2h,000h,000h	; 4faf  .....xx-........
	defb 000h,00ah,00ah,034h,0e1h,00fh,00fh,00fh,078h,0c3h,00fh,00ch,000h,000h,000h,000h	; 4fbf  ...4....x.......
	defb 000h,012h,0c2h,000h,000h,000h,034h,084h,000h,000h,000h,000h,006h,008h,012h,0e1h	; 4fcf  ......4.........
	defb 008h,078h,01ah,084h,034h,01eh,085h,087h,085h,0c2h,069h,001h,01ah,084h,04bh,0c2h	; 4fdf  .x..4.....i...K.
	defb 069h,016h,01ah,084h,04bh,0c2h,069h,078h,096h,084h,04bh,0c2h,069h,016h,096h,084h	; 4fef  i...K.ix..K.i...
	defb 04bh,0c2h,034h,03ch,085h,0c3h,085h,0c2h,012h,0f0h,008h,078h,008h,069h,002h,010h	; 4fff  K.4<.......x.i..
	defb 015h,002h,015h,002h,015h,002h,015h,002h,017h,003h,02bh,03fh,015h,002h,015h,002h	; 500f  ..........+?....
	defb 015h,002h,015h,002h,015h,002h,015h,002h,017h,003h,02bh,03fh,015h,002h,015h,002h	; 501f  ..........+?....
	defb 010h,010h,000h,003h,0f0h,087h,008h,000h,000h,000h,000h,007h,00fh,00fh,00fh,00fh	; 502f  ................
	defb 000h,000h,000h,03ch,0f0h,0e1h,00fh,00fh,00fh,00fh,00fh,078h,0f0h,0f0h,0f0h,0f0h	; 503f  ...<.......x....
	defb 00eh,000h,003h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,00fh	; 504f  ................
	defb 069h,000h,034h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0f0h	; 505f  i.4.............
	defb 01eh,00ch,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,03ch,096h	; 506f  ..x...........<.
	defb 0c3h,0c2h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,078h,00fh	; 507f  ..............x.
	defb 0e1h,068h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,0e1h,00fh	; 508f  .h..............
	defb 078h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0c3h,00fh	; 509f  xx..............
	defb 03ch,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0c3h,069h	; 50af  <<.............i
	defb 03ch,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0c3h,03ch	; 50bf  <<.............<
	defb 03ch,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0c3h,03ch	; 50cf  <<.............<
	defb 01eh,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,0e1h,03ch	; 50df  .<.............<
	defb 01eh,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,078h,03ch	; 50ef  ..............x<
	defb 00fh,0c2h,078h,0f0h,0f0h,0f0h,0c3h,00fh,00fh,00fh,00fh,0f0h,0f0h,0f0h,01eh,0e1h	; 50ff  ..x.............
	defb 01eh,084h,034h,0f0h,0f0h,0c3h,00ch,000h,000h,000h,000h,00fh,0f0h,0f0h,0c3h,00fh	; 510f  ..4.............
	defb 03ch,008h,012h,0f0h,0c3h,00ch,000h,000h,000h,000h,000h,000h,00fh,0f0h,0f0h,0f0h	; 511f  <...............
	defb 0c3h,000h,00eh,008h,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 512f  ....<...........
	defb 0f0h,00eh,0b4h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,04ah	; 513f  ...............J
	defb 0c3h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,03ch,0c2h,0f0h,0f0h	; 514f  ............<...
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0d2h,0c2h,03ch,03ch,0f0h,0f0h	; 515f  ............<<..
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,03ch,086h,0c3h,0f0h,0f0h,0f0h,0f0h,0f0h	; 516f  ........<.......
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0d2h,086h,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 517f  ........<.......
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,00eh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 518f  ................
	defb 0f0h,0f0h,0f0h,00eh,00eh,008h,0f0h,0c3h,03ch,0f0h,0e1h,01eh,0c3h,078h,0f0h,087h	; 519f  ........<....x..
	defb 0f0h,00fh,0c3h,0e1h,0f0h,03ch,01eh,0f0h,0f0h,03ch,0f0h,03ch,0f0h,03ch,0c3h,0f0h	; 51af  .....<...<.<.<..
	defb 03ch,0e1h,0e1h,03ch,0e1h,0f0h,0e1h,01eh,0f0h,01eh,0e1h,03ch,087h,0f0h,078h,0e1h	; 51bf  <..<.......<..x.
	defb 0e1h,03ch,0f0h,0f0h,0e1h,0d2h,0f0h,00fh,0c3h,03ch,00fh,0f0h,0f0h,0e1h,0c3h,03ch	; 51cf  .<.......<.....<
	defb 0f0h,0f0h,0e1h,0d2h,0f0h,02dh,0d2h,03ch,00fh,01eh,0f0h,0e1h,0c3h,03ch,01eh,0f0h	; 51df  .....-.<.....<..
	defb 0c3h,0c3h,0f0h,03ch,03ch,03ch,00fh,00fh,0f0h,0e1h,0c3h,03ch,0c3h,0f0h,0c3h,0c3h	; 51ef  ...<<<.....<....
	defb 0f0h,03ch,0f0h,03ch,00fh,0e1h,0f0h,0e1h,0c3h,03ch,0c3h,0f0h,0c3h,00fh,0f0h,03ch	; 51ff  .<.<.....<.....<
	defb 0f0h,03ch,00fh,0f0h,03ch,0e1h,00eh,008h,0f0h,03ch,00fh,0f0h,0c3h,0c3h,0f0h,03ch	; 520f  .<..<....<.....<
	defb 0f0h,03ch,0c3h,0f0h,078h,0e1h,0f0h,0c3h,00fh,03ch,01eh,0e1h,03ch,00fh,0f0h,00fh	; 521f  .<..x....<..<...
	defb 0f0h,00fh,00fh,0e1h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 522f  ................
	defb 0f0h,0e1h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h	; 523f  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0f0h,0f0h	; 524f  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0f0h,0c3h,03ch,0c3h	; 525f  ..............<.
	defb 03ch,0f0h,00fh,0f0h,00fh,0c3h,0c3h,00fh,03ch,0c3h,0f0h,03ch,0c3h,0f0h,00fh,0c3h	; 526f  <.......<..<....
	defb 03ch,0c3h,0f0h,03ch,0f0h,03ch,00fh,0c3h,00eh,008h,0c3h,03ch,0c3h,03ch,00fh,0c3h	; 527f  <..<.<.....<.<..
	defb 03ch,00fh,0f0h,03ch,0f0h,03ch,00fh,0c3h,0c3h,03ch,0c3h,03ch,00fh,0c3h,03ch,00fh	; 528f  <..<.<...<.<..<.
	defb 0c3h,0f0h,0f0h,03ch,00fh,0c3h,0c3h,03ch,0c3h,03ch,087h,0c3h,078h,00fh,00fh,0f0h	; 529f  ...<...<.<..x...
	defb 0f0h,03ch,00fh,0c3h,0c3h,03ch,0c3h,03ch,0c3h,0c3h,0f0h,00fh,00fh,0f0h,0f0h,00fh	; 52af  .<...<.<........
	defb 01eh,0c3h,0c3h,03ch,0c3h,03ch,0c3h,00fh,0f0h,00fh,0c3h,0f0h,0f0h,00fh,03ch,0c3h	; 52bf  ...<.<........<.
	defb 0c3h,03ch,0c3h,03ch,0e1h,01eh,0f0h,00fh,0f0h,078h,0f0h,03ch,096h,0c3h,0f0h,03ch	; 52cf  .<.<.....x.<...<
	defb 0c3h,0f0h,0f0h,03ch,0f0h,0c3h,0f0h,03ch,0f0h,03ch,0e1h,0c3h,0f0h,0c3h,03ch,0f0h	; 52df  ...<...<.<....<.
	defb 0f0h,0f0h,0f0h,0f0h,00fh,00fh,0c3h,00fh,0f0h,00fh,00eh,008h,0f0h,0f0h,0f0h,0f0h	; 52ef  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0f0h,0e1h,00fh,0e1h,00fh,0f0h	; 52ff  ................
	defb 0c3h,03ch,0e1h,01eh,0e1h,01eh,0f0h,0c3h,0f0h,0f0h,03ch,03ch,03ch,03ch,087h,0c3h	; 530f  .<........<<<<..
	defb 0c3h,0e1h,0c3h,0e1h,0f0h,0c3h,0f0h,0f0h,03ch,03ch,03ch,03ch,00fh,0f0h,0c3h,0f0h	; 531f  ........<<<<....
	defb 0c3h,0f0h,0f0h,0c3h,0f0h,0f0h,00fh,0f0h,00fh,0f0h,00fh,03ch,0f0h,03ch,0f0h,03ch	; 532f  ...........<.<.<
	defb 0f0h,0c3h,0f0h,0f0h,03ch,0f0h,03ch,078h,00fh,0f0h,0f0h,0c3h,0f0h,0c3h,0f0h,0c3h	; 533f  ....<.<x........
	defb 0f0h,0f0h,03ch,0f0h,03ch,0b4h,087h,0c3h,0d2h,0c3h,0d2h,0c3h,0f0h,0c3h,0f0h,0e1h	; 534f  ..<.<...........
	defb 0f0h,0e1h,03ch,0c3h,0c3h,03ch,0e1h,01eh,0e1h,01eh,0f0h,0c3h,00eh,008h,0f0h,0f0h	; 535f  ..<..<..........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,078h,0f0h,0f0h,0f0h	; 536f  ............x...
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,078h,0f0h,0f0h,0f0h,0f0h,0f0h	; 537f  ..........x.....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 538f  ........x.......
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 539f  ......x.........
	defb 0f0h,0f0h,0f0h,0c3h,078h,0c3h,04bh,00fh,0f0h,0c3h,0c3h,00fh,03ch,0f0h,087h,03ch	; 53af  ....x.K.....<..<
	defb 03ch,0c3h,078h,0f0h,00fh,0c3h,0f0h,03ch,0f0h,03ch,00fh,0f0h,03ch,0c3h,0f0h,0c3h	; 53bf  <.x....<.<..<...
	defb 078h,0f0h,03ch,0f0h,0f0h,03ch,0f0h,03ch,00fh,0c3h,03ch,0c3h,0f0h,087h,00eh,008h	; 53cf  x.<..<.<..<.....
	defb 0f0h,0f0h,03ch,03ch,0f0h,03ch,0f0h,03ch,00fh,0c3h,03ch,03ch,0f0h,0c3h,0f0h,0f0h	; 53df  ..<<.<.<..<<....
	defb 00fh,03ch,0f0h,03ch,0f0h,03ch,00fh,0c3h,00fh,03ch,0f0h,0c3h,0f0h,0f0h,00fh,03ch	; 53ef  .<.<.<...<.....<
	defb 0f0h,03ch,0f0h,00fh,01eh,0c3h,00fh,03ch,0f0h,0c3h,0f0h,0f0h,03ch,03ch,0f0h,03ch	; 53ff  .<.....<....<<.<
	defb 0f0h,00fh,03ch,0c3h,03ch,03ch,0f0h,0c3h,0f0h,0f0h,03ch,0f0h,0f0h,03ch,0f0h,03ch	; 540f  ..<.<<....<..<.<
	defb 01eh,0c3h,03ch,0c3h,0f0h,0c3h,0f0h,0e1h,078h,0f0h,0f0h,03ch,0f0h,03ch,0e1h,0f0h	; 541f  ..<.....x..<.<..
	defb 03ch,0c3h,0f0h,0c3h,0f0h,0c3h,0f0h,0f0h,0c3h,0f0h,0c3h,00fh,0f0h,03ch,0c3h,00fh	; 542f  <............<..
	defb 0f0h,0c3h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,00fh	; 543f  ................
	defb 003h,010h,000h,03ch,084h,003h,0c3h,0c2h,034h,00dh,0e1h,034h,009h,0e1h,034h,009h	; 544f  ...<....4..4..4.
	defb 0c2h,034h,00bh,084h,034h,03ch,008h,034h,0c3h,084h,03ch,00dh,0c2h,0f0h,009h,0e1h	; 545f  .4..4<.4..<.....
	defb 03ch,009h,0e1h,034h,009h,0c2h,03ch,00fh,084h,0f0h,0f0h,008h,03ch,00fh,000h,034h	; 546f  <..4..<.....<..4
	defb 008h,000h,003h,010h,00ch,001h,084h,0c2h,001h,0c2h,02dh,001h,0e1h,034h,009h,0e1h	; 547f  ..........-..4..
	defb 034h,009h,0e1h,012h,009h,0e1h,001h,087h,0e1h,000h,078h,0e1h,000h,007h,0e1h,000h	; 548f  4.........x.....
	defb 001h,0e1h,000h,001h,0e1h,000h,001h,0c2h,003h,01eh,084h,034h,0f0h,008h,04bh,00fh	; 549f  ...........4..K.
	defb 000h,084h,000h,000h,003h,010h,000h,03ch,084h,001h,0c3h,0c2h,012h,00fh,0e1h,034h	; 54af  .......<.......4
	defb 009h,0e1h,034h,009h,0e1h,034h,009h,0e1h,034h,009h,0e1h,034h,009h,0e1h,034h,009h	; 54bf  ..4..4..4..4..4.
	defb 0e1h,034h,009h,0e1h,034h,009h,0e1h,034h,009h,0e1h,034h,009h,0e1h,012h,00fh,0c2h	; 54cf  .4..4..4..4.....
	defb 001h,0f0h,00ch,000h,000h,000h,003h,010h,000h,03ch,084h,003h,0c3h,0c2h,034h,00fh	; 54df  .........<....4.
	defb 0e1h,034h,009h,0e1h,034h,009h,0e1h,034h,009h,0c2h,034h,00fh,084h,034h,03ch,008h	; 54ef  .4..4..4..4..4<.
	defb 034h,0c3h,000h,03ch,00ch,000h,0f0h,008h,000h,03ch,008h,000h,034h,008h,000h,034h	; 54ff  4..<.....<..4..4
	defb 008h,000h,069h,000h,000h,086h,000h,000h,003h,010h,000h,03ch,0c2h,003h,0c3h,0e1h	; 550f  ..i........<....
	defb 034h,00dh,0e1h,034h,009h,0e1h,034h,009h,0c2h,034h,008h,00ch,034h,00ch,000h,034h	; 551f  4..4..4..4..4..4
	defb 0c3h,000h,034h,03ch,008h,034h,00bh,000h,034h,008h,000h,034h,008h,000h,034h,00fh	; 552f  ..4<.4..4..4..4.
	defb 000h,034h,0f0h,00ch,034h,0c3h,0c2h,034h,00ch,02dh,003h,010h,000h,03ch,084h,003h	; 553f  .4..4..4.-...<..
	defb 0c3h,0c2h,034h,00dh,0e1h,034h,009h,0e1h,034h,009h,0e1h,034h,00bh,0c2h,034h,03ch	; 554f  ..4..4..4..4..4<
	defb 00ch,034h,0c3h,000h,03ch,03ch,00ch,0f0h,00bh,0c2h,03ch,009h,0e1h,034h,009h,0e1h	; 555f  .4..<<....<..4..
	defb 034h,009h,0e1h,034h,009h,0c2h,02dh,000h,00ch,0c2h,000h,000h,003h,010h,000h,03ch	; 556f  4..4..-........<
	defb 084h,001h,0c3h,0c2h,012h,00dh,0e1h,034h,009h,0e1h,034h,009h,0e1h,034h,00bh,0e1h	; 557f  .......4..4..4..
	defb 034h,03ch,0e1h,034h,0c3h,0e1h,03ch,00dh,0e1h,0f0h,009h,0e1h,03ch,009h,0e1h,034h	; 558f  4<.4..<.....<..4
	defb 009h,0e1h,034h,00bh,0c2h,03ch,03ch,084h,0c3h,00bh,008h,0c2h,000h,000h,004h,098h	; 559f  ..4..<<.........
	defb 000h,000h,000h,000h,000h,0c0h,03fh,0c0h,00fh,000h,00fh,000h,00fh,000h,00fh,000h	; 55af  ......?.........
	defb 00fh,000h,00fh,000h,00fh,000h,00fh,000h,00fh,000h,00fh,000h,00fh,000h,00fh,000h	; 55bf  ................
	defb 00fh,000h,00fh,000h,00fh,000h,00fh,000h,00fh,000h,00fh,0f0h,030h,0f0h,000h,000h	; 55cf  ............0...
	defb 004h,098h,0c0h,000h,0c0h,000h,030h,000h,03fh,0c0h,03ch,0f0h,03ch,03ch,03ch,01ch	; 55df  ......0.?.<.<<<.
	defb 03ch,01eh,03ch,01eh,03ch,01eh,03ch,03ch,03fh,0f8h,03ch,0e0h,03ch,030h,03ch,03ch	; 55ef  <.<.<.<<?.<.<0<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,0ffh,00ch	; 55ff  <<<<<<<<<<<<<<..
	defb 000h,003h,004h,098h,000h,000h,000h,000h,00fh,0c3h,03fh,0f3h,0ffh,03ch,0fch,00ch	; 560f  ..........?..<..
	defb 0f0h,030h,0f0h,000h,0fch,000h,0ffh,000h,0ffh,0f0h,0ffh,0fch,03fh,0feh,00fh,0ffh	; 561f  .0..........?...
	defb 003h,0ffh,000h,03fh,030h,00fh,030h,00fh,038h,00fh,01ch,00fh,00eh,07eh,03fh,0fch	; 562f  ...?0.0.8....~?.
	defb 0e3h,0f0h,0c0h,000h,004h,098h,000h,000h,000h,000h,000h,000h,03fh,0fch,007h,0e0h	; 563f  ............?...
	defb 003h,0c0h,007h,0e0h,007h,0f0h,00fh,0f0h,00fh,070h,00eh,030h,00eh,030h,00eh,030h	; 564f  .........p.0.0.0
	defb 0ceh,033h,032h,00ch,00ch,030h,033h,0cch,03ch,03ch,03eh,03ch,03eh,03ch,03eh,03ch	; 565f  .32..03.<<><><><
	defb 03eh,03ch,0feh,03fh,000h,000h,004h,098h,000h,000h,000h,000h,000h,003h,003h,0f3h	; 566f  ><.?............
	defb 00fh,0fch,03ch,01ch,07ch,00eh,0fch,007h,0fch,003h,0f8h,003h,0f8h,003h,0f0h,001h	; 567f  ..<.|...........
	defb 0f0h,000h,0f0h,000h,0f0h,000h,0f8h,000h,0f8h,000h,0fch,003h,0fch,007h,07ch,00fh	; 568f  ..............|.
	defb 03ch,00eh,00fh,0fch,003h,0f2h,000h,001h,004h,098h,000h,000h,000h,000h,000h,000h	; 569f  <...............
	defb 003h,0f0h,00fh,0fch,03eh,01eh,07ch,00fh,0f8h,007h,0f8h,003h,0f8h,003h,0f8h,003h	; 56af  ....>.|.........
	defb 0f8h,003h,0f0h,003h,0f0h,003h,0f0h,003h,0f0h,003h,0f8h,003h,0f8h,003h,0f8h,007h	; 56bf  ................
	defb 07ch,00fh,03ch,00eh,00fh,0fch,003h,0f0h,000h,000h	; 56cf  |.<.......

; ======================================================================
; CODIGO 0x56d9..0x6010  (2359 bytes)
; ======================================================================


mueve_a_todos:		; Recorre las fichas y llama a la rutina de cada una
	ld ix,08d65h		;56d9   ; la ficha del heroe
mueve_a_todos_1:
	ld a,(ix+000h)		;56dd   ; marcas
	cp 0ffh		;56e0   ; es 0xFF? (marcas)
	ret z			;56e2   ; sale de mueve_a_todos si es igual (marcas)
	bit 7,a		;56e3   ; viva?
	jr z,mueve_a_todos_2		;56e5   ; no: adelante, a 0x56F8
	push ix		;56e7   ; guarda IX mientras llama a mueve_a_uno
	call mueve_a_uno		;56e9   ; su rutina, y despues la de su estado
	pop ix		;56ec   ; IX otra vez: se deja a medias la vuelta por las fichas
	ld hl,08c54h		;56ee   ; se deja a medias la vuelta por las fichas
	bit 7,(hl)		;56f1   ; bit 7 de se deja a medias la vuelta por las fichas?
	jr z,mueve_a_todos_2		;56f3   ; no: adelante, a 0x56F8
	ld (hl),000h		;56f5   ; 0, en se deja a medias la vuelta por las fichas
	ret			;56f7   ; fin de mueve_a_todos
mueve_a_todos_2:
	ld de,00017h		;56f8   ; 23: para sumarlo
	add ix,de		;56fb   ; IX, 23 mas: a lo que sigue
	jr mueve_a_todos_1		;56fd   ; atras, a 0x56DD: marcas
mueve_a_uno:		; Su rutina, y despues la de su estado
	call datos_del_tipo		;56ff   ; IY, los ocho bytes de su tipo
	cp 0ffh		;5702   ; es 0xFF? (IY, los ocho bytes de su tipo)
	jr z,mueve_a_uno_2		;5704   ; si: adelante, a 0x571A: tipo
	or a			;5706   ; A es cero?
	jr nz,mueve_a_uno_1		;5707   ; no: adelante, a 0x5712: acarreo si la ficha cae en alguna ventana
	bit 6,(ix+000h)		;5709   ; nacida aqui, sin mirar la ventana?
	jr z,mueve_a_uno_2		;570d   ; no: adelante, a 0x571A: tipo
	jp sale_de_la_ventana		;570f   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_1:
	call esta_en_ventana		;5712   ; acarreo si la ficha cae en alguna ventana
	jr nc,mueve_a_uno_2		;5715   ; no: adelante, a 0x571A: tipo
	jp sale_de_la_ventana		;5717   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_2:
	inc iy		;571a   ; IY al byte siguiente: tipo
	inc iy		;571c   ; IY al byte siguiente: tipo
	ld a,(ix+00bh)		;571e   ; tipo
	push af			;5721   ; guarda A y banderas mientras llama a llama_a_su_rutina
	call llama_a_su_rutina		;5722   ; salta a la de IY
	pop af			;5725   ; A y banderas otra vez: tipo
	cp (ix+00bh)		;5726   ; tipo
	ret nz			;5729   ; sale de mueve_a_uno si no es igual (tipo)
	ld a,(ix+003h)		;572a   ; estado
	cp 0ffh		;572d   ; es 0xFF? (estado)
	ret z			;572f   ; sale de mueve_a_uno si es igual (estado)
a_su_estado:		; IY, la rutina de su estado, en la tabla del tipo
	push iy		;5730   ; guarda IY mientras llama a salta_hl
	ld e,(iy+002h)		;5732   ; las rutinas por estado
	ld d,(iy+003h)		;5735   ; las rutinas por estado, byte alto
	ld l,a			;5738
	ld h,000h		;5739   ; H a cero, para multiplicar solo L
	add hl,hl			;573b   ; x 2: las rutinas por estado, byte alto
	add hl,de			;573c   ; HL + DE
	ld a,(hl)			;573d   ; lee el byte que toca
	inc hl			;573e   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;573f
	ld l,a			;5740
	call salta_hl		;5741   ; jp
	pop iy		;5744   ; IY otra vez, como en 0x5730
	ret			;5746   ; fin de a_su_estado
llama_a_su_rutina:		; Salta a la de IY
	push iy		;5747   ; guarda IY mientras llama a salta_hl
	ld l,(iy+000h)		;5749   ; la rutina de siempre
	ld h,(iy+001h)		;574c   ; la rutina, byte alto
	call salta_hl		;574f   ; jp
	pop iy		;5752   ; IY otra vez, como en 0x5747
	ret			;5754   ; fin de llama_a_su_rutina
salta_hl:		; jp (hl)
	jp (hl)			;5755   ; salta a donde diga HL
a_su_estado_2:		; Otra forma de lo mismo; nadie la llama
	call datos_del_tipo		;5756   ; IY, los ocho bytes de su tipo
	inc iy		;5759   ; IY al byte siguiente: estado
	inc iy		;575b   ; IY al byte siguiente: estado
	ld a,(ix+003h)		;575d   ; estado
	jp a_su_estado		;5760   ; IY, la rutina de su estado, en la tabla del tipo
anima_y_anda:		; Sigue una animacion: posturas y velocidad
	ld c,000h		;5763
	call anima_una		;5765   ; la postura siguiente
	neg		;5768   ; A, con el signo cambiado
	neg		;576a   ; A, con el signo cambiado
	ret			;576c   ; fin de anima_y_anda
pon_vx:		; La velocidad en X, segun hacia donde mira; nadie la llama
	bit 2,(ix+001h)		;576d   ; mira a la izquierda?
	jr z,pon_vx_1		;5771   ; no: adelante, a 0x5775: velocidad en X
	neg		;5773   ; A, con el signo cambiado
pon_vx_1:
	ld (ix+008h),a		;5775   ; guarda velocidad en X
	jp suma_velocidad		;5778   ; suma la velocidad a la posicion
elige_trozo:		; Que trozo de la animacion toca; nadie la llama
	bit 7,(ix+008h)		;577b   ; mira el bit 7: velocidad en X
	jr z,anima_una		;577f   ; si: la postura siguiente
	jr elige_trozo_2		;5781   ; adelante, a 0x5789: cuadros por postura
elige_trozo_1:
	bit 2,(ix+001h)		;5783   ; mira a la izquierda?
	jr z,anima_una		;5787   ; no: la postura siguiente
elige_trozo_2:
	inc c			;5789   ; primera postura: una mas
	inc c			;578a   ; primera postura: una mas
anima_una:		; La postura siguiente
	push iy		;578b   ; guarda IY mientras llama a mezcla_azar
	ld e,(iy+000h)		;578d   ; cuadros por postura
	inc iy		;5790   ; IY al byte siguiente: cuadros por postura
	ld b,000h		;5792   ; ultima postura: 0
	add iy,bc		;5794   ; IY + BC
	ld c,(iy+000h)		;5796   ; cuadros por postura
	ld b,(iy+001h)		;5799   ; primera postura
	call mezcla_azar		;579c   ; un paso de la cuenta del azar
	pop iy		;579f   ; IY otra vez, como en 0x578B
	ret			;57a1   ; fin de anima_una
suma_velocidad:		; Suma la velocidad a la posicion
	ld l,(ix+00eh)		;57a2   ; X
	ld h,(ix+00fh)		;57a5   ; X, byte alto
	ld (08c5ah),hl		;57a8   ; guarda su X, antes de moverse
	ld l,(ix+00ch)		;57ab   ; Y
	ld h,(ix+00dh)		;57ae   ; Y, byte alto
	ld (08c5ch),hl		;57b1   ; guarda su Y, antes de moverse
	ld c,(ix+009h)		;57b4   ; velocidad en Y
	call con_signo		;57b7   ; BC, C con su signo
	add hl,bc			;57ba   ; HL + el numero con signo
	ld (ix+00ch),l		;57bb   ; guarda Y
	ld (ix+00dh),h		;57be   ; guarda Y, byte alto
	ld hl,(08c5ah)		;57c1   ; su X, antes de moverse
	ld c,(ix+008h)		;57c4   ; velocidad en X
	call con_signo		;57c7   ; BC, C con su signo
	add hl,bc			;57ca   ; HL + el numero con signo
	ld (ix+00eh),l		;57cb   ; guarda X
	ld (ix+00fh),h		;57ce   ; guarda X, byte alto
	ret			;57d1   ; fin de suma_velocidad
pon_en_juego:		; Mira que cosas del nivel caen en la ventana y crea sus fichas
	ld de,00017h		;57d2   ; lo que se multiplica: 0x0017
	call multiplica		;57d5   ; HL = A x DE
	ex de,hl			;57d8   ; HL pasa a DE: HL = A x DE
	ld ix,08d65h		;57d9   ; la ficha del heroe
	add ix,de		;57dd   ; IX, 23 mas: a lo que sigue
	ld iy,(073e1h)		;57df   ; la lista de cosas del nivel
	ld hl,(073e3h)		;57e3   ; la lista viva del nivel
pon_en_juego_1:
	ld a,(iy+000h)		;57e6   ; tipo de la cosa
	cp 0ffh		;57e9   ; es 0xFF? (tipo de la cosa)
	jr z,pon_en_juego_6		;57eb   ; si: adelante, a 0x5850
	push hl			;57ed   ; guarda HL mientras llama a datos_de_tipo_l y cae_en_ventana
	push iy		;57ee   ; guarda IY mientras llama a datos_de_tipo_l
	ld l,a			;57f0   ; tipo de la cosa, a L
	call datos_de_tipo_l		;57f1   ; lo mismo, del tipo L
	cp 0ffh		;57f4   ; es 0xFF? (lo mismo, del tipo L)
	jr z,pon_en_juego_3		;57f6   ; si: adelante, a 0x581F: pone la marca: viva
	exx			;57f8   ; cambia al otro juego de registros: Y de la cosa
	ld b,a			;57f9
	ld c,(iy+001h)		;57fa   ; Y de la cosa
	exx			;57fd   ; vuelve a los de antes: Y de la cosa
	pop iy		;57fe   ; IY otra vez: Y de la cosa
	ld e,(iy+001h)		;5800   ; Y de la cosa
	ld d,(iy+002h)		;5803   ; Y de la cosa, byte alto
	ld l,(iy+003h)		;5806   ; X de la cosa
	ld h,(iy+004h)		;5809   ; X de la cosa, byte alto
	call cae_en_ventana		;580c   ; acarreo si el rectangulo cae en alguna ventana
	pop hl			;580f   ; HL otra vez: pasa la cosa a la lista viva del nivel
	jr nc,pon_en_juego_2		;5810   ; no: adelante, a 0x5819: marca de donde ha salido
	ld a,040h		;5812
	call copia_al_nivel		;5814   ; pasa la cosa a la lista viva del nivel
	jr pon_en_juego_5		;5817   ; adelante, a 0x5849
pon_en_juego_2:
	xor a			;5819   ; A a cero, para marca de donde ha salido
	call apunta_ficha		;581a   ; marca de donde ha salido
	jr pon_en_juego_4		;581d   ; adelante, a 0x5822: pone la marca: viva
pon_en_juego_3:
	pop iy		;581f   ; saca IY, que se guardo antes de llegar aqui
	pop hl			;5821   ; saca HL, que se guardo antes de llegar aqui
pon_en_juego_4:
	set 7,(ix+000h)		;5822   ; pone la marca: viva
	ld a,(iy+000h)		;5826   ; tipo de la cosa
	ld (ix+00bh),a		;5829   ; guarda tipo
	ld a,(iy+001h)		;582c   ; Y de la cosa
	ld (ix+00ch),a		;582f   ; guarda Y
	ld a,(iy+002h)		;5832   ; Y de la cosa, byte alto
	ld (ix+00dh),a		;5835   ; guarda Y, byte alto
	ld a,(iy+003h)		;5838   ; X de la cosa
	ld (ix+00eh),a		;583b   ; guarda X
	ld a,(iy+004h)		;583e   ; X de la cosa, byte alto
	ld (ix+00fh),a		;5841   ; guarda X, byte alto
	ld de,00017h		;5844   ; 23: para sumarlo
	add ix,de		;5847   ; IX, 23 mas: a lo que sigue
pon_en_juego_5:
	ld de,00005h		;5849   ; 5: para sumarlo
	add iy,de		;584c   ; IY, 5 mas: a lo que sigue
	jr pon_en_juego_1		;584e   ; atras, a 0x57E6: tipo de la cosa
pon_en_juego_6:
	ld (hl),0ffh		;5850   ; 0xFF, en la lista viva del nivel
	ret			;5852   ; fin de pon_en_juego
apunta_ficha:		; Marca de donde ha salido
	set 0,(ix+000h)		;5853   ; pone la marca: sale de la lista del nivel
	ld (ix+010h),l		;5857   ; guarda su sitio en la lista del nivel
	ld (ix+011h),h		;585a   ; guarda su sitio en la lista, byte alto
copia_al_nivel:		; Pasa la cosa a la lista viva del nivel
	set 7,a		;585d   ; pone el bit 7 de A
	ld (hl),a			;585f   ; lo guarda donde apunta HL
	inc hl			;5860   ; HL al byte siguiente, para la proxima
	exx			;5861   ; cambia al otro juego de registros
	ld a,b			;5862
	exx			;5863   ; vuelve a los de antes
	ld (hl),a			;5864   ; lo guarda donde apunta HL
	inc hl			;5865   ; HL al byte siguiente, para la proxima
	exx			;5866   ; cambia al otro juego de registros
	ld a,c			;5867
	exx			;5868   ; vuelve a los de antes
	ld (hl),a			;5869   ; lo guarda donde apunta HL
	inc hl			;586a   ; HL al byte siguiente, para la proxima
	ex de,hl			;586b   ; HL pasa a DE, y al reves
	push iy		;586c   ; IY pasa a HL
	pop hl			;586e   ; y ya esta en HL
	ld bc,00005h		;586f   ; 5 bytes
	ldir		;5872   ; copia BC bytes de HL a DE
	ex de,hl			;5874   ; HL pasa a DE, y al reves
	ret			;5875   ; fin de copia_al_nivel
esta_en_ventana:		; Acarreo si la ficha cae en alguna ventana
	ld l,(ix+00eh)		;5876   ; el final del mapa, byte alto
	ld h,(ix+00fh)		;5879   ; ancho de la ventana
	ld e,(ix+00ch)		;587c   ; el mapa, byte alto
	ld d,(ix+00dh)		;587f   ; el final del mapa
	exx			;5882   ; cambia al otro juego de registros: marcas
	ld b,(iy+000h)		;5883   ; marcas
	ld c,(iy+001h)		;5886   ; marcas de lado y suelo
	exx			;5889   ; vuelve a los de antes: las ventanas del nivel
cae_en_ventana:		; Acarreo si el rectangulo cae en alguna ventana
	push ix		;588a   ; guarda IX mientras llama a se_cortan
	ld ix,(073c9h)		;588c   ; las ventanas del nivel
	ld b,(ix+000h)		;5890   ; cuantas ventanas, o hacia donde no corre
	res 7,b		;5893   ; quita el bit 7 de cuantas ventanas, o hacia donde no corre
	inc ix		;5895   ; IX al byte siguiente: mira el bit 0
	bit 0,(ix+000h)		;5897   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,cae_en_ventana_1		;589b   ; si: adelante, a 0x589E
	inc b			;589d   ; cuantas ventanas, o hacia donde no corre + 1
cae_en_ventana_1:
	push bc			;589e   ; guarda BC mientras llama a se_cortan
	push hl			;589f   ; guarda HL mientras llama a se_cortan
	push de			;58a0   ; guarda DE mientras llama a se_cortan
	push de			;58a1   ; guarda DE, que saldra en HL
	exx			;58a2   ; cambia al otro juego de registros: columna de la ventana
	ld a,b			;58a3   ; cuantas ventanas, o hacia donde no corre, a A
	exx			;58a4   ; vuelve a los de antes: columna de la ventana
	ld e,(ix+005h)		;58a5   ; columna de la ventana
	ld d,(ix+006h)		;58a8   ; columna, byte alto
	ld c,(ix+013h)		;58ab   ; ancho, en medias losetas
	ld b,000h		;58ae
	call se_cortan		;58b0   ; acarreo si se cortan dos tramos
	pop hl			;58b3   ; HL, con lo que habia en DE
	jr c,cae_en_ventana_2		;58b4   ; si: adelante, a 0x58CD
	exx			;58b6   ; cambia al otro juego de registros: fila de la ventana
	ld a,c			;58b7
	exx			;58b8   ; vuelve a los de antes: fila de la ventana
	ld e,(ix+007h)		;58b9   ; fila de la ventana
	ld d,(ix+008h)		;58bc   ; fila, byte alto
	ld c,(ix+014h)		;58bf   ; alto, en puntos
	srl c		;58c2   ; entre 4: alto, en puntos
	srl c		;58c4   ; entre 4: alto, en puntos
	ld b,000h		;58c6
	call se_cortan		;58c8   ; acarreo si se cortan dos tramos
	jr nc,cae_en_ventana_3		;58cb   ; no: adelante, a 0x58DB
cae_en_ventana_2:
	ld de,00015h		;58cd   ; 21: para sumarlo
	add ix,de		;58d0   ; IX, 21 mas: a lo que sigue
	pop de			;58d2   ; DE otra vez, como en 0x58A0
	pop hl			;58d3   ; HL otra vez, como en 0x589F
	pop bc			;58d4   ; BC otra vez, como en 0x589E
	djnz cae_en_ventana_1		;58d5   ; repite desde 0x589E, B vueltas
	pop ix		;58d7   ; IX otra vez, como en 0x588A
	scf			;58d9   ; acarreo: cae_en_ventana dice que no
	ret			;58da   ; sale con acarreo de cae_en_ventana
cae_en_ventana_3:
	pop de			;58db   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;58dc   ; saca HL, que se guardo antes de llegar aqui
	pop bc			;58dd   ; saca BC, que se guardo antes de llegar aqui
	pop ix		;58de   ; saca IX, que se guardo antes de llegar aqui
	or a			;58e0   ; sin acarreo; Z si A es cero
	ret			;58e1   ; fin de cae_en_ventana
sale_de_la_ventana:		; Quita la ficha y guarda donde se ha quedado
	push ix		;58e2   ; guarda IX mientras llama a deja_su_flanco
	call deja_su_flanco		;58e4   ; si es enemigo, deja su flanco al salir
	pop ix		;58e7   ; IX otra vez: no se guarda al salir
	bit 1,(ix+000h)		;58e9   ; no se guarda al salir?
	jr z,sale_de_la_ventana_1		;58ed   ; no: adelante, a 0x58FA: HL, de donde ha salido en la lista
	set 2,(ix+000h)		;58ef   ; pone la marca: hay que quitarla
	call su_sitio_en_el_nivel		;58f3   ; HL, de donde ha salido en la lista
	ret z			;58f6   ; sale de sale_de_la_ventana si su_sitio_en_el_nivel vuelve con Z
	ld (hl),000h		;58f7
	ret			;58f9   ; fin de sale_de_la_ventana
sale_de_la_ventana_1:
	call su_sitio_en_el_nivel		;58fa   ; HL, de donde ha salido en la lista
	ret z			;58fd   ; sale de sale_de_la_ventana si su_sitio_en_el_nivel vuelve con Z
	push hl			;58fe   ; HL pasa a IY
	pop iy		;58ff   ; y ya esta en IY
	set 6,(iy+000h)		;5901   ; pone el bit 6: marcas en la lista
	set 2,(ix+000h)		;5905   ; pone la marca: hay que quitarla
	bit 3,(ix+000h)		;5909   ; se queda donde estaba?
	ret nz			;590d   ; si: sale de sale_de_la_ventana
	ld a,(ix+00bh)		;590e   ; tipo
	ld (iy+003h),a		;5911   ; guarda tipo
	ld l,(ix+00ch)		;5914   ; Y
	ld h,(ix+00dh)		;5917   ; Y, byte alto
	ld (iy+004h),l		;591a   ; guarda Y
	ld (iy+005h),h		;591d   ; guarda Y, byte alto
	ld l,(ix+00eh)		;5920   ; X
	ld h,(ix+00fh)		;5923   ; X, byte alto
	ld (iy+006h),l		;5926   ; guarda X
	ld (iy+007h),h		;5929   ; guarda X, byte alto
	ret			;592c   ; fin de sale_de_la_ventana
su_sitio_en_el_nivel:		; HL, de donde ha salido en la lista; Z si de ningun sitio
	ld l,(ix+010h)		;592d   ; su sitio en la lista del nivel
	ld h,(ix+011h)		;5930   ; su sitio en la lista, byte alto
	ld a,l			;5933   ; su sitio en la lista del nivel, a A
	or h			;5934   ; su sitio en la lista del nivel, junto con su sitio en la lista, byte alto
	ret z			;5935   ; sale de su_sitio_en_el_nivel si es cero
	bit 0,(ix+000h)		;5936   ; sale de la lista del nivel?
	ret			;593a   ; fin de su_sitio_en_el_nivel
se_cortan:		; Acarreo si se cortan dos tramos
	ex de,hl			;593b   ; HL pasa a DE, y al reves
	srl d		;593c   ; D: entre 2
	rr e		;593e   ; E: a la derecha, con el acarreo
	srl d		;5940   ; D: entre 2
	rr e		;5942   ; E: a la derecha, con el acarreo
	add hl,hl			;5944   ; HL x 2, y ya esta
	push hl			;5945   ; guarda HL: hace falta para otra cosa
	push de			;5946   ; guarda DE, que saldra en BC
	ld e,a			;5947
	ld d,000h		;5948   ; D a cero: solo cuenta E
	add hl,de			;594a   ; HL + DE
	add hl,bc			;594b   ; HL + BC
	pop bc			;594c   ; BC, con lo que habia en DE
	sbc hl,bc		;594d   ; HL - BC
	pop hl			;594f   ; HL otra vez, como en 0x5945
	ret c			;5950   ; sale de se_cortan si hay acarreo
	jr z,se_cortan_1		;5951   ; si: adelante, a 0x5959
	sbc hl,de		;5953   ; HL - DE
	jr c,se_cortan_1		;5955   ; si: adelante, a 0x5959
	sbc hl,bc		;5957   ; HL - BC
se_cortan_1:
	ccf			;5959   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;595a   ; sale con el acarreo del reves de se_cortan
datos_del_tipo:		; IY, los ocho bytes de su tipo
	ld l,(ix+00bh)		;595b   ; tipo
datos_de_tipo_l:		; Lo mismo, del tipo L
	ld h,000h		;595e   ; H a cero, para multiplicar solo L
	add hl,hl			;5960   ; HL x 2, y quedan 2
	add hl,hl			;5961   ; HL x 2, y quedan 1
	add hl,hl			;5962   ; HL x 2, y ya esta
	ld iy,06010h		;5963   ; los 28 tipos
	ex de,hl			;5967   ; HL pasa a DE: los 28 tipos
	add iy,de		;5968   ; IY + DE
	ld a,(iy+000h)		;596a   ; marcas en la lista
	ret			;596d   ; fin de datos_de_tipo_l
vuelve_a_poner:		; Vuelve a crear los que se quedaron fuera y entran otra vez
	ld iy,(073e3h)		;596e   ; la lista viva del nivel
vuelve_a_poner_1:
	ld a,(iy+000h)		;5972   ; marcas en la lista
	or a			;5975   ; marcas en la lista: es cero?
	jr z,vuelve_a_poner_3		;5976   ; si: adelante, a 0x59CB
	cp 0ffh		;5978   ; es 0xFF?
	ret z			;597a   ; sale de vuelve_a_poner si es igual
	bit 5,a		;597b   ; bit 5 de marcas en la lista?
	jr z,vuelve_a_poner_2		;597d   ; no: adelante, a 0x598E: acarreo si la cosa de la lista cae
	call cosa_en_ventana		;597f   ; acarreo si la cosa de la lista cae en la ventana
	jr nc,vuelve_a_poner_3		;5982   ; no: adelante, a 0x59CB
	res 5,(iy+000h)		;5984   ; quita el bit 5: marcas en la lista
	set 6,(iy+000h)		;5988   ; pone el bit 6: marcas en la lista
	jr vuelve_a_poner_3		;598c   ; adelante, a 0x59CB
vuelve_a_poner_2:
	bit 6,a		;598e   ; bit 6 de marcas en la lista?
	jr z,vuelve_a_poner_3		;5990   ; no: adelante, a 0x59CB
	call cosa_en_ventana		;5992   ; acarreo si la cosa de la lista cae en la ventana
	jr c,vuelve_a_poner_3		;5995   ; si: adelante, a 0x59CB
	call busca_hueco		;5997   ; IX, una ficha libre de las siete
	jr c,vuelve_a_poner_3		;599a   ; si: adelante, a 0x59CB
	set 0,(ix+000h)		;599c   ; pone la marca: sale de la lista del nivel
	ld a,(iy+003h)		;59a0   ; tipo
	ld (ix+00bh),a		;59a3   ; guarda tipo
	ld l,(iy+004h)		;59a6   ; Y
	ld h,(iy+005h)		;59a9   ; Y, byte alto
	ld (ix+00ch),l		;59ac   ; guarda Y
	ld (ix+00dh),h		;59af   ; guarda Y, byte alto
	ld l,(iy+006h)		;59b2   ; X
	ld h,(iy+007h)		;59b5   ; X, byte alto
	ld (ix+00eh),l		;59b8   ; guarda X
	ld (ix+00fh),h		;59bb   ; guarda X, byte alto
	push iy		;59be   ; IY pasa a HL
	pop hl			;59c0   ; y ya esta en HL
	ld (ix+010h),l		;59c1   ; guarda su sitio en la lista del nivel
	ld (ix+011h),h		;59c4   ; guarda su sitio en la lista, byte alto
	res 6,(iy+000h)		;59c7   ; quita el bit 6: marcas en la lista
vuelve_a_poner_3:
	ld bc,00008h		;59cb   ; 8: para sumarlo
	add iy,bc		;59ce   ; IY, 8 mas: a lo que sigue
	jr vuelve_a_poner_1		;59d0   ; atras, a 0x5972: marcas en la lista
cosa_en_ventana:		; Acarreo si la cosa de la lista cae en la ventana
	exx			;59d2   ; cambia al otro juego de registros: alto
	ld b,(iy+001h)		;59d3   ; alto
	ld c,(iy+002h)		;59d6   ; ancho
	exx			;59d9   ; vuelve a los de antes: X
	ld l,(iy+006h)		;59da   ; X
	ld h,(iy+007h)		;59dd   ; X, byte alto
	ld e,(iy+004h)		;59e0   ; Y
	ld d,(iy+005h)		;59e3   ; Y, byte alto
	jp cae_en_ventana		;59e6   ; acarreo si el rectangulo cae en alguna ventana
busca_hueco:		; IX, una ficha libre de las siete; acarreo si no hay
	ld ix,08d93h		;59e9   ; las siete fichas de los enemigos
	ld de,00017h		;59ed
	ld b,00ah		;59f0   ; 10 vueltas
busca_hueco_1:
	bit 7,(ix+000h)		;59f2   ; viva?
	jr nz,busca_hueco_3		;59f6   ; si: adelante, a 0x5A0B
	push ix		;59f8   ; IX pasa a HL
	pop hl			;59fa   ; y ya esta en HL
	ld (hl),000h		;59fb
	ld d,h			;59fd
	ld e,l			;59fe
	inc de			;59ff   ; DE al byte siguiente, para la proxima
	ld bc,00016h		;5a00   ; 22 bytes
	ldir		;5a03   ; copia BC bytes de HL a DE
	set 7,(ix+000h)		;5a05   ; pone la marca: viva
	or a			;5a09   ; sin acarreo; Z si A es cero
	ret			;5a0a   ; fin de busca_hueco
busca_hueco_3:
	add ix,de		;5a0b   ; IX + DE
	djnz busca_hueco_1		;5a0d   ; repite desde 0x59F2, 10 vueltas: viva
	scf			;5a0f   ; acarreo: busca_hueco dice que no
	ret			;5a10   ; sale con acarreo de busca_hueco
deja_su_flanco:		; Si es enemigo, deja su flanco al salir
	ld a,(ix+016h)		;5a11   ; es enemigo
	or a			;5a14   ; es enemigo: es cero?
	call nz,deja_flanco		;5a15   ; deja libre el flanco que tenia
	ret			;5a18   ; fin de deja_su_flanco
multiplica:		; HL = A x DE
	push bc			;5a19   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;5a1a   ; 0: a lo que se suma
	ld b,008h		;5a1d   ; 8 vueltas
multiplica_1:
	rra			;5a1f   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,multiplica_2		;5a20   ; no: adelante, a 0x5A23
	add hl,de			;5a22   ; 0: a lo que se suma + DE
multiplica_2:
	rl e		;5a23   ; E: a la izquierda, con el acarreo
	rl d		;5a25   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;5a27   ; repite desde 0x5A1F, 8 vueltas
	pop bc			;5a29   ; BC otra vez, como en 0x5A19
	ret			;5a2a   ; fin de multiplica
azar:		; Un numero al azar en A
	push hl			;5a2b   ; guarda HL: hace falta para otra cosa (la semilla de antes)
	push de			;5a2c   ; guarda DE: hace falta para otra cosa (la semilla de antes)
	ld de,(08c55h)		;5a2d   ; la semilla de antes
	ld h,e			;5a31   ; la semilla del azar, byte bajo, a H
	ld l,0fdh		;5a32
	ld a,d			;5a34   ; la semilla del azar, byte alto, a A
	sbc hl,de		;5a35   ; HL - la semilla del azar
	sbc a,000h		;5a37   ; la semilla del azar, byte alto - 0, con el acarreo
	sbc hl,de		;5a39   ; HL - la semilla del azar
	sbc a,000h		;5a3b   ; la semilla del azar, byte alto - 0, con el acarreo
	ld e,a			;5a3d   ; la semilla del azar, byte alto, a E
	ld d,000h		;5a3e
	sbc hl,de		;5a40   ; HL - DE
	jr nc,azar_1		;5a42   ; no: adelante, a 0x5A45: la semilla del azar
	inc hl			;5a44   ; HL al byte siguiente, para la proxima
azar_1:
	ld (08c55h),hl		;5a45   ; guarda la semilla del azar
	ld a,l			;5a48
	pop de			;5a49   ; DE otra vez, como en 0x5A2C
	pop hl			;5a4a   ; HL otra vez, como en 0x5A2B
	ret			;5a4b   ; fin de azar
mezcla_azar:		; Un paso de la cuenta del azar
	inc b			;5a4c
	ld a,(ix+00ah)		;5a4d   ; postura
	cp c			;5a50   ; postura, contra C
	jr c,empieza_postura		;5a51   ; si: pone la primera postura
	cp b			;5a53   ; postura, contra B
	jr c,empieza_postura_1		;5a54   ; si: adelante, a 0x5A5E: cuadros de esta postura
empieza_postura:		; Pone la primera postura
	ld (ix+00ah),c		;5a56   ; guarda postura
	xor a			;5a59   ; A a cero, para cuadros de esta postura
	ld (ix+004h),a		;5a5a   ; guarda cuadros de esta postura
	ret			;5a5d   ; fin de empieza_postura
empieza_postura_1:
	ld a,(ix+004h)		;5a5e   ; cuadros de esta postura
	cp e			;5a61   ; cuadros de esta postura, contra E
	jr nc,empieza_postura_2		;5a62   ; no: adelante, a 0x5A69: postura
	inc (ix+004h)		;5a64   ; cuadros de esta postura, uno mas
	xor a			;5a67   ; A a cero y Z
	ret			;5a68   ; sale con A a cero y Z de empieza_postura
empieza_postura_2:
	ld a,(ix+00ah)		;5a69   ; postura
	inc a			;5a6c   ; postura + 1
	cp b			;5a6d   ; postura, contra B
	jr nc,empieza_postura_3		;5a6e   ; no: adelante, a 0x5A79: postura
	ld (ix+00ah),a		;5a70   ; guarda postura
	xor a			;5a73   ; A a cero, para cuadros de esta postura
	ld (ix+004h),a		;5a74   ; guarda cuadros de esta postura
	scf			;5a77   ; acarreo: empieza_postura dice que no
	ret			;5a78   ; sale con acarreo de empieza_postura
empieza_postura_3:
	dec b			;5a79
	ld a,b			;5a7a
	ld (ix+00ah),c		;5a7b   ; guarda postura
	ld (ix+004h),000h		;5a7e   ; cuadros de esta postura, a cero
	scf			;5a82   ; acarreo: empieza_postura dice que no
	ret			;5a83   ; sale con acarreo de empieza_postura
lado_del_heroe:		; Acarreo segun a que lado esta el heroe
	ld hl,(08d73h)		;5a84   ; la X del heroe
	ld e,(ix+00eh)		;5a87   ; X
	ld d,(ix+00fh)		;5a8a   ; X, byte alto
resta_x:		; Compara HL y DE
	or a			;5a8d   ; sin acarreo, para restar bien
	sbc hl,de		;5a8e   ; HL - DE
	ret nc			;5a90   ; sale de resta_x si no hay acarreo
	ex de,hl			;5a91   ; HL pasa a DE: la X del heroe
	ld hl,00000h		;5a92
	or a			;5a95   ; sin acarreo, para restar bien
	sbc hl,de		;5a96   ; HL - DE
	ret			;5a98   ; fin de resta_x
resta_y:		; Lo mismo con la Y del heroe; nadie la llama
	ld hl,(08d71h)		;5a99   ; la Y del heroe
	ld e,(ix+00ch)		;5a9c   ; Y
	ld d,(ix+00dh)		;5a9f   ; Y, byte alto
	jp resta_x		;5aa2   ; compara HL y DE
tamano_del_tipo:		; Ancho y alto del tipo
	ld l,(ix+00bh)		;5aa5   ; tipo
	ld h,000h		;5aa8   ; H a cero, para multiplicar solo L
	add hl,hl			;5aaa   ; x 2: tipo
	ld de,06486h		;5aab   ; alto y ancho para chocar de cada tipo
	add hl,de			;5aae   ; HL + alto y ancho para chocar de cada tipo
	ld a,(hl)			;5aaf   ; lee el byte que toca: alto del que se mira
	ld (08c5eh),a		;5ab0   ; guarda alto del que se mira
	inc hl			;5ab3   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5ab4   ; lee el byte que toca: ancho del que se mira
	ld (08c5fh),a		;5ab5   ; guarda ancho del que se mira
	ret			;5ab8   ; fin de tamano_del_tipo
tamano_a_bc:		; Lo mismo, en BC
	push iy		;5ab9   ; guarda IY, que saldra en HL
	exx			;5abb   ; cambia al otro juego de registros
	pop hl			;5abc   ; HL, con lo que habia en IY
	ld (hl),000h		;5abd
	ld d,h			;5abf
	ld e,l			;5ac0
	inc de			;5ac1   ; DE al byte siguiente, para la proxima
	ld bc,00016h		;5ac2   ; 22 bytes
	ldir		;5ac5   ; copia BC bytes de HL a DE
	exx			;5ac7   ; vuelve a los de antes: pone la marca: viva
	set 7,(iy+000h)		;5ac8   ; pone la marca: viva
	ret			;5acc   ; fin de tamano_a_bc
crea_ficha:		; Llena la ficha IY con los datos de HL
	call tamano_a_bc		;5acd   ; lo mismo, en BC
	ld c,(hl)			;5ad0
	call con_signo		;5ad1   ; BC, C con su signo
	ld e,(ix+00ch)		;5ad4   ; Y
	ld d,(ix+00dh)		;5ad7   ; Y, byte alto
	ex de,hl			;5ada   ; HL pasa a DE: Y, byte alto
	add hl,bc			;5adb   ; HL + el numero con signo
	ex de,hl			;5adc   ; HL pasa a DE, y al reves
	ld (iy+00ch),e		;5add   ; guarda Y
	ld (iy+00dh),d		;5ae0   ; guarda Y, byte alto
	ld e,(ix+00eh)		;5ae3   ; X
	ld d,(ix+00fh)		;5ae6   ; X, byte alto
	inc hl			;5ae9   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;5aea
	call con_signo		;5aeb   ; BC, C con su signo
	ex de,hl			;5aee   ; HL pasa a DE: BC, C con su signo
	add hl,bc			;5aef   ; HL + el numero con signo
	ex de,hl			;5af0   ; HL pasa a DE, y al reves
	ld (iy+00eh),e		;5af1   ; guarda X
	ld (iy+00fh),d		;5af4   ; guarda X, byte alto
	inc hl			;5af7   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5af8   ; lee el byte que toca: velocidad en Y
	ld (iy+009h),a		;5af9   ; guarda velocidad en Y
	inc hl			;5afc   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5afd   ; lee el byte que toca: velocidad en X
	ld (iy+008h),a		;5afe   ; guarda velocidad en X
	set 2,(iy+001h)		;5b01   ; pone la marca: mira a la izquierda
	bit 7,a		;5b05   ; bit 7 de A?
	jr nz,crea_ficha_1		;5b07   ; si: adelante, a 0x5B0D: tipo
	res 2,(iy+001h)		;5b09   ; quita la marca: mira a la izquierda
crea_ficha_1:
	inc hl			;5b0d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5b0e   ; lee el byte que toca: tipo
	ld (iy+00bh),a		;5b0f   ; guarda tipo
	inc hl			;5b12   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5b13   ; lee el byte que toca: postura
	ld (iy+00ah),a		;5b14   ; guarda postura
	ret			;5b17   ; fin de crea_ficha
busca_hueco_2:		; Un hueco entre las diez ultimas fichas; nadie la llama
	ld iy,08d93h		;5b18   ; las siete fichas de los enemigos
	ld b,00ah		;5b1c   ; 10 vueltas
donde_nace:		; El sitio donde sale, segun quien lo suelta
	ld de,00017h		;5b1e   ; 23: para sumarlo
	or a			;5b21   ; sin acarreo
donde_nace_1:
	bit 7,(iy+000h)		;5b22   ; viva?
	ret z			;5b26   ; no: sale de donde_nace
	add iy,de		;5b27   ; IY, 23 mas: a lo que sigue
	djnz donde_nace_1		;5b29   ; repite desde 0x5B22, 10 vueltas: viva
	scf			;5b2b   ; acarreo: donde_nace dice que no
	ret			;5b2c   ; sale con acarreo de donde_nace
suelta_algo:		; Crea una ficha en un hueco de los que hay desde IY
	call donde_nace		;5b2d   ; el sitio donde sale, segun quien lo suelta
	ret c			;5b30   ; sale de suelta_algo si donde_nace vuelve con C
	call crea_ficha		;5b31   ; llena la ficha IY con los datos de HL
	set 2,(iy+001h)		;5b34   ; pone la marca: mira a la izquierda
	call lado_del_heroe		;5b38   ; acarreo segun a que lado esta el heroe
	jr c,suelta_algo_1		;5b3b   ; si: adelante, a 0x5B41
	res 2,(iy+001h)		;5b3d   ; quita la marca: mira a la izquierda
suelta_algo_1:
	or a			;5b41   ; sin acarreo; Z si A es cero
	ret			;5b42   ; fin de suelta_algo
hay_uno_asi:		; Acarreo si no hay ninguno de ese tipo
	ld de,00017h		;5b43   ; 23: para sumarlo
hay_uno_asi_1:
	bit 7,(iy+000h)		;5b46   ; viva?
	jr z,hay_uno_asi_2		;5b4a   ; no: adelante, a 0x5B50
	cp (iy+00bh)		;5b4c   ; tipo
	ret z			;5b4f   ; sale de hay_uno_asi si es igual (tipo)
hay_uno_asi_2:
	add iy,de		;5b50   ; IY, 23 mas: a lo que sigue
	djnz hay_uno_asi_1		;5b52   ; repite desde 0x5B46, B vueltas: viva
	scf			;5b54   ; acarreo: hay_uno_asi dice que no
	ret			;5b55   ; sale con acarreo de hay_uno_asi
a_decimal:		; HL en cinco cifras, en 0x8C67
	or a			;5b56   ; sin acarreo
	ld d,0ffh		;5b57
	ld bc,02710h		;5b59   ; 10000: para restarlo
a_decimal_1:
	inc d			;5b5c
	sbc hl,bc		;5b5d   ; HL - 10000: para restarlo
	jr nc,a_decimal_1		;5b5f   ; no: atras, a 0x5B5C
	add hl,bc			;5b61   ; HL + 10000: para restarlo
	or a			;5b62   ; sin acarreo
	ld bc,003e8h		;5b63   ; 1000: para restarlo
	ld e,0ffh		;5b66
a_decimal_2:
	inc e			;5b68
	sbc hl,bc		;5b69   ; 10000: para restarlo - 1000: para restarlo
	jr nc,a_decimal_2		;5b6b   ; no: atras, a 0x5B68
	add hl,bc			;5b6d   ; 10000: para restarlo + 1000: para restarlo
	push de			;5b6e   ; guarda DE: hace falta para otra cosa
	or a			;5b6f   ; sin acarreo
	ld de,00064h		;5b70   ; 100: para restarlo
	ld b,0ffh		;5b73
a_decimal_3:
	inc b			;5b75
	sbc hl,de		;5b76   ; 10000: para restarlo - 100: para restarlo
	jr nc,a_decimal_3		;5b78   ; no: atras, a 0x5B75
	add hl,de			;5b7a   ; 10000: para restarlo + 100: para restarlo
	or a			;5b7b   ; sin acarreo
	ld de,0000ah		;5b7c   ; 10: para restarlo
	ld c,0ffh		;5b7f
a_decimal_4:
	inc c			;5b81
	sbc hl,de		;5b82   ; 10000: para restarlo - 10: para restarlo
	jr nc,a_decimal_4		;5b84   ; no: atras, a 0x5B81
	add hl,de			;5b86   ; 10000: para restarlo + 10: para restarlo
	pop de			;5b87   ; DE otra vez: el numero, en cinco cifras
	ld ix,08c67h		;5b88   ; el numero, en cinco cifras
	ld (ix+000h),d		;5b8c   ; guarda marcas
	ld (ix+001h),e		;5b8f   ; guarda marcas de lado y suelo
	ld (ix+002h),b		;5b92   ; guarda marcas de orden
	ld (ix+003h),c		;5b95   ; guarda estado
	ld (ix+004h),l		;5b98   ; guarda cuadros de esta postura
	ld (ix+005h),0ffh		;5b9b   ; cuenta: 0xFF
	ret			;5b9f   ; fin de a_decimal
con_signo:		; BC, C con su signo
	ld b,000h		;5ba0   ; 0 vueltas
	bit 7,c		;5ba2   ; bit 7 de C?
	ret z			;5ba4   ; sale de con_signo si es cero: 0 vueltas
	dec b			;5ba5   ; 0 vueltas - 1
	ret			;5ba6   ; fin de con_signo
con_signo_2:		; Lo mismo, en DE
	srl h		;5ba7   ; H: entre 2
	rr l		;5ba9   ; L: a la derecha, con el acarreo
	srl h		;5bab   ; H: entre 2
	rr l		;5bad   ; L: a la derecha, con el acarreo
	srl h		;5baf   ; H: entre 2
	rr l		;5bb1   ; L: a la derecha, con el acarreo
	ret			;5bb3   ; fin de con_signo_2
monta_fondo:		; Monta en el mapa las losetas de un trozo del nivel
	ld (08c9bh),hl		;5bb4   ; guarda donde se monta el mapa de losetas
	call borra_trozo		;5bb7   ; deja a cero ese trozo
	call que_pantallas		;5bba   ; que cuatro pantallas del nivel caen en el trozo
	ld b,004h		;5bbd   ; 4 vueltas
	ld ix,08ca1h		;5bbf   ; donde esta la pantalla de arriba a la izquierda
monta_fondo_1:
	push bc			;5bc3   ; guarda BC mientras llama a pon_piezas
	push ix		;5bc4   ; guarda IX mientras llama a pon_piezas
	ld l,(ix+000h)		;5bc6   ; marcas
	ld a,(ix+001h)		;5bc9   ; marcas de lado y suelo
	or a			;5bcc   ; marcas de lado y suelo: es cero?
	jr z,monta_fondo_2		;5bcd   ; si: adelante, a 0x5BF4
	ld h,a			;5bcf   ; marcas de lado y suelo, a H
	ld a,(ix+006h)		;5bd0   ; cuenta de caer
	ld (08c93h),a		;5bd3   ; guarda X de la figura, o columna del mapa donde se monta
	ld a,(ix+007h)		;5bd6   ; cuenta propia
	ld (08c95h),a		;5bd9   ; guarda Y de la figura, o fila del mapa donde se monta
	ld a,(hl)			;5bdc   ; lee el byte que toca
	inc hl			;5bdd   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;5bde
	ld l,a			;5bdf
	ld a,(hl)			;5be0   ; lee el byte que toca
	or a			;5be1   ; A es cero?
	jr z,monta_fondo_2		;5be2   ; si: adelante, a 0x5BF4
	ld c,(ix+002h)		;5be4   ; marcas de orden
	ld b,(ix+003h)		;5be7   ; estado
	ld e,(ix+004h)		;5bea   ; cuadros de esta postura
	ld d,(ix+005h)		;5bed   ; cuenta
	inc hl			;5bf0   ; HL al byte siguiente, para la proxima
	call pon_piezas		;5bf1   ; las piezas de una pantalla, una a una
monta_fondo_2:
	pop ix		;5bf4   ; IX otra vez, como en 0x5BC4
	ld bc,00008h		;5bf6   ; 8: para sumarlo
	add ix,bc		;5bf9   ; IX, 8 mas: a lo que sigue
	pop bc			;5bfb   ; BC otra vez, como en 0x5BC3
	djnz monta_fondo_1		;5bfc   ; repite desde 0x5BC3, 4 vueltas: marcas
	ret			;5bfe   ; fin de monta_fondo
borra_trozo:		; Deja a cero ese trozo
	push bc			;5bff   ; guarda BC: el bucle lo gasta
	ld a,020h		;5c00   ; 0x20 menos B
	sub b			;5c02   ; 0x20 menos B - B
	ld e,a			;5c03
	ld d,000h		;5c04
	ld a,b			;5c06
borra_trozo_1:
	ld b,a			;5c07
borra_trozo_2:
	ld (hl),d			;5c08
	inc hl			;5c09   ; HL al byte siguiente, para la proxima
	djnz borra_trozo_2		;5c0a   ; repite desde 0x5C08, B vueltas
	add hl,de			;5c0c   ; HL + DE
	dec c			;5c0d
	jr nz,borra_trozo_1		;5c0e   ; no: atras, a 0x5C07
	pop bc			;5c10   ; BC otra vez, como en 0x5BFF
	ret			;5c11   ; fin de borra_trozo
que_pantallas:		; Que cuatro pantallas del nivel caen en el trozo
	ld hl,(08c82h)		;5c12   ; Y de la ventana, en losetas
	ld de,(08c86h)		;5c15   ; fila del trozo que se monta
	add hl,de			;5c19   ; Y de la ventana, en losetas + fila del trozo que se monta
	ld a,l			;5c1a   ; Y de la ventana, en losetas, byte bajo, a A
	and 01fh		;5c1b   ; Y de la ventana, en losetas, byte bajo: solo los bits de 0x1F
	ld e,a			;5c1d   ; Y de la ventana, en losetas, byte bajo, a E
	ld (08ca4h),a		;5c1e   ; guarda primera fila de la pantalla de arriba a la izquierda
	ld (08cach),a		;5c21   ; guarda primera fila de la pantalla de arriba a la derecha
	add a,c			;5c24   ; Y de la ventana, en losetas, byte bajo + C
	ld (08ca6h),a		;5c25   ; guarda hasta que fila de la pantalla de arriba a la izquierda
	ld (08caeh),a		;5c28   ; guarda hasta que fila de la pantalla de arriba a la derecha
	ld a,020h		;5c2b   ; 0x20 menos Y de la ventana, en losetas, byte bajo
	sub e			;5c2d   ; 0x20 menos Y de la ventana - Y de la ventana, en losetas, byte bajo
	ld (08cb8h),a		;5c2e   ; guarda fila del mapa donde cae la pantalla de abajo a la izquierda
	ld (08cc0h),a		;5c31   ; guarda fila del mapa donde cae la pantalla de abajo a la derecha
	call entre_32		;5c34   ; A, HL entre 32
	ld a,(073cfh)		;5c37   ; pantallas a lo ancho
	ex de,hl			;5c3a   ; HL pasa a DE: pantallas a lo ancho
	call multiplica		;5c3b   ; HL = A x DE
	push hl			;5c3e   ; guarda HL, que saldra en DE
	ld hl,(08c80h)		;5c3f   ; X de la ventana, en losetas
	ld de,(08c84h)		;5c42   ; columna del trozo que se monta
	add hl,de			;5c46   ; X de la ventana, en losetas + columna del trozo que se monta
	ld a,l			;5c47   ; X de la ventana, en losetas, byte bajo, a A
	and 01fh		;5c48   ; X de la ventana, en losetas, byte bajo: solo los bits de 0x1F
	ld e,a			;5c4a   ; X de la ventana, en losetas, byte bajo, a E
	ld (08ca3h),a		;5c4b   ; guarda primera columna de la pantalla de arriba a la izquierda
	ld (08cb3h),a		;5c4e   ; guarda primera columna de la pantalla de abajo a la izquierda
	add a,b			;5c51   ; X de la ventana, en losetas, byte bajo + B
	ld (08ca5h),a		;5c52   ; guarda hasta que columna de la pantalla de arriba a la izquierda
	ld (08cb5h),a		;5c55   ; guarda hasta que columna de la pantalla de abajo a la izquierda
	ld a,020h		;5c58   ; 0x20 menos X de la ventana, en losetas, byte bajo
	sub e			;5c5a   ; 0x20 menos X de la ventana - X de la ventana, en losetas, byte bajo
	ld (08cafh),a		;5c5b   ; guarda columna del mapa donde cae la pantalla de arriba a la derecha
	ld (08cbfh),a		;5c5e   ; guarda columna del mapa donde cae la pantalla de abajo a la derecha
	call entre_32		;5c61   ; A, HL entre 32
	pop de			;5c64   ; DE, con lo que habia en HL
	add hl,de			;5c65   ; HL + DE
	add hl,hl			;5c66   ; x 2: A, HL entre 32
	ld de,(073d3h)		;5c67   ; la tabla de pantallas
	add hl,de			;5c6b   ; HL + la tabla de pantallas
	ld (08ca1h),hl		;5c6c   ; guarda donde esta la pantalla de arriba a la izquierda
	call pantallas_de_al_lado		;5c6f   ; las de la derecha
	ld a,(08ca6h)		;5c72   ; hasta que fila de la pantalla de arriba a la izquierda
	sub 021h		;5c75   ; hasta que fila de la pantalla de arriba a la - 0x21
	jr c,que_pantallas_1		;5c77   ; si: adelante, a 0x5C94: donde esta la pantalla de abajo a la derecha
	inc a			;5c79   ; hasta que fila de la pantalla de arriba a la + 1
	ld (08cb6h),a		;5c7a   ; guarda hasta que fila de la pantalla de abajo a la izquierda
	ld (08cbeh),a		;5c7d   ; guarda hasta que fila de la pantalla de abajo a la derecha
	xor a			;5c80   ; A a cero, para primera fila de la pantalla de abajo
	ld (08cb4h),a		;5c81   ; guarda primera fila de la pantalla de abajo a la izquierda
	ld (08cbch),a		;5c84   ; guarda primera fila de la pantalla de abajo a la derecha
	ld de,(08ca1h)		;5c87   ; donde esta la pantalla de arriba a la izquierda
	ld hl,(073cfh)		;5c8b   ; pantallas a lo ancho
	add hl,hl			;5c8e   ; x 2: pantallas a lo ancho
	add hl,de			;5c8f   ; pantallas a lo ancho + donde esta la pantalla de arriba a la
	ld (08cb1h),hl		;5c90   ; guarda donde esta la pantalla de abajo a la izquierda
	ret			;5c93   ; fin de que_pantallas
que_pantallas_1:
	xor a			;5c94   ; A a cero, para donde esta la pantalla de abajo a la derecha
	ld (08cbah),a		;5c95   ; guarda donde esta la pantalla de abajo a la derecha, byte alto
	ld (08cb2h),a		;5c98   ; guarda donde esta la pantalla de abajo a la izquierda, byte alto
	ret			;5c9b   ; fin de que_pantallas
pantallas_de_al_lado:		; Las de la derecha
	ld a,(08ca5h)		;5c9c   ; hasta que columna de la pantalla de arriba a la izquierda
	sub 021h		;5c9f   ; hasta que columna de la pantalla de arriba a la - 0x21
	jr c,pantallas_de_al_lado_1		;5ca1   ; si: adelante, a 0x5CC4: donde esta la pantalla de arriba
	inc a			;5ca3   ; hasta que columna de la pantalla de arriba a la + 1
	ld (08cadh),a		;5ca4   ; guarda hasta que columna de la pantalla de arriba a la derecha
	ld (08cbdh),a		;5ca7   ; guarda hasta que columna de la pantalla de abajo a la derecha
	xor a			;5caa   ; A a cero, para primera columna de la pantalla de arriba
	ld (08cabh),a		;5cab   ; guarda primera columna de la pantalla de arriba a la derecha
	ld (08cbbh),a		;5cae   ; guarda primera columna de la pantalla de abajo a la derecha
	ld de,(08ca1h)		;5cb1   ; donde esta la pantalla de arriba a la izquierda
	inc de			;5cb5   ; DE al byte siguiente de donde esta la pantalla de arriba
	inc de			;5cb6   ; DE al byte siguiente de donde esta la pantalla de arriba
	ld (08ca9h),de		;5cb7   ; guarda donde esta la pantalla de arriba a la derecha
	ld hl,(073cfh)		;5cbb   ; pantallas a lo ancho
	add hl,hl			;5cbe   ; x 2: pantallas a lo ancho
	add hl,de			;5cbf   ; pantallas a lo ancho + donde esta la pantalla de arriba a la
	ld (08cb9h),hl		;5cc0   ; guarda donde esta la pantalla de abajo a la derecha
	ret			;5cc3   ; fin de pantallas_de_al_lado
pantallas_de_al_lado_1:
	xor a			;5cc4   ; A a cero, para donde esta la pantalla de arriba a la derecha
	ld (08caah),a		;5cc5   ; guarda donde esta la pantalla de arriba a la derecha, byte alto
	ld (08cbah),a		;5cc8   ; guarda donde esta la pantalla de abajo a la derecha, byte alto
	ret			;5ccb   ; fin de pantallas_de_al_lado
pon_piezas:		; Las piezas de una pantalla, una a una
	push hl			;5ccc   ; HL pasa a IX
	pop ix		;5ccd   ; y ya esta en IX
pon_piezas_1:
	ex af,af'			;5ccf   ; guarda A en el otro juego: sitio, tamano y dibujo de una pieza
	push bc			;5cd0   ; guarda BC mientras llama a lee_pieza y corta_a_lo_ancho
	push de			;5cd1   ; guarda DE mientras llama a lee_pieza y corta_a_lo_ancho
	call lee_pieza		;5cd2   ; sitio, tamano y dibujo de una pieza
	bit 7,h		;5cd5   ; bit 7 de H?
	jr nz,pon_piezas_2		;5cd7   ; si: adelante, a 0x5CEC: donde sigue la lista de piezas
	ld (08c44h),hl		;5cd9   ; guarda la primera fila de la pieza, desde la columna que toca
	ld (08c46h),hl		;5cdc   ; guarda la fila de la pieza por la que se empieza
	call corta_a_lo_ancho		;5cdf   ; cuanto se ve a lo ancho
	call nc,corta_a_lo_alto		;5ce2   ; cuanto se ve a lo alto
	push ix		;5ce5   ; guarda IX mientras llama a pon_pieza
	call nc,pon_pieza		;5ce7   ; copia la pieza al mapa, recortada
	pop ix		;5cea   ; IX otra vez: donde sigue la lista de piezas
pon_piezas_2:
	ld de,(08c48h)		;5cec   ; donde sigue la lista de piezas
	add ix,de		;5cf0   ; IX + DE
	pop de			;5cf2   ; DE otra vez, como en 0x5CD1
	pop bc			;5cf3   ; BC otra vez, como en 0x5CD0
	ex af,af'			;5cf4   ; recupera el A guardado
	dec a			;5cf5
	jr nz,pon_piezas_1		;5cf6   ; no: atras, a 0x5CCF: sitio, tamano y dibujo de una pieza
	ret			;5cf8   ; fin de pon_piezas
lee_pieza:		; Sitio, tamano y dibujo de una pieza
	ld a,(ix+000h)		;5cf9   ; marcas
	or (ix+001h)		;5cfc   ; marcas de lado y suelo
	and 040h		;5cff   ; marcas: solo los bits de 0x40
	jr z,lee_pieza_1		;5d01   ; si: adelante, a 0x5D2E: marcas
	ld l,(ix+000h)		;5d03   ; marcas
	res 6,l		;5d06   ; quita: nacida aqui
	ld h,(ix+001h)		;5d08   ; marcas de lado y suelo
	res 6,h		;5d0b   ; quita: pisa suelo
	call quita_signo		;5d0d   ; los desplazamientos, con su signo
	ld a,(ix+002h)		;5d10   ; marcas de orden
	ld (08c8bh),a		;5d13   ; guarda ancho de la pieza o la figura
	ld a,(ix+003h)		;5d16   ; estado
	ld (08c8ah),a		;5d19   ; guarda alto de la pieza o la figura
	ld hl,00006h		;5d1c
	ld (08c48h),hl		;5d1f   ; guarda donde sigue la lista de piezas
	ld l,(ix+004h)		;5d22   ; cuadros de esta postura
	ld h,(ix+005h)		;5d25   ; cuenta
	ld (08c4ah),hl		;5d28   ; guarda la pieza
	inc hl			;5d2b   ; HL al byte siguiente, para la proxima
	inc hl			;5d2c   ; HL al byte siguiente, para la proxima
	ret			;5d2d   ; fin de lee_pieza
lee_pieza_1:
	ld l,(ix+000h)		;5d2e   ; marcas
	ld h,(ix+001h)		;5d31   ; marcas de lado y suelo
	call quita_signo		;5d34   ; los desplazamientos, con su signo
	ld hl,00004h		;5d37
	ld (08c48h),hl		;5d3a   ; guarda donde sigue la lista de piezas
	ld l,(ix+002h)		;5d3d   ; marcas de orden
	ld h,(ix+003h)		;5d40   ; estado
fila_de_la_pieza:		; La fila donde va la pieza
	ld (08c4ah),hl		;5d43   ; guarda la pieza
	ld a,(hl)			;5d46   ; lee el byte que toca: ancho de la pieza o la figura
	ld (08c8bh),a		;5d47   ; guarda ancho de la pieza o la figura
	inc hl			;5d4a   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5d4b   ; lee el byte que toca: alto de la pieza o la figura
	ld (08c8ah),a		;5d4c   ; guarda alto de la pieza o la figura
	inc hl			;5d4f   ; HL al byte siguiente, para la proxima
	ret			;5d50   ; fin de fila_de_la_pieza
quita_signo:		; Los desplazamientos, con su signo
	ld a,l			;5d51
	bit 7,a		;5d52   ; bit 7 de A?
	jr z,quita_signo_1		;5d54   ; no: adelante, a 0x5D5A: columna de la pieza en su pantalla
	and 07fh		;5d56   ; A: solo los bits de 0x7F
	neg		;5d58   ; A, con el signo cambiado
quita_signo_1:
	ld (08c94h),a		;5d5a   ; guarda columna de la pieza en su pantalla
	ld a,h			;5d5d
	bit 7,a		;5d5e   ; bit 7 de A?
	jr z,quita_signo_2		;5d60   ; no: adelante, a 0x5D66: fila de la pieza en su pantalla
	and 07fh		;5d62   ; A: solo los bits de 0x7F
	neg		;5d64   ; A, con el signo cambiado
quita_signo_2:
	ld (08c96h),a		;5d66   ; guarda fila de la pieza en su pantalla
	ret			;5d69   ; fin de quita_signo
pon_pieza:		; Copia la pieza al mapa, recortada
	ld iy,(08c4ah)		;5d6a   ; la pieza
	ld hl,00000h		;5d6e
	ld (08c4ch),hl		;5d71   ; guarda fila de la pieza que toca, si se repite
	ld a,(08c96h)		;5d74   ; fila de la pieza en su pantalla
	sub b			;5d77   ; fila de la pieza en su pantalla - B
	jp p,pon_pieza_1		;5d78   ; si es positivo, por el otro lado
	neg		;5d7b   ; A, con el signo cambiado
	call empieza_en_fila		;5d7d   ; por que fila de la pieza se empieza
	ld d,000h		;5d80
	ld a,(iy+000h)		;5d82   ; marcas
	call multiplica		;5d85   ; HL = A x DE
	push hl			;5d88   ; guarda HL: hace falta para otra cosa (la fila de la pieza)
	ld de,(08c46h)		;5d89   ; la fila de la pieza por la que se empieza
	add hl,de			;5d8d   ; el producto + la fila de la pieza por la que se
	ld (08c46h),hl		;5d8e   ; guarda la fila de la pieza por la que se empieza
	pop hl			;5d91   ; HL otra vez: columna de la pieza en su pantalla
pon_pieza_1:
	ld a,(08c94h)		;5d92   ; columna de la pieza en su pantalla
	sub c			;5d95   ; columna de la pieza en su pantalla - C
	jp p,pon_pieza_2		;5d96   ; si es positivo, por el otro lado
	neg		;5d99   ; A, con el signo cambiado
	call empieza_en_columna		;5d9b   ; por que columna de la pieza se empieza
	ld d,000h		;5d9e   ; D a cero: solo cuenta E
	push hl			;5da0   ; guarda HL: hace falta para otra cosa (la primera fila de la pieza)
	ld hl,(08c44h)		;5da1   ; la primera fila de la pieza, desde la columna que toca
	add hl,de			;5da4   ; la primera fila de la pieza + DE
	ld (08c44h),hl		;5da5   ; guarda la primera fila de la pieza, desde la columna que toca
	pop hl			;5da8   ; HL otra vez: la pieza
	add hl,de			;5da9   ; HL + DE
pon_pieza_2:
	ld de,(08c4ah)		;5daa   ; la pieza
	inc de			;5dae   ; DE al byte siguiente de la pieza
	inc de			;5daf   ; DE al byte siguiente de la pieza
	add hl,de			;5db0   ; HL + la pieza
	push hl			;5db1   ; guarda HL mientras llama a multiplica
	ld hl,00000h		;5db2
	ld a,(08c8dh)		;5db5   ; fila donde empieza lo que se ve
	or a			;5db8   ; fila donde empieza lo que se ve: es cero?
	jr z,pon_pieza_3		;5db9   ; si: adelante, a 0x5DC2: columna donde empieza lo que se ve
	ld d,h			;5dbb
	ld e,a			;5dbc   ; fila donde empieza lo que se ve, a E
	ld a,020h		;5dbd   ; por cuanto: 0x20
	call multiplica		;5dbf   ; HL = A x DE
pon_pieza_3:
	ld de,(08c8ch)		;5dc2   ; columna donde empieza lo que se ve
	ld d,000h		;5dc6   ; D a cero: solo cuenta E
	add hl,de			;5dc8   ; el producto + DE
	ex de,hl			;5dc9   ; HL pasa a DE, y al reves
	ld iy,(08c9bh)		;5dca   ; donde se monta el mapa de losetas
	add iy,de		;5dce   ; IY + DE
	pop hl			;5dd0   ; HL otra vez: columnas que se ven
	ld a,(08c8eh)		;5dd1   ; columnas que se ven
	ld b,a			;5dd4   ; columnas que se ven, a B
	ld a,(08c8fh)		;5dd5   ; filas que se ven
	ld c,a			;5dd8   ; filas que se ven, a C
	ld ix,(08c4ah)		;5dd9   ; la pieza
	jp resto_5		;5ddd   ; adelante, a 0x5E30: columna de la pieza que toca, si se repite
empieza_en_fila:		; Por que fila de la pieza se empieza
	bit 6,(ix+001h)		;5de0   ; toca suelo?
	jr z,empieza_en_fila_2		;5de4   ; no: adelante, a 0x5DF5
	cp (iy+001h)		;5de6   ; marcas de lado y suelo
	jr c,empieza_en_fila_1		;5de9   ; si: adelante, a 0x5DF2: fila de la pieza que toca, si se repite
	ld e,a			;5deb
	ld a,(iy+001h)		;5dec   ; marcas de lado y suelo
	call resto		;5def   ; A entre el lado de la pieza
empieza_en_fila_1:
	ld (08c4ch),a		;5df2   ; guarda fila de la pieza que toca, si se repite
empieza_en_fila_2:
	ld e,a			;5df5
	ret			;5df6   ; fin de empieza_en_fila
empieza_en_columna:		; Por que columna de la pieza se empieza
	bit 6,(ix+000h)		;5df7   ; nacida aqui, sin mirar la ventana?
	jr z,empieza_en_columna_2		;5dfb   ; no: adelante, a 0x5E0C
	cp (iy+000h)		;5dfd   ; marcas
	jr c,empieza_en_columna_1		;5e00   ; si: adelante, a 0x5E09: columna de la pieza que toca, si se repite
	ld e,a			;5e02
	ld a,(iy+000h)		;5e03   ; marcas
	call resto		;5e06   ; A entre el lado de la pieza
empieza_en_columna_1:
	ld (08c4dh),a		;5e09   ; guarda columna de la pieza que toca, si se repite
empieza_en_columna_2:
	ld e,a			;5e0c
	ret			;5e0d   ; fin de empieza_en_columna
resto:		; A entre el lado de la pieza: el resto
	cp 005h		;5e0e   ; 5?
	jr nc,resto_3		;5e10   ; no: adelante, a 0x5E29
	cp 001h		;5e12   ; 1?
	jr nz,resto_1		;5e14   ; no: adelante, a 0x5E19
	ld a,000h		;5e16
	ret			;5e18   ; fin de resto
resto_1:
	cp 002h		;5e19   ; 2?
	jr nz,resto_2		;5e1b   ; no: adelante, a 0x5E21
	ld a,e			;5e1d
	and 001h		;5e1e   ; A: solo los bits de 1
	ret			;5e20   ; fin de resto
resto_2:
	cp 003h		;5e21   ; 3?
	jr z,resto_3		;5e23   ; si: adelante, a 0x5E29
	ld a,e			;5e25
	and 003h		;5e26   ; A: solo los bits de 3
	ret			;5e28   ; fin de resto
resto_3:
	ld d,a			;5e29
	ld a,e			;5e2a
resto_4:
	sub d			;5e2b
	jr nc,resto_4		;5e2c   ; no: atras, a 0x5E2B
	add a,d			;5e2e
	ret			;5e2f   ; fin de resto
resto_5:
	ld a,020h		;5e30   ; 0x20 menos columnas que se ven
	sub b			;5e32   ; 0x20 menos columnas que se ven - columnas que se ven
	ld e,a			;5e33   ; 0x20 menos columnas que se ven - columnas que se, a E
	ld d,000h		;5e34
resto_6:
	ld a,(08c4dh)		;5e36   ; columna de la pieza que toca, si se repite
	push bc			;5e39   ; guarda BC: el bucle lo gasta
	push hl			;5e3a   ; guarda HL: el bucle lo gasta
	push af			;5e3b   ; guarda A y banderas: el bucle lo gasta
resto_7:
	ld a,(hl)			;5e3c   ; lee el byte que toca
	or a			;5e3d   ; A es cero?
	jr z,resto_8		;5e3e   ; si: adelante, a 0x5E43: columna de la pieza que toca, si se repite
	ld (iy+000h),a		;5e40   ; guarda marcas
resto_8:
	inc hl			;5e43   ; HL al byte siguiente, para la proxima
	inc iy		;5e44   ; IY al byte siguiente: marcas
	ld a,(08c4dh)		;5e46   ; columna de la pieza que toca, si se repite
	inc a			;5e49   ; columna de la pieza que toca, si se repite + 1
	cp (ix+000h)		;5e4a   ; marcas
	jr nz,resto_9		;5e4d   ; no: adelante, a 0x5E53: columna de la pieza que toca, si se repite
	ld hl,(08c46h)		;5e4f   ; la fila de la pieza por la que se empieza
	xor a			;5e52   ; A a cero, para columna de la pieza que toca, si se repite
resto_9:
	ld (08c4dh),a		;5e53   ; guarda columna de la pieza que toca, si se repite
	djnz resto_7		;5e56   ; repite desde 0x5E3C, B vueltas: marcas
	pop af			;5e58   ; A y banderas otra vez: columna de la pieza que toca, si se repite
	ld (08c4dh),a		;5e59   ; guarda columna de la pieza que toca, si se repite
	add iy,de		;5e5c   ; IY + DE
	ld a,(08c4ch)		;5e5e   ; fila de la pieza que toca, si se repite
	inc a			;5e61   ; fila de la pieza que toca, si se repite + 1
	cp (ix+001h)		;5e62   ; marcas de lado y suelo
	jr nz,resto_10		;5e65   ; no: adelante, a 0x5E7C: fila de la pieza que toca, si se repite
	xor a			;5e67   ; A a cero, para fila de la pieza que toca, si se repite
	ld (08c4ch),a		;5e68   ; guarda fila de la pieza que toca, si se repite
	pop hl			;5e6b   ; HL otra vez: la pieza
	ld hl,(08c4ah)		;5e6c   ; la pieza
	inc hl			;5e6f   ; HL al byte siguiente de la pieza
	inc hl			;5e70   ; HL al byte siguiente de la pieza
	ld (08c46h),hl		;5e71   ; guarda la fila de la pieza por la que se empieza
	ld hl,(08c44h)		;5e74   ; la primera fila de la pieza, desde la columna que toca
	pop bc			;5e77   ; BC otra vez, como en 0x5E39
	dec c			;5e78
	jr nz,resto_6		;5e79   ; no: atras, a 0x5E36: columna de la pieza que toca, si se repite
	ret			;5e7b   ; fin de resto
resto_10:
	ld (08c4ch),a		;5e7c   ; guarda fila de la pieza que toca, si se repite
	ld c,(ix+000h)		;5e7f   ; marcas
	ld hl,(08c46h)		;5e82   ; la fila de la pieza por la que se empieza
	add hl,bc			;5e85   ; la fila de la pieza por la que se + BC
	ld (08c46h),hl		;5e86   ; guarda la fila de la pieza por la que se empieza
	pop hl			;5e89   ; saca HL, que se guardo antes de llegar aqui
	add hl,bc			;5e8a   ; HL + BC
	pop bc			;5e8b   ; saca BC, que se guardo antes de llegar aqui
	dec c			;5e8c
	jr nz,resto_6		;5e8d   ; no: atras, a 0x5E36: columna de la pieza que toca, si se repite
	ret			;5e8f   ; fin de resto
corta_a_lo_ancho:		; Cuanto se ve a lo ancho; acarreo si nada
	ld hl,(08c8ah)		;5e90   ; alto de la pieza o la figura
	ld a,(08c94h)		;5e93   ; columna de la pieza en su pantalla
	sub c			;5e96   ; columna de la pieza en su pantalla - C
	jp p,corta_a_lo_ancho_1		;5e97   ; si es positivo, por el otro lado
	add a,h			;5e9a   ; A + alto de la pieza o la figura, byte alto
	scf			;5e9b   ; acarreo: corta_a_lo_ancho dice que no
	ret m			;5e9c   ; sale de corta_a_lo_ancho si negativo
	ret z			;5e9d   ; sale de corta_a_lo_ancho si es cero
	ld l,000h		;5e9e
	ld h,a			;5ea0
	jr corta_a_lo_ancho_2		;5ea1   ; adelante, a 0x5EAA
corta_a_lo_ancho_1:
	ld l,a			;5ea3
	ld a,(08c94h)		;5ea4   ; columna de la pieza en su pantalla
	cp e			;5ea7   ; columna de la pieza en su pantalla, contra E
	ccf			;5ea8   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;5ea9   ; sale de corta_a_lo_ancho si hay acarreo: columna de la pieza en su pantalla
corta_a_lo_ancho_2:
	ld a,e			;5eaa
	sub l			;5eab
	sub c			;5eac
	cp h			;5ead
	jr c,corta_a_lo_ancho_3		;5eae   ; si: adelante, a 0x5EB1: columnas que se ven
	ld a,h			;5eb0
corta_a_lo_ancho_3:
	ld (08c8eh),a		;5eb1   ; guarda columnas que se ven
	ld a,(08c93h)		;5eb4   ; X de la figura, o columna del mapa donde se monta
	add a,l			;5eb7   ; X de la figura + L
	ld (08c8ch),a		;5eb8   ; guarda columna donde empieza lo que se ve
	ret			;5ebb   ; fin de corta_a_lo_ancho
corta_a_lo_alto:		; Cuanto se ve a lo alto; acarreo si nada
	ld hl,(08c8ah)		;5ebc   ; alto de la pieza o la figura
	ld a,(08c96h)		;5ebf   ; fila de la pieza en su pantalla
	sub b			;5ec2   ; fila de la pieza en su pantalla - B
	jp p,corta_a_lo_alto_1		;5ec3   ; si es positivo, por el otro lado
	add a,l			;5ec6   ; A + alto de la pieza o la figura, byte bajo
	scf			;5ec7   ; acarreo: corta_a_lo_alto dice que no
	ret m			;5ec8   ; sale de corta_a_lo_alto si negativo
	ret z			;5ec9   ; sale de corta_a_lo_alto si es cero
	ld h,000h		;5eca
	ld l,a			;5ecc
	jr corta_a_lo_alto_2		;5ecd   ; adelante, a 0x5ED6
corta_a_lo_alto_1:
	ld h,a			;5ecf
	ld a,(08c96h)		;5ed0   ; fila de la pieza en su pantalla
	cp d			;5ed3   ; fila de la pieza en su pantalla, contra D
	ccf			;5ed4   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;5ed5   ; sale de corta_a_lo_alto si hay acarreo: fila de la pieza en su pantalla
corta_a_lo_alto_2:
	ld a,d			;5ed6
	sub b			;5ed7
	sub h			;5ed8
	cp l			;5ed9
	jr c,corta_a_lo_alto_3		;5eda   ; si: adelante, a 0x5EDD: filas que se ven
	ld a,l			;5edc
corta_a_lo_alto_3:
	ld (08c8fh),a		;5edd   ; guarda filas que se ven
	ld a,(08c95h)		;5ee0   ; Y de la figura, o fila del mapa donde se monta
	add a,h			;5ee3   ; Y de la figura + H
	ld (08c8dh),a		;5ee4   ; guarda fila donde empieza lo que se ve
	ret			;5ee7   ; fin de corta_a_lo_alto
entre_32:		; A, HL entre 32
	ld a,l			;5ee8
	srl h		;5ee9   ; H: entre 2
	rra			;5eeb   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;5eec   ; H: entre 2
	rra			;5eee   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;5eef   ; H: entre 2
	rra			;5ef1   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;5ef2   ; H: entre 2
	rra			;5ef4   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;5ef5   ; H: entre 2
	rra			;5ef7   ; A: a la derecha: el bit 0 sale al acarreo
	ld l,a			;5ef8
	ret			;5ef9   ; fin de entre_32
mira_suelo:		; A, que hay debajo de los pies
	xor a			;5efa   ; A a cero, para marcas de lado y suelo
	bit 1,(ix+001h)		;5efb   ; no mira las losetas?
	ret nz			;5eff   ; si: sale de mira_suelo
	ld a,(ix+001h)		;5f00   ; marcas de lado y suelo
	and 00eh		;5f03   ; marcas de lado y suelo: solo los bits de 0x0E
	ld (ix+001h),a		;5f05   ; guarda marcas de lado y suelo
	push iy		;5f08   ; guarda IY mientras llama a mira_losetas
	call mira_losetas		;5f0a   ; las losetas que tiene alrededor de los pies
	pop iy		;5f0d   ; IY otra vez: marcas de lado y suelo
	ld a,(ix+001h)		;5f0f   ; marcas de lado y suelo
	and 0f0h		;5f12   ; marcas de lado y suelo: solo los bits de 0xF0
	ret			;5f14   ; fin de mira_suelo
loseta_debajo:		; La loseta que hay debajo
	cp 001h		;5f15   ; 1?
	jr c,loseta_debajo_1		;5f17   ; si: adelante, a 0x5F20
	cp 02fh		;5f19   ; 0x2F?
	jr nc,loseta_debajo_1		;5f1b   ; no: adelante, a 0x5F20
	ld a,001h		;5f1d
	ret			;5f1f   ; fin de loseta_debajo
loseta_debajo_1:
	ld a,000h		;5f20
	ret			;5f22   ; fin de loseta_debajo
medidas:		; BC, las medidas para chocar del tipo A
	ld l,a			;5f23
	ld h,000h		;5f24   ; H a cero, para multiplicar solo L
	add hl,hl			;5f26   ; HL x 2, y ya esta
	ld bc,06486h		;5f27
	add hl,bc			;5f2a   ; HL + alto y ancho para chocar de cada tipo
	ld c,(hl)			;5f2b   ; C, byte bajo de la direccion leida
	inc hl			;5f2c   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;5f2d   ; B, byte alto de la direccion leida
	ret			;5f2e   ; fin de medidas
loseta_del_mundo:		; La loseta de una posicion del mundo
	ld e,020h		;5f2f
	ld d,000h		;5f31
	call multiplica		;5f33   ; HL = A x DE
	ld de,08ea8h		;5f36   ; el mapa de losetas de la ventana
	add hl,de			;5f39   ; el producto + el mapa de losetas de la ventana
	ld de,(096d5h)		;5f3a   ; columna de los pies en el mapa
	ld d,000h		;5f3e   ; D a cero: solo cuenta E
	add hl,de			;5f40   ; el producto + DE
	ret			;5f41   ; fin de loseta_del_mundo
loseta_tal_cual:		; Un ret: aqui se podria cambiar la loseta
	ret			;5f42   ; nada que hacer aqui
mira_izquierda:		; Pared a la izquierda de los pies
	ld a,(hl)			;5f43   ; lee el byte que toca: un ret
	call loseta_tal_cual		;5f44   ; un ret
	call loseta_debajo		;5f47   ; la loseta que hay debajo
	cp 002h		;5f4a   ; 2?
	ret nz			;5f4c   ; sale de mira_izquierda si no es igual (la loseta que hay debajo)
	set 4,(ix+001h)		;5f4d   ; pone la marca: pared a la izquierda
	ret			;5f51   ; fin de mira_izquierda
mira_derecha:		; Pared a la derecha de los pies
	ld a,(hl)			;5f52   ; lee el byte que toca: un ret
	call loseta_tal_cual		;5f53   ; un ret
	call loseta_debajo		;5f56   ; la loseta que hay debajo
	cp 002h		;5f59   ; 2?
	ret nz			;5f5b   ; sale de mira_derecha si no es igual (la loseta que hay debajo)
	set 5,(ix+001h)		;5f5c   ; pone la marca: pared a la derecha
	ret			;5f60   ; fin de mira_derecha
mira_debajo:		; Suelo debajo de los pies
	ld bc,(096d6h)		;5f61   ; fila de los pies en el mapa
mira_debajo_1:		; Loseta a loseta, a lo ancho
	push bc			;5f65   ; guarda BC mientras llama a loseta_tal_cual y loseta_debajo
	ld a,(hl)			;5f66   ; lee el byte que toca: un ret
	call loseta_tal_cual		;5f67   ; un ret
	call loseta_debajo		;5f6a   ; la loseta que hay debajo
	pop bc			;5f6d   ; BC otra vez, como en 0x5F65
	cp 001h		;5f6e   ; 1?
	jr z,mira_debajo_1_1		;5f70   ; si: adelante, a 0x5F75: pone la marca: toca suelo
	djnz mira_debajo_1		;5f72   ; repite desde 0x5F65, B vueltas: un ret
	ret			;5f74   ; fin de mira_debajo_1
mira_debajo_1_1:
	set 6,(ix+001h)		;5f75   ; pone la marca: toca suelo
	ret			;5f79   ; fin de mira_debajo_1
mira_losetas:		; Las losetas que tiene alrededor de los pies
	ld a,(ix+00bh)		;5f7a   ; tipo
	cp 000h		;5f7d   ; tipo: el heroe?
	jr nz,mira_losetas_1		;5f7f   ; no: adelante, a 0x5F8B: siempre con suelo
	ld hl,(08d71h)		;5f81   ; la Y del heroe
	ld de,00118h		;5f84   ; 280: para restarlo
	or a			;5f87   ; sin acarreo, para restar bien
	sbc hl,de		;5f88   ; la Y del heroe - 280: para restarlo
	ret nc			;5f8a   ; sale de mira_losetas si no hay acarreo
mira_losetas_1:
	bit 7,(ix+002h)		;5f8b   ; siempre con suelo?
	jr z,mira_losetas_2		;5f8f   ; no: adelante, a 0x5F96: las ventanas del nivel
	set 6,(ix+001h)		;5f91   ; pone la marca: toca suelo
	ret			;5f95   ; fin de mira_losetas
mira_losetas_2:
	ld iy,(073c9h)		;5f96   ; las ventanas del nivel
	inc iy		;5f9a   ; IY al byte siguiente: columna de la ventana
	ld e,(iy+005h)		;5f9c   ; columna de la ventana
	ld d,(iy+006h)		;5f9f   ; columna, byte alto
	ld l,(ix+00eh)		;5fa2   ; X
	ld h,(ix+00fh)		;5fa5   ; X, byte alto
	call con_signo_2		;5fa8   ; lo mismo, en DE
	or a			;5fab   ; sin acarreo, para restar bien
	sbc hl,de		;5fac   ; HL - DE
	ld a,l			;5fae
	ld (096d5h),a		;5faf   ; guarda columna de los pies en el mapa
	ld e,(iy+007h)		;5fb2   ; fila de la ventana
	ld d,(iy+008h)		;5fb5   ; fila, byte alto
	ld l,(ix+00ch)		;5fb8   ; Y
	ld h,(ix+00dh)		;5fbb   ; Y, byte alto
	call con_signo_2		;5fbe   ; lo mismo, en DE
	or a			;5fc1   ; sin acarreo, para restar bien
	sbc hl,de		;5fc2   ; HL - DE
	ld a,l			;5fc4   ; tipo para medidas
	ld (096d6h),a		;5fc5   ; guarda fila de los pies en el mapa
	ld a,(ix+00bh)		;5fc8   ; tipo
	call medidas		;5fcb   ; BC, las medidas para chocar del tipo A
	ld a,b			;5fce   ; alto y ancho, byte alto, a A
	srl a		;5fcf   ; alto y ancho, byte alto: entre 2
	srl a		;5fd1   ; alto y ancho, byte alto: entre 2
	srl a		;5fd3   ; alto y ancho, byte alto: entre 2
	ld (096d7h),a		;5fd5   ; guarda ancho del cuerpo, en losetas
	ld a,c			;5fd8   ; alto y ancho, byte bajo, a A
	srl a		;5fd9   ; alto y ancho, byte bajo: entre 2
	srl a		;5fdb   ; alto y ancho, byte bajo: entre 2
	srl a		;5fdd   ; alto y ancho, byte bajo: entre 2
	ld (096d8h),a		;5fdf   ; guarda alto del cuerpo, en losetas
	ld a,(096d6h)		;5fe2   ; fila de los pies en el mapa
	ld bc,(096d8h)		;5fe5   ; alto del cuerpo, en losetas
	add a,c			;5fe9   ; fila de los pies en el mapa + alto del cuerpo, en losetas, byte bajo
	push af			;5fea   ; guarda A y banderas mientras llama a loseta_del_mundo y mira_izquierda
	call loseta_del_mundo		;5feb   ; la loseta de una posicion del mundo
	dec hl			;5fee   ; HL, al byte de antes de la loseta del mapa
	call mira_izquierda		;5fef   ; pared a la izquierda de los pies
	inc hl			;5ff2   ; HL al byte siguiente, para la proxima
	ld de,(096d7h)		;5ff3   ; ancho del cuerpo, en losetas
	ld d,000h		;5ff7   ; D a cero: solo cuenta E
	add hl,de			;5ff9   ; HL + DE
	call mira_derecha		;5ffa   ; pared a la derecha de los pies
	ld a,(ix+012h)		;5ffd   ; altura sobre el suelo
	srl a		;6000   ; entre 8: altura sobre el suelo
	srl a		;6002   ; entre 8: altura sobre el suelo
	srl a		;6004   ; entre 8: altura sobre el suelo
	ld c,a			;6006   ; altura sobre el suelo, a C
	pop af			;6007   ; A y banderas otra vez: la loseta de una posicion del mundo
	add a,c			;6008   ; A + altura sobre el suelo
	call loseta_del_mundo		;6009   ; la loseta de una posicion del mundo
	call mira_debajo		;600c   ; suelo debajo de los pies
	ret			;600f   ; fin de mira_losetas

; ----------------------------------------------------------------------
; DATOS tipos: Los 28 tipos: marcas, la rutina de siempre, la tabla de rutinas
;   por estado y la de dibujos
;   0x6010..0x60f0  (224 bytes)
DATA_tipos:
	defb 0ffh,0ffh,06bh,016h,0f0h,060h,040h,061h,000h,000h,0deh,023h,000h,061h,029h,062h	; 6010  ..k..`@a...#.a)b
	defb 000h,000h,056h,024h,000h,061h,069h,063h,000h,000h,0e8h,01eh,00ah,061h,0e6h,061h	; 6020  ..V$.aic.....a.a
	defb 000h,000h,0ceh,01fh,00eh,061h,0dch,061h,000h,000h,0c8h,020h,012h,061h,0e0h,061h	; 6030  .....a.a... .a.a
	defb 000h,000h,0e8h,01eh,00ah,061h,0e6h,061h,000h,000h,0fch,023h,000h,061h,079h,062h	; 6040  .....a.a...#.ayb
	defb 0ffh,0ffh,028h,062h,016h,061h,0f0h,061h,000h,000h,01ah,024h,000h,061h,0c9h,062h	; 6050  ..(b.a.a...$.a.b
	defb 000h,000h,038h,024h,000h,061h,019h,063h,000h,000h,070h,024h,000h,061h,0b9h,063h	; 6060  ..8$.a.c..p$.a.c
	defb 000h,000h,08eh,024h,000h,061h,009h,064h,000h,000h,028h,021h,012h,061h,0e0h,061h	; 6070  ...$.a.d..(!.a.a
	defb 000h,000h,08eh,021h,018h,061h,0f2h,061h,064h,000h,0ffh,021h,01ah,061h,0f4h,061h	; 6080  ...!.a.ad..!.a.a
	defb 000h,000h,030h,022h,020h,061h,0f8h,061h,000h,000h,09fh,022h,022h,061h,0fah,061h	; 6090  ..0" a.a...""a.a
	defb 000h,000h,0f1h,022h,026h,061h,002h,062h,000h,000h,01fh,023h,028h,061h,008h,062h	; 60a0  ..."&a.b...#(a.b
	defb 000h,000h,03fh,023h,02ch,061h,00ah,062h,000h,000h,0a9h,024h,000h,061h,079h,062h	; 60b0  ..?#,a.b...$.ayb
	defb 000h,000h,028h,062h,02eh,061h,012h,062h,000h,000h,028h,062h,030h,061h,014h,062h	; 60c0  ..(b.a.b..(b0a.b
	defb 000h,000h,028h,062h,020h,061h,014h,062h,000h,000h,028h,062h,036h,061h,016h,062h	; 60d0  ..(b a.b..(b6a.b
	defb 000h,000h,028h,062h,03ch,061h,018h,062h,000h,000h,028h,062h,03eh,061h,026h,062h	; 60e0  ..(b<a.b..(b>a&b

; ----------------------------------------------------------------------
; DATOS estados: Las rutinas de cada estado, tipo por tipo
;   0x60f0..0x6140  (80 bytes)
DATA_estados:
	defb 0d2h,012h,0fah,013h,06fh,014h,0f9h,014h,066h,015h,03fh,016h,062h,016h,028h,062h	; 60f0  ....o...f.?.b.(b
	defb 046h,01bh,0dbh,01bh,099h,01ch,0b7h,01ch,0f2h,01ch,0a8h,01eh,07ah,01fh,0a3h,01fh	; 6100  F...........z...
	defb 0a6h,01fh,0a3h,01fh,016h,021h,080h,017h,0a6h,01fh,0bch,021h,0ddh,021h,0fch,021h	; 6110  .....!.....!.!.!
	defb 028h,062h,063h,022h,064h,022h,0d2h,022h,00fh,023h,010h,023h,02dh,023h,070h,023h	; 6120  (bc"d".".#.#-#p#
	defb 065h,020h,099h,020h,0b6h,020h,0b2h,024h,099h,020h,0cdh,024h,0f1h,024h,017h,025h	; 6130  e . . .$. .$.$.%

; ----------------------------------------------------------------------
; DATOS posturas: El dibujo de cada postura; el bit 15 le da la vuelta
;   0x6140..0x6228  (232 bytes)
DATA_posturas:
	defb 04fh,026h,05ch,026h,069h,026h,05ch,026h,04fh,0a6h,05ch,0a6h,069h,0a6h,05ch,0a6h	; 6140  O&\&i&\&O.\.i.\.
	defb 076h,026h,076h,0a6h,083h,026h,083h,0a6h,083h,026h,083h,0a6h,090h,026h,090h,0a6h	; 6150  v&v..&...&...&..
	defb 09dh,026h,09dh,0a6h,0aah,026h,0aah,0a6h,0b7h,026h,0b7h,0a6h,0c4h,026h,0c4h,0a6h	; 6160  .&...&...&...&..
	defb 0d1h,026h,0deh,026h,0ebh,026h,0deh,026h,0d1h,0a6h,0deh,0a6h,0ebh,0a6h,0deh,0a6h	; 6170  .&.&.&.&........
	defb 0f8h,026h,0f8h,0a6h,083h,026h,083h,0a6h,083h,026h,083h,0a6h,00ah,027h,00ah,0a7h	; 6180  .&...&...&...'..
	defb 00ah,027h,00ah,0a7h,017h,027h,017h,0a7h,024h,027h,024h,0a7h,031h,027h,031h,0a7h	; 6190  .'...'..$'$.1'1.
	defb 03eh,027h,04bh,027h,058h,027h,04bh,027h,03eh,0a7h,04bh,0a7h,058h,0a7h,04bh,0a7h	; 61a0  >'K'X'K'>.K.X.K.
	defb 03eh,027h,03eh,0a7h,083h,026h,083h,0a6h,083h,026h,083h,0a6h,065h,027h,065h,0a7h	; 61b0  >'>..&...&..e'e.
	defb 065h,027h,065h,0a7h,072h,027h,072h,0a7h,07fh,027h,07fh,0a7h,08ch,027h,08ch,0a7h	; 61c0  e'e.r'r..'...'..
	defb 097h,02dh,097h,0adh,099h,027h,099h,0a7h,038h,02ah,030h,02ah,0adh,034h,0adh,0b4h	; 61d0  .-...'..8*0*.4..
	defb 09eh,029h,09eh,0a9h,0a6h,029h,0edh,029h,0fah,029h,075h,02ah,06fh,02ah,072h,02ah	; 61e0  .)...).).)u*o*r*
	defb 0dbh,04fh,041h,04dh,007h,02ah,02dh,02ah,0c1h,04ah,067h,02ah,040h,02ah,04dh,02ah	; 61f0  .OAM.*-*.Jg*@*M*
	defb 05ah,02ah,075h,02ah,06fh,02ah,072h,02ah,0aeh,029h,0c3h,0aah,0d5h,0aah,0e2h,0aah	; 6200  Z*u*o*r*.)......
	defb 0d5h,0aah,0b3h,040h,0cfh,025h,0f7h,025h,04fh,054h,081h,054h,0b3h,054h,0e5h,054h	; 6210  ...@.%.%OT.T.T.T
	defb 017h,055h,049h,055h,07bh,055h,01fh,026h	; 6220  .UIU{U.&

; ======================================================================
; CODIGO 0x6228..0x6229  (1 bytes)
; ======================================================================


mira_losetas_3:
	ret			;6228   ; fin de mira_losetas

; ----------------------------------------------------------------------
; DATOS posturas_malos: Lo mismo, para cada clase de enemigo
;   0x6229..0x6459  (560 bytes)
DATA_posturas_malos:
	defb 0a1h,027h,0aeh,027h,0bbh,027h,0aeh,027h,0a1h,0a7h,0aeh,0a7h,0bbh,0a7h,0aeh,0a7h	; 6229  .'.'.'.'........
	defb 0c8h,027h,0c8h,0a7h,0d5h,027h,0d5h,0a7h,0e2h,027h,0e2h,0a7h,0d5h,027h,0d5h,0a7h	; 6239  .'...'...'...'..
	defb 0e2h,027h,0e2h,0a7h,0efh,027h,0efh,0a7h,0efh,027h,0efh,027h,0efh,027h,0efh,027h	; 6249  .'...'...'.'.'.'
	defb 0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,027h,0efh,0a7h,0efh,027h,0efh,027h	; 6259  .........'...'.'
	defb 0efh,027h,0efh,027h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,027h,0efh,0a7h	; 6269  .'.'.........'..
	defb 0fch,027h,009h,028h,016h,028h,009h,028h,0fch,0a7h,009h,0a8h,016h,0a8h,009h,0a8h	; 6279  .'.(.(.(........
	defb 023h,028h,023h,0a8h,0d5h,027h,0d5h,0a7h,0e2h,027h,0e2h,0a7h,0d5h,027h,0d5h,0a7h	; 6289  #(#..'...'...'..
	defb 0e2h,027h,0e2h,0a7h,030h,028h,030h,0a8h,0efh,027h,0efh,027h,0efh,027h,0efh,027h	; 6299  .'..0(0..'.'.'.'
	defb 0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,027h,0efh,0a7h,0efh,027h,0efh,027h	; 62a9  .........'...'.'
	defb 0efh,027h,0efh,027h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,030h,028h,030h,0a8h	; 62b9  .'.'........0(0.
	defb 03dh,028h,04ah,028h,057h,028h,04ah,028h,03dh,0a8h,04ah,0a8h,057h,0a8h,04ah,0a8h	; 62c9  =(J(W(J(=.J.W.J.
	defb 064h,028h,064h,0a8h,0d5h,027h,0d5h,0a7h,0e2h,027h,0e2h,0a7h,0a1h,027h,0a1h,0a7h	; 62d9  d(d..'...'...'..
	defb 0a1h,027h,0a1h,0a7h,071h,028h,071h,0a8h,0efh,027h,0efh,027h,0efh,027h,0efh,027h	; 62e9  .'..q(q..'.'.'.'
	defb 0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,027h,0efh,0a7h,0efh,027h,0efh,027h	; 62f9  .........'...'.'
	defb 0efh,027h,0efh,027h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,071h,028h,071h,0a8h	; 6309  .'.'........q(q.
	defb 07eh,028h,08bh,028h,098h,028h,08bh,028h,07eh,0a8h,08bh,0a8h,098h,0a8h,08bh,0a8h	; 6319  ~(.(.(.(~.......
	defb 0c8h,027h,0c8h,0a7h,0d5h,027h,0d5h,0a7h,0e2h,027h,0e2h,0a7h,0d5h,027h,0d5h,0a7h	; 6329  .'...'...'...'..
	defb 0e2h,027h,0e2h,0a7h,0a5h,028h,0a5h,0a8h,0efh,027h,0efh,027h,0efh,027h,0efh,027h	; 6339  .'...(...'.'.'.'
	defb 0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,027h,0efh,0a7h,07eh,028h,08bh,028h	; 6349  .........'..~(.(
	defb 098h,028h,08bh,028h,07eh,0a8h,08bh,0a8h,098h,0a8h,08bh,0a8h,0a5h,028h,0a5h,0a8h	; 6359  .(.(~........(..
	defb 0b2h,028h,0bfh,028h,0cch,028h,0bfh,028h,0b2h,0a8h,0bfh,0a8h,0cch,0a8h,0bfh,0a8h	; 6369  .(.(.(.(........
	defb 0d9h,028h,0d9h,0a8h,0d5h,027h,0d5h,0a7h,0e2h,027h,0e2h,0a7h,0d5h,027h,0d5h,0a7h	; 6379  .(...'...'...'..
	defb 0e2h,027h,0e2h,0a7h,0e6h,028h,0e6h,0a8h,0efh,027h,0efh,027h,0efh,027h,0efh,027h	; 6389  .'...(...'.'.'.'
	defb 0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,027h,0efh,0a7h,0efh,027h,0efh,027h	; 6399  .........'...'.'
	defb 0efh,027h,0efh,027h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0e6h,028h,0e6h,0a8h	; 63a9  .'.'.........(..
	defb 0f3h,028h,000h,029h,00dh,029h,000h,029h,0f3h,0a8h,000h,0a9h,00dh,0a9h,000h,0a9h	; 63b9  .(.).).)........
	defb 01ah,029h,01ah,0a9h,02ch,029h,02ch,0a9h,039h,029h,039h,0a9h,02ch,029h,02ch,0a9h	; 63c9  .)..,),.9)9.,),.
	defb 039h,029h,039h,0a9h,04bh,029h,04bh,0a9h,0efh,027h,0efh,027h,0efh,027h,0efh,027h	; 63d9  9)9.K)K..'.'.'.'
	defb 0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,027h,0efh,0a7h,0efh,027h,0efh,027h	; 63e9  .........'...'.'
	defb 0efh,027h,0efh,027h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,04bh,029h,04bh,0a9h	; 63f9  .'.'........K)K.
	defb 058h,029h,065h,029h,072h,029h,065h,029h,058h,0a9h,065h,0a9h,072h,0a9h,065h,0a9h	; 6409  X)e)r)e)X.e.r.e.
	defb 0c8h,027h,0c8h,0a7h,0d5h,027h,0d5h,0a7h,0e2h,027h,0e2h,0a7h,0d5h,027h,0d5h,0a7h	; 6419  .'...'...'...'..
	defb 0e2h,027h,0e2h,0a7h,091h,029h,091h,0a9h,058h,029h,065h,029h,072h,029h,065h,029h	; 6429  .'...)..X)e)r)e)
	defb 058h,0a9h,065h,0a9h,072h,0a9h,065h,0a9h,07fh,029h,07fh,0a9h,0efh,027h,0efh,027h	; 6439  X.e.r.e..)...'.'
	defb 0efh,027h,0efh,027h,0efh,0a7h,0efh,0a7h,0efh,0a7h,0efh,0a7h,091h,029h,091h,0a9h	; 6449  .'.'.........)..

; ----------------------------------------------------------------------
; DATOS zonas: Hasta que X llega cada zona del nivel, y de que color van alli
;   los personajes
;   0x6459..0x646a  (17 bytes)
DATA_zonas:
	defb 000h,003h,0e0h,060h,008h,020h,0b8h,00ah,0b0h,010h,010h,020h,060h,013h,070h,000h	; 6459  ...`. ..... `.p.
	defb 000h	; 6469

; ----------------------------------------------------------------------
; DATOS color_del_tipo: El color de cada tipo; con el bit 1, el de la zona
;   0x646a..0x6486  (28 bytes)
DATA_color_del_tipo:
	defb 002h,002h,002h,002h,002h,060h,002h,002h,0e0h,002h,002h,002h,002h,060h,002h,070h	; 646a  .....`.......`.p
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,0e0h,060h	; 647a  ...........`

; ----------------------------------------------------------------------
; DATOS medidas_del_tipo: Alto y ancho para chocar de cada tipo; el ultimo se
;   mete en la lista siguiente
;   0x6486..0x64bc  (54 bytes)
DATA_medidas_del_tipo:
	defb 028h,020h,028h,020h,028h,020h,020h,020h,008h,018h,008h,008h,020h,020h,028h,020h	; 6486  ( ( (   ....  ( 
	defb 008h,008h,028h,020h,028h,020h,028h,020h,028h,020h,008h,008h,008h,020h,000h,030h	; 6496  ..( ( ( ( ... .0
	defb 010h,020h,020h,020h,020h,028h,008h,020h,028h,020h,028h,020h,010h,010h,064h,008h	; 64a6  .    (. ( ( ..d.
	defb 0c8h,008h,060h,008h,010h,008h	; 64b6

; ----------------------------------------------------------------------
; DATOS cosas_del_nivel: Lo que hay en el nivel: tipo, Y y X; 0xFF acaba
;   0x64bc..0x669d  (481 bytes)
DATA_cosas_del_nivel:
	defb 000h,050h,000h,0e0h,001h,008h,000h,000h,0e0h,001h,001h,038h,000h,040h,001h,001h	; 64bc  .P.........8.@..
	defb 040h,000h,060h,001h,001h,048h,000h,040h,001h,001h,050h,000h,050h,001h,001h,048h	; 64cc  @.`..H.@..P.P..H
	defb 000h,0d0h,000h,001h,050h,000h,0d8h,000h,009h,058h,000h,0d0h,000h,001h,060h,000h	; 64dc  ....P....X....`.
	defb 0d8h,000h,007h,000h,001h,028h,001h,007h,000h,001h,028h,001h,007h,0f8h,000h,008h	; 64ec  .....(....(.....
	defb 002h,014h,000h,001h,0f8h,001h,001h,0f8h,000h,018h,002h,001h,000h,001h,0f8h,001h	; 64fc  ................
	defb 007h,0d8h,000h,050h,002h,001h,0e8h,000h,058h,002h,001h,0f8h,000h,060h,002h,009h	; 650c  ...P....X....`..
	defb 008h,001h,060h,002h,013h,0d0h,000h,078h,002h,010h,018h,001h,080h,003h,00ah,008h	; 651c  ..`....x........
	defb 001h,0f8h,003h,00ah,0e8h,000h,078h,004h,001h,000h,001h,060h,004h,001h,0f8h,000h	; 652c  ......x....`....
	defb 060h,004h,007h,0f0h,000h,060h,004h,009h,0e8h,000h,060h,004h,00ah,000h,001h,0f0h	; 653c  `....`....`.....
	defb 004h,009h,0f8h,000h,0f0h,004h,007h,0f8h,000h,060h,005h,015h,000h,001h,0d8h,005h	; 654c  .........`......
	defb 001h,0f0h,000h,000h,006h,001h,0f8h,000h,008h,006h,001h,0f8h,000h,038h,006h,009h	; 655c  .............8..
	defb 0f0h,000h,038h,006h,00ah,000h,001h,0d8h,006h,001h,0e8h,000h,040h,007h,009h,0f0h	; 656c  ..8.........@...
	defb 000h,048h,007h,001h,000h,001h,030h,007h,010h,010h,001h,068h,007h,007h,0f0h,000h	; 657c  .H....0....h....
	defb 0c0h,007h,011h,008h,001h,0c0h,007h,002h,0d8h,000h,028h,008h,015h,0d8h,000h,090h	; 658c  ..........(.....
	defb 008h,001h,0d0h,000h,0f8h,008h,002h,0c8h,000h,040h,009h,009h,0d0h,000h,040h,009h	; 659c  .........@....@.
	defb 007h,0c8h,000h,098h,009h,001h,0d0h,000h,098h,009h,009h,0d8h,000h,0b0h,009h,015h	; 65ac  ................
	defb 0d8h,000h,008h,00ah,007h,0e0h,000h,008h,00ah,001h,0c8h,000h,050h,00ah,001h,0d0h	; 65bc  ............P...
	defb 000h,050h,00ah,011h,0d8h,000h,028h,00ah,002h,0f8h,000h,010h,00bh,010h,008h,001h	; 65cc  .P....(.........
	defb 0e0h,00ah,00ch,0f0h,000h,080h,00bh,00ch,000h,001h,080h,00bh,00ch,0f0h,000h,0b0h	; 65dc  ................
	defb 00bh,015h,000h,001h,0b0h,00bh,001h,0f8h,000h,0f8h,00bh,00ch,0f8h,000h,0f8h,00bh	; 65ec  ................
	defb 014h,0f8h,000h,038h,00ch,014h,008h,001h,0b8h,00ch,014h,000h,001h,028h,00ch,002h	; 65fc  ...8.........(..
	defb 0f8h,000h,020h,00dh,00bh,000h,001h,020h,00dh,007h,0f8h,000h,098h,00dh,009h,008h	; 660c  .. .... ........
	defb 001h,098h,00dh,014h,000h,001h,0f0h,00dh,014h,008h,001h,000h,00eh,00bh,0f0h,000h	; 661c  ................
	defb 048h,00eh,00ch,000h,001h,048h,00eh,00ah,0f8h,000h,0a0h,00eh,00bh,008h,001h,0a0h	; 662c  H....H..........
	defb 00eh,00ch,0f0h,000h,0c8h,00eh,001h,0f8h,000h,0c8h,00eh,001h,000h,001h,0c8h,00eh	; 663c  ................
	defb 011h,008h,001h,020h,00fh,002h,0f8h,000h,058h,00fh,010h,000h,001h,090h,00fh,00bh	; 664c  ... ....X.......
	defb 0d8h,000h,0a8h,00fh,001h,0d0h,000h,030h,010h,00ch,0d8h,000h,030h,010h,001h,0c8h	; 665c  .......0....0...
	defb 000h,0a8h,010h,007h,0d8h,000h,0a8h,010h,00ch,0c8h,000h,030h,011h,009h,0d8h,000h	; 666c  ...........0....
	defb 030h,011h,007h,0c8h,000h,050h,011h,007h,0d8h,000h,050h,011h,010h,0e0h,000h,018h	; 667c  0....P....P.....
	defb 011h,00ch,0c8h,000h,070h,011h,00ch,0d8h,000h,070h,011h,00fh,028h,001h,098h,011h	; 668c  ....p....p..(...
	defb 0ffh	; 669c

; ----------------------------------------------------------------------
; DATOS cosas_del_titulo: Lo mismo, para el titulo
;   0x669d..0x66cb  (46 bytes)
DATA_cosas_del_titulo:
	defb 019h,050h,000h,060h,000h,01bh,020h,000h,018h,000h,01ah,078h,000h,0a8h,000h,01ah	; 669d  .P.`.. ....x....
	defb 078h,000h,098h,000h,01ah,078h,000h,078h,000h,01ah,078h,000h,068h,000h,01ah,078h	; 66ad  x....x.x..x.h..x
	defb 000h,058h,000h,01ah,078h,000h,048h,000h,01ah,078h,000h,038h,000h,0ffh	; 66bd  .X..x.H..x.8..

; ----------------------------------------------------------------------
; DATOS bala_a_la_derecha: Lo que nace al disparar: cuanto se aparta en Y y X,
;   velocidades, tipo y postura
;   0x66cb..0x66d1  (6 bytes)
DATA_bala_a_la_derecha:
	defb 010h,028h,000h,010h,00dh,000h	; 66cb

; ----------------------------------------------------------------------
; DATOS bala_a_la_izquierda: Lo mismo, hacia la izquierda
;   0x66d1..0x66d7  (6 bytes)
DATA_bala_a_la_izquierda:
	defb 010h,000h,000h,0f0h,00dh,001h	; 66d1

; ----------------------------------------------------------------------
; DATOS andares: Las posturas de andar: con las manos, con el sable y con el
;   mosquete
;   0x66d7..0x66e9  (18 bytes)
DATA_andares:
	defb 000h,000h,003h,000h,004h,007h,000h,018h,01bh,000h,01ch,01fh,000h,030h,033h,000h	; 66d7  .............03.
	defb 034h,037h	; 66e7

; ----------------------------------------------------------------------
; DATOS altura_del_salto: Lo que sube en cada cuadro
;   0x66e9..0x66ed  (4 bytes)
DATA_altura_del_salto:
	defb 0e0h,0f8h,008h,020h	; 66e9

; ----------------------------------------------------------------------
; DATOS golpes_heroe: Lo que alcanza y donde pega cada postura del heroe
;   0x66ed..0x673b  (78 bytes)
DATA_golpes_heroe:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,010h,010h,010h,010h,080h,080h	; 66ed  ................
	defb 088h,088h,090h,090h,040h,040h,050h,050h,000h,000h,000h,000h,000h,000h,000h,000h	; 66fd  ....@@PP........
	defb 010h,010h,010h,010h,010h,010h,080h,080h,080h,080h,090h,090h,040h,040h,050h,050h	; 670d  ............@@PP
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h,010h,010h,080h,080h	; 671d  ................
	defb 080h,080h,090h,090h,040h,040h,050h,050h,000h,000h,000h,000h,000h,000h	; 672d  ....@@PP......

; ----------------------------------------------------------------------
; DATOS andar_malos_1: Las posturas de andar: seis bytes, a un lado y a otro
;   0x673b..0x6741  (6 bytes)
DATA_andar_malos_1:
	defb 000h,014h,017h,000h,018h,01bh	; 673b

; ----------------------------------------------------------------------
; DATOS andar_malos_2: Las mismas, agachado
;   0x6741..0x6747  (6 bytes)
DATA_andar_malos_2:
	defb 000h,01eh,021h,000h,022h,025h	; 6741

; ----------------------------------------------------------------------
; DATOS sable_suelto: El sable que suelta el que cae
;   0x6747..0x674d  (6 bytes)
DATA_sable_suelto:
	defb 008h,000h,000h,000h,003h,000h	; 6747

; ----------------------------------------------------------------------
; DATOS sable_a_la_derecha: El sable, al tirarlo
;   0x674d..0x6753  (6 bytes)
DATA_sable_a_la_derecha:
	defb 000h,000h,000h,010h,004h,000h	; 674d

; ----------------------------------------------------------------------
; DATOS sable_a_la_izquierda: Lo mismo, hacia la izquierda
;   0x6753..0x6759  (6 bytes)
DATA_sable_a_la_izquierda:
	defb 000h,000h,000h,0f0h,004h,001h	; 6753

; ----------------------------------------------------------------------
; DATOS disparo_a_la_derecha: La bala de un enemigo
;   0x6759..0x675f  (6 bytes)
DATA_disparo_a_la_derecha:
	defb 010h,028h,000h,010h,005h,000h	; 6759

; ----------------------------------------------------------------------
; DATOS disparo_a_la_izquierda: Lo mismo, hacia la izquierda
;   0x675f..0x6765  (6 bytes)
DATA_disparo_a_la_izquierda:
	defb 010h,000h,000h,0f0h,005h,001h	; 675f

; ----------------------------------------------------------------------
; DATOS barril_a_la_derecha: El barril, al tirarlo
;   0x6765..0x676b  (6 bytes)
DATA_barril_a_la_derecha:
	defb 008h,000h,000h,010h,006h,000h	; 6765

; ----------------------------------------------------------------------
; DATOS barril_a_la_izquierda: Lo mismo, hacia la izquierda
;   0x676b..0x6771  (6 bytes)
DATA_barril_a_la_izquierda:
	defb 008h,000h,000h,0f0h,006h,000h	; 676b

; ----------------------------------------------------------------------
; DATOS mosquete_suelto: El mosquete que suelta el que cae
;   0x6771..0x6777  (6 bytes)
DATA_mosquete_suelto:
	defb 010h,000h,000h,000h,00eh,000h	; 6771

; ----------------------------------------------------------------------
; DATOS explosion_suelta: La explosion donde da el canon
;   0x6777..0x677d  (6 bytes)
DATA_explosion_suelta:
	defb 000h,000h,000h,000h,012h,000h	; 6777

; ----------------------------------------------------------------------
; DATOS bomba_suelta: La bomba
;   0x677d..0x6783  (6 bytes)
DATA_bomba_suelta:
	defb 000h,000h,000h,000h,016h,000h	; 677d

; ----------------------------------------------------------------------
; DATOS flecha_suelta: La flecha del camino
;   0x6783..0x6789  (6 bytes)
DATA_flecha_suelta:
	defb 000h,000h,000h,000h,017h,000h	; 6783

; ----------------------------------------------------------------------
; DATOS letrero_suelto: El letrero GO!
;   0x6789..0x678f  (6 bytes)
DATA_letrero_suelto:
	defb 000h,000h,000h,000h,018h,000h	; 6789

; ----------------------------------------------------------------------
; DATOS golpes_malos: Lo que alcanza y donde pega cada postura de los enemigos
;   0x678f..0x67b7  (40 bytes)
DATA_golpes_malos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,080h,080h,090h,090h,040h,040h	; 678f  ..............@@
	defb 050h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h,000h,000h	; 679f  PP..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 67af  ........

; ----------------------------------------------------------------------
; DATOS armas_del_suelo: Que arma da cada sable
;   0x67b7..0x67b9  (2 bytes)
DATA_armas_del_suelo:
	defb 000h,000h	; 67b7

; ----------------------------------------------------------------------
; DATOS losetas_agua: Las parejas de losetas del agua que se cambian entre si
;   0x67b9..0x67cd  (20 bytes)
DATA_losetas_agua:
	defb 051h,06ch,059h,06ch,071h,06ch,079h,06ch,081h,06ch,089h,06ch,091h,06ch,099h,06ch	; 67b9  QlYlqlyl.l.l.l.l
	defb 0a1h,06ch,0a9h,06ch	; 67c9

; ----------------------------------------------------------------------
; DATOS teclas_truco: El truco: dos teclas, E y V
;   0x67cd..0x67d2  (5 bytes)
DATA_teclas_truco:
	defb 002h,004h,003h,008h,005h	; 67cd

; ----------------------------------------------------------------------
; DATOS teclas: Las ocho teclas: fila y bit de cada una
;   0x67d2..0x67e3  (17 bytes)
DATA_teclas:
	defb 008h,020h,007h,010h,007h,080h,007h,001h,008h,020h,004h,010h,004h,040h,002h,040h	; 67d2  . ....... ...@.@
	defb 004h	; 67e2

; ----------------------------------------------------------------------
; DATOS fin_teclas: Dos bytes que nadie lee
;   0x67e3..0x67e5  (2 bytes)
DATA_fin_teclas:
	defb 0ffh,0ffh	; 67e3

; ----------------------------------------------------------------------
; DATOS sitio_letras: Por donde empieza la curva cada letra del titulo, y su
;   dibujo
;   0x67e5..0x6810  (43 bytes)
DATA_sitio_letras:
	defb 03ch,078h,000h,0a8h,000h,000h,038h,078h,000h,098h,000h,001h,030h,078h,000h,078h	; 67e5  <x....8x....0x.x
	defb 000h,002h,02ch,078h,000h,068h,000h,003h,028h,078h,000h,058h,000h,004h,024h,078h	; 67f5  ..,x.h..(x.X..$x
	defb 000h,048h,000h,005h,020h,078h,000h,038h,000h,006h,0ffh	; 6805  .H.. x.8...

; ----------------------------------------------------------------------
; DATOS curva_letras: La curva de las letras: velocidades y altura
;   0x6810..0x68d1  (193 bytes)
DATA_curva_letras:
	defb 03fh,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h	; 6810  ?...............
	defb 000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h	; 6820  ................
	defb 0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch	; 6830  ................
	defb 0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h	; 6840  ................
	defb 000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h	; 6850  ................
	defb 0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch,0c8h,000h,0fch	; 6860  ................
	defb 0c8h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h	; 6870  ................
	defb 000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h	; 6880  ................
	defb 004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h	; 6890  ................
	defb 000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h	; 68a0  ................
	defb 000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h	; 68b0  ................
	defb 004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h,000h,000h,004h	; 68c0  ................
	defb 000h	; 68d0

; ----------------------------------------------------------------------
; DATOS losetas: Las 256 losetas, ocho bytes cada una
;   0x68d1..0x70d1  (2048 bytes)
DATA_losetas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 68d1  ................
	defb 000h,000h,000h,000h,003h,00ch,030h,0c2h,003h,00ch,032h,0c0h,020h,084h,000h,003h	; 68e1  ......0...2. ...
	defb 000h,000h,000h,003h,00ch,030h,0c9h,004h,00ch,030h,0c6h,000h,000h,000h,020h,003h	; 68f1  .....0...0.... .
	defb 030h,0c0h,000h,000h,000h,000h,000h,000h,030h,013h,006h,00ch,088h,0e3h,070h,030h	; 6901  0.......0.....p0
	defb 031h,07ah,03ch,00ch,0c4h,0e1h,033h,014h,00ch,030h,072h,067h,04eh,01ch,010h,000h	; 6911  1z<...3..0rgN...
	defb 0cch,006h,041h,08ch,01ch,030h,043h,003h,000h,001h,000h,080h,000h,000h,000h,020h	; 6921  ..A..0C........ 
	defb 080h,002h,020h,000h,000h,000h,040h,000h,000h,020h,080h,000h,020h,000h,002h,000h	; 6931  .. ...@.. .. ...
	defb 000h,010h,003h,05ch,030h,0c0h,000h,000h,000h,000h,000h,000h,000h,002h,00bh,03fh	; 6941  ...\0..........?
	defb 0fdh,0ech,0e0h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00fh,03ch	; 6951  ...@...........<
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,063h,08ch,030h,0c0h,003h,00ch,030h	; 6961  .........c.0...0
	defb 000h,0ffh,000h,0ffh,000h,003h,00ch,030h,000h,0f3h,00ch,030h,0c0h,003h,00ch,030h	; 6971  .......0...0...0
	defb 077h,0e3h,081h,06ah,0cch,033h,08ch,030h,0dch,083h,04ch,030h,0c0h,003h,00ch,030h	; 6981  w..j.3.0..L0...0
	defb 000h,000h,000h,000h,000h,003h,00ch,030h,000h,003h,00ch,030h,0c0h,003h,00ch,030h	; 6991  .......0...0...0
	defb 0c0h,003h,00ch,030h,0c0h,003h,00ch,030h,0c0h,003h,00ch,030h,0c0h,003h,00ch,030h	; 69a1  ...0...0...0...0
	defb 0c0h,003h,00ch,030h,0c3h,00ch,033h,0cfh,07bh,0d4h,0eeh,0ffh,03ch,093h,0cch,030h	; 69b1  ...0..3.{...<..0
	defb 000h,003h,00bh,00fh,0ceh,0cch,0c0h,040h,000h,003h,0c0h,0fch,0ffh,07fh,037h,033h	; 69c1  .......@......73
	defb 0f0h,03ch,0cfh,03fh,003h,0cch,0f3h,070h,001h,003h,007h,00fh,08eh,0cch,0c3h,0cfh	; 69d1  .<.?...p........
	defb 0ffh,0cch,033h,000h,03fh,0ffh,0dfh,0cfh,000h,0c0h,000h,000h,000h,0c0h,0f0h,0fch	; 69e1  ..3.?...........
	defb 008h,000h,000h,003h,007h,00fh,00ch,008h,084h,008h,003h,0ffh,0dfh,010h,091h,0c3h	; 69f1  ................
	defb 03ch,0ceh,0ffh,0f0h,003h,0fch,0f3h,0f3h,033h,0fch,0feh,0ffh,033h,0fch,0ffh,033h	; 6a01  <.......3...3..3
	defb 033h,018h,004h,030h,03fh,01bh,00dh,004h,0cch,0eeh,077h,033h,083h,030h,0c0h,0e0h	; 6a11  3..0?.....w3.0..
	defb 0fch,030h,070h,0fch,03fh,07ch,04ch,087h,03fh,00fh,03eh,0ffh,03bh,0ffh,0cch,030h	; 6a21  .0p.?|L.?.>.;..0
	defb 030h,0c1h,0c3h,004h,003h,004h,000h,003h,0fch,0ffh,073h,0ffh,03ch,0ffh,0f3h,03ch	; 6a31  0.........s.<..<
	defb 000h,000h,003h,00fh,01ch,031h,023h,003h,003h,006h,0e0h,019h,006h,070h,0e0h,080h	; 6a41  .....1#......p..
	defb 000h,000h,000h,0c0h,013h,00ch,033h,020h,000h,008h,01ch,038h,020h,001h,00ch,0d0h	; 6a51  ......3 ...8 ...
	defb 0c0h,0e0h,060h,02ch,013h,0e8h,00ch,004h,075h,010h,004h,040h,002h,0c0h,0d1h,0fch	; 6a61  ..`,....u..@....
	defb 0bfh,03fh,00bh,003h,001h,000h,000h,000h,00bh,0c0h,0d0h,0f0h,0b2h,033h,003h,003h	; 6a71  .?...........3..
	defb 000h,000h,000h,000h,000h,0c0h,0b0h,02ch,000h,0c0h,0b0h,00ch,047h,002h,034h,000h	; 6a81  .......,....G.4.
	defb 021h,008h,080h,002h,028h,001h,010h,002h,000h,000h,0c0h,0b0h,078h,03ch,03ch,0dch	; 6a91  !...(.......x<<.
	defb 000h,0c0h,030h,030h,0cch,03ch,03fh,00fh,010h,0a0h,010h,0a0h,050h,021h,092h,020h	; 6aa1  ..00.<?.....P!. 
	defb 00ah,081h,020h,014h,082h,028h,014h,009h,022h,009h,012h,005h,010h,02ah,004h,000h	; 6ab1  .. ..(.."....*..
	defb 004h,010h,028h,014h,020h,014h,020h,008h,001h,050h,008h,042h,0a0h,008h,0a0h,041h	; 6ac1  ..(. . ..P.B...A
	defb 04ah,015h,00ah,005h,080h,020h,048h,024h,008h,021h,014h,000h,024h,011h,004h,022h	; 6ad1  J.... H$.!..$.."
	defb 014h,020h,0c2h,030h,088h,014h,02ch,054h,0a0h,001h,010h,004h,090h,042h,084h,050h	; 6ae1  . .0..,T.....B.P
	defb 054h,02ch,044h,0a8h,014h,0ach,054h,028h,008h,020h,008h,022h,014h,020h,008h,002h	; 6af1  T,D...T(. .". ..
	defb 02ch,014h,06ch,024h,008h,014h,044h,018h,081h,020h,000h,002h,000h,000h,000h,000h	; 6b01  ,.l$..D.. ......
	defb 04ch,0ach,014h,02ch,054h,028h,080h,010h,0a0h,008h,022h,005h,042h,015h,088h,045h	; 6b11  L..,T(....".B..E
	defb 084h,028h,000h,010h,024h,000h,028h,010h,040h,021h,012h,0a1h,010h,0a2h,051h,020h	; 6b21  .(..$.(.@!....Q 
	defb 088h,005h,028h,005h,048h,002h,0a5h,012h,012h,025h,008h,010h,008h,012h,021h,000h	; 6b31  ..(.H....%....!.
	defb 014h,020h,008h,020h,008h,010h,004h,000h,044h,0ach,014h,028h,054h,028h,000h,000h	; 6b41  . . ....D..(T(..
	defb 080h,080h,0c0h,0e0h,0b0h,078h,04ch,000h,003h,003h,003h,003h,003h,003h,003h,007h	; 6b51  .....xL.........
	defb 0dah,0a8h,0a0h,050h,0a0h,0a0h,040h,0c0h,015h,00ah,005h,009h,002h,005h,002h,001h	; 6b61  ...P..@.........
	defb 0e5h,0e2h,0f2h,0f1h,0f0h,0f8h,0f8h,0f8h,0bch,07ch,0bch,04eh,0beh,06ah,016h,003h	; 6b71  .........|.N.j..
	defb 00dh,00ah,01ch,030h,000h,000h,000h,000h,058h,0a8h,05ch,02ch,014h,00ah,003h,000h	; 6b81  ...0....X.\,....
	defb 048h,000h,082h,000h,000h,003h,00bh,03fh,000h,038h,06ch,0cah,083h,031h,079h,0d4h	; 6b91  H......?.8l..1y.
	defb 004h,00ah,004h,00ah,005h,048h,082h,008h,028h,004h,012h,00dh,01ah,020h,034h,02ah	; 6ba1  .....H..(.... 4*
	defb 020h,088h,014h,000h,024h,048h,0a0h,044h,0a2h,010h,0a8h,040h,002h,009h,034h,028h	; 6bb1   ...$H.D...@..4(
	defb 040h,008h,025h,082h,009h,022h,005h,042h,00ah,015h,020h,014h,00ah,015h,028h,015h	; 6bc1  @.%..".B.. ...(.
	defb 010h,004h,010h,088h,024h,008h,020h,080h,035h,028h,031h,02ah,034h,02bh,035h,028h	; 6bd1  ....$. .5(1*4+5(
	defb 005h,042h,008h,020h,005h,042h,011h,004h,022h,008h,000h,004h,010h,000h,028h,004h	; 6be1  .B. .B..".....(.
	defb 01ah,060h,0d4h,0a0h,052h,0a8h,0d2h,0a1h,000h,038h,04eh,0d7h,08ah,001h,000h,03ch	; 6bf1  .`..R....8N....<
	defb 082h,008h,000h,040h,000h,000h,000h,000h,024h,008h,010h,028h,010h,004h,020h,000h	; 6c01  ...@....$..(.. .
	defb 070h,0d8h,03ch,02ch,094h,0cah,045h,0c3h,00ch,004h,00ch,000h,0cch,000h,00ch,004h	; 6c11  p.<,..E.........
	defb 000h,0ffh,000h,0ffh,000h,016h,02eh,016h,011h,02ah,034h,028h,035h,018h,000h,000h	; 6c21  .........*4(5...
	defb 048h,0c0h,000h,000h,000h,000h,000h,000h,0c3h,00ch,032h,0cch,02eh,01eh,02ah,016h	; 6c31  H.........2...*.
	defb 016h,03eh,006h,02ah,016h,02eh,016h,02ah,020h,070h,00dh,0e0h,008h,01ch,038h,020h	; 6c41  .>.*...* p....8 
	defb 0beh,04dh,0f2h,0cfh,0ffh,0ffh,0e9h,09eh,07fh,03eh,0ddh,0b3h,0cdh,0feh,0f7h,0ebh	; 6c51  .M.......>......
	defb 0fdh,0dch,0d0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00fh,03ch	; 6c61  ...............<
	defb 03fh,0fch,0f1h,0c6h,03bh,0ffh,0c7h,0ffh,07eh,0bdh,04bh,0b7h,0f8h,03fh,0cfh,031h	; 6c71  ?...;...~.K..?.1
	defb 0a3h,06dh,09eh,07fh,07eh,0fch,0c3h,03eh,0e7h,03fh,0c7h,039h,00fh,0b3h,07ch,07fh	; 6c81  .m..~..>.?.9..|.
	defb 07fh,0bfh,0ceh,0fdh,013h,0cch,0bbh,0f7h,0f7h,0c9h,0b6h,06fh,0bfh,00fh,075h,0fah	; 6c91  ...........o..u.
	defb 0ffh,09fh,04dh,0b6h,0ffh,07eh,0a9h,0dfh,0cfh,097h,069h,0ffh,076h,09dh,0fbh,037h	; 6ca1  ..M..~....i.v..7
	defb 0f3h,0cch,033h,0cch,03fh,0fdh,03bh,0f7h,077h,0e3h,008h,0d7h,0bfh,0ffh,07ch,08fh	; 6cb1  ..3.?.;.w.....|.
	defb 000h,0ffh,000h,0ffh,000h,008h,040h,0b1h,035h,05ch,0e3h,00dh,0dch,073h,00dh,0d8h	; 6cc1  ......@.5\...s..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0fbh,0ffh,0ffh,0bfh,0ffh,0fbh,0ffh,0bfh	; 6ce1  ................
	defb 000h,07ch,0aeh,056h,0aah,074h,000h,000h,000h,015h,02ah,005h,00ah,004h,000h,000h	; 6cf1  .|.V.t....*.....
	defb 001h,003h,0e1h,0f8h,0fch,0beh,047h,083h,0ech,0f0h,0e0h,08fh,017h,02bh,013h,00bh	; 6d01  ......G......+..
	defb 05fh,02fh,017h,017h,08bh,0cfh,0cbh,0e5h,0cbh,0c7h,0e5h,0f2h,0f1h,0fah,0f8h,0fch	; 6d11  _/..............
	defb 000h,028h,000h,022h,050h,080h,0a0h,048h,080h,0a1h,04ch,040h,022h,004h,008h,02ch	; 6d21  .(."P..H..L@"..,
	defb 000h,054h,0a2h,009h,029h,003h,002h,048h,000h,055h,0c4h,088h,000h,056h,001h,0b2h	; 6d31  .T..)..H.U...V..
	defb 0ceh,038h,0d0h,060h,0c0h,0c0h,080h,080h,00ch,003h,003h,000h,000h,000h,000h,000h	; 6d41  .8.`............
	defb 080h,04ch,086h,0d3h,0e0h,0d7h,0fch,0f1h,000h,004h,058h,030h,038h,07ch,0f6h,0cch	; 6d51  .L........X08|..
	defb 0d0h,064h,033h,0f7h,0feh,0fah,0ffh,0ffh,004h,021h,04ch,0bfh,07bh,09fh,06fh,0beh	; 6d61  .d3......!L.{.o.
	defb 000h,0cch,04eh,0fbh,0dch,0fbh,0ffh,0ffh,0f0h,000h,00fh,0fah,055h,0a2h,000h,000h	; 6d71  ..N.........U...
	defb 002h,001h,013h,00fh,01fh,07fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6d81  ......?.........
	defb 033h,00dh,007h,002h,001h,001h,001h,000h,039h,0c6h,0bbh,01ch,0c3h,03dh,08ch,023h	; 6d91  3.......9....=.#
	defb 0ceh,0e3h,076h,01bh,0cch,076h,013h,0cch,000h,001h,004h,007h,011h,01ch,047h,0b1h	; 6da1  ..v..v........G.
	defb 080h,080h,020h,060h,0c8h,018h,052h,0c9h,010h,043h,00bh,00fh,04dh,0cch,0c8h,0c0h	; 6db1  .. `..R..C..M...
	defb 000h,001h,002h,007h,00dh,00ah,00ch,004h,0d7h,06ah,0b3h,04eh,09bh,03ch,020h,030h	; 6dc1  .........j.N.< 0
	defb 0ffh,0efh,097h,053h,089h,020h,062h,001h,0ffh,0efh,0d3h,020h,009h,048h,024h,010h	; 6dd1  ...S. b.... .H$.
	defb 0afh,000h,000h,0e9h,055h,00ah,000h,000h,0cch,062h,016h,0c4h,020h,076h,0c3h,070h	; 6de1  ....U....b.. v.p
	defb 0c4h,004h,0c8h,031h,002h,034h,0c2h,020h,0c8h,063h,024h,008h,003h,0c4h,088h,008h	; 6df1  ...1.4. .c$.....
	defb 0e1h,033h,0c9h,03ch,070h,0c4h,08eh,012h,023h,030h,002h,031h,078h,0e4h,0c0h,080h	; 6e01  .3.<p...#0.1x...
	defb 030h,003h,026h,00ch,0c4h,060h,08ch,002h,088h,020h,040h,0a8h,052h,020h,090h,02ah	; 6e11  0.&..`... @.R .*
	defb 001h,000h,000h,002h,000h,021h,000h,00ah,010h,0b2h,051h,030h,012h,030h,050h,0a2h	; 6e21  .....!....Q0.0P.
	defb 0a1h,003h,045h,0a3h,001h,02bh,001h,012h,020h,002h,008h,080h,000h,008h,000h,010h	; 6e31  ..E..+.. .......
	defb 000h,003h,00ch,03ah,0e0h,029h,0c0h,012h,028h,010h,02ah,010h,020h,014h,000h,000h	; 6e41  ...:.)..(.*. ...
	defb 008h,002h,08ah,02dh,057h,0afh,05fh,0afh,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,080h	; 6e51  ...-W._.........
	defb 000h,080h,0e0h,071h,0b2h,005h,002h,001h,000h,000h,000h,0c0h,0e0h,0f0h,0fch,0feh	; 6e61  ...q............
	defb 0bch,050h,005h,014h,022h,009h,02ah,0b5h,03ch,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh,0ffh	; 6e71  .P..".*.<.......
	defb 000h,080h,0c2h,0e1h,0f0h,0f0h,0f0h,0f1h,0f0h,0fch,0feh,0ffh,0ffh,0ffh,03fh,0ffh	; 6e81  ..............?.
	defb 02fh,04fh,09fh,057h,0afh,055h,013h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,084h,000h	; 6e91  /O.W.U..........
	defb 0f3h,0e1h,0c1h,08bh,027h,00fh,057h,00bh,000h,000h,000h,000h,000h,000h,00fh,0ffh	; 6ea1  ....'.W.........
	defb 00fh,0c5h,0f3h,0e8h,0ffh,0fdh,0b6h,058h,020h,080h,020h,0f0h,0f4h,0c8h,0ffh,0fch	; 6eb1  .......X . .....
	defb 015h,00ch,0c3h,0cah,033h,000h,004h,020h,035h,00bh,081h,0c2h,061h,0b0h,050h,030h	; 6ec1  ....3.. 5...a.P0
	defb 016h,02ch,039h,032h,065h,007h,006h,00ch,080h,060h,010h,02ch,032h,03eh,01eh,006h	; 6ed1  .,92e....`.,2>..
	defb 004h,00bh,017h,01eh,038h,060h,003h,004h,0c0h,038h,014h,016h,027h,0c3h,031h,030h	; 6ee1  ....8`...8..'.10
	defb 000h,000h,02ch,05bh,0b8h,0e1h,086h,00ch,030h,0cch,08eh,087h,0f9h,09ch,04eh,023h	; 6ef1  ..,[....0.....N#
	defb 000h,0e8h,038h,0feh,0fdh,0ffh,0ffh,0ffh,020h,000h,080h,0f2h,0a0h,0d1h,0e0h,098h	; 6f01  ..8..... .......
	defb 02ah,047h,009h,006h,020h,011h,00fh,056h,000h,0aah,000h,044h,0cch,000h,055h,000h	; 6f11  *G.. ..V...D..U.
	defb 003h,00ch,010h,001h,006h,008h,011h,002h,083h,0e7h,07ch,0ffh,07fh,0d2h,021h,021h	; 6f21  ..........|...!!
	defb 000h,080h,060h,010h,0c0h,030h,008h,000h,030h,000h,030h,000h,030h,0cch,000h,0cfh	; 6f31  ..`..0..0.0.0...
	defb 0c0h,000h,030h,000h,018h,000h,00ch,000h,00ch,020h,004h,008h,020h,004h,028h,000h	; 6f41  ..0...... .. .(.
	defb 000h,015h,040h,088h,040h,080h,020h,000h,000h,02bh,001h,00ah,000h,004h,010h,000h	; 6f51  ..@.@. ..+......
	defb 000h,080h,060h,0b2h,050h,030h,0a0h,031h,041h,004h,000h,0a8h,041h,000h,040h,004h	; 6f61  ..`.P0.1A...A.@.
	defb 008h,004h,048h,004h,040h,0a0h,008h,020h,000h,005h,04ah,00fh,03fh,07fh,0ffh,0ffh	; 6f71  ..H.@.. ..J.?...
	defb 0ffh,0dfh,0ffh,0ffh,0fbh,0dfh,0ffh,0ffh,000h,000h,003h,001h,00eh,03bh,02fh,07ch	; 6f81  .............;/|
	defb 091h,0aah,024h,0d3h,014h,0c1h,012h,021h,000h,000h,020h,048h,0b4h,0e8h,0f4h,0f5h	; 6f91  ..$....!.. H....
	defb 039h,0e0h,004h,0c8h,000h,0cch,033h,033h,083h,008h,053h,048h,008h,044h,093h,0b1h	; 6fa1  9.....33..SH.D..
	defb 000h,000h,024h,000h,080h,000h,040h,005h,000h,002h,058h,004h,014h,008h,004h,0b8h	; 6fb1  ..$...@...X.....
	defb 000h,052h,080h,050h,0a8h,044h,0a8h,010h,000h,0b0h,000h,004h,000h,084h,000h,004h	; 6fc1  .R.P.D..........
	defb 001h,006h,00fh,01ah,03dh,03ah,074h,0e8h,0f0h,0feh,0bfh,057h,0adh,01bh,005h,002h	; 6fd1  ....=:t....W....
	defb 000h,000h,000h,080h,0c0h,0c0h,0e0h,0e0h,000h,003h,00fh,01fh,03eh,03dh,07ah,074h	; 6fe1  ............>=zt
	defb 078h,0feh,0ffh,095h,062h,081h,000h,000h,000h,000h,000h,080h,080h,0c0h,0e0h,030h	; 6ff1  x...b..........0
	defb 000h,001h,003h,026h,01ch,000h,001h,003h,0e0h,0c0h,080h,000h,03fh,0ffh,0ffh,0f5h	; 7001  ...&........?...
	defb 002h,001h,001h,000h,000h,0c0h,0f0h,0fch,0f0h,070h,0f1h,079h,0bch,07ch,02eh,014h	; 7011  .........p.y.|..
	defb 0e0h,0c0h,0c0h,083h,08fh,03fh,03fh,0fah,000h,001h,0f3h,0fch,0ffh,0ffh,0ffh,0bfh	; 7021  .....??.........
	defb 000h,0e0h,0f8h,0bch,05eh,02fh,0afh,0d7h,003h,007h,007h,007h,00fh,00fh,00eh,00fh	; 7031  ....^/..........
	defb 0e8h,0d0h,060h,0a0h,040h,080h,081h,001h,0ffh,0b0h,0cfh,03fh,07fh,0feh,0fdh,0eah	; 7041  ..`.@......?....
	defb 00ch,007h,001h,00ch,01ch,030h,062h,001h,033h,078h,03ch,00eh,0c0h,063h,036h,014h	; 7051  .....0b.3x<..c6.
	defb 00ch,030h,070h,0c6h,0cfh,09ch,038h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; 7061  .0p...8 ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7071  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7081  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7091  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70a1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70c1  ................

; ----------------------------------------------------------------------
; DATOS colores_losetas: El color de cada loseta
;   0x70d1..0x71d1  (256 bytes)
DATA_colores_losetas:
	defb 011h,011h,0b1h,0b1h,0b1h,0b1h,0b1h,021h,021h,021h,021h,061h,061h,061h,0b1h,0b1h	; 70d1  .......!!!!aaa..
	defb 0b1h,021h,011h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0b1h,021h	; 70e1  .!.qqqqqqqqqqq.!
	defb 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; 70f1  !!!!!!!!!!!!!!!!
	defb 021h,021h,021h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,021h,0e1h,0e1h,0e1h,0e1h,0e1h	; 7101  !!!.......!.....
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 7111  ................
	defb 021h,021h,021h,021h,021h,021h,021h,021h,0b1h,021h,0e1h,021h,0e1h,0e1h,0e1h,021h	; 7121  !!!!!!!!.!.!...!
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,021h,0e1h,0e1h,021h,041h,071h,0e1h,0e1h,071h,071h,021h	; 7131  .....!..!Aq..qq!
	defb 071h,071h,0b1h,0b1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,081h	; 7141  qq..qqqqqqqqqqq.
	defb 011h,014h,014h,0b1h,0b1h,0b1h,021h,021h,021h,021h,0e1h,0e1h,0e1h,0e1h,0e1h,021h	; 7151  ......!!!!.....!
	defb 021h,021h,021h,021h,021h,081h,021h,021h,0e1h,081h,081h,081h,081h,0b1h,021h,021h	; 7161  !!!!!.!!......!!
	defb 021h,021h,081h,021h,021h,021h,021h,021h,021h,0e1h,0e1h,0e1h,0e1h,021h,0b1h,0e1h	; 7171  !!.!!!!!!....!..
	defb 081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,021h,081h,0b2h,021h,021h	; 7181  ...........!..!!
	defb 021h,021h,021h,021h,021h,021h,072h,0b2h,081h,051h,021h,021h,021h,021h,081h,061h	; 7191  !!!!!!r..Q!!!!.a
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,072h,0b1h,0b2h,021h,021h,021h,021h,0e1h,0e1h,0e1h,0e1h	; 71a1  .....r..!!!!....
	defb 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; 71b1  !!!!!!!!!!!!!!!!
	defb 021h,021h,021h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 71c1  !!!.............

; ----------------------------------------------------------------------
; DATOS cifras: Las diez cifras del marcador: ancho, alto y dibujo
;   0x71d1..0x73c5  (500 bytes)
DATA_cifras:
	defb 003h,010h,000h,030h,0c0h,000h,0c0h,0e0h,010h,000h,0f0h,030h,000h,0f0h,030h,000h	; 71d1  ...0.......0..0.
	defb 0f0h,030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h	; 71e1  .0..0..0..0..0..
	defb 030h,000h,0f0h,030h,000h,0f0h,030h,000h,0e0h,010h,030h,0c0h,000h,0f0h,000h,000h	; 71f1  0..0..0...0.....
	defb 000h,000h,003h,010h,000h,000h,0c0h,000h,030h,0c0h,000h,0f0h,0c0h,030h,030h,0c0h	; 7201  ........0....00.
	defb 000h,030h,0c0h,000h,030h,0c0h,000h,030h,0c0h,000h,030h,0c0h,000h,030h,0c0h,000h	; 7211  .0..0..0..0..0..
	defb 030h,0c0h,000h,030h,0c0h,000h,030h,0c0h,000h,030h,000h,000h,0c0h,000h,000h,0c0h	; 7221  0..0..0..0......
	defb 000h,000h,000h,000h,003h,010h,000h,030h,0e0h,000h,0c0h,0f0h,030h,000h,0f0h,000h	; 7231  .......0....0...
	defb 000h,0f0h,000h,000h,0f0h,000h,000h,0e0h,000h,030h,080h,000h,0e0h,000h,000h,0c0h	; 7241  .........0......
	defb 000h,010h,080h,000h,030h,000h,030h,030h,000h,0f0h,030h,010h,0f0h,030h,0f0h,0c0h	; 7251  ....0.00..0..0..
	defb 000h,000h,000h,000h,000h,000h,003h,010h,000h,030h,0c0h,000h,0c0h,0e0h,030h,000h	; 7261  .........0....0.
	defb 0f0h,000h,000h,0f0h,000h,000h,0e0h,000h,000h,0c0h,000h,030h,000h,000h,0c0h,0c0h	; 7271  ...........0....
	defb 000h,000h,0e0h,000h,000h,0f0h,000h,000h,0f0h,000h,000h,0e0h,000h,000h,0c0h,000h	; 7281  ................
	defb 0f0h,000h,030h,000h,000h,000h,000h,000h,003h,010h,000h,0c0h,000h,030h,000h,030h	; 7291  ..0..........0.0
	defb 030h,000h,070h,030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h	; 72a1  0.p0..0..0..0..0
	defb 030h,0f0h,030h,0c0h,0f0h,030h,000h,0f0h,000h,000h,0f0h,000h,000h,0f0h,000h,000h	; 72b1  0.0..0..........
	defb 0c0h,000h,030h,000h,000h,030h,000h,000h,000h,000h,003h,010h,030h,0f0h,0c0h,030h	; 72c1  ..0..0......0..0
	defb 000h,0e0h,030h,000h,0c0h,030h,000h,080h,030h,000h,000h,030h,000h,000h,000h,0f0h	; 72d1  ..0..0..0..0....
	defb 000h,000h,030h,0c0h,000h,000h,0f0h,000h,000h,0f0h,000h,000h,0f0h,000h,000h,0f0h	; 72e1  ..0.............
	defb 030h,000h,0f0h,030h,000h,0c0h,000h,0f0h,000h,000h,000h,000h,003h,010h,000h,030h	; 72f1  0..0...........0
	defb 0c0h,000h,0c0h,0e0h,010h,000h,0c0h,030h,000h,080h,030h,000h,000h,030h,000h,000h	; 7301  .......0..0..0..
	defb 030h,000h,0c0h,030h,030h,0e0h,030h,0c0h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h	; 7311  0..00.0..0..0..0
	defb 000h,0f0h,030h,000h,0e0h,010h,030h,0c0h,000h,0f0h,000h,000h,000h,000h,003h,010h	; 7321  ..0...0.........
	defb 000h,000h,0c0h,000h,0f0h,0c0h,0f0h,030h,0c0h,0c0h,030h,0c0h,000h,030h,0c0h,000h	; 7331  .......0..0..0..
	defb 030h,0f0h,000h,030h,0c0h,000h,030h,0c0h,000h,0f0h,0c0h,000h,030h,0c0h,000h,030h	; 7341  0..0..0.....0..0
	defb 0c0h,000h,030h,080h,000h,030h,000h,000h,0c0h,000h,000h,0c0h,000h,000h,000h,000h	; 7351  ..0..0..........
	defb 003h,010h,000h,030h,0c0h,000h,0c0h,0e0h,010h,000h,0f0h,030h,000h,0f0h,030h,000h	; 7361  ...0.......0..0.
	defb 0f0h,010h,000h,0e0h,000h,0c0h,0c0h,000h,030h,000h,000h,0c0h,0c0h,010h,000h,0e0h	; 7371  ........0.......
	defb 030h,000h,0f0h,030h,000h,0f0h,030h,000h,0e0h,010h,030h,0c0h,000h,0f0h,000h,000h	; 7381  0..0..0...0.....
	defb 000h,000h,003h,010h,000h,030h,0c0h,000h,0c0h,0e0h,010h,000h,0f0h,030h,000h,0f0h	; 7391  .....0.......0..
	defb 030h,000h,0f0h,030h,000h,0f0h,030h,000h,0f0h,030h,030h,0f0h,000h,0c0h,0f0h,000h	; 73a1  0..0..0..00.....
	defb 000h,0f0h,000h,000h,0f0h,000h,000h,0f0h,000h,000h,0e0h,030h,030h,0c0h,000h,0f0h	; 73b1  ...........00...
	defb 000h,000h,000h,000h	; 73c1

; ----------------------------------------------------------------------
; DATOS nivel: El nivel: tamano, tablas, las dos ventanas y el cuadro
;   0x73c5..0x7405  (64 bytes)
DATA_nivel:
	defb 000h,000h,000h,000h,0efh,073h,060h,002h,028h,000h,013h,000h,002h,000h,01bh,001h	; 73c5  .....s`.(.......
	defb 0d1h,068h,0d1h,070h,059h,064h,000h,000h,000h,000h,000h,000h,0bch,064h,0a8h,093h	; 73d5  .h.pYd.......d..
	defb 001h,000h,014h,01eh,002h,000h,0a0h,000h,03ch,000h,001h,000h,004h,016h,002h,00ch	; 73e5  ........<.......
	defb 000h,000h,000h,000h,065h,08dh,0a8h,08eh,025h,091h,01eh,014h,002h,000h,03ch,0a0h	; 73f5  ....e...%.....<.

; ======================================================================
; CODIGO 0x7405..0x7c18  (2067 bytes)
; ======================================================================


dibuja_todo:		; Un cuadro entero: mover, desplazar, pintar y volcar
	call mueve_a_todos		;7405   ; recorre las fichas y llama a la rutina de cada una
	call limites		;7408   ; no deja salir de la zona, ni pasar mientras haya a quien salvar
	call desplaza_ventanas		;740b   ; mueve cada ventana detras del heroe
	call pinta_personajes		;740e   ; los personajes de cada ventana
	call vuelve_a_poner		;7411   ; vuelve a crear los que se quedaron fuera y entran otra vez
	call anima_agua		;7414   ; las losetas del agua, por turnos
	jp vuelca_cuadro		;7417   ; lleva a la VRAM los dibujos y los colores
desplaza_ventanas:		; Mueve cada ventana detras del heroe
	ld iy,(073c9h)		;741a   ; las ventanas del nivel
	ld b,(iy+000h)		;741e   ; cuantas ventanas, o hacia donde no corre
	res 7,b		;7421   ; quita el bit 7 de cuantas ventanas, o hacia donde no corre
	inc iy		;7423   ; IY al byte siguiente
desplaza_ventanas_1:
	push bc			;7425   ; guarda BC mientras llama a desplaza_x y desplaza_y
	xor a			;7426   ; A a cero, para losetas que ha corrido a lo ancho
	ld (08c88h),a		;7427   ; guarda losetas que ha corrido a lo ancho
	ld (08c89h),a		;742a   ; guarda losetas que ha corrido a lo alto
	call desplaza_x		;742d   ; cuanto tiene que correr a lo ancho
	call desplaza_y		;7430   ; cuanto tiene que correr a lo alto
	call corre_ventana		;7433   ; corre las losetas y monta solo lo que entra
	ld a,(iy+000h)		;7436   ; cuantas ventanas, o hacia donde no corre
	bit 0,a		;7439   ; bit 0 de cuantas ventanas, o hacia donde no corre?
	call nz,ventana_pegada		;743b   ; la segunda ventana va pegada a la primera
	ld bc,00015h		;743e   ; 21: para sumarlo
	add iy,bc		;7441   ; IY, 21 mas: a lo que sigue
	pop bc			;7443   ; BC otra vez: se monta la ventana entera
	djnz desplaza_ventanas_1		;7444   ; repite desde 0x7425, B vueltas: losetas que ha corrido a lo ancho
	xor a			;7446   ; A a cero, para se monta la ventana entera
	ld (08c91h),a		;7447   ; guarda se monta la ventana entera
	jp pinta_losetas		;744a   ; las losetas de la ventana, al cuadro montado en 0xA000
corre_ventana:		; Corre las losetas y monta solo lo que entra
	ld a,(08c91h)		;744d   ; se monta la ventana entera
	or (iy+000h)		;7450   ; cuantas ventanas, o hacia donde no corre
	bit 1,a		;7453   ; bit 1 de se monta la ventana entera?
	jp nz,monta_ventana		;7455   ; si: monta la ventana entera
	ld a,(08c88h)		;7458   ; losetas que ha corrido a lo ancho
	or a			;745b   ; losetas que ha corrido a lo ancho: es cero?
	jr z,corre_ventana_2		;745c   ; si: adelante, a 0x748B: losetas que ha corrido a lo alto
	bit 7,a		;745e   ; bit 7 de losetas que ha corrido a lo ancho?
	jr z,corre_ventana_1		;7460   ; no: adelante, a 0x7464: ancho de la ventana
	neg		;7462   ; losetas que ha corrido a lo ancho, con el signo cambiado
corre_ventana_1:
	cp (iy+00fh)		;7464   ; ancho de la ventana
	jp nc,monta_ventana		;7467   ; no: monta la ventana entera
	ld a,(08c89h)		;746a   ; losetas que ha corrido a lo alto
	neg		;746d   ; losetas que ha corrido a lo alto, con el signo cambiado
	ld c,a			;746f   ; losetas que ha corrido a lo alto, a C
	call con_signo		;7470   ; BC, C con su signo
	ld l,(iy+007h)		;7473   ; fila de la ventana
	ld h,(iy+008h)		;7476   ; fila, byte alto
	push hl			;7479   ; guarda HL mientras llama a corre_a_lo_ancho
	add hl,bc			;747a   ; HL + el numero con signo
	ld (iy+007h),l		;747b   ; guarda fila de la ventana
	ld (iy+008h),h		;747e   ; guarda fila, byte alto
	call corre_a_lo_ancho		;7481   ; corre las losetas a lo ancho
	pop hl			;7484   ; HL otra vez: fila de la ventana
	ld (iy+007h),l		;7485   ; guarda fila de la ventana
	ld (iy+008h),h		;7488   ; guarda fila, byte alto
corre_ventana_2:
	ld a,(08c89h)		;748b   ; losetas que ha corrido a lo alto
	or a			;748e   ; losetas que ha corrido a lo alto: es cero?
	ret z			;748f   ; sale de corre_ventana si es cero: losetas que ha corrido a lo alto
	bit 7,a		;7490   ; bit 7 de losetas que ha corrido a lo alto?
	jr z,corre_ventana_3		;7492   ; no: adelante, a 0x7496: alto de la ventana
	neg		;7494   ; losetas que ha corrido a lo alto, con el signo cambiado
corre_ventana_3:
	cp (iy+010h)		;7496   ; alto de la ventana
	jp nc,monta_ventana		;7499   ; no: monta la ventana entera
	jp corre_a_lo_alto		;749c   ; corre las losetas a lo alto
ventana_pegada:		; La segunda ventana va pegada a la primera
	res 0,a		;749f   ; quita el bit 0 de A
	ld (iy+015h),a		;74a1
	ld c,(iy+01eh)		;74a4
	ld b,(iy+01fh)		;74a7
	ld l,(iy+005h)		;74aa   ; columna de la ventana
	ld h,(iy+006h)		;74ad   ; columna, byte alto
	add hl,bc			;74b0   ; HL + BC
	ld (iy+01ah),l		;74b1
	ld (iy+01bh),h		;74b4
	ld c,(iy+019h)		;74b7
	call con_signo		;74ba   ; BC, C con su signo
	ld l,(iy+007h)		;74bd   ; fila de la ventana
	ld h,(iy+008h)		;74c0   ; fila, byte alto
	add hl,bc			;74c3   ; HL + el numero con signo
	ld (iy+01ch),l		;74c4
	ld (iy+01dh),h		;74c7
	ld bc,00015h		;74ca   ; 21: para sumarlo
	add iy,bc		;74cd   ; IY, 21 mas: a lo que sigue
	jp corre_ventana		;74cf   ; corre las losetas y monta solo lo que entra
desplaza_x:		; Cuanto tiene que correr a lo ancho
	ld de,0000eh		;74d2
	call donde_esta_el_que_sigue		;74d5   ; la posicion del que sigue la ventana, en losetas
	ld e,(iy+005h)		;74d8   ; columna de la ventana
	ld d,(iy+006h)		;74db   ; columna, byte alto
	or a			;74de   ; sin acarreo, para restar bien
	sbc hl,de		;74df   ; HL - DE
	ld a,l			;74e1
	sub (iy+001h)		;74e2   ; columna donde se quiere a quien sigue
	ret z			;74e5   ; sale de desplaza_x si es cero: columna donde se quiere a quien sigue
	jp m,desplaza_x_2		;74e6   ; si es negativo, por el otro lado
	jr c,desplaza_x_2		;74e9   ; si: adelante, a 0x7504: cuantas ventanas, o hacia donde no corre
	ld a,l			;74eb
	sub (iy+002h)		;74ec   ; la columna, yendo a la izquierda
	ret z			;74ef   ; sale de desplaza_x si es cero: la columna, yendo a la izquierda
	jp nc,desplaza_x_1		;74f0   ; no: adelante, a 0x74F4: cuantas ventanas, o hacia donde no corre
	ret			;74f3   ; fin de desplaza_x
desplaza_x_1:
	ld e,a			;74f4
	ld a,(iy+000h)		;74f5   ; cuantas ventanas, o hacia donde no corre
	and 0a0h		;74f8   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0xA0
	ret nz			;74fa   ; sale de desplaza_x si no es cero: cuantas ventanas, o hacia donde no corre
	res 4,(iy+000h)		;74fb   ; quita el bit 4: cuantas ventanas, o hacia donde no corre
	call tope_de_la_derecha		;74ff   ; ni del final por la derecha
	jr desplaza_x_3		;7502   ; adelante, a 0x7512: losetas que ha corrido a lo ancho
desplaza_x_2:
	ld e,a			;7504
	ld a,(iy+000h)		;7505   ; cuantas ventanas, o hacia donde no corre
	and 090h		;7508   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0x90
	ret nz			;750a   ; sale de desplaza_x si no es cero: cuantas ventanas, o hacia donde no corre
	res 5,(iy+000h)		;750b   ; quita el bit 5: cuantas ventanas, o hacia donde no corre
	call tope_de_la_izquierda		;750f   ; ni del principio por la izquierda
desplaza_x_3:
	ld a,e			;7512
	ld (08c88h),a		;7513   ; guarda losetas que ha corrido a lo ancho
	ld d,000h		;7516   ; D a cero: solo cuenta E
	bit 7,a		;7518   ; bit 7 de A?
	jr z,desplaza_x_4		;751a   ; no: adelante, a 0x751D: columna de la ventana
	dec d			;751c   ; D a cero: solo cuenta E - 1
desplaza_x_4:
	ld l,(iy+005h)		;751d   ; columna de la ventana
	ld h,(iy+006h)		;7520   ; columna, byte alto
	add hl,de			;7523   ; HL + DE
	ld (iy+005h),l		;7524   ; guarda columna de la ventana
	ld (iy+006h),h		;7527   ; guarda columna, byte alto
	ret			;752a   ; fin de desplaza_x
desplaza_y:		; Cuanto tiene que correr a lo alto
	ld de,0000ch		;752b
	call donde_esta_el_que_sigue		;752e   ; la posicion del que sigue la ventana, en losetas
	ld e,(iy+007h)		;7531   ; fila de la ventana
	ld d,(iy+008h)		;7534   ; fila, byte alto
	or a			;7537   ; sin acarreo, para restar bien
	sbc hl,de		;7538   ; HL - DE
	ld a,l			;753a
	sub (iy+003h)		;753b   ; fila donde se quiere a quien sigue
	ret z			;753e   ; sale de desplaza_y si es cero: fila donde se quiere a quien sigue
	jp m,desplaza_y_2		;753f   ; si es negativo, por el otro lado
	jr c,desplaza_y_2		;7542   ; si: adelante, a 0x755D: cuantas ventanas, o hacia donde no corre
	ld a,l			;7544
	sub (iy+004h)		;7545   ; la fila, yendo hacia arriba
	ret z			;7548   ; sale de desplaza_y si es cero: la fila, yendo hacia arriba
	jp nc,desplaza_y_1		;7549   ; no: adelante, a 0x754D: cuantas ventanas, o hacia donde no corre
	ret			;754c   ; fin de desplaza_y
desplaza_y_1:
	ld e,a			;754d
	ld a,(iy+000h)		;754e   ; cuantas ventanas, o hacia donde no corre
	and 044h		;7551   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0x44
	ret nz			;7553   ; sale de desplaza_y si no es cero: cuantas ventanas, o hacia donde no corre
	res 3,(iy+000h)		;7554   ; quita el bit 3: cuantas ventanas, o hacia donde no corre
	call tope_de_abajo		;7558   ; no pasa del final del nivel
	jr desplaza_y_3		;755b   ; adelante, a 0x756B: losetas que ha corrido a lo alto
desplaza_y_2:
	ld e,a			;755d
	ld a,(iy+000h)		;755e   ; cuantas ventanas, o hacia donde no corre
	and 048h		;7561   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0x48
	ret nz			;7563   ; sale de desplaza_y si no es cero: cuantas ventanas, o hacia donde no corre
	res 2,(iy+000h)		;7564   ; quita el bit 2: cuantas ventanas, o hacia donde no corre
	call tope_de_arriba		;7568   ; ni del principio
desplaza_y_3:
	ld a,e			;756b
	ld (08c89h),a		;756c   ; guarda losetas que ha corrido a lo alto
	ld d,000h		;756f   ; D a cero: solo cuenta E
	bit 7,a		;7571   ; bit 7 de A?
	jr z,desplaza_y_4		;7573   ; no: adelante, a 0x7576: fila de la ventana
	dec d			;7575   ; D a cero: solo cuenta E - 1
desplaza_y_4:
	ld l,(iy+007h)		;7576   ; fila de la ventana
	ld h,(iy+008h)		;7579   ; fila, byte alto
	add hl,de			;757c   ; HL + DE
	ld (iy+007h),l		;757d   ; guarda fila de la ventana
	ld (iy+008h),h		;7580   ; guarda fila, byte alto
	ret			;7583   ; fin de desplaza_y
donde_esta_el_que_sigue:		; La posicion del que sigue la ventana, en losetas
	ld l,(iy+009h)		;7584   ; a quien sigue
	ld h,(iy+00ah)		;7587   ; a quien sigue, byte alto
	add hl,de			;758a   ; HL + DE
	ld a,(hl)			;758b   ; lee el byte que toca
	inc hl			;758c   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;758d
	ld l,a			;758e
	srl h		;758f   ; entre 2: a quien sigue, byte alto
	rr l		;7591   ; L: a la derecha, con el acarreo
	srl h		;7593   ; H: entre 2
	rr l		;7595   ; L: a la derecha, con el acarreo
	srl h		;7597   ; H: entre 2
	rr l		;7599   ; L: a la derecha, con el acarreo
	ret			;759b   ; fin de donde_esta_el_que_sigue
tope_de_abajo:		; No pasa del final del nivel
	ld hl,(073cdh)		;759c   ; alto del nivel, en losetas
	ld a,(iy+010h)		;759f   ; alto de la ventana
	bit 0,(iy+000h)		;75a2   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,tope_de_abajo_1		;75a6   ; si: adelante, a 0x75AB
	add a,(iy+018h)		;75a8
tope_de_abajo_1:
	ld c,a			;75ab   ; alto de la ventana, a C
	xor a			;75ac   ; A a cero, y sin acarreo
	ld b,a			;75ad
	sbc hl,bc		;75ae   ; alto del nivel, en losetas - BC
	ld c,l			;75b0   ; alto del nivel, en losetas, byte bajo, a C
	ld b,h			;75b1   ; alto del nivel, en losetas, byte alto, a B
	ld l,(iy+007h)		;75b2   ; fila de la ventana
	ld h,(iy+008h)		;75b5   ; fila, byte alto
	ld d,000h		;75b8   ; D a cero: solo cuenta E
	add hl,de			;75ba   ; HL + DE
	sbc hl,bc		;75bb   ; HL - BC
	ret c			;75bd   ; sale de tope_de_abajo si hay acarreo
	ld a,e			;75be
	sub l			;75bf
	ld e,a			;75c0
	set 2,(iy+000h)		;75c1   ; pone el bit 2: cuantas ventanas, o hacia donde no corre
	ret			;75c5   ; fin de tope_de_abajo
tope_de_arriba:		; Ni del principio
	ld l,(iy+007h)		;75c6   ; fila de la ventana
	ld h,(iy+008h)		;75c9   ; fila, byte alto
	ld bc,00000h		;75cc
	bit 0,(iy+000h)		;75cf   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,tope_de_arriba_1		;75d3   ; si: adelante, a 0x75DB: fila donde empieza el nivel
	ld c,(iy+019h)		;75d5
	call con_signo		;75d8   ; BC, C con su signo
tope_de_arriba_1:
	add hl,bc			;75db   ; HL + el numero con signo
	ld bc,(073c7h)		;75dc   ; fila donde empieza el nivel
	or a			;75e0   ; sin acarreo, para restar bien
	sbc hl,bc		;75e1   ; el numero con signo - fila donde empieza el nivel
	ld d,0ffh		;75e3
	adc hl,de		;75e5   ; el numero con signo + DE
	jr z,tope_de_arriba_2		;75e7   ; si: adelante, a 0x75ED: pone el bit 3
	ret p			;75e9   ; sale de tope_de_arriba si positivo
	ld a,e			;75ea
	sub l			;75eb   ; A - el numero con signo, byte bajo
	ld e,a			;75ec
tope_de_arriba_2:
	set 3,(iy+000h)		;75ed   ; pone el bit 3: cuantas ventanas, o hacia donde no corre
	ret			;75f1   ; fin de tope_de_arriba
tope_de_la_derecha:		; Ni del final por la derecha
	ld hl,(073cbh)		;75f2   ; ancho del nivel, en losetas
	ld a,(iy+00fh)		;75f5   ; ancho de la ventana
	bit 0,(iy+000h)		;75f8   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,tope_de_la_derecha_1		;75fc   ; si: adelante, a 0x7601
	add a,(iy+016h)		;75fe
tope_de_la_derecha_1:
	ld c,a			;7601   ; ancho de la ventana, a C
	xor a			;7602   ; A a cero, y sin acarreo
	ld b,a			;7603
	sbc hl,bc		;7604   ; ancho del nivel, en losetas - BC
	ld c,l			;7606   ; ancho del nivel, en losetas, byte bajo, a C
	ld b,h			;7607   ; ancho del nivel, en losetas, byte alto, a B
	ld l,(iy+005h)		;7608   ; columna de la ventana
	ld h,(iy+006h)		;760b   ; columna, byte alto
	ld d,000h		;760e   ; D a cero: solo cuenta E
	add hl,de			;7610   ; HL + DE
	sbc hl,bc		;7611   ; HL - BC
	ret c			;7613   ; sale de tope_de_la_derecha si hay acarreo
	ld a,e			;7614
	sub l			;7615
	ld e,a			;7616
	set 5,(iy+000h)		;7617   ; pone el bit 5: cuantas ventanas, o hacia donde no corre
	ret			;761b   ; fin de tope_de_la_derecha
tope_de_la_izquierda:		; Ni del principio por la izquierda
	ld l,(iy+005h)		;761c   ; columna de la ventana
	ld h,(iy+006h)		;761f   ; columna, byte alto
	ld bc,00000h		;7622
	bit 0,(iy+000h)		;7625   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,tope_de_la_izquierda_1		;7629   ; si: adelante, a 0x7631: el nivel: donde se paran las ventanas
	ld c,(iy+017h)		;762b
	call con_signo		;762e   ; BC, C con su signo
tope_de_la_izquierda_1:
	add hl,bc			;7631   ; HL + el numero con signo
	ld bc,(073c5h)		;7632   ; el nivel: donde se paran las ventanas
	or a			;7636   ; sin acarreo, para restar bien
	sbc hl,bc		;7637   ; el numero con signo - el nivel: donde se paran las ventanas
	ld d,0ffh		;7639
	adc hl,de		;763b   ; el numero con signo + DE
	jr z,tope_de_la_izquierda_2		;763d   ; si: adelante, a 0x7643: pone el bit 4
	ret p			;763f   ; sale de tope_de_la_izquierda si positivo
	ld a,e			;7640
	sub l			;7641   ; A - el numero con signo, byte bajo
	ld e,a			;7642
tope_de_la_izquierda_2:
	set 4,(iy+000h)		;7643   ; pone el bit 4: cuantas ventanas, o hacia donde no corre
	ret			;7647   ; fin de tope_de_la_izquierda
corre_a_lo_ancho:		; Corre las losetas a lo ancho
	ld b,000h		;7648
	ld a,(08c88h)		;764a   ; losetas que ha corrido a lo ancho
	bit 7,a		;764d   ; bit 7 de losetas que ha corrido a lo ancho?
	jr z,corre_a_lo_ancho_2		;764f   ; no: adelante, a 0x7692: el mapa de losetas
	neg		;7651   ; losetas que ha corrido a lo ancho, con el signo cambiado
	ld c,a			;7653   ; losetas que ha corrido a lo ancho, a C
	ld l,(iy+00dh)		;7654   ; el final del mapa
	ld h,(iy+00eh)		;7657   ; el final del mapa, byte alto
	push hl			;765a   ; guarda HL, que saldra en DE
	or a			;765b   ; sin acarreo, para restar bien
	sbc hl,bc		;765c   ; HL - BC
	ld a,(iy+00fh)		;765e   ; ancho de la ventana
	sub c			;7661   ; ancho de la ventana - losetas que ha corrido a lo ancho
	ld c,a			;7662   ; ancho de la ventana - losetas que ha corrido a lo, a C
	pop de			;7663   ; DE, con lo que habia en HL
	ld a,(iy+010h)		;7664   ; alto de la ventana
corre_a_lo_ancho_1:
	push bc			;7667   ; guarda BC: hace falta para otra cosa
	push hl			;7668   ; guarda HL: hace falta para otra cosa
	push de			;7669   ; guarda DE, que saldra en HL
	lddr		;766a
	ld c,020h		;766c
	pop hl			;766e   ; HL, con lo que habia en DE
	sbc hl,bc		;766f   ; HL - BC
	ex de,hl			;7671   ; HL pasa a DE, y al reves
	pop hl			;7672   ; HL otra vez, como en 0x7668
	sbc hl,bc		;7673   ; HL - BC
	pop bc			;7675   ; BC otra vez: el mapa de losetas
	dec a			;7676   ; alto de la ventana - 1
	jr nz,corre_a_lo_ancho_1		;7677   ; no: atras, a 0x7667
	ld l,(iy+00bh)		;7679   ; el mapa de losetas
	ld h,(iy+00ch)		;767c   ; el mapa, byte alto
	ld a,(08c88h)		;767f   ; losetas que ha corrido a lo ancho
	neg		;7682   ; losetas que ha corrido a lo ancho, con el signo cambiado
	ld b,a			;7684   ; losetas que ha corrido a lo ancho, a B
	ld c,(iy+010h)		;7685   ; alto de la ventana
	xor a			;7688   ; A a cero, para fila del trozo que se monta
	ld (08c86h),a		;7689   ; guarda fila del trozo que se monta
	ld (08c84h),a		;768c   ; guarda columna del trozo que se monta
	jp monta_lo_que_entra		;768f   ; monta solo la franja nueva
corre_a_lo_ancho_2:
	ld c,a			;7692   ; losetas que ha corrido a lo ancho, a C
	ld l,(iy+00bh)		;7693   ; el mapa de losetas
	ld h,(iy+00ch)		;7696   ; el mapa, byte alto
	push hl			;7699   ; guarda HL, que saldra en DE
	add hl,bc			;769a   ; HL + BC
	ld a,(iy+00fh)		;769b   ; ancho de la ventana
	sub c			;769e   ; ancho de la ventana - losetas que ha corrido a lo ancho
	ld c,a			;769f   ; ancho de la ventana - losetas que ha corrido a lo, a C
	pop de			;76a0   ; DE, con lo que habia en HL
	ld a,(iy+010h)		;76a1   ; alto de la ventana
corre_a_lo_ancho_3:
	push bc			;76a4   ; guarda BC: el bucle lo gasta
	push hl			;76a5   ; guarda HL: el bucle lo gasta
	push de			;76a6   ; guarda DE, que saldra en HL
	ldir		;76a7   ; copia BC bytes de HL a DE
	ld c,020h		;76a9
	pop hl			;76ab   ; HL, con lo que habia en DE
	add hl,bc			;76ac   ; HL + BC
	ex de,hl			;76ad   ; HL pasa a DE, y al reves
	pop hl			;76ae   ; HL otra vez, como en 0x76A5
	add hl,bc			;76af   ; HL + BC
	pop bc			;76b0   ; BC otra vez: ancho de la ventana
	dec a			;76b1   ; alto de la ventana - 1
	jr nz,corre_a_lo_ancho_3		;76b2   ; no: atras, a 0x76A4
	ld c,(iy+00fh)		;76b4   ; ancho de la ventana
	ld b,a			;76b7   ; alto de la ventana, a B
	ld d,a			;76b8   ; alto de la ventana, a D
	ld a,(08c88h)		;76b9   ; losetas que ha corrido a lo ancho
	ld e,a			;76bc   ; losetas que ha corrido a lo ancho, a E
	ld l,(iy+00bh)		;76bd   ; el mapa de losetas
	ld h,(iy+00ch)		;76c0   ; el mapa, byte alto
	add hl,bc			;76c3   ; HL + BC
	sbc hl,de		;76c4   ; HL - DE
	ld b,a			;76c6   ; losetas que ha corrido a lo ancho, a B
	ld c,(iy+010h)		;76c7   ; alto de la ventana
	ld a,(iy+00fh)		;76ca   ; ancho de la ventana
	sub b			;76cd   ; ancho de la ventana - losetas que ha corrido a lo ancho
	ld (08c84h),a		;76ce   ; guarda columna del trozo que se monta
	xor a			;76d1   ; A a cero, para fila del trozo que se monta
	ld (08c86h),a		;76d2   ; guarda fila del trozo que se monta
	jp monta_lo_que_entra		;76d5   ; monta solo la franja nueva
corre_a_lo_alto:		; Corre las losetas a lo alto
	ld a,(08c89h)		;76d8   ; losetas que ha corrido a lo alto
	bit 7,a		;76db   ; bit 7 de losetas que ha corrido a lo alto?
	jr z,corre_a_lo_alto_3		;76dd   ; no: adelante, a 0x7730: el mapa de losetas
	ld l,(iy+00dh)		;76df   ; el final del mapa
	ld h,(iy+00eh)		;76e2   ; el final del mapa, byte alto
	ld e,(iy+00fh)		;76e5   ; ancho de la ventana
	dec e			;76e8   ; ancho de la ventana - 1
	ld d,000h		;76e9
	or a			;76eb   ; sin acarreo, para restar bien
	sbc hl,de		;76ec   ; HL - DE
	push hl			;76ee   ; guarda HL, que saldra en DE
	neg		;76ef   ; losetas que ha corrido a lo alto, con el signo cambiado
	ld bc,0ffe0h		;76f1   ; 32 menos, al sumarlo
corre_a_lo_alto_1:
	add hl,bc			;76f4   ; HL + 32 menos, al sumarlo
	dec a			;76f5   ; losetas que ha corrido a lo alto - 1
	jr nz,corre_a_lo_alto_1		;76f6   ; no: atras, a 0x76F4: ancho de la ventana
	pop de			;76f8   ; DE, con lo que habia en HL
	ld c,(iy+00fh)		;76f9   ; ancho de la ventana
	ld b,000h		;76fc
	ld a,(08c89h)		;76fe   ; losetas que ha corrido a lo alto
	add a,(iy+010h)		;7701   ; alto de la ventana
corre_a_lo_alto_2:
	ex af,af'			;7704   ; guarda A en el otro juego
	push bc			;7705   ; guarda BC: el bucle lo gasta
	push hl			;7706   ; guarda HL: el bucle lo gasta
	push de			;7707   ; guarda DE, que saldra en HL
	ldir		;7708   ; copia BC bytes de HL a DE
	ld bc,0ffe0h		;770a   ; 32 menos, al sumarlo
	pop hl			;770d   ; HL, con lo que habia en DE
	add hl,bc			;770e   ; HL + 32 menos, al sumarlo
	ex de,hl			;770f   ; HL pasa a DE, y al reves
	pop hl			;7710   ; HL otra vez, como en 0x7706
	add hl,bc			;7711   ; HL + 32 menos, al sumarlo
	pop bc			;7712   ; BC otra vez: el mapa de losetas
	ex af,af'			;7713   ; recupera el A guardado: el mapa de losetas
	dec a			;7714   ; losetas que ha corrido a lo alto - 1
	jr nz,corre_a_lo_alto_2		;7715   ; no: atras, a 0x7704
	ld l,(iy+00bh)		;7717   ; el mapa de losetas
	ld h,(iy+00ch)		;771a   ; el mapa, byte alto
	ld a,(08c89h)		;771d   ; losetas que ha corrido a lo alto
	neg		;7720   ; losetas que ha corrido a lo alto, con el signo cambiado
	ld c,a			;7722   ; losetas que ha corrido a lo alto, a C
	ld b,(iy+00fh)		;7723   ; ancho de la ventana
	xor a			;7726   ; A a cero, para columna del trozo que se monta
	ld (08c84h),a		;7727   ; guarda columna del trozo que se monta
	ld (08c86h),a		;772a   ; guarda fila del trozo que se monta
	jp monta_lo_que_entra		;772d   ; monta solo la franja nueva
corre_a_lo_alto_3:
	ld e,(iy+00bh)		;7730   ; el mapa de losetas
	ld d,(iy+00ch)		;7733   ; el mapa, byte alto
	ld bc,00020h		;7736   ; 32: una fila del mapa mas abajo
	ld hl,00000h		;7739   ; 0: a lo que se suma
corre_a_lo_alto_4:
	add hl,bc			;773c   ; 0: a lo que se suma + 32: una fila del mapa mas abajo
	dec a			;773d   ; losetas que ha corrido a lo alto - 1
	jr nz,corre_a_lo_alto_4		;773e   ; no: atras, a 0x773C: ancho de la ventana
	add hl,de			;7740   ; 0: a lo que se suma + DE
	ld c,(iy+00fh)		;7741   ; ancho de la ventana
	ld a,(08c89h)		;7744   ; losetas que ha corrido a lo alto
	neg		;7747   ; losetas que ha corrido a lo alto, con el signo cambiado
	add a,(iy+010h)		;7749   ; alto de la ventana
corre_a_lo_alto_5:
	ex af,af'			;774c   ; guarda A en el otro juego
	push bc			;774d   ; guarda BC: el bucle lo gasta
	push hl			;774e   ; guarda HL: el bucle lo gasta
	push de			;774f   ; guarda DE, que saldra en HL
	ldir		;7750   ; copia BC bytes de HL a DE
	ld c,020h		;7752
	pop hl			;7754   ; HL, con lo que habia en DE
	add hl,bc			;7755   ; HL + BC
	ex de,hl			;7756   ; HL pasa a DE, y al reves
	pop hl			;7757   ; HL otra vez, como en 0x774E
	add hl,bc			;7758   ; HL + BC
	pop bc			;7759   ; BC otra vez, como en 0x774D
	ex af,af'			;775a   ; recupera el A guardado
	dec a			;775b   ; losetas que ha corrido a lo alto - 1
	jr nz,corre_a_lo_alto_5		;775c   ; no: atras, a 0x774C
	ld l,e			;775e
	ld h,d			;775f
	ld bc,(08c89h)		;7760   ; losetas que ha corrido a lo alto
	ld b,(iy+00fh)		;7764   ; ancho de la ventana
	ld a,(iy+010h)		;7767   ; alto de la ventana
	sub c			;776a   ; alto de la ventana - C
	ld (08c86h),a		;776b   ; guarda fila del trozo que se monta
	xor a			;776e   ; A a cero, para columna del trozo que se monta
	ld (08c84h),a		;776f   ; guarda columna del trozo que se monta
	jp monta_lo_que_entra		;7772   ; monta solo la franja nueva
monta_ventana:		; Monta la ventana entera
	xor a			;7775   ; A a cero, para columna del trozo que se monta
	ld (08c84h),a		;7776   ; guarda columna del trozo que se monta
	ld (08c86h),a		;7779   ; guarda fila del trozo que se monta
	ld l,(iy+00bh)		;777c   ; el mapa de losetas
	ld h,(iy+00ch)		;777f   ; el mapa, byte alto
	ld b,(iy+00fh)		;7782   ; ancho de la ventana
	ld c,(iy+010h)		;7785   ; alto de la ventana
monta_lo_que_entra:		; Monta solo la franja nueva
	ld e,(iy+005h)		;7788   ; columna de la ventana
	ld d,(iy+006h)		;778b   ; columna, byte alto
	ld (08c80h),de		;778e   ; guarda X de la ventana, en losetas
	ld e,(iy+007h)		;7792   ; fila de la ventana
	ld d,(iy+008h)		;7795   ; fila, byte alto
	ld (08c82h),de		;7798   ; guarda Y de la ventana, en losetas
	push iy		;779c   ; guarda IY mientras llama a monta_fondo
	call monta_fondo		;779e   ; monta en el mapa las losetas de un trozo del nivel
	pop iy		;77a1   ; IY otra vez, como en 0x779C
	ret			;77a3   ; fin de monta_lo_que_entra
pinta_y_vuelca:		; Pinta las losetas y vuelca el cuadro
	call pinta_losetas		;77a4   ; las losetas de la ventana, al cuadro montado en 0xA000
	jp vuelca_cuadro		;77a7   ; lleva a la VRAM los dibujos y los colores
borra_colores:		; Los colores del cuadro, a cero
	ld hl,09128h		;77aa   ; los colores del cuadro
	ld de,09129h		;77ad   ; los colores del cuadro, a cero
	ld bc,0027fh		;77b0   ; 639 bytes
	ld (hl),000h		;77b3   ; 0, en los colores del cuadro
	ldir		;77b5   ; copia los colores del cuadro en: los colores del cuadro, a cero
	ret			;77b7   ; fin de borra_colores
pinta_losetas:		; Las losetas de la ventana, al cuadro montado en 0xA000
	exx			;77b8   ; cambia al otro juego de registros: los dibujos de las losetas
	ld de,(073d5h)		;77b9   ; los dibujos de las losetas
	ld bc,(073d7h)		;77bd   ; los colores de las losetas
	exx			;77c1   ; vuelve a los de antes: el cuadro montado, todo con la loseta 0
	call borra_cuadro		;77c2   ; el cuadro montado, todo con la loseta 0
	ld a,(096c9h)		;77c5   ; si se juega, o el titulo
	or a			;77c8   ; si se juega, o el titulo: es cero?
	jp z,borra_colores		;77c9   ; si: los colores del cuadro, a cero
	ld hl,(080a6h)		;77cc   ; donde se monta el cuadro
	ld de,08ea8h		;77cf   ; el mapa de losetas de la ventana
	ld iy,09128h		;77d2   ; los colores del cuadro
	ld bc,(073e7h)		;77d6   ; alto del cuadro, en losetas
pinta_losetas_1:
	push hl			;77da   ; guarda HL mientras llama a pinta_loseta
	push iy		;77db   ; guarda IY mientras llama a pinta_loseta
	push de			;77dd   ; guarda DE, que saldra en HL
	ld a,(073e8h)		;77de   ; ancho del cuadro, en losetas
	ld b,a			;77e1   ; ancho del cuadro, en losetas, a B
pinta_losetas_2:
	ld a,(de)			;77e2   ; lee el mapa de losetas de la ventana
	exx			;77e3   ; cambia al otro juego de registros
	ld l,a			;77e4   ; ancho del cuadro, en losetas, a L
	ld h,000h		;77e5
	add hl,bc			;77e7   ; HL + BC
	ld l,(hl)			;77e8
	ld (iy+000h),l		;77e9   ; guarda cuantas ventanas, o hacia donde no corre
	exx			;77ec   ; vuelve a los de antes
	cp 002h		;77ed   ; ancho del cuadro, en losetas: 2?
	jr c,pinta_losetas_3		;77ef   ; si: adelante, a 0x77FD
	exx			;77f1   ; cambia al otro juego de registros
	ld l,a			;77f2   ; ancho del cuadro, en losetas, a L
	ld h,000h		;77f3   ; H a cero, para multiplicar solo L
	add hl,hl			;77f5   ; HL x 2, y quedan 2
	add hl,hl			;77f6   ; HL x 2, y quedan 1
	add hl,hl			;77f7   ; HL x 2, y ya esta
	add hl,de			;77f8   ; HL + el mapa de losetas de la ventana
	exx			;77f9   ; vuelve a los de antes: ocho bytes, sacados con la pila
	call pinta_loseta		;77fa   ; ocho bytes, sacados con la pila
pinta_losetas_3:
	inc hl			;77fd   ; HL al byte siguiente, para la proxima
	inc de			;77fe   ; DE al byte siguiente, para la proxima
	inc iy		;77ff   ; IY al byte siguiente
	djnz pinta_losetas_2		;7801   ; repite desde 0x77E2, B vueltas
	pop hl			;7803   ; HL, con lo que habia en DE
	ld de,00020h		;7804   ; 32: una fila del mapa mas abajo
	add hl,de			;7807   ; HL + 32: una fila del mapa mas abajo
	pop iy		;7808   ; IY otra vez, como en 0x77DB
	add iy,de		;780a   ; IY, 32 mas: a lo que sigue
	ex de,hl			;780c   ; HL pasa a DE, y al reves
	pop hl			;780d   ; HL otra vez, como en 0x77DA
	ld a,c			;780e
	ld bc,00100h		;780f   ; 256: para sumarlo
	add hl,bc			;7812   ; HL + 256: para sumarlo
	ld c,a			;7813
	dec c			;7814
	jr nz,pinta_losetas_1		;7815   ; no: atras, a 0x77DA: ancho del cuadro, en losetas
	ret			;7817   ; fin de pinta_losetas
pinta_loseta:		; Ocho bytes, sacados con la pila
	di			;7818   ; sin interrupciones mientras: la pila, para volver a ponerla
	push bc			;7819   ; guarda BC, que saldra en DE
	push de			;781a   ; guarda DE: hace falta para otra cosa (la pila, para volver a ponerla)
	push hl			;781b   ; guarda HL, que saldra en DE
	ld bc,00020h		;781c
	ld (08c99h),sp		;781f   ; guarda la pila, para volver a ponerla
	exx			;7823   ; cambia al otro juego de registros
	ld sp,hl			;7824
	exx			;7825   ; vuelve a los de antes
	pop de			;7826   ; DE, con lo que habia en HL
	ld (hl),e			;7827
	add hl,bc			;7828   ; HL + BC
	ld (hl),d			;7829
	add hl,bc			;782a   ; HL + BC
	pop de			;782b   ; DE otra vez, como en 0x781A
	ld (hl),e			;782c
	add hl,bc			;782d   ; HL + BC
	ld (hl),d			;782e
	add hl,bc			;782f   ; HL + BC
	pop de			;7830   ; DE, con lo que habia en BC
	ld (hl),e			;7831
	add hl,bc			;7832   ; HL + BC
	ld (hl),d			;7833
	add hl,bc			;7834   ; HL + BC
	pop de			;7835   ; saca DE, que se guardo antes de llegar aqui
	ld (hl),e			;7836
	add hl,bc			;7837   ; HL + BC
	ld (hl),d			;7838
	ld sp,(08c99h)		;7839   ; la pila, para volver a ponerla
	pop hl			;783d   ; saca HL, que se guardo antes de llegar aqui
	pop de			;783e   ; saca DE, que se guardo antes de llegar aqui
	pop bc			;783f   ; saca BC, que se guardo antes de llegar aqui
	ei			;7840   ; vuelven las interrupciones, y con ellas la musica
	ret			;7841   ; fin de pinta_loseta
borra_cuadro:		; El cuadro montado, todo con la loseta 0
	ld hl,(080a6h)		;7842   ; donde se monta el cuadro
	ld a,(073e8h)		;7845   ; ancho del cuadro, en losetas
	add a,l			;7848   ; ancho del cuadro, en losetas + donde se monta el cuadro, byte bajo
	ld l,a			;7849   ; ancho del cuadro, a L
	jr nc,borra_cuadro_1		;784a   ; no: adelante, a 0x784D: alto del cuadro, en losetas
	inc h			;784c
borra_cuadro_1:
	ld a,(073e7h)		;784d   ; alto del cuadro, en losetas
	ld bc,00020h		;7850
borra_cuadro_2:
	ex af,af'			;7853   ; guarda A en el otro juego: la loseta vacia, linea 0
	ld de,(080aah)		;7854   ; la loseta vacia, linea 0
	ld d,e			;7858   ; la loseta vacia, linea 0, byte bajo, a D
	call borra_linea		;7859   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;785c   ; HL + BC
	ld de,(080abh)		;785d   ; la loseta vacia, linea 1
	ld d,e			;7861   ; la loseta vacia, linea 1, byte bajo, a D
	call borra_linea		;7862   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7865   ; HL + BC
	ld de,(080ach)		;7866   ; la loseta vacia, linea 2
	ld d,e			;786a   ; la loseta vacia, linea 2, byte bajo, a D
	call borra_linea		;786b   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;786e   ; HL + BC
	ld de,(080adh)		;786f   ; la loseta vacia, linea 3
	ld d,e			;7873   ; la loseta vacia, linea 3, byte bajo, a D
	call borra_linea		;7874   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7877   ; HL + BC
	ld de,(080aeh)		;7878   ; la loseta vacia, linea 4
	ld d,e			;787c   ; la loseta vacia, linea 4, byte bajo, a D
	call borra_linea		;787d   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7880   ; HL + BC
	ld de,(080afh)		;7881   ; la loseta vacia, linea 5
	ld d,e			;7885   ; la loseta vacia, linea 5, byte bajo, a D
	call borra_linea		;7886   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7889   ; HL + BC
	ld de,(080b0h)		;788a   ; la loseta vacia, linea 6
	ld d,e			;788e   ; la loseta vacia, linea 6, byte bajo, a D
	call borra_linea		;788f   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;7892   ; HL + BC
	ld de,(080b1h)		;7893   ; la loseta vacia, linea 7
	ld d,e			;7897   ; la loseta vacia, linea 7, byte bajo, a D
	call borra_linea		;7898   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;789b   ; HL + BC
	ex af,af'			;789c   ; recupera el A guardado
	dec a			;789d   ; alto del cuadro, en losetas - 1
	jr nz,borra_cuadro_2		;789e   ; no: atras, a 0x7853: la loseta vacia, linea 0
	ret			;78a0   ; fin de borra_cuadro
pinta_personajes:		; Los personajes de cada ventana
	ld iy,(073c9h)		;78a1   ; las ventanas del nivel
	ld b,(iy+000h)		;78a5   ; cuantas ventanas, o hacia donde no corre
	res 7,b		;78a8   ; quita el bit 7 de cuantas ventanas, o hacia donde no corre
	inc iy		;78aa   ; IY al byte siguiente: columna de la ventana
pinta_personajes_1:
	push bc			;78ac   ; guarda BC mientras llama a pinta_por_orden
	push iy		;78ad   ; guarda IY mientras llama a pinta_por_orden
	ld l,(iy+005h)		;78af   ; columna de la ventana
	ld h,(iy+006h)		;78b2   ; columna, byte alto
	ld (08c80h),hl		;78b5   ; guarda X de la ventana, en losetas
	ld l,(iy+007h)		;78b8   ; fila de la ventana
	ld h,(iy+008h)		;78bb   ; fila, byte alto
	ld (08c82h),hl		;78be   ; guarda Y de la ventana, en losetas
	ld a,(iy+011h)		;78c1   ; columna en la pantalla
	ld (073e9h),a		;78c4   ; guarda columna de la esquina
	ld a,(iy+012h)		;78c7   ; fila en la pantalla
	ld (073eah),a		;78ca   ; guarda fila de la esquina
	ld h,000h		;78cd
	ld l,(iy+013h)		;78cf   ; ancho, en medias losetas
	ld (073edh),hl		;78d2   ; guarda ancho de la ventana, en medias losetas
	ld l,(iy+014h)		;78d5   ; alto, en puntos
	ld (073ebh),hl		;78d8   ; guarda alto de la ventana, en puntos
	call pinta_por_orden		;78db   ; de los de mas atras a los de mas adelante
	ld bc,00015h		;78de   ; 21: para sumarlo
	pop iy		;78e1   ; IY otra vez, como en 0x78AD
	add iy,bc		;78e3   ; IY, 21 mas: a lo que sigue
	pop bc			;78e5   ; BC otra vez, como en 0x78AC
	djnz pinta_personajes_1		;78e6   ; repite desde 0x78AC, B vueltas: columna de la ventana
	ret			;78e8   ; fin de pinta_personajes
pinta_por_orden:		; De los de mas atras a los de mas adelante
	call ordena_por_y		;78e9   ; hace la lista de los que hay, por la Y de los pies
	ld iy,080b2h		;78ec   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;78f0   ; marcas
	or a			;78f3   ; marcas: es cero?
	ret z			;78f4   ; sale de pinta_por_orden si es cero: marcas
	inc iy		;78f5   ; IY al byte siguiente: marcas
	ld b,a			;78f7   ; marcas, a B
pinta_por_orden_1:
	push bc			;78f8   ; guarda BC mientras llama a pinta_personaje
	push iy		;78f9   ; guarda IY mientras llama a pinta_personaje
	ld e,(iy+000h)		;78fb   ; marcas
	ld d,(iy+001h)		;78fe   ; marcas de lado y suelo
	ld ix,00000h		;7901
	add ix,de		;7905   ; IX + DE
	call pinta_personaje		;7907   ; una figura, simple o hecha de partes
	pop iy		;790a   ; IY otra vez, como en 0x78F9
	ld bc,00004h		;790c   ; 4: para sumarlo
	add iy,bc		;790f   ; IY, 4 mas: a lo que sigue
	pop bc			;7911   ; BC otra vez, como en 0x78F8
	djnz pinta_por_orden_1		;7912   ; repite desde 0x78F8, B vueltas: marcas
	ret			;7914   ; fin de pinta_por_orden
ordena_por_y:		; Hace la lista de los que hay, por la Y de los pies
	ld ix,08d65h		;7915   ; la ficha del heroe
	xor a			;7919   ; A a cero, para cuantos hay en la lista de pintar
	ld (080b2h),a		;791a   ; guarda cuantos hay en la lista de pintar
ordena_por_y_1:
	ld a,(ix+000h)		;791d   ; marcas
	cp 0ffh		;7920   ; es 0xFF? (marcas)
	ret z			;7922   ; sale de ordena_por_y si es igual (marcas)
	bit 7,a		;7923   ; viva?
	jr z,ordena_por_y_3		;7925   ; no: adelante, a 0x794A
	bit 2,a		;7927   ; hay que quitarla?
	jr z,ordena_por_y_2		;7929   ; no: adelante, a 0x7931: ancho y alto del tipo
	ld (ix+000h),000h		;792b   ; marcas, a cero
	jr ordena_por_y_3		;792f   ; adelante, a 0x794A
ordena_por_y_2:
	call tamano_del_tipo		;7931   ; ancho y alto del tipo
	ld de,(08c5eh)		;7934   ; alto del que se mira
	ld d,000h		;7938   ; D a cero: solo cuenta E
	ld h,d			;793a   ; D a cero: solo cuenta E, a H
	ld l,(ix+012h)		;793b   ; altura sobre el suelo
	add hl,de			;793e   ; HL + DE
	ld e,(ix+00ch)		;793f   ; Y
	ld d,(ix+00dh)		;7942   ; Y, byte alto
	add hl,de			;7945   ; HL + DE
	ex de,hl			;7946   ; HL pasa a DE: Y, byte alto
	call mete_en_orden		;7947   ; mete uno en su sitio de la lista
ordena_por_y_3:
	ld de,00017h		;794a   ; 23: para sumarlo
	add ix,de		;794d   ; IX, 23 mas: a lo que sigue
	jr ordena_por_y_1		;794f   ; atras, a 0x791D: marcas
mete_en_orden:		; Mete uno en su sitio de la lista
	ld iy,080b2h		;7951   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;7955   ; marcas
	inc iy		;7958   ; IY al byte siguiente: marcas de orden
	or a			;795a   ; marcas: es cero?
	jr z,mete_en_orden_3		;795b   ; si: adelante, a 0x7993: marcas de orden
	ld b,a			;795d   ; marcas, a B
mete_en_orden_1:
	push bc			;795e   ; guarda BC: hace falta para otra cosa (marcas de orden)
	ld l,(iy+002h)		;795f   ; marcas de orden
	ld h,(iy+003h)		;7962   ; estado
	or a			;7965   ; sin acarreo, para restar bien
	sbc hl,de		;7966   ; HL - DE
	jr nc,mete_en_orden_2		;7968   ; no: adelante, a 0x7974: cuantos hay en la lista de pintar
	ld bc,00004h		;796a   ; 4: para sumarlo
	add iy,bc		;796d   ; IY, 4 mas: a lo que sigue
	pop bc			;796f   ; BC otra vez, como en 0x795E
	djnz mete_en_orden_1		;7970   ; repite desde 0x795E, B vueltas: marcas de orden
	jr mete_en_orden_3		;7972   ; adelante, a 0x7993: marcas de orden
mete_en_orden_2:
	pop bc			;7974   ; saca BC, que se guardo antes de llegar aqui
	push iy		;7975   ; IY pasa a BC
	pop bc			;7977   ; y ya esta en BC
	push de			;7978   ; guarda DE: hace falta para otra cosa (cuantos hay en la lista de pintar)
	ld hl,(080b2h)		;7979   ; cuantos hay en la lista de pintar
	ld h,000h		;797c   ; H a cero, para multiplicar solo L
	add hl,hl			;797e   ; x 4: cuantos hay en la lista de pintar
	add hl,hl			;797f   ; x 4: cuantos hay en la lista de pintar
	ld de,080b3h		;7980   ; la lista de pintar, por la Y de los pies
	add hl,de			;7983   ; HL + la lista de pintar, por la Y de los pies
	push hl			;7984   ; guarda HL: hace falta para otra cosa
	sbc hl,bc		;7985   ; la lista de pintar, por la Y de los pies - BC
	ld c,l			;7987   ; la lista de pintar, a C
	ld b,h			;7988   ; la lista de pintar, a B
	pop hl			;7989   ; HL otra vez, como en 0x7984
	ld e,l			;798a
	ld d,h			;798b
	inc de			;798c   ; DE al byte siguiente, para la proxima
	inc de			;798d   ; DE al byte siguiente, para la proxima
	inc de			;798e   ; DE al byte siguiente, para la proxima
	dec hl			;798f   ; HL, al byte de antes
	lddr		;7990
	pop de			;7992   ; DE otra vez: marcas de orden
mete_en_orden_3:
	ld (iy+002h),e		;7993   ; guarda marcas de orden
	ld (iy+003h),d		;7996   ; guarda estado
	push ix		;7999   ; IX pasa a DE
	pop de			;799b   ; y ya esta en DE
	ld (iy+000h),e		;799c   ; guarda marcas
	ld (iy+001h),d		;799f   ; guarda marcas de lado y suelo
	ld hl,080b2h		;79a2   ; cuantos hay en la lista de pintar
	inc (hl)			;79a5   ; cuantos hay en la lista de pintar + 1
	ret			;79a6   ; fin de mete_en_orden
pinta_personaje:		; Una figura, simple o hecha de partes
	xor a			;79a7   ; A a cero, y sin acarreo
	bit 4,(ix+000h)		;79a8   ; se pinta sin mascara?
	jr z,pinta_personaje_1		;79ac   ; no: adelante, a 0x79B0: la figura va sin mascara
	ld a,008h		;79ae   ; 8, para la figura va sin mascara
pinta_personaje_1:
	ld (08c92h),a		;79b0   ; guarda la figura va sin mascara
	res 7,(ix+002h)		;79b3   ; quita la marca: siempre con suelo
	set 6,(ix+000h)		;79b7   ; pone la marca: nacida aqui, sin mirar la ventana
	call sitio_de_la_figura		;79bb   ; su X y su Y en el cuadro
	ld l,(ix+00bh)		;79be   ; tipo
	ld c,(ix+00ah)		;79c1   ; postura
	call busca_dibujo		;79c4   ; HL, el dibujo del tipo L y la postura C
	bit 7,b		;79c7   ; bit 7 de B?
	jp z,pinta_parte		;79c9   ; no: una parte de la figura, recortada
	res 7,b		;79cc   ; quita el bit 7 de B
	ld a,b			;79ce
	or a			;79cf   ; A es cero?
	jp z,pinta_personaje_2		;79d0   ; si: adelante, a 0x79EC: marcas
	push af			;79d3   ; guarda A y banderas: hace falta para otra cosa (marcas)
	dec hl			;79d4   ; HL, al byte de antes del dibujo
	push hl			;79d5   ; HL pasa a IY
	pop iy		;79d6   ; y ya esta en IY
	pop af			;79d8   ; A y banderas otra vez: marcas
	ld l,(iy+000h)		;79d9   ; marcas
	ld h,(iy+001h)		;79dc   ; marcas de lado y suelo
	ld b,a			;79df
	call ultima_parte		;79e0   ; si va del reves, empieza por la ultima
	push hl			;79e3   ; HL pasa a IY
	pop iy		;79e4   ; y ya esta en IY
	ld a,(08c90h)		;79e6   ; la figura va del reves
	jp pinta_personaje_3		;79e9   ; adelante, a 0x7A19: marcas de lado y suelo
pinta_personaje_2:
	push ix		;79ec   ; guarda IX mientras llama a medidas_del_dibujo y pinta_parte
	dec hl			;79ee   ; HL, al byte de antes del dibujo
	push hl			;79ef   ; HL pasa a IY
	pop iy		;79f0   ; y ya esta en IY
	ld l,(iy+000h)		;79f2   ; marcas
	ld h,(iy+001h)		;79f5   ; marcas de lado y suelo
	push iy		;79f8   ; guarda IY mientras llama a medidas_del_dibujo y pinta_parte
	call medidas_del_dibujo		;79fa   ; ancho, alto y si va sin mascara
	call pinta_parte		;79fd   ; una parte de la figura, recortada
	pop iy		;7a00   ; IY otra vez: marcas de orden
	pop ix		;7a02   ; IX otra vez: marcas de orden
	ld l,(iy+002h)		;7a04   ; marcas de orden
	ld h,(iy+003h)		;7a07   ; estado
	ld a,(ix+007h)		;7a0a   ; cuenta propia
	or a			;7a0d   ; cuenta propia: es cero?
	ret z			;7a0e   ; sale de pinta_personaje si es cero: cuenta propia
	ld b,a			;7a0f   ; cuenta propia, a B
	call ultima_parte		;7a10   ; si va del reves, empieza por la ultima
	push hl			;7a13   ; HL pasa a IY
	pop iy		;7a14   ; y ya esta en IY
	ld a,(08c90h)		;7a16   ; la figura va del reves
pinta_personaje_3:
	push bc			;7a19   ; guarda BC mientras llama a x_en_cuartos y medidas_del_dibujo
	push iy		;7a1a   ; guarda IY mientras llama a x_en_cuartos y medidas_del_dibujo
	push ix		;7a1c   ; guarda IX mientras llama a x_en_cuartos y medidas_del_dibujo
	push af			;7a1e   ; guarda A y banderas mientras llama a x_en_cuartos y medidas_del_dibujo
	ld c,(iy+001h)		;7a1f   ; marcas de lado y suelo
	ld e,a			;7a22   ; la figura va del reves, a E
	or a			;7a23   ; la figura va del reves: es cero?
	jr z,pinta_personaje_4		;7a24   ; si: adelante, a 0x7A29: marcas
	ld c,(iy+002h)		;7a26   ; marcas de orden
pinta_personaje_4:
	ld a,(iy+000h)		;7a29   ; marcas
	push bc			;7a2c   ; guarda BC: hace falta para otra cosa
	ld c,a			;7a2d   ; marcas, a C
	ld b,000h		;7a2e   ; B a cero: solo cuenta C
	and 080h		;7a30   ; marcas: solo los bits de 0x80
	jr z,pinta_personaje_5		;7a32   ; si: adelante, a 0x7A35: Y
	dec b			;7a34   ; B a cero: solo cuenta C - 1
pinta_personaje_5:
	ld l,(ix+00ch)		;7a35   ; Y
	ld h,(ix+00dh)		;7a38   ; Y, byte alto
	add hl,bc			;7a3b   ; HL + BC
	ld (08c95h),hl		;7a3c   ; guarda Y de la figura, o fila del mapa donde se monta
	pop bc			;7a3f   ; BC otra vez, como en 0x7A2C
	ld b,000h		;7a40
	bit 7,c		;7a42   ; bit 7 de C?
	jr z,pinta_personaje_6		;7a44   ; no: adelante, a 0x7A47: la X, de cuatro en cuatro puntos
	dec b			;7a46
pinta_personaje_6:
	call x_en_cuartos		;7a47   ; la X, de cuatro en cuatro puntos
	add hl,bc			;7a4a   ; HL + BC
	ld (08c93h),hl		;7a4b   ; guarda X de la figura, o columna del mapa donde se monta
	ld l,(iy+003h)		;7a4e   ; estado
	ld h,(iy+004h)		;7a51   ; cuadros de esta postura
	ld a,e			;7a54
	xor h			;7a55   ; A, comparado, bit a bit, con cuadros de esta postura
	and 080h		;7a56   ; A: solo los bits de 0x80
	ld (08c90h),a		;7a58   ; guarda la figura va del reves
	res 7,h		;7a5b   ; quita el bit 7 de cuadros de esta postura
	call medidas_del_dibujo		;7a5d   ; ancho, alto y si va sin mascara
	call pinta_parte		;7a60   ; una parte de la figura, recortada
	pop af			;7a63   ; A y banderas otra vez: se pinta sin mascara
	pop ix		;7a64   ; IX otra vez: se pinta sin mascara
	pop iy		;7a66   ; IY otra vez: se pinta sin mascara
	ld de,00005h		;7a68   ; 5: para sumarlo
	bit 4,(ix+000h)		;7a6b   ; se pinta sin mascara?
	jr z,pinta_personaje_7		;7a6f   ; no: adelante, a 0x7A74
	ld de,0fffbh		;7a71   ; 5 menos, al sumarlo
pinta_personaje_7:
	add iy,de		;7a74   ; IY, 5 menos: a lo que sigue
	pop bc			;7a76   ; BC otra vez, como en 0x7A19
	djnz pinta_personaje_3		;7a77   ; repite desde 0x7A19, B vueltas: marcas de lado y suelo
	ret			;7a79   ; fin de pinta_personaje
ultima_parte:		; Si va del reves, empieza por la ultima
	bit 4,(ix+000h)		;7a7a   ; se pinta sin mascara?
	ret z			;7a7e   ; no: sale de ultima_parte
	ld a,b			;7a7f
	dec a			;7a80
	ld e,a			;7a81
	add a,a			;7a82   ; por cuatro, y con el uno de antes, por cinco: cada parte son cinco bytes
	add a,a			;7a83   ; por cuatro, y con el uno de antes, por cinco: cada parte son cinco bytes
	add a,e			;7a84
	ld e,a			;7a85
	ld d,000h		;7a86   ; D a cero: solo cuenta E
	add hl,de			;7a88   ; HL + DE
	ret			;7a89   ; fin de ultima_parte
sitio_del_cuadro:		; DE, donde se monta el cuadro
	ld de,0a000h		;7a8a   ; el cuadro que se monta
	ret			;7a8d   ; fin de sitio_del_cuadro
sitio_en_vram:		; DE, donde va en la VRAM
	ld bc,(073e5h)		;7a8e   ; columna de la ventana en la pantalla
	sla c		;7a92   ; columna de la ventana en la pantalla, byte bajo: x 2
	ld a,(073e6h)		;7a94   ; fila de la ventana en la pantalla
	add a,a			;7a97   ; x 8: fila de la ventana en la pantalla
	add a,a			;7a98   ; x 8: fila de la ventana en la pantalla
	add a,a			;7a99   ; x 8: fila de la ventana en la pantalla
	ld b,a			;7a9a   ; fila de la ventana en la + + + fila de la ventana, a B
	jp dir_vram		;7a9b   ; DE, la direccion de B y C en la pantalla
pinta_parte:		; Una parte de la figura, recortada
	call recorta		;7a9e   ; que trozo de la figura se ve
	ret c			;7aa1   ; sale de pinta_parte si recorta vuelve con C
	push hl			;7aa2   ; guarda HL, que saldra en BC
	push de			;7aa3   ; guarda DE mientras llama a multiplica
	ld hl,00000h		;7aa4
	ld de,(08c8fh)		;7aa7   ; filas que se ven
	ld a,(08c8ah)		;7aab   ; alto de la pieza o la figura
	sub e			;7aae   ; alto de la pieza o la figura - filas que se ven, byte bajo
	jr z,pinta_parte_2		;7aaf   ; si: adelante, a 0x7ACF: columnas que se ven
	set 7,(ix+002h)		;7ab1   ; pone la marca: siempre con suelo
	ex af,af'			;7ab5   ; guarda A en el otro juego: fila donde empieza lo que se ve
	ld a,(08c8dh)		;7ab6   ; fila donde empieza lo que se ve
	or a			;7ab9   ; fila donde empieza lo que se ve: es cero?
	jr nz,pinta_parte_2		;7aba   ; no: adelante, a 0x7ACF: columnas que se ven
	ld de,(08c8bh)		;7abc   ; ancho de la pieza o la figura
	ld d,000h		;7ac0
	ld a,(08ca0h)		;7ac2   ; encima o con mascara
	bit 4,a		;7ac5   ; bit 4 de encima o con mascara?
	jr z,pinta_parte_1		;7ac7   ; no: adelante, a 0x7ACB: HL = A x DE
	srl e		;7ac9   ; E: entre 2
pinta_parte_1:
	ex af,af'			;7acb   ; recupera el A guardado: HL = A x DE
	call multiplica		;7acc   ; HL = A x DE
pinta_parte_2:
	ld de,(08c8eh)		;7acf   ; columnas que se ven
	ld a,(08c8bh)		;7ad3   ; ancho de la pieza o la figura
	ld d,a			;7ad6   ; ancho de la pieza o la figura, a D
	dec d			;7ad7   ; ancho de la pieza o la figura - 1
	ld bc,(08c90h)		;7ad8   ; la figura va del reves
	bit 7,c		;7adc   ; bit 7 de la figura va del reves, byte bajo?
	jr z,pinta_parte_4		;7ade   ; no: adelante, a 0x7AF4: pone la marca: siempre con suelo
	sub e			;7ae0   ; ancho de la pieza o la figura - E
	jr z,pinta_parte_3		;7ae1   ; si: adelante, a 0x7AF1
	set 7,(ix+002h)		;7ae3   ; pone la marca: siempre con suelo
	ld e,a			;7ae7
	ld a,(08c8ch)		;7ae8   ; columna donde empieza lo que se ve
	or a			;7aeb   ; columna donde empieza lo que se ve: es cero?
	jr nz,pinta_parte_3		;7aec   ; no: adelante, a 0x7AF1
	ld a,d			;7aee   ; ancho de la pieza o la figura, a A
	sub e			;7aef   ; ancho de la pieza o la figura - E
	ld d,a			;7af0
pinta_parte_3:
	ld e,d			;7af1
	jr pinta_parte_5		;7af2   ; adelante, a 0x7B02: encima o con mascara
pinta_parte_4:
	sub e			;7af4   ; ancho de la pieza o la figura - E
	jr z,pinta_parte_7		;7af5   ; si: adelante, a 0x7B14: alto de la pieza o la figura
	set 7,(ix+002h)		;7af7   ; pone la marca: siempre con suelo
	ld e,a			;7afb
	ld a,(08c8ch)		;7afc   ; columna donde empieza lo que se ve
	or a			;7aff   ; columna donde empieza lo que se ve: es cero?
	jr nz,pinta_parte_7		;7b00   ; no: adelante, a 0x7B14: alto de la pieza o la figura
pinta_parte_5:
	ld a,(08ca0h)		;7b02   ; encima o con mascara
	bit 4,a		;7b05   ; bit 4 de encima o con mascara?
	jr z,pinta_parte_6		;7b07   ; no: adelante, a 0x7B11
	xor a			;7b09   ; A a cero, para la figura va corrida media loseta
	srl e		;7b0a   ; E: entre 2
	adc a,000h		;7b0c   ; A + 0, con el acarreo
	ld (08c9eh),a		;7b0e   ; guarda la figura va corrida media loseta
pinta_parte_6:
	ld d,000h		;7b11   ; D a cero: solo cuenta E
	add hl,de			;7b13   ; el producto + DE
pinta_parte_7:
	pop de			;7b14   ; DE otra vez: alto de la pieza o la figura
	pop bc			;7b15   ; BC, con lo que habia en HL
	add hl,bc			;7b16   ; el producto + BC
	ld bc,(08c8ah)		;7b17   ; alto de la pieza o la figura
	ld a,(08ca0h)		;7b1b   ; encima o con mascara
	bit 4,a		;7b1e   ; bit 4 de encima o con mascara?
	jp z,elige_pintor		;7b20   ; no: que rutina pinta
	srl b		;7b23   ; alto de la pieza o la figura, byte alto: entre 2
	jp elige_pintor		;7b25   ; que rutina pinta
recorta:		; Que trozo de la figura se ve; acarreo si nada
	ld (08c8ah),bc		;7b28   ; guarda alto de la pieza o la figura
	push hl			;7b2c   ; guarda HL mientras llama a se_ve y dir_cuadro
	call se_ve		;7b2d   ; acarreo si no se ve
	jr c,recorta_1		;7b30   ; si: adelante, a 0x7B4A
	res 6,(ix+000h)		;7b32   ; quita la marca: nacida aqui, sin mirar la ventana
	bit 5,(ix+000h)		;7b36   ; no se pinta?
	jr nz,recorta_1		;7b3a   ; si: adelante, a 0x7B4A
	ld a,(08c8dh)		;7b3c   ; fila donde empieza lo que se ve
	ld b,a			;7b3f   ; fila donde empieza lo que se ve, a B
	ld a,(08c8ch)		;7b40   ; columna donde empieza lo que se ve
	ld c,a			;7b43   ; columna donde empieza lo que se ve, a C
	call dir_cuadro		;7b44   ; DE, la direccion de B y C en el cuadro
	pop hl			;7b47   ; HL otra vez, como en 0x7B2C
	or a			;7b48   ; sin acarreo; Z si A es cero
	ret			;7b49   ; fin de recorta
recorta_1:
	pop hl			;7b4a   ; saca HL, que se guardo antes de llegar aqui
	scf			;7b4b   ; acarreo: recorta dice que no
	ret			;7b4c   ; sale con acarreo de recorta
busca_dibujo:		; HL, el dibujo del tipo L y la postura C
	xor a			;7b4d   ; A a cero, para la figura va del reves
	ld (08c90h),a		;7b4e   ; guarda la figura va del reves
	ld h,a			;7b51
	add hl,hl			;7b52   ; x 8: la figura va del reves
	add hl,hl			;7b53   ; x 8: la figura va del reves
	add hl,hl			;7b54   ; x 8: la figura va del reves
	ld de,06016h		;7b55   ; 24598: para sumarlo
	add hl,de			;7b58   ; HL + 24598: para sumarlo
	ld e,(hl)			;7b59   ; E, byte bajo de la direccion leida
	inc hl			;7b5a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7b5b   ; D, byte alto de la direccion leida
	ld l,c			;7b5c
	ld h,a			;7b5d
	add hl,hl			;7b5e   ; x 2: D, byte alto de la direccion leida
	add hl,de			;7b5f   ; HL + DE
	ld a,(hl)			;7b60   ; lee el byte que toca
	inc hl			;7b61   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7b62
	ld l,a			;7b63
	bit 7,h		;7b64   ; bit 7 de H?
	jr z,medidas_del_dibujo		;7b66   ; no: ancho, alto y si va sin mascara
	ld a,080h		;7b68   ; 0x80, para la figura va del reves
	ld (08c90h),a		;7b6a   ; guarda la figura va del reves
	res 7,h		;7b6d   ; quita el bit 7 de H
medidas_del_dibujo:		; Ancho, alto y si va sin mascara
	xor a			;7b6f   ; A a cero, y sin acarreo
	ld b,(hl)			;7b70
	inc hl			;7b71   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;7b72
	bit 7,c		;7b73   ; bit 7 de C?
	jr z,medidas_del_dibujo_1		;7b75   ; no: adelante, a 0x7B79: encima o con mascara
	ld a,010h		;7b77   ; 0x10, para encima o con mascara
medidas_del_dibujo_1:
	ld (08ca0h),a		;7b79   ; guarda encima o con mascara
	res 7,c		;7b7c   ; quita el bit 7 de C
	inc hl			;7b7e   ; HL al byte siguiente, para la proxima
	ret			;7b7f   ; fin de medidas_del_dibujo
pon_colores:		; Pone el color de la figura en las losetas que toca
	exx			;7b80   ; cambia al otro juego de registros: que color toca, segun la zona del nivel
	call color_de_la_zona		;7b81   ; que color toca, segun la zona del nivel
	ld (08c9fh),a		;7b84   ; guarda el color de la figura
	ld bc,(08c8ch)		;7b87   ; columna donde empieza lo que se ve
	srl c		;7b8b   ; entre 2: columna donde empieza lo que se ve
	ex af,af'			;7b8d   ; guarda A en el otro juego: fila donde empieza lo que se ve
	ld h,000h		;7b8e   ; H a cero, para multiplicar solo L
	ld b,h			;7b90   ; H a cero, para multiplicar solo L, a B
	ld a,(08c8dh)		;7b91   ; fila donde empieza lo que se ve
	ld e,a			;7b94   ; fila donde empieza lo que se ve, a E
	and 0f8h		;7b95   ; fila donde empieza lo que se ve: solo los bits de 0xF8
	ld l,a			;7b97   ; fila donde empieza lo que se ve, a L
	add hl,hl			;7b98   ; x 4: fila donde empieza lo que se ve
	add hl,hl			;7b99   ; x 4: fila donde empieza lo que se ve
	add hl,bc			;7b9a   ; HL + BC
	ld bc,09128h		;7b9b   ; los colores del cuadro
	add hl,bc			;7b9e   ; HL + los colores del cuadro
	ex af,af'			;7b9f   ; recupera el A guardado: columnas que se ven
	ld a,(08c8eh)		;7ba0   ; columnas que se ven
	adc a,000h		;7ba3   ; columnas que se ven + 0, con el acarreo
	rra			;7ba5   ; columnas que se ven: a la derecha: el bit 0 sale al acarreo
	adc a,000h		;7ba6   ; columnas que se ven + 0, con el acarreo
	ld b,a			;7ba8   ; columnas que se ven, a B
	ld a,e			;7ba9   ; fila donde empieza lo que se ve, a A
	and 007h		;7baa   ; fila donde empieza lo que se ve: solo los bits de 7
	ld de,(08c8fh)		;7bac   ; filas que se ven
	add a,e			;7bb0   ; fila donde empieza lo que se ve + filas que se ven, byte bajo
	ld c,a			;7bb1   ; fila donde empieza lo que se + filas que se ven, a C
	and 007h		;7bb2   ; fila donde empieza lo que se + filas que se ven: solo los bits de 7
	jr z,pon_colores_1		;7bb4   ; si: adelante, a 0x7BB8
	ld a,001h		;7bb6
pon_colores_1:
	srl c		;7bb8   ; fila donde empieza lo que se + filas que se ven: entre 2
	srl c		;7bba   ; fila donde empieza lo que se + filas que se ven: entre 2
	srl c		;7bbc   ; fila donde empieza lo que se + filas que se ven: entre 2
	add a,c			;7bbe   ; A + fila donde empieza lo que se + filas
	ld c,a			;7bbf
	ld de,(08c9fh)		;7bc0   ; el color de la figura
	ld d,e			;7bc4   ; el color de la figura, byte bajo, a D
	res 0,e		;7bc5   ; quita el bit 0 de E
pon_colores_2:
	push bc			;7bc7   ; guarda BC: el bucle lo gasta
	push hl			;7bc8   ; guarda HL: el bucle lo gasta
pon_colores_3:
	bit 0,d		;7bc9   ; bit 0 del color de la figura, byte bajo?
	jr z,pon_colores_4		;7bcb   ; no: adelante, a 0x7BD2
	ld a,(hl)			;7bcd   ; lee el byte que toca
	and 0f0h		;7bce   ; los colores del cuadro: solo los bits de 0xF0
	jr nz,pon_colores_5		;7bd0   ; no: adelante, a 0x7BD7
pon_colores_4:
	ld a,(hl)			;7bd2   ; lee el byte que toca
	and 00fh		;7bd3   ; los colores del cuadro: solo los bits de 0x0F
	or e			;7bd5   ; los colores del cuadro, junto con E
	ld (hl),a			;7bd6   ; lo guarda donde apunta HL
pon_colores_5:
	inc hl			;7bd7   ; HL al byte siguiente, para la proxima
	djnz pon_colores_3		;7bd8   ; repite desde 0x7BC9, B vueltas
	pop hl			;7bda   ; HL otra vez, como en 0x7BC8
	ld c,020h		;7bdb
	add hl,bc			;7bdd   ; HL + BC
	pop bc			;7bde   ; BC otra vez, como en 0x7BC7
	dec c			;7bdf
	jr nz,pon_colores_2		;7be0   ; no: atras, a 0x7BC7
	exx			;7be2   ; vuelve a los de antes
	ret			;7be3   ; fin de pon_colores
color_de_la_zona:		; Que color toca, segun la zona del nivel
	ld l,(ix+00bh)		;7be4   ; tipo
	ld h,000h		;7be7
	ld de,0646ah		;7be9   ; el color de cada tipo
	add hl,de			;7bec   ; HL + el color de cada tipo
	ld a,(hl)			;7bed   ; lee el byte que toca
	bit 1,a		;7bee   ; bit 1 del color de cada tipo?
	ret z			;7bf0   ; sale de color_de_la_zona si es cero
	push iy		;7bf1   ; guarda IY: hace falta para otra cosa (X)
	ld e,(ix+00eh)		;7bf3   ; X
	ld d,(ix+00fh)		;7bf6   ; X, byte alto
	ld bc,00003h		;7bf9
	ld iy,(073d9h)		;7bfc   ; las zonas de color
color_de_la_zona_1:
	ld l,(iy+000h)		;7c00   ; hasta que X llega la zona
	ld a,(iy+001h)		;7c03   ; hasta que X, byte alto
	or a			;7c06   ; hasta que X, byte alto: es cero?
	jr z,color_de_la_zona_3		;7c07   ; si: adelante, a 0x7C15
	ld h,a			;7c09   ; hasta que X, byte alto, a H
	sbc hl,de		;7c0a   ; HL - DE
	jr nc,color_de_la_zona_2		;7c0c   ; no: adelante, a 0x7C12: su color
	add iy,bc		;7c0e   ; IY + BC
	jr color_de_la_zona_1		;7c10   ; atras, a 0x7C00: hasta que X llega la zona
color_de_la_zona_2:
	ld a,(iy+002h)		;7c12   ; su color
color_de_la_zona_3:
	pop iy		;7c15   ; IY otra vez, como en 0x7BF1
	ret			;7c17   ; fin de color_de_la_zona

; ----------------------------------------------------------------------
; DATOS pintores: Las rutinas que pintan media celda, segun vaya la figura
;   0x7c18..0x7c48  (48 bytes)
DATA_pintores:
	defb 0a1h,07ch,0a0h,07ch,0b4h,07ch,0a0h,07ch,0c8h,07ch,0a0h,07ch,0e6h,07ch,0a0h,07ch	; 7c18  .|.|.|.|.|.|.|.|
	defb 015h,07dh,0a0h,07ch,005h,07dh,0a0h,07ch,04ch,07dh,0a0h,07ch,03ch,07dh,0a0h,07ch	; 7c28  .}.|.}.|L}.|<}.|
	defb 0a3h,07dh,089h,07dh,0abh,07dh,096h,07dh,0dbh,07dh,0b5h,07dh,0eah,07dh,0c7h,07dh	; 7c38  .}.}.}.}.}.}.}.}

; ======================================================================
; CODIGO 0x7c48..0x7fa2  (858 bytes)
; ======================================================================


elige_pintor:		; Que rutina pinta: del derecho o del reves, corrida o no
	call pon_colores		;7c48   ; pone el color de la figura en las losetas que toca
	exx			;7c4b   ; cambia al otro juego de registros: la figura va del reves
	ld a,(08c90h)		;7c4c   ; la figura va del reves
	rlca			;7c4f   ; los bits altos, abajo: la figura va del reves
	rlca			;7c50   ; los bits altos, abajo: la figura va del reves
	rlca			;7c51   ; los bits altos, abajo: la figura va del reves
	ld de,(08c9dh)		;7c52   ; el resto de la X, en medias losetas
	sla e		;7c56   ; x 2: el resto de la X, en medias losetas
	add a,e			;7c58   ; la figura va del reves + el resto de la X
	ld e,a			;7c59   ; la figura va del reves + el resto de la X, a E
	ld a,(08c9eh)		;7c5a   ; la figura va corrida media loseta
	or e			;7c5d   ; la figura va corrida media loseta, junto con la figura va del reves + el resto
	ld e,a			;7c5e   ; la figura va corrida media loseta, a E
	ld a,(08c92h)		;7c5f   ; la figura va sin mascara
	add a,e			;7c62   ; la figura va sin mascara + la figura va corrida media loseta
	ld de,(08ca0h)		;7c63   ; encima o con mascara
	add a,e			;7c67   ; la figura va sin mascara + la figura va + encima o con mascara, byte bajo
	ld e,a			;7c68   ; la figura va sin mascara + la + encima o con, a E
	ld d,000h		;7c69   ; D a cero: solo cuenta E
	sla e		;7c6b   ; x 2: encima o con mascara
	ld hl,07c18h		;7c6d   ; las rutinas que pintan media celda, segun vaya la figura
	add hl,de			;7c70   ; las rutinas que pintan media celda + DE
	ld a,(hl)			;7c71   ; lee las rutinas que pintan media celda, segun vaya la figura
	ld (07c8ch),a		;7c72   ; lo escribe dentro de la instruccion de 0x7C8B
	inc hl			;7c75   ; HL al byte siguiente de las rutinas que pintan media celda
	ld a,(hl)			;7c76   ; lee las rutinas que pintan media celda, segun vaya la figura
	ld (07c8dh),a		;7c77   ; lo escribe dentro de la instruccion de 0x7C8B
	exx			;7c7a   ; vuelve a los de antes: la figura que se pinta
	ld ix,08024h		;7c7b   ; la figura que se pinta
	ld a,(08c8fh)		;7c7f   ; filas que se ven
elige_pintor_1:
	ex af,af'			;7c82   ; guarda A en el otro juego
	push bc			;7c83   ; guarda BC mientras llama a la BIOS
	push hl			;7c84   ; guarda HL mientras llama a la BIOS
	push de			;7c85   ; guarda DE, que saldra en HL
	ld a,(08c8eh)		;7c86   ; columnas que se ven
	ld b,a			;7c89   ; columnas que se ven, a B
	ex de,hl			;7c8a   ; HL pasa a DE: columnas que se ven
	call 00000h		;7c8b   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;7c8e   ; HL, con lo que habia en DE
	ld de,00020h		;7c8f   ; 32: una fila del mapa mas abajo
	add hl,de			;7c92   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;7c93   ; HL pasa a DE, y al reves
	pop hl			;7c94   ; HL otra vez, como en 0x7C84
	pop bc			;7c95   ; BC otra vez, como en 0x7C83
	ld a,b			;7c96
	add a,l			;7c97
	ld l,a			;7c98
	jr nc,elige_pintor_2		;7c99   ; no: adelante, a 0x7C9C
	inc h			;7c9b
elige_pintor_2:
	ex af,af'			;7c9c   ; recupera el A guardado
	dec a			;7c9d   ; filas que se ven - 1
	jr nz,elige_pintor_1		;7c9e   ; no: atras, a 0x7C82: columnas que se ven
elige_pintor_3:
	ret			;7ca0   ; fin de elige_pintor
pinta_a:		; Media celda con mascara, del derecho
	ld a,(de)			;7ca1   ; lee el byte que toca
	and 00fh		;7ca2   ; A: solo los bits de 0x0F
	cpl			;7ca4
	rlca			;7ca5   ; A: gira a la izquierda
	rlca			;7ca6   ; A: gira a la izquierda
	rlca			;7ca7   ; A: gira a la izquierda
	rlca			;7ca8   ; A: gira a la izquierda
	and (hl)			;7ca9
	ld c,a			;7caa
	ld a,(de)			;7cab   ; lee el byte que toca
	and 0f0h		;7cac   ; A: solo los bits de 0xF0
	or c			;7cae
	ld (hl),a			;7caf   ; lo guarda donde apunta HL
	inc de			;7cb0   ; DE al byte siguiente, para la proxima
	djnz pinta_a2		;7cb1   ; repite desde 0x7BB4, B vueltas
	ret			;7cb3   ; fin de pinta_a
pinta_a2:		; La otra media
	ld a,(de)			;7cb4   ; lee el byte que toca
	and 00fh		;7cb5   ; A: solo los bits de 0x0F
	cpl			;7cb7
	and (hl)			;7cb8
	ld c,a			;7cb9
	ld a,(de)			;7cba   ; lee el byte que toca
	rlca			;7cbb   ; A: gira a la izquierda
	rlca			;7cbc   ; A: gira a la izquierda
	rlca			;7cbd   ; A: gira a la izquierda
	rlca			;7cbe   ; A: gira a la izquierda
	and 00fh		;7cbf   ; A: solo los bits de 0x0F
	or c			;7cc1
	ld (hl),a			;7cc2   ; lo guarda donde apunta HL
	inc de			;7cc3   ; DE al byte siguiente, para la proxima
	inc hl			;7cc4   ; HL al byte siguiente, para la proxima
	djnz pinta_a		;7cc5   ; repite desde 0x7CA1, B vueltas
	ret			;7cc7   ; fin de pinta_a2
pinta_b:		; Media celda con mascara, del reves
	ld a,(de)			;7cc8   ; lee el byte que toca
	ld (07cd1h),a		;7cc9   ; lo escribe dentro de la instruccion de 0x7CCF
	ld (07cddh),a		;7ccc   ; lo escribe dentro de la instruccion de 0x7CDB
	ld a,(ix+000h)		;7ccf   ; el byte, ya del reves
	and 00fh		;7cd2   ; el byte, ya del reves: solo los bits de 0x0F
	cpl			;7cd4
	rlca			;7cd5   ; el byte, ya del reves: gira a la izquierda
	rlca			;7cd6   ; el byte, ya del reves: gira a la izquierda
	rlca			;7cd7   ; el byte, ya del reves: gira a la izquierda
	rlca			;7cd8   ; el byte, ya del reves: gira a la izquierda
	and (hl)			;7cd9   ; el byte, ya del reves, solo lo comun con .
	ld c,a			;7cda   ; el byte, ya del reves, a C
	ld a,(ix+000h)		;7cdb   ; el byte, ya del reves
	and 0f0h		;7cde   ; el byte, ya del reves: solo los bits de 0xF0
	or c			;7ce0   ; el byte, ya del reves, junto con el byte, ya del reves
	ld (hl),a			;7ce1   ; lo guarda donde apunta HL: el byte, ya del reves
	dec de			;7ce2   ; DE, al byte de antes
	djnz pinta_b2		;7ce3   ; a la otra media celda; al acabar la fila, vuelve
	ret			;7ce5   ; fin de pinta_b
pinta_b2:		; La otra media
	ld a,(de)			;7ce6   ; lee el byte que toca
	ld (07cefh),a		;7ce7   ; lo escribe dentro de la instruccion de 0x7CED
	ld (07cf7h),a		;7cea   ; lo escribe dentro de la instruccion de 0x7CF5
	ld a,(ix+000h)		;7ced   ; el byte, ya del reves
	and 00fh		;7cf0   ; el byte, ya del reves: solo los bits de 0x0F
	cpl			;7cf2
	and (hl)			;7cf3   ; el byte, ya del reves, solo lo comun con .
	ld c,a			;7cf4   ; el byte, ya del reves, a C
	ld a,(ix+000h)		;7cf5   ; el byte, ya del reves
	rlca			;7cf8   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7cf9   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7cfa   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7cfb   ; los bits altos, abajo: el byte, ya del reves
	and 00fh		;7cfc   ; el byte, ya del reves: solo los bits de 0x0F
	or c			;7cfe   ; el byte, ya del reves, junto con el byte, ya del reves
	ld (hl),a			;7cff   ; lo guarda donde apunta HL
	dec de			;7d00   ; DE, al byte de antes
	inc hl			;7d01   ; HL al byte siguiente, para la proxima
	djnz pinta_b		;7d02   ; repite desde 0x7CC8, B vueltas: el byte, ya del reves
	ret			;7d04   ; fin de pinta_b2
pinta_c0:		; Empieza por la segunda media
	ld a,(hl)			;7d05   ; lee el byte que toca
	push hl			;7d06   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;7d07   ; HL, la fila de losetas siguiente
	or (hl)			;7d0a
	pop hl			;7d0b   ; HL otra vez, como en 0x7D06
	ld c,a			;7d0c
	rra			;7d0d   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;7d0e
	rla			;7d0f   ; A: a la izquierda, con el acarreo
	or c			;7d10
	cpl			;7d11
	ld c,a			;7d12
	jr pinta_c2		;7d13   ; la otra media
pinta_c:		; Media celda sin mascara, con un borde vacio alrededor
	ld a,(hl)			;7d15   ; lee el byte que toca
	push hl			;7d16   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;7d17   ; HL, la fila de losetas siguiente
	or (hl)			;7d1a
	pop hl			;7d1b   ; HL otra vez, como en 0x7D16
	ld c,a			;7d1c
	rra			;7d1d   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;7d1e
	rla			;7d1f   ; A: a la izquierda, con el acarreo
	or c			;7d20
	cpl			;7d21
	ld c,a			;7d22
	ld a,(de)			;7d23   ; lee el byte que toca
	and 0f0h		;7d24   ; A: solo los bits de 0xF0
	and c			;7d26
	or (hl)			;7d27
	ld (hl),a			;7d28   ; lo guarda donde apunta HL
	inc de			;7d29   ; DE al byte siguiente, para la proxima
	djnz pinta_c2		;7d2a   ; a la otra media celda; al acabar la fila, vuelve
	ret			;7d2c   ; fin de pinta_c
pinta_c2:		; La otra media
	ld a,(de)			;7d2d   ; lee el byte que toca
	rlca			;7d2e   ; A: gira a la izquierda
	rlca			;7d2f   ; A: gira a la izquierda
	rlca			;7d30   ; A: gira a la izquierda
	rlca			;7d31   ; A: gira a la izquierda
	and 00fh		;7d32   ; A: solo los bits de 0x0F
	and c			;7d34
	or (hl)			;7d35
	ld (hl),a			;7d36   ; lo guarda donde apunta HL
	inc de			;7d37   ; DE al byte siguiente, para la proxima
	inc hl			;7d38   ; HL al byte siguiente, para la proxima
	djnz pinta_c		;7d39   ; repite desde 0x7D15, B vueltas: HL, la fila de losetas siguiente
	ret			;7d3b   ; fin de pinta_c2
pinta_d0:		; Empieza por la segunda media
	ld a,(hl)			;7d3c   ; lee el byte que toca
	push hl			;7d3d   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;7d3e   ; HL, la fila de losetas siguiente
	or (hl)			;7d41
	pop hl			;7d42   ; HL otra vez, como en 0x7D3D
	ld c,a			;7d43
	rra			;7d44   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;7d45
	rla			;7d46   ; A: a la izquierda, con el acarreo
	or c			;7d47
	cpl			;7d48
	ld c,a			;7d49
	jr pinta_d2		;7d4a   ; la otra media
pinta_d:		; Lo mismo, del reves
	ld a,(de)			;7d4c   ; lee el byte que toca
	ld (07d60h),a		;7d4d   ; lo escribe dentro de la instruccion de 0x7D5E
	ld a,(hl)			;7d50   ; lee el byte que toca
	push hl			;7d51   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;7d52   ; HL, la fila de losetas siguiente
	or (hl)			;7d55
	pop hl			;7d56   ; HL otra vez, como en 0x7D51
	ld c,a			;7d57
	rra			;7d58   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;7d59
	rla			;7d5a   ; A: a la izquierda, con el acarreo
	or c			;7d5b
	cpl			;7d5c
	ld c,a			;7d5d
	ld a,(ix+000h)		;7d5e   ; el byte, ya del reves
	and 0f0h		;7d61   ; el byte, ya del reves: solo los bits de 0xF0
	and c			;7d63   ; el byte, ya del reves, solo lo comun con C
	or (hl)			;7d64   ; el byte, ya del reves, junto con .
	ld (hl),a			;7d65   ; lo guarda donde apunta HL
	dec de			;7d66   ; DE, al byte de antes
	djnz pinta_d2		;7d67   ; a la otra media celda; al acabar la fila, vuelve
	ret			;7d69   ; fin de pinta_d
pinta_d2:		; La otra media
	ld a,(de)			;7d6a   ; lee el byte que toca
	ld (07d70h),a		;7d6b   ; lo escribe dentro de la instruccion de 0x7D6E
	ld a,(ix+000h)		;7d6e   ; el byte, ya del reves
	rlca			;7d71   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7d72   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7d73   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7d74   ; los bits altos, abajo: el byte, ya del reves
	and 00fh		;7d75   ; el byte, ya del reves: solo los bits de 0x0F
	and c			;7d77   ; el byte, ya del reves, solo lo comun con C
	or (hl)			;7d78   ; el byte, ya del reves, junto con .
	ld (hl),a			;7d79   ; lo guarda donde apunta HL
	dec de			;7d7a   ; DE, al byte de antes
	inc hl			;7d7b   ; HL al byte siguiente, para la proxima
	djnz pinta_d		;7d7c   ; repite desde 0x7D4C, B vueltas: HL, la fila de losetas siguiente
	ret			;7d7e   ; fin de pinta_d2
linea_mas_abajo:		; HL, la fila de losetas siguiente
	push af			;7d7f   ; guarda A y banderas: hace falta para otra cosa
	ld a,l			;7d80
	add a,020h		;7d81   ; A + 0x20
	ld l,a			;7d83
	jr nc,linea_mas_abajo_1		;7d84   ; no: adelante, a 0x7D87
	inc h			;7d86
linea_mas_abajo_1:
	pop af			;7d87   ; A y banderas otra vez, como en 0x7D7F
	ret			;7d88   ; fin de linea_mas_abajo
pinta_e:		; Encima de lo que haya, corrida media celda
	ld a,(de)			;7d89   ; lee el byte que toca
	rlca			;7d8a   ; A: gira a la izquierda
	rlca			;7d8b   ; A: gira a la izquierda
	rlca			;7d8c   ; A: gira a la izquierda
	rlca			;7d8d   ; A: gira a la izquierda
	and 0f0h		;7d8e   ; A: solo los bits de 0xF0
	or (hl)			;7d90
	ld (hl),a			;7d91   ; lo guarda donde apunta HL
	inc de			;7d92   ; DE al byte siguiente, para la proxima
	djnz pinta_e2		;7d93   ; repite desde 0x7C96, B vueltas
	ret			;7d95   ; fin de pinta_e
pinta_e2:		; La otra media
	ld a,(de)			;7d96   ; lee el byte que toca
	rlca			;7d97   ; A: gira a la izquierda
	rlca			;7d98   ; A: gira a la izquierda
	rlca			;7d99   ; A: gira a la izquierda
	rlca			;7d9a   ; A: gira a la izquierda
	and 00fh		;7d9b   ; A: solo los bits de 0x0F
	or (hl)			;7d9d
	ld (hl),a			;7d9e   ; lo guarda donde apunta HL
	inc hl			;7d9f   ; HL al byte siguiente, para la proxima
	djnz pinta_e		;7da0   ; repite desde 0x7D89, B vueltas
	ret			;7da2   ; fin de pinta_e2
pinta_f:		; Encima de lo que haya
	ld a,(de)			;7da3   ; lee el byte que toca
	and 0f0h		;7da4   ; A: solo los bits de 0xF0
	or (hl)			;7da6
	ld (hl),a			;7da7   ; lo guarda donde apunta HL
	djnz pinta_f2		;7da8   ; repite desde 0x7CAB, B vueltas
	ret			;7daa   ; fin de pinta_f
pinta_f2:		; La otra media
	ld a,(de)			;7dab   ; lee el byte que toca
	and 00fh		;7dac   ; A: solo los bits de 0x0F
	or (hl)			;7dae
	ld (hl),a			;7daf   ; lo guarda donde apunta HL
	inc hl			;7db0   ; HL al byte siguiente, para la proxima
	inc de			;7db1   ; DE al byte siguiente, para la proxima
	djnz pinta_f		;7db2   ; repite desde 0x7DA3, B vueltas
	ret			;7db4   ; fin de pinta_f2
pinta_g:		; Encima, corrida y del reves
	ld a,(de)			;7db5   ; lee el byte que toca
	ld (07dbbh),a		;7db6   ; lo escribe dentro de la instruccion de 0x7DB9
	ld a,(ix+000h)		;7db9   ; el byte, ya del reves
	rlca			;7dbc   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7dbd   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7dbe   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7dbf   ; los bits altos, abajo: el byte, ya del reves
	and 0f0h		;7dc0   ; el byte, ya del reves: solo los bits de 0xF0
	or (hl)			;7dc2   ; el byte, ya del reves, junto con .
	ld (hl),a			;7dc3   ; lo guarda donde apunta HL
	djnz pinta_g2		;7dc4   ; repite desde 0x7CC7, B vueltas: el byte, ya del reves
	ret			;7dc6   ; fin de pinta_g
pinta_g2:		; La otra media
	ld a,(de)			;7dc7   ; lee el byte que toca
	ld (07dcdh),a		;7dc8   ; lo escribe dentro de la instruccion de 0x7DCB
	ld a,(ix+000h)		;7dcb   ; el byte, ya del reves
	rlca			;7dce   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7dcf   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7dd0   ; los bits altos, abajo: el byte, ya del reves
	rlca			;7dd1   ; los bits altos, abajo: el byte, ya del reves
	and 00fh		;7dd2   ; el byte, ya del reves: solo los bits de 0x0F
	or (hl)			;7dd4   ; el byte, ya del reves, junto con .
	ld (hl),a			;7dd5   ; lo guarda donde apunta HL
	dec de			;7dd6   ; DE, al byte de antes
	inc hl			;7dd7   ; HL al byte siguiente, para la proxima
	djnz pinta_g		;7dd8   ; repite desde 0x7DB5, B vueltas: el byte, ya del reves
	ret			;7dda   ; fin de pinta_g2
pinta_h:		; Encima, del reves
	ld a,(de)			;7ddb   ; lee el byte que toca
	ld (07de1h),a		;7ddc   ; lo escribe dentro de la instruccion de 0x7DDF
	ld a,(ix+000h)		;7ddf   ; el byte, ya del reves
	and 0f0h		;7de2   ; el byte, ya del reves: solo los bits de 0xF0
	or (hl)			;7de4   ; el byte, ya del reves, junto con .
	ld (hl),a			;7de5   ; lo guarda donde apunta HL: el byte, ya del reves
	dec de			;7de6   ; DE, al byte de antes
	djnz pinta_h2		;7de7   ; repite desde 0x7CEA, B vueltas: el byte, ya del reves
	ret			;7de9   ; fin de pinta_h
pinta_h2:		; La otra media
	ld a,(de)			;7dea   ; lee el byte que toca
	ld (07df0h),a		;7deb   ; lo escribe dentro de la instruccion de 0x7DEE
	ld a,(ix+000h)		;7dee   ; el byte, ya del reves
	and 00fh		;7df1   ; el byte, ya del reves: solo los bits de 0x0F
	or (hl)			;7df3   ; el byte, ya del reves, junto con .
	ld (hl),a			;7df4   ; lo guarda donde apunta HL: el byte, ya del reves
	inc hl			;7df5   ; HL al byte siguiente, para la proxima
	djnz pinta_h		;7df6   ; repite desde 0x7DDB, B vueltas: el byte, ya del reves
	ret			;7df8   ; fin de pinta_h2
sitio_de_la_figura:		; Su X y su Y en el cuadro
	ld l,(ix+00ch)		;7df9   ; Y
	ld h,(ix+00dh)		;7dfc   ; Y, byte alto
	ld (08c95h),hl		;7dff   ; guarda Y de la figura, o fila del mapa donde se monta
x_en_cuartos:		; La X, de cuatro en cuatro puntos
	ld l,(ix+00eh)		;7e02   ; X
	ld h,(ix+00fh)		;7e05   ; X, byte alto
	bit 7,h		;7e08   ; bit 7 de X, byte alto?
	jr z,x_en_cuartos_1		;7e0a   ; no: adelante, a 0x7E0F: X de la figura
	inc hl			;7e0c   ; HL al byte siguiente, para la proxima
	inc hl			;7e0d   ; HL al byte siguiente, para la proxima
	inc hl			;7e0e   ; HL al byte siguiente, para la proxima
x_en_cuartos_1:
	sra h		;7e0f   ; X, byte alto: entre 2, con signo
	rr l		;7e11   ; X: a la derecha, con el acarreo
	sra h		;7e13   ; X, byte alto: entre 2, con signo
	rr l		;7e15   ; X: a la derecha, con el acarreo
	ld (08c93h),hl		;7e17   ; guarda X de la figura, o columna del mapa donde se monta
	ret			;7e1a   ; fin de x_en_cuartos
vuelca_cuadro:		; Lleva a la VRAM los dibujos y los colores
	exx			;7e1b   ; cambia al otro juego de registros: donde van los colores en la VRAM
	ld de,(080a8h)		;7e1c   ; donde van los colores en la VRAM
	ld hl,09128h		;7e20   ; los colores del cuadro
	exx			;7e23   ; vuelve a los de antes: donde se monta el cuadro
	ld hl,(080a6h)		;7e24   ; donde se monta el cuadro
	ld de,(080a4h)		;7e27   ; donde va el cuadro en la VRAM
	ld a,(073e7h)		;7e2b   ; alto del cuadro, en losetas
	ld b,a			;7e2e   ; alto del cuadro, en losetas, a B
vuelca_cuadro_1:
	push bc			;7e2f   ; guarda BC: el bucle lo gasta
	push hl			;7e30   ; guarda HL: el bucle lo gasta
	di			;7e31   ; sin interrupciones mientras: al VDP
	ld a,e			;7e32   ; la direccion de la VRAM, byte bajo
	out (099h),a		;7e33   ; al VDP
	ld a,d			;7e35   ; la direccion de la VRAM, byte alto
	and 03fh		;7e36   ; solo 14 bits de direccion
	or 040h		;7e38   ; bit 6: es para escribir
	out (099h),a		;7e3a   ; al VDP
	ld a,(073e8h)		;7e3c   ; ancho del cuadro, en losetas
	ld bc,00020h		;7e3f   ; 32: una fila del mapa mas abajo
vuelca_cuadro_2:
	ex af,af'			;7e42   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;7e43   ; lee donde se monta el cuadro
	out (098h),a		;7e44   ; a la VRAM
	add hl,bc			;7e46   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e47   ; lee donde se monta el cuadro
	out (098h),a		;7e48   ; a la VRAM
	add hl,bc			;7e4a   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e4b   ; lee donde se monta el cuadro
	out (098h),a		;7e4c   ; a la VRAM
	add hl,bc			;7e4e   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e4f   ; lee donde se monta el cuadro
	out (098h),a		;7e50   ; a la VRAM
	add hl,bc			;7e52   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e53   ; lee donde se monta el cuadro
	out (098h),a		;7e54   ; a la VRAM
	add hl,bc			;7e56   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e57   ; lee donde se monta el cuadro
	out (098h),a		;7e58   ; a la VRAM
	add hl,bc			;7e5a   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e5b   ; lee donde se monta el cuadro
	out (098h),a		;7e5c   ; a la VRAM
	add hl,bc			;7e5e   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e5f   ; lee donde se monta el cuadro
	out (098h),a		;7e60   ; a la VRAM
	add hl,bc			;7e62   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	dec h			;7e63   ; donde se monta el cuadro, byte alto - 1
	inc l			;7e64   ; donde se monta el cuadro, byte bajo + 1
	ex af,af'			;7e65   ; recupera el A guardado
	dec a			;7e66   ; ancho del cuadro, en losetas - 1
	jr nz,vuelca_cuadro_2		;7e67   ; no: atras, a 0x7E42: a la VRAM
	exx			;7e69   ; cambia al otro juego de registros: al VDP
	ld a,e			;7e6a   ; la direccion de la VRAM, byte bajo
	out (099h),a		;7e6b   ; al VDP
	ld a,d			;7e6d   ; la direccion de la VRAM, byte alto
	and 03fh		;7e6e   ; solo 14 bits de direccion
	or 040h		;7e70   ; bit 6: es para escribir
	out (099h),a		;7e72   ; al VDP
	ld bc,(073e8h)		;7e74   ; ancho del cuadro, en losetas
	push hl			;7e78   ; guarda HL: el bucle lo gasta
vuelca_cuadro_3:
	ld b,008h		;7e79   ; 8 vueltas
	ld a,(hl)			;7e7b   ; lee el byte que toca: a la VRAM
vuelca_cuadro_4:
	out (098h),a		;7e7c   ; a la VRAM
	djnz vuelca_cuadro_4		;7e7e   ; repite desde 0x7E7C, 8 vueltas: a la VRAM
	inc hl			;7e80   ; HL al byte siguiente, para la proxima
	dec c			;7e81
	jr nz,vuelca_cuadro_3		;7e82   ; no: atras, a 0x7E79: 8 vueltas
	pop hl			;7e84   ; HL otra vez, como en 0x7E78
	ld c,020h		;7e85
	add hl,bc			;7e87   ; HL + BC
	inc d			;7e88   ; donde va el cuadro en la VRAM, byte alto + 1
	exx			;7e89   ; vuelve a los de antes
	ei			;7e8a   ; vuelven las interrupciones, y con ellas la musica
	pop hl			;7e8b   ; HL otra vez, como en 0x7E30
	inc h			;7e8c
	inc d			;7e8d   ; donde va el cuadro en la VRAM, byte alto + 1
	pop bc			;7e8e   ; BC otra vez, como en 0x7E2F
	djnz vuelca_cuadro_1		;7e8f   ; repite desde 0x7E2F, B vueltas: al VDP
	ret			;7e91   ; fin de vuelca_cuadro
dir_vram_ventana:		; Suma la esquina de la ventana; nadie la llama
	ld a,(073e9h)		;7e92   ; columna de la esquina
	add a,c			;7e95   ; columna de la esquina + C
	ld c,a			;7e96
	ld a,(073eah)		;7e97   ; fila de la esquina
	add a,b			;7e9a   ; fila de la esquina + B
	ld b,a			;7e9b
dir_vram:		; DE, la direccion de B y C en la pantalla
	xor a			;7e9c   ; A a cero, para el resto de la X, en medias losetas
	srl c		;7e9d   ; C: entre 2
	adc a,000h		;7e9f   ; A + 0, con el acarreo
	ld (08c9dh),a		;7ea1   ; guarda el resto de la X, en medias losetas
	ld a,b			;7ea4   ; fila de la ventana en la + + + fila de la ventana, a A
	and 007h		;7ea5   ; fila de la ventana en la + + + fila de la ventana: solo los bits de 7
	sla c		;7ea7   ; C: x 2
	sla c		;7ea9   ; C: x 2
	sla c		;7eab   ; C: x 2
	add a,c			;7ead   ; fila de la ventana en la + + + fila de + C
	ld e,a			;7eae
	ld a,b			;7eaf   ; fila de la ventana en la + + + fila de la ventana, a A
	rra			;7eb0   ; fila de la ventana en la + + + fila de la ventana: a la derecha: el bit 0 sale al acarreo
	rra			;7eb1   ; fila de la ventana en la + + + fila de la ventana: a la derecha: el bit 0 sale al acarreo
	rra			;7eb2   ; fila de la ventana en la + + + fila de la ventana: a la derecha: el bit 0 sale al acarreo
	and 01fh		;7eb3   ; fila de la ventana en la + + + fila de la ventana: solo los bits de 0x1F
	ld d,a			;7eb5   ; fila de la ventana en la + + + fila de la ventana, a D
	ret			;7eb6   ; fin de dir_vram
dir_cuadro:		; DE, la direccion de B y C en el cuadro
	xor a			;7eb7   ; A a cero, para el resto de la X, en medias losetas
	ld e,a			;7eb8
	srl c		;7eb9   ; C: entre 2
	adc a,000h		;7ebb   ; A + 0, con el acarreo
	ld (08c9dh),a		;7ebd   ; guarda el resto de la X, en medias losetas
	ld a,b			;7ec0
	srl a		;7ec1   ; A: entre 2
	rr e		;7ec3   ; E: a la derecha, con el acarreo
	srl a		;7ec5   ; A: entre 2
	rr e		;7ec7   ; E: a la derecha, con el acarreo
	srl a		;7ec9   ; A: entre 2
	rr e		;7ecb   ; E: a la derecha, con el acarreo
	add a,0a0h		;7ecd   ; A + 0xA0
	ld d,a			;7ecf
	ld a,c			;7ed0
	add a,e			;7ed1
	ld e,a			;7ed2
	ret			;7ed3   ; fin de dir_cuadro
se_ve:		; Acarreo si no se ve
	call se_ve_a_lo_ancho		;7ed4   ; acarreo si no se ve a lo ancho
	ret c			;7ed7   ; sale de se_ve si se_ve_a_lo_ancho vuelve con C
	jp se_ve_a_lo_alto		;7ed8   ; acarreo si no se ve a lo alto
se_ve_a_lo_ancho:		; Acarreo si no se ve a lo ancho
	ld hl,(08c93h)		;7edb   ; X de la figura, o columna del mapa donde se monta
	ld de,(08c80h)		;7ede   ; X de la ventana, en losetas
	sla e		;7ee2   ; x 2: X de la ventana, en losetas
	rl d		;7ee4   ; X de la ventana, en losetas, byte alto: a la izquierda, con el acarreo
	xor a			;7ee6   ; A a cero, y sin acarreo
	sbc hl,de		;7ee7   ; X de la figura - X de la ventana, en losetas
	jp p,se_ve_a_lo_ancho_1		;7ee9   ; si es positivo, por el otro lado
	ld de,(08c8bh)		;7eec   ; ancho de la pieza o la figura
	ld d,a			;7ef0
	add hl,de			;7ef1   ; X de la figura + DE
	ccf			;7ef2   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;7ef3   ; sale de se_ve_a_lo_ancho si hay acarreo
	ld a,l			;7ef4   ; X de la figura, a A
	or a			;7ef5   ; X de la figura: es cero?
	scf			;7ef6   ; acarreo: se_ve_a_lo_ancho dice que no
	ret z			;7ef7   ; sale de se_ve_a_lo_ancho si es cero
	ld e,000h		;7ef8
	jr se_ve_a_lo_ancho_2		;7efa   ; adelante, a 0x7F0E: columnas que se ven
se_ve_a_lo_ancho_1:
	ex de,hl			;7efc   ; HL pasa a DE: X de la figura
	ld hl,(073edh)		;7efd   ; ancho de la ventana, en medias losetas
	sbc hl,de		;7f00   ; ancho de la ventana, en medias losetas - X de la figura
	ret c			;7f02   ; sale de se_ve_a_lo_ancho si hay acarreo: ancho de la ventana, en medias losetas
	scf			;7f03   ; acarreo: se_ve_a_lo_ancho dice que no
	ret z			;7f04   ; sale de se_ve_a_lo_ancho si es cero
	ld a,l			;7f05   ; ancho de la ventana, en medias losetas, byte bajo, a A
	ld bc,(08c8bh)		;7f06   ; ancho de la pieza o la figura
	cp c			;7f0a   ; ancho de la ventana, contra ancho de la pieza o la figura, byte bajo
	jr c,se_ve_a_lo_ancho_2		;7f0b   ; si: adelante, a 0x7F0E: columnas que se ven
	ld a,c			;7f0d   ; ancho de la pieza o la figura, byte bajo, a A
se_ve_a_lo_ancho_2:
	ld (08c8eh),a		;7f0e   ; guarda columnas que se ven
	ld a,e			;7f11   ; X de la figura, a A
	ld (08c8ch),a		;7f12   ; guarda columna donde empieza lo que se ve
	or a			;7f15   ; sin acarreo; Z si A es cero
	ret			;7f16   ; fin de se_ve_a_lo_ancho
se_ve_a_lo_alto:		; Acarreo si no se ve a lo alto
	ld hl,(08c82h)		;7f17   ; Y de la ventana, en losetas
	add hl,hl			;7f1a   ; x 8: Y de la ventana, en losetas
	add hl,hl			;7f1b   ; x 8: Y de la ventana, en losetas
	add hl,hl			;7f1c   ; x 8: Y de la ventana, en losetas
	ld de,(08c95h)		;7f1d   ; Y de la figura, o fila del mapa donde se monta
	ex de,hl			;7f21   ; HL pasa a DE: Y de la ventana, en losetas
	xor a			;7f22   ; A a cero, y sin acarreo
	sbc hl,de		;7f23   ; Y de la figura - Y de la ventana, en losetas
	jp p,se_ve_a_lo_alto_1		;7f25   ; si es positivo, por el otro lado
	ld de,(08c8ah)		;7f28   ; alto de la pieza o la figura
	ld d,a			;7f2c
	add hl,de			;7f2d   ; Y de la figura + DE
	ccf			;7f2e   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;7f2f   ; sale de se_ve_a_lo_alto si hay acarreo
	ld a,l			;7f30   ; Y de la figura, a A
	or a			;7f31   ; Y de la figura: es cero?
	scf			;7f32   ; acarreo: se_ve_a_lo_alto dice que no
	ret z			;7f33   ; sale de se_ve_a_lo_alto si es cero
	ld e,000h		;7f34
	jr se_ve_a_lo_alto_2		;7f36   ; adelante, a 0x7F4A: filas que se ven
se_ve_a_lo_alto_1:
	ex de,hl			;7f38   ; HL pasa a DE, y al reves
	ld hl,(073ebh)		;7f39   ; alto de la ventana, en puntos
	sbc hl,de		;7f3c   ; alto de la ventana, en puntos - Y de la figura
	ret c			;7f3e   ; sale de se_ve_a_lo_alto si hay acarreo: alto de la ventana, en puntos
	scf			;7f3f   ; acarreo: se_ve_a_lo_alto dice que no
	ret z			;7f40   ; sale de se_ve_a_lo_alto si es cero
	ld a,l			;7f41   ; alto de la ventana, en puntos, byte bajo, a A
	ld bc,(08c8ah)		;7f42   ; alto de la pieza o la figura
	cp c			;7f46   ; alto de la ventana, en puntos, byte bajo, contra alto de la pieza o la figura, byte bajo
	jr c,se_ve_a_lo_alto_2		;7f47   ; si: adelante, a 0x7F4A: filas que se ven
	ld a,c			;7f49   ; alto de la pieza o la figura, byte bajo, a A
se_ve_a_lo_alto_2:
	ld (08c8fh),a		;7f4a   ; guarda filas que se ven
	ld a,e			;7f4d   ; Y de la figura, a A
	ld (08c8dh),a		;7f4e   ; guarda fila donde empieza lo que se ve
	or a			;7f51   ; sin acarreo; Z si A es cero
	ret			;7f52   ; fin de se_ve_a_lo_alto
prepara_cuadro:		; Las direcciones del cuadro y las rutinas de borrar
	call sitio_del_cuadro		;7f53   ; DE, donde se monta el cuadro
	ld (080a6h),de		;7f56   ; guarda donde se monta el cuadro
	call sitio_en_vram		;7f5a   ; DE, donde va en la VRAM
	ld (080a4h),de		;7f5d   ; guarda donde va el cuadro en la VRAM
	ld hl,02000h		;7f61   ; 0x2000: a lo que se suma
	add hl,de			;7f64   ; 0x2000: a lo que se suma + DE
	ld (080a8h),hl		;7f65   ; guarda donde van los colores en la VRAM
	call sitio_del_cuadro		;7f68   ; DE, donde se monta el cuadro
	ld (080a6h),de		;7f6b   ; guarda donde se monta el cuadro
	call sitio_en_vram		;7f6f   ; DE, donde va en la VRAM
	ld (080a4h),de		;7f72   ; guarda donde va el cuadro en la VRAM
	ld hl,02000h		;7f76   ; 0x2000: a lo que se suma
	add hl,de			;7f79   ; 0x2000: a lo que se suma + DE
	ld (080a8h),hl		;7f7a   ; guarda donde van los colores en la VRAM
	ld hl,080f5h		;7f7d   ; repite el push de tantas veces como haga falta
	ld de,080f6h		;7f80
	ld bc,(073e8h)		;7f83   ; ancho del cuadro, en losetas
	ld b,000h		;7f87
	srl c		;7f89   ; entre 2: ancho del cuadro, en losetas
	dec c			;7f8b
	ldir		;7f8c   ; copia BC bytes de HL a DE
	ld hl,08110h		;7f8e   ; y detras, el final de la rutina
	ld bc,00006h		;7f91   ; 6 bytes
	ldir		;7f94   ; copia y detras, el final de la rutina
trozo_que_se_repite:		; Copia ocho bytes de la loseta vacia
	ld bc,00008h		;7f96   ; 8 bytes
	ld hl,(073d5h)		;7f99   ; los dibujos de las losetas
	ld de,080aah		;7f9c   ; la loseta vacia, linea 0
	ldir		;7f9f   ; copia los dibujos de las losetas en: la loseta vacia, linea 0
	ret			;7fa1   ; fin de trozo_que_se_repite

; ----------------------------------------------------------------------
; DATOS sueltos: Dos ret a los que no llega nadie
;   0x7fa2..0x7fa4  (2 bytes)
DATA_sueltos:
	defb 0c9h,0c9h	; 7fa2

; ----------------------------------------------------------------------
; DATOS tabla_del_reves: Cada byte de una figura, del reves
;   0x7fa4..0x80a4  (256 bytes)
DATA_tabla_del_reves:
	defb 010h,018h,014h,01ch,012h,01ah,016h,01eh,011h,019h,015h,01dh,013h,01bh,017h,01fh	; 7fa4  ................
	defb 090h,098h,094h,09ch,092h,09ah,096h,09eh,091h,099h,095h,09dh,093h,09bh,097h,09fh	; 7fb4  ................
	defb 050h,058h,054h,05ch,052h,05ah,056h,05eh,051h,059h,055h,05dh,053h,05bh,057h,05fh	; 7fc4  PXT\RZV^QYU]S[W_
	defb 0d0h,0d8h,0d4h,0dch,0d2h,0dah,0d6h,0deh,0d1h,0d9h,0d5h,0ddh,0d3h,0dbh,0d7h,0dfh	; 7fd4  ................
	defb 030h,038h,034h,03ch,032h,03ah,036h,03eh,031h,039h,035h,03dh,033h,03bh,037h,03fh	; 7fe4  084<2:6>195=3;7?
	defb 0b0h,0b8h,0b4h,0bch,0b2h,0bah,0b6h,0beh,0b1h,0b9h,0b5h,0bdh,0b3h,0bbh,0b7h,0bfh	; 7ff4  ................
	defb 070h,078h,074h,07ch,072h,07ah,076h,07eh,071h,079h,075h,07dh,073h,07bh,077h,07fh	; 8004  pxt|rzv~qyu}s{w.
	defb 0f0h,0f8h,0f4h,0fch,0f2h,0fah,0f6h,0feh,0f1h,0f9h,0f5h,0fdh,0f3h,0fbh,0f7h,0ffh	; 8014  ................
	defb 000h,008h,004h,00ch,002h,00ah,006h,00eh,001h,009h,005h,00dh,003h,00bh,007h,00fh	; 8024  ................
	defb 080h,088h,084h,08ch,082h,08ah,086h,08eh,081h,089h,085h,08dh,083h,08bh,087h,08fh	; 8034  ................
	defb 040h,048h,044h,04ch,042h,04ah,046h,04eh,041h,049h,045h,04dh,043h,04bh,047h,04fh	; 8044  @HDLBJFNAIEMCKGO
	defb 0c0h,0c8h,0c4h,0cch,0c2h,0cah,0c6h,0ceh,0c1h,0c9h,0c5h,0cdh,0c3h,0cbh,0c7h,0cfh	; 8054  ................
	defb 020h,028h,024h,02ch,022h,02ah,026h,02eh,021h,029h,025h,02dh,023h,02bh,027h,02fh	; 8064   ($,"*&.!)%-#+'/
	defb 0a0h,0a8h,0a4h,0ach,0a2h,0aah,0a6h,0aeh,0a1h,0a9h,0a5h,0adh,0a3h,0abh,0a7h,0afh	; 8074  ................
	defb 060h,068h,064h,06ch,062h,06ah,066h,06eh,061h,069h,065h,06dh,063h,06bh,067h,06fh	; 8084  `hdlbjfnaiemckgo
	defb 0e0h,0e8h,0e4h,0ech,0e2h,0eah,0e6h,0eeh,0e1h,0e9h,0e5h,0edh,0e3h,0ebh,0e7h,0efh	; 8094  ................

; ----------------------------------------------------------------------
; DATOS montaje: Donde se monta el cuadro, y la lista de pintar
;   0x80a4..0x80ef  (75 bytes)
DATA_montaje:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh	; 80a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80e4  ...........

; ======================================================================
; CODIGO 0x80ef..0x8116  (39 bytes)
; ======================================================================


borra_linea:		; Una linea del cuadro, de dos en dos bytes, con la pila
	di			;80ef   ; sin interrupciones mientras: la pila, para volver a ponerla
	ld (08c99h),sp		;80f0   ; guarda la pila, para volver a ponerla
	ld sp,hl			;80f4
	push de			;80f5   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;80f6   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;80f7   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;80f8   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;80f9   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;80fa   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;80fb   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;80fc   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;80fd   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;80fe   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;80ff   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8100   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8101   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8102   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8103   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8104   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8105   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8106   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8107   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8108   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;8109   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;810a   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;810b   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;810c   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;810d   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;810e   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	rst 38h			;810f   ; dos bytes mas: en la cinta es 0xFF, y el juego pone aqui push de
	ld sp,(08c99h)		;8110   ; la pila, para volver a ponerla
	ei			;8114   ; vuelven las interrupciones, y con ellas la musica
	ret			;8115   ; fin de borra_linea

; ----------------------------------------------------------------------
; DATOS musica_a: La musica del titulo, canal A
;   0x8116..0x8213  (253 bytes)
DATA_musica_a:
	defb 086h,000h,08eh,028h,040h,083h,090h,001h,098h,083h,002h,07eh,080h,001h,090h,001h	; 8116  ...(@......~....
	defb 03fh,083h,08eh,006h,098h,083h,000h,0a0h,03ch,000h,086h,009h,08eh,002h,098h,083h	; 8126  ?.......<.......
	defb 090h,001h,03fh,083h,098h,004h,000h,086h,00ch,000h,000h,0a0h,00ch,000h,000h,086h	; 8136  ..?.............
	defb 00ch,000h,098h,002h,000h,06ah,00ch,000h,09ah,000h,078h,006h,000h,000h,086h,00ch	; 8146  .....j....x.....
	defb 000h,098h,002h,000h,078h,00ch,000h,09ah,000h,078h,006h,000h,000h,086h,00ch,000h	; 8156  ....x....x......
	defb 000h,078h,00ch,000h,098h,002h,000h,06ah,00ch,000h,09ah,000h,078h,006h,000h,000h	; 8166  .x.....j....x...
	defb 086h,00ch,000h,098h,002h,000h,0a0h,00ch,000h,09ah,000h,0a0h,006h,000h,000h,0b2h	; 8176  ................
	defb 00ch,000h,000h,0a0h,00ch,000h,098h,002h,000h,06ah,00ch,000h,09ah,000h,078h,006h	; 8186  .........j....x.
	defb 000h,000h,086h,00ch,000h,098h,002h,000h,078h,00ch,000h,09ah,000h,078h,006h,000h	; 8196  ........x....x..
	defb 000h,086h,00ch,000h,000h,078h,00ch,000h,098h,002h,000h,06ah,00ch,000h,09ah,000h	; 81a6  .....x.....j....
	defb 05ah,006h,000h,000h,054h,00ch,000h,09ch,0c5h,081h,000h,050h,012h,000h,09ah,08eh	; 81b6  Z...T......P....
	defb 00ah,098h,083h,000h,050h,066h,000h,086h,000h,08eh,001h,03fh,083h,000h,000h,0f0h	; 81c6  ....Pf.....?....
	defb 000h,090h,001h,042h,083h,086h,007h,098h,002h,098h,002h,000h,086h,018h,000h,000h	; 81d6  ...B............
	defb 0a0h,012h,000h,000h,0b2h,02ah,000h,000h,0a0h,00ch,000h,000h,086h,018h,000h,000h	; 81e6  .....*..........
	defb 078h,012h,000h,09ch,001h,082h,000h,08eh,036h,000h,09ah,000h,06ah,036h,000h,09ah	; 81f6  x.......6...j6..
	defb 086h,000h,090h,001h,03fh,083h,000h,000h,0bch,001h,092h,030h,081h	; 8206  ....?......0.

; ----------------------------------------------------------------------
; DATOS musica_c: La del canal C
;   0x8213..0x8302  (239 bytes)
DATA_musica_c:
	defb 086h,000h,090h,001h,098h,083h,08eh,028h,040h,083h,001h,0aah,080h,001h,090h,001h	; 8213  .......(@.......
	defb 03fh,083h,08eh,006h,098h,083h,000h,06ah,03ch,000h,086h,009h,08eh,002h,098h,083h	; 8223  ?......j<.......
	defb 090h,001h,03fh,083h,098h,004h,000h,048h,00ch,000h,000h,054h,00ch,000h,000h,048h	; 8233  ..?....H...T...H
	defb 00ch,000h,098h,002h,000h,038h,00ch,000h,09ah,000h,040h,006h,000h,000h,048h,00ch	; 8243  .....8....@...H.
	defb 000h,098h,002h,000h,040h,00ch,000h,09ah,000h,040h,006h,000h,000h,048h,00ch,000h	; 8253  ....@....@...H..
	defb 000h,040h,00ch,000h,098h,002h,000h,038h,00ch,000h,09ah,000h,040h,006h,000h,000h	; 8263  .@.....8....@...
	defb 048h,00ch,000h,098h,002h,000h,054h,00ch,000h,09ah,000h,054h,006h,000h,000h,05eh	; 8273  H.....T....T...^
	defb 00ch,000h,000h,054h,00ch,000h,098h,002h,000h,038h,00ch,000h,09ah,000h,040h,006h	; 8283  ...T.....8....@.
	defb 000h,000h,048h,00ch,000h,098h,002h,000h,040h,00ch,000h,09ah,000h,040h,006h,000h	; 8293  ..H.....@....@..
	defb 000h,048h,00ch,000h,000h,040h,00ch,000h,098h,002h,000h,038h,00ch,000h,09ah,000h	; 82a3  .H...@.....8....
	defb 030h,006h,000h,000h,02ch,00ch,000h,09ch,0c2h,082h,000h,02ah,012h,000h,09ah,08eh	; 82b3  0...,......*....
	defb 00ah,098h,083h,000h,02ah,066h,000h,086h,000h,090h,001h,03fh,083h,000h,000h,0f0h	; 82c3  ....*f.....?....
	defb 000h,086h,007h,098h,002h,000h,0d4h,02ah,000h,000h,0eeh,036h,000h,001h,00ch,02ah	; 82d3  .......*...6...*
	defb 000h,001h,01ch,036h,000h,001h,03eh,02ah,000h,001h,01ch,036h,000h,001h,00ch,02ah	; 82e3  ...6..>*...6...*
	defb 000h,000h,0d4h,036h,000h,09ah,086h,0fch,000h,000h,0bch,001h,092h,02dh,082h	; 82f3  ...6.........-.

; ----------------------------------------------------------------------
; DATOS musica_b: La del canal B
;   0x8302..0x833e  (60 bytes)
DATA_musica_b:
	defb 086h,009h,08ch,003h,08eh,001h,098h,083h,004h,0fch,00ch,000h,098h,002h,004h,0fch	; 8302  ................
	defb 006h,000h,09ah,08eh,002h,098h,083h,088h,000h,000h,012h,000h,08ah,08eh,001h,098h	; 8312  ................
	defb 083h,098h,002h,004h,0fch,00ch,000h,09ah,004h,0fch,006h,000h,088h,000h,000h,00ch	; 8322  ................
	defb 000h,098h,002h,000h,000h,006h,000h,09ah,08ah,092h,002h,083h	; 8332  ............

; ----------------------------------------------------------------------
; DATOS silencio: Una partitura callada
;   0x833e..0x8345  (7 bytes)
DATA_silencio:
	defb 080h,081h,001h,080h,001h,0ffh,080h	; 833e

; ----------------------------------------------------------------------
; DATOS efectos: Los efectos de sonido
;   0x8345..0x83f9  (180 bytes)
DATA_efectos:
	defb 086h,008h,08eh,001h,054h,083h,08ch,008h,088h,000h,000h,014h,000h,08ah,080h,001h	; 8345  ....T...........
	defb 001h,001h,0feh,0feh,0feh,0feh,0feh,0feh,0fdh,081h,086h,009h,08ch,008h,088h,000h	; 8355  ................
	defb 000h,003h,000h,08ah,080h,086h,000h,08eh,001h,079h,083h,090h,002h,07ch,083h,000h	; 8365  .........y...|..
	defb 020h,014h,000h,080h,00fh,0f1h,080h,014h,0f0h,080h,08eh,001h,09ah,083h,086h,000h	; 8375   ...............
	defb 08ch,000h,088h,000h,000h,014h,000h,08eh,003h,098h,083h,086h,00bh,000h,000h,032h	; 8385  ...............2
	defb 000h,08ah,080h,0ffh,080h,001h,080h,086h,009h,090h,002h,0b7h,083h,001h,07ch,00ch	; 8395  ..............|.
	defb 000h,001h,092h,00ch,000h,001h,0aah,00ch,000h,001h,0c2h,00ch,000h,001h,0deh,00ch	; 83a5  ................
	defb 000h,080h,002h,080h,086h,00bh,08ch,01fh,088h,000h,000h,003h,000h,08ah,080h,086h	; 83b5  ................
	defb 000h,08ch,01eh,08eh,001h,0d2h,083h,088h,000h,000h,00eh,000h,080h,002h,080h,086h	; 83c5  ................
	defb 008h,08eh,003h,0e3h,083h,08ch,01eh,088h,000h,000h,02dh,000h,08ah,080h,001h,001h	; 83d5  ..........-.....
	defb 001h,0feh,0feh,0feh,0feh,0feh,0feh,0fdh,081h,086h,00ah,08eh,002h,098h,083h,000h	; 83e5  ................
	defb 048h,00ch,000h,080h	; 83f5

; ----------------------------------------------------------------------
; DATOS ordenes: Las rutinas de las quince ordenes de la partitura
;   0x83f9..0x8417  (30 bytes)
DATA_ordenes:
	defb 0efh,087h,066h,086h,076h,086h,0c9h,087h,0ach,087h,0d2h,087h,0c2h,086h,0cdh,086h	; 83f9  ..f.v...........
	defb 0e0h,086h,0f3h,086h,015h,087h,03ah,087h,071h,087h,07eh,087h,0ffh,086h	; 8409  ......:.q.~...

; ----------------------------------------------------------------------
; DATOS envolvente_quieta: Una envolvente que no mueve nada
;   0x8417..0x8418  (1 bytes)
DATA_envolvente_quieta:
	defb 080h	; 8417

; ======================================================================
; CODIGO 0x8418..0x88d7  (1215 bytes)
; ======================================================================


pon_musica:		; HL, DE y BC, las tres partituras
	di			;8418   ; sin interrupciones mientras: el canal A de la musica
	push hl			;8419   ; guarda HL: el bucle lo gasta
	push de			;841a   ; guarda DE: el bucle lo gasta
	push bc			;841b   ; guarda BC: el bucle lo gasta
	ld hl,08cc1h		;841c   ; el canal A de la musica
	ld (hl),000h		;841f   ; 0, en el canal A de la musica
	ld de,08cc2h		;8421   ; el canal A, desde el segundo byte
	ld bc,0004eh		;8424   ; 78 bytes
	ldir		;8427   ; copia el canal A de la musica en: el canal A, desde el segundo byte
	ld a,038h		;8429   ; tonos en los tres canales, sin ruido
	ld (08d10h),a		;842b   ; guarda la mezcla del PSG
	pop bc			;842e   ; BC otra vez, como en 0x841B
	pop de			;842f   ; DE otra vez: la partitura HL en el canal A
	pop hl			;8430   ; HL otra vez: la partitura HL en el canal A
	xor a			;8431   ; A a cero, para la partitura HL en el canal A
	push af			;8432   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;8433   ; la partitura HL en el canal A
	pop af			;8436   ; A y banderas otra vez, como en 0x8432
	push bc			;8437   ; BC pasa a BC
	pop bc			;8438   ; y ya esta en BC
	push de			;8439   ; DE pasa a HL
	pop hl			;843a   ; y ya esta en HL
	ld a,001h		;843b   ; en que canal: 1
	push af			;843d   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;843e   ; la partitura HL en el canal A
	pop af			;8441   ; A y banderas otra vez, como en 0x843D
	push bc			;8442   ; BC pasa a HL
	pop hl			;8443   ; y ya esta en HL
	ld a,002h		;8444   ; en que canal: 2
	push af			;8446   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;8447   ; la partitura HL en el canal A
	pop af			;844a   ; A y banderas otra vez, como en 0x8446
	ei			;844b   ; vuelven las interrupciones, y con ellas la musica
	ret			;844c   ; fin de pon_musica
pon_efecto_libre:		; En el primer canal callado; nadie la llama
	xor a			;844d   ; A a cero, para Z si el canal A calla
	call esta_libre		;844e   ; Z si el canal A calla
	jp z,pon_canal		;8451   ; si: la partitura HL en el canal A
	inc a			;8454
	call esta_libre		;8455   ; Z si el canal A calla
	jp z,pon_canal		;8458   ; si: la partitura HL en el canal A
	inc a			;845b
	call esta_libre		;845c   ; Z si el canal A calla
	jp z,pon_canal		;845f   ; si: la partitura HL en el canal A
	ret			;8462   ; fin de pon_efecto_libre
esta_libre:		; Z si el canal A calla; nadie la llama
	ld c,a			;8463
	or a			;8464   ; A es cero?
	jr z,mira_canal_a		;8465   ; si: el canal A
	dec a			;8467
	jr z,mira_canal_b		;8468   ; si: el canal B
	ld a,(08cf5h)		;846a   ; el canal C de la musica
	bit 7,a		;846d   ; bit 7 del canal C de la musica?
	ld a,c			;846f
	ret			;8470   ; fin de esta_libre
mira_canal_b:		; El canal B
	ld a,(08cdbh)		;8471   ; el canal B de la musica
	bit 7,a		;8474   ; bit 7 del canal B de la musica?
	ld a,c			;8476
	ret			;8477   ; fin de mira_canal_b
mira_canal_a:		; El canal A
	ld a,(08cc1h)		;8478   ; el canal A de la musica
	bit 7,a		;847b   ; bit 7 del canal A de la musica?
	ld a,c			;847d
	ret			;847e   ; fin de mira_canal_a
pon_canal:		; La partitura HL en el canal A
	push af			;847f   ; guarda A y banderas: hace falta para otra cosa (el canal A de la musica)
	push ix		;8480   ; guarda IX: hace falta para otra cosa (el canal A de la musica)
	push de			;8482   ; guarda DE: hace falta para otra cosa (el canal A de la musica)
	or a			;8483   ; en que canal: 1: es cero?
	jr nz,pon_canal_1		;8484   ; no: adelante, a 0x848F: el canal B de la musica
	ld ix,08cc1h		;8486   ; el canal A de la musica
	ld de,08d12h		;848a   ; la pila del canal A
	jr pon_canal_3		;848d   ; adelante, a 0x84A2: la partitura
pon_canal_1:
	dec a			;848f   ; en que canal: 1 - 1
	jr nz,pon_canal_2		;8490   ; no: adelante, a 0x849B: el canal C de la musica
	ld ix,08cdbh		;8492   ; el canal B de la musica
	ld de,08d26h		;8496   ; la pila del canal B
	jr pon_canal_3		;8499   ; adelante, a 0x84A2: la partitura
pon_canal_2:
	ld ix,08cf5h		;849b   ; el canal C de la musica
	ld de,08d3ah		;849f   ; la pila del canal C
pon_canal_3:
	ld (ix+011h),l		;84a2   ; guarda la partitura
	ld (ix+012h),h		;84a5   ; guarda la partitura, byte alto
	ld hl,08417h		;84a8   ; una envolvente que no mueve nada
	ld (ix+005h),l		;84ab   ; guarda envolvente de volumen
	ld (ix+006h),h		;84ae   ; guarda envolvente de volumen, byte alto
	ld (ix+00bh),l		;84b1   ; guarda envolvente de tono
	ld (ix+00ch),h		;84b4   ; guarda envolvente de tono, byte alto
	ld (ix+013h),e		;84b7   ; guarda su pila
	ld (ix+017h),e		;84ba   ; guarda fondo de su pila
	ld (ix+014h),d		;84bd   ; guarda su pila, byte alto
	ld (ix+018h),d		;84c0   ; guarda fondo de su pila, byte alto
	xor a			;84c3   ; A a cero, para marcas del canal
	set 7,a		;84c4   ; pone el bit 7 de A
	ld (ix+000h),a		;84c6   ; guarda marcas del canal
	xor a			;84c9   ; A a cero, para cuadros de esta nota
	ld (ix+003h),a		;84ca   ; guarda cuadros de esta nota
	ld (ix+004h),a		;84cd   ; guarda cuadros de la nota, byte alto
	pop de			;84d0   ; DE otra vez, como en 0x8482
	pop ix		;84d1   ; IX otra vez, como en 0x8480
	pop af			;84d3   ; A y banderas otra vez, como en 0x847F
	ret			;84d4   ; fin de pon_canal
toca:		; Un cuadro de musica: los tres canales, y al PSG
	push ix		;84d5   ; guarda IX mientras llama a lleva_canal y al_psg
	ld ix,08cc1h		;84d7   ; el canal A de la musica
	ld a,001h		;84db
	call lleva_canal		;84dd   ; un canal
	ld ix,08cdbh		;84e0   ; el canal B de la musica
	ld a,002h		;84e4
	call lleva_canal		;84e6   ; un canal
	ld ix,08cf5h		;84e9   ; el canal C de la musica
	ld a,003h		;84ed
	call lleva_canal		;84ef   ; un canal
	call al_psg		;84f2   ; tono, volumen y ruido, a los registros
	pop ix		;84f5   ; IX otra vez, como en 0x84D5
	ret			;84f7   ; fin de toca
al_psg:		; Tono, volumen y ruido, a los registros
	ld ix,08cc1h		;84f8   ; el canal A de la musica
	bit 6,(ix+000h)		;84fc   ; en silencio?
	jr nz,al_psg_1		;8500   ; si: adelante, a 0x851A: el canal B de la musica
	ld a,00ah		;8502   ; registro del PSG: 0x0A
	ld c,(ix+015h)		;8504   ; volumen
	call al_registro		;8507   ; C al registro A del PSG
	ld a,004h		;850a   ; registro del PSG: 4
	ld c,(ix+001h)		;850c   ; periodo
	call al_registro		;850f   ; C al registro A del PSG
	ld a,005h		;8512   ; registro del PSG: 5
	ld c,(ix+002h)		;8514   ; periodo, byte alto
	call al_registro		;8517   ; C al registro A del PSG
al_psg_1:
	ld ix,08cdbh		;851a   ; el canal B de la musica
	bit 6,(ix+000h)		;851e   ; en silencio?
	jr nz,al_psg_2		;8522   ; si: adelante, a 0x853C: el canal C de la musica
	ld a,009h		;8524   ; registro del PSG: 9
	ld c,(ix+015h)		;8526   ; volumen
	call al_registro		;8529   ; C al registro A del PSG
	ld a,002h		;852c   ; registro del PSG: 2
	ld c,(ix+001h)		;852e   ; periodo
	call al_registro		;8531   ; C al registro A del PSG
	ld a,003h		;8534   ; registro del PSG: 3
	ld c,(ix+002h)		;8536   ; periodo, byte alto
	call al_registro		;8539   ; C al registro A del PSG
al_psg_2:
	ld ix,08cf5h		;853c   ; el canal C de la musica
	bit 6,(ix+000h)		;8540   ; en silencio?
	jr nz,al_psg_3		;8544   ; si: adelante, a 0x855E: la mezcla del PSG
	ld a,008h		;8546   ; registro del PSG: 8
	ld c,(ix+015h)		;8548   ; volumen
	call al_registro		;854b   ; C al registro A del PSG
	ld a,000h		;854e   ; registro del PSG: 0
	ld c,(ix+001h)		;8550   ; periodo
	call al_registro		;8553   ; C al registro A del PSG
	ld a,001h		;8556   ; registro del PSG: 1
	ld c,(ix+002h)		;8558   ; periodo, byte alto
	call al_registro		;855b   ; C al registro A del PSG
al_psg_3:
	ld a,(08d10h)		;855e   ; la mezcla del PSG
	ld c,a			;8561   ; la mezcla del PSG, a C
	ld a,007h		;8562   ; registro del PSG: 7
	call al_registro		;8564   ; C al registro A del PSG
	ld a,(08d0fh)		;8567   ; periodo del ruido, si ha cambiado
	bit 7,a		;856a   ; bit 7 de periodo del ruido, si ha cambiado?
	ret z			;856c   ; sale de al_psg si es cero: periodo del ruido, si ha cambiado
	res 7,a		;856d   ; quita el bit 7 de periodo del ruido, si ha cambiado
	ld (08d0fh),a		;856f   ; guarda periodo del ruido, si ha cambiado
	ld c,a			;8572   ; periodo del ruido, si ha cambiado, a C
	ld a,006h		;8573   ; registro del PSG: 6
	call al_registro		;8575   ; C al registro A del PSG
	ret			;8578   ; fin de al_psg
lleva_canal:		; Un canal: la nota que suena, o la orden siguiente
	bit 7,(ix+000h)		;8579   ; sonando?
	jr nz,lleva_canal_1		;857d   ; si: adelante, a 0x8584: que canal se esta llevando
	set 6,(ix+000h)		;857f   ; pone la marca: en silencio
	ret			;8583   ; fin de lleva_canal
lleva_canal_1:
	ld (08d11h),a		;8584   ; guarda que canal se esta llevando
	ld c,(ix+003h)		;8587   ; cuadros de esta nota
	ld b,(ix+004h)		;858a   ; cuadros de la nota, byte alto
	ld a,c			;858d   ; cuadros de esta nota, a A
	or b			;858e   ; cuadros de esta nota, junto con cuadros de la nota, byte alto
	jr z,lleva_canal_2		;858f   ; si: adelante, a 0x859F: partitura acabada
	dec bc			;8591   ; BC, al byte de antes
	ld (ix+003h),c		;8592   ; guarda cuadros de esta nota
	ld (ix+004h),b		;8595   ; guarda cuadros de la nota, byte alto
	call mueve_volumen		;8598   ; un paso de la envolvente de volumen
	call mueve_tono		;859b   ; un paso de la envolvente de tono
	ret			;859e   ; fin de lleva_canal
lleva_canal_2:
	bit 0,(ix+000h)		;859f   ; partitura acabada?
	jr nz,lleva_canal_3		;85a3   ; si: adelante, a 0x85AA: quita la marca: partitura acabada
	call lee_partitura		;85a5   ; la orden o la nota siguiente
	jr lleva_canal_2		;85a8   ; atras, a 0x859F: partitura acabada
lleva_canal_3:
	res 0,(ix+000h)		;85aa   ; quita la marca: partitura acabada
	ret			;85ae   ; fin de lleva_canal
mueve_volumen:		; Un paso de la envolvente de volumen
	bit 1,(ix+000h)		;85af   ; envolvente de volumen acabada?
	ret nz			;85b3   ; si: sale de mueve_volumen
	ld a,(ix+009h)		;85b4   ; cuadros hasta el paso de volumen
	or a			;85b7   ; cuadros hasta el paso de volumen: es cero?
	jr z,mueve_volumen_1		;85b8   ; si: adelante, a 0x85BE: cada cuantos cuadros, el volumen
	dec (ix+009h)		;85ba   ; cuadros hasta el paso de volumen, uno menos
	ret			;85bd   ; fin de mueve_volumen
mueve_volumen_1:
	ld a,(ix+00ah)		;85be   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;85c1   ; guarda cuadros hasta el paso de volumen
	ld l,(ix+007h)		;85c4   ; por donde va la de volumen
	ld h,(ix+008h)		;85c7   ; por donde va, byte alto
	ld a,080h		;85ca
	cp (hl)			;85cc
	jr nz,mueve_volumen_2		;85cd   ; no: adelante, a 0x85D9: pone la marca: envolvente de volumen acabada
	ld l,(ix+005h)		;85cf   ; envolvente de volumen
	ld h,(ix+006h)		;85d2   ; envolvente de volumen, byte alto
	cp (hl)			;85d5
	ret z			;85d6   ; sale de mueve_volumen si es igual
	jr mueve_volumen_3		;85d7   ; adelante, a 0x85E3: por donde va la de volumen
mueve_volumen_2:
	ld a,081h		;85d9
	cp (hl)			;85db
	jr nz,mueve_volumen_3		;85dc   ; no: adelante, a 0x85E3: por donde va la de volumen
	set 1,(ix+000h)		;85de   ; pone la marca: envolvente de volumen acabada
	ret			;85e2   ; fin de mueve_volumen
mueve_volumen_3:
	ld c,(hl)			;85e3
	inc hl			;85e4   ; HL al byte siguiente, para la proxima
	ld (ix+007h),l		;85e5   ; guarda por donde va la de volumen
	ld (ix+008h),h		;85e8   ; guarda por donde va, byte alto
	ld a,(ix+015h)		;85eb   ; volumen
	add a,c			;85ee   ; volumen + C
	ld c,a			;85ef
	bit 7,a		;85f0   ; bit 7 de A?
	jr z,mueve_volumen_4		;85f2   ; no: adelante, a 0x85F5: volumen
	xor a			;85f4   ; A a cero, para volumen
mueve_volumen_4:
	ld (ix+015h),a		;85f5   ; guarda volumen
	ret			;85f8   ; fin de mueve_volumen
mueve_tono:		; Un paso de la envolvente de tono
	bit 2,(ix+000h)		;85f9   ; envolvente de tono acabada?
	ret nz			;85fd   ; si: sale de mueve_tono
	ld a,(ix+00fh)		;85fe   ; cuadros hasta el paso de tono
	or a			;8601   ; cuadros hasta el paso de tono: es cero?
	jr z,mueve_tono_1		;8602   ; si: adelante, a 0x8608: cada cuantos cuadros, el tono
	dec (ix+00fh)		;8604   ; cuadros hasta el paso de tono, uno menos
	ret			;8607   ; fin de mueve_tono
mueve_tono_1:
	ld a,(ix+010h)		;8608   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;860b   ; guarda cuadros hasta el paso de tono
	ld l,(ix+00dh)		;860e   ; por donde va la de tono
	ld h,(ix+00eh)		;8611   ; por donde va, byte alto
	ld a,080h		;8614
	cp (hl)			;8616
	jr nz,mueve_tono_2		;8617   ; no: adelante, a 0x8623: pone la marca: envolvente de tono acabada
	ld l,(ix+00bh)		;8619   ; envolvente de tono
	ld h,(ix+00ch)		;861c   ; envolvente de tono, byte alto
	cp (hl)			;861f
	ret z			;8620   ; sale de mueve_tono si es igual
	jr mueve_tono_3		;8621   ; adelante, a 0x862D: por donde va la de tono
mueve_tono_2:
	ld a,081h		;8623
	cp (hl)			;8625
	jr nz,mueve_tono_3		;8626   ; no: adelante, a 0x862D: por donde va la de tono
	set 2,(ix+000h)		;8628   ; pone la marca: envolvente de tono acabada
	ret			;862c   ; fin de mueve_tono
mueve_tono_3:
	ld c,(hl)			;862d
	inc hl			;862e   ; HL al byte siguiente, para la proxima
	ld (ix+00dh),l		;862f   ; guarda por donde va la de tono
	ld (ix+00eh),h		;8632   ; guarda por donde va, byte alto
	ld l,(ix+001h)		;8635   ; periodo
	ld h,(ix+002h)		;8638   ; periodo, byte alto
	ld b,000h		;863b   ; B a cero: solo cuenta C
	bit 7,c		;863d   ; bit 7 de C?
	jr z,mueve_tono_4		;863f   ; no: adelante, a 0x8642: periodo
	dec b			;8641   ; B a cero: solo cuenta C - 1
mueve_tono_4:
	add hl,bc			;8642   ; HL + BC
	ld (ix+001h),l		;8643   ; guarda periodo
	ld (ix+002h),h		;8646   ; guarda periodo, byte alto
	ret			;8649   ; fin de mueve_tono
lee_partitura:		; La orden o la nota siguiente
	ld l,(ix+011h)		;864a   ; la partitura
	ld h,(ix+012h)		;864d   ; la partitura, byte alto
	ld e,(hl)			;8650
	ld d,000h		;8651
	bit 7,e		;8653   ; bit 7 de E?
	jr nz,lee_partitura_1		;8655   ; si: adelante, a 0x865A: las rutinas de las quince ordenes
	dec hl			;8657   ; HL, al byte de antes
	ld e,084h		;8658
lee_partitura_1:
	res 7,e		;865a   ; quita el bit 7 de E
	push hl			;865c   ; guarda HL: hace falta para otra cosa (las rutinas de las quince ordenes)
	ld hl,083f9h		;865d   ; las rutinas de las quince ordenes de la partitura
	add hl,de			;8660   ; las rutinas de las quince ordenes de la + DE
	ld e,(hl)			;8661   ; E, byte bajo de las rutinas de las quince ordenes
	inc hl			;8662   ; HL al byte siguiente de las rutinas de las quince ordenes
	ld d,(hl)			;8663   ; D, byte alto de las rutinas de las quince ordenes
	ex de,hl			;8664   ; HL pasa a DE: las rutinas de las quince ordenes
	jp (hl)			;8665   ; salta a donde diga HL
orden_salta:		; La partitura sigue en otro sitio
	pop hl			;8666   ; HL otra vez, como en 0x865C
	inc hl			;8667   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8668   ; E, byte bajo de la direccion leida
	inc hl			;8669   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;866a   ; D, byte alto: la partitura
	inc hl			;866b   ; HL al byte siguiente, para la proxima
	ex de,hl			;866c   ; HL pasa a DE, y al reves
	ld (ix+011h),l		;866d   ; guarda la partitura
	ld (ix+012h),h		;8670   ; guarda la partitura, byte alto
	jp guarda_vuelta		;8673   ; guarda DE en la pila del canal
orden_periodo:		; Una nota con su periodo y su duracion
	pop hl			;8676   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),081h		;8677   ; marcas del canal: 0x81
	inc hl			;867b   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;867c
	inc hl			;867d   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;867e
	ld (ix+001h),e		;867f   ; guarda periodo
	ld (ix+002h),d		;8682   ; guarda periodo, byte alto
	inc hl			;8685   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8686   ; E, byte bajo: cuadros de esta nota
	inc hl			;8687   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8688   ; D, byte alto: cuadros de esta nota
	dec de			;8689   ; DE, al byte de antes
	ld (ix+003h),e		;868a   ; guarda cuadros de esta nota
	ld (ix+004h),d		;868d   ; guarda cuadros de la nota, byte alto
	ld a,(ix+016h)		;8690   ; volumen de cada nota
	bit 7,a		;8693   ; bit 7 de volumen de cada nota?
	jr z,orden_periodo_1		;8695   ; no: adelante, a 0x8698: volumen
	xor a			;8697   ; A a cero, para volumen
orden_periodo_1:
	ld (ix+015h),a		;8698   ; guarda volumen
	ld e,(ix+005h)		;869b   ; envolvente de volumen
	ld d,(ix+006h)		;869e   ; envolvente de volumen, byte alto
	ld (ix+007h),e		;86a1   ; guarda por donde va la de volumen
	ld (ix+008h),d		;86a4   ; guarda por donde va, byte alto
	ld a,(ix+00ah)		;86a7   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;86aa   ; guarda cuadros hasta el paso de volumen
	ld e,(ix+00bh)		;86ad   ; envolvente de tono
	ld d,(ix+00ch)		;86b0   ; envolvente de tono, byte alto
	ld (ix+00dh),e		;86b3   ; guarda por donde va la de tono
	ld (ix+00eh),d		;86b6   ; guarda por donde va, byte alto
	ld a,(ix+010h)		;86b9   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;86bc   ; guarda cuadros hasta el paso de tono
	jp sigue_tras_orden		;86bf   ; guarda por donde va la partitura
orden_ruido:		; El periodo del ruido
	pop hl			;86c2   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;86c3   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;86c4   ; lee el byte que toca
	or 080h		;86c5   ; A, con los bits de 0x80 puestos
	ld (08d0fh),a		;86c7   ; guarda periodo del ruido, si ha cambiado
	jp sigue_tras_orden		;86ca   ; guarda por donde va la partitura
orden_volumen:		; La envolvente de volumen, y su paso
	pop hl			;86cd   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;86ce   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;86cf   ; lee el byte que toca: cada cuantos cuadros, el volumen
	ld (ix+00ah),a		;86d0   ; guarda cada cuantos cuadros, el volumen
	inc hl			;86d3   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;86d4   ; E, byte bajo: envolvente de volumen
	inc hl			;86d5   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;86d6   ; D, byte alto: envolvente de volumen
	ld (ix+005h),e		;86d7   ; guarda envolvente de volumen
	ld (ix+006h),d		;86da   ; guarda envolvente de volumen, byte alto
	jp sigue_tras_orden		;86dd   ; guarda por donde va la partitura
orden_tono:		; La envolvente de tono, y su paso
	pop hl			;86e0   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;86e1   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;86e2   ; lee el byte que toca: cada cuantos cuadros, el tono
	ld (ix+010h),a		;86e3   ; guarda cada cuantos cuadros, el tono
	inc hl			;86e6   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;86e7   ; E, byte bajo: envolvente de tono
	inc hl			;86e8   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;86e9   ; D, byte alto: envolvente de tono
	ld (ix+00bh),e		;86ea   ; guarda envolvente de tono
	ld (ix+00ch),d		;86ed   ; guarda envolvente de tono, byte alto
	jp sigue_tras_orden		;86f0   ; guarda por donde va la partitura
orden_sigue:		; La partitura sigue en la direccion que viene
	pop hl			;86f3   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;86f4   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;86f5   ; E, byte bajo: la partitura
	inc hl			;86f6   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;86f7   ; D, byte alto: la partitura
	ld (ix+011h),e		;86f8   ; guarda la partitura
	ld (ix+012h),d		;86fb   ; guarda la partitura, byte alto
	ret			;86fe   ; fin de orden_sigue
orden_sale:		; Sale de la repeticion en la ultima vuelta
	call saca_cuenta		;86ff   ; saca B de la pila del canal
	call saca_vuelta		;8702   ; saca DE de la pila del canal
	dec b			;8705
	jr z,orden_sigue		;8706   ; si: la partitura sigue en la direccion que viene
	inc b			;8708
	call guarda_vuelta		;8709   ; guarda DE en la pila del canal
	call guarda_cuenta		;870c   ; guarda B en la pila del canal
	pop hl			;870f   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8710   ; HL al byte siguiente, para la proxima
	inc hl			;8711   ; HL al byte siguiente, para la proxima
	jp sigue_tras_orden		;8712   ; guarda por donde va la partitura
orden_vuelve:		; Vuelve de un trozo; sin trozo, se acaba
	pop hl			;8715   ; saca HL, que se guardo antes de llegar aqui
	ld l,(ix+013h)		;8716   ; su pila
	ld h,(ix+014h)		;8719   ; su pila, byte alto
	ld e,(ix+017h)		;871c   ; fondo de su pila
	ld d,(ix+018h)		;871f   ; fondo de su pila, byte alto
	or a			;8722   ; sin acarreo, para restar bien
	sbc hl,de		;8723   ; HL - DE
	jr z,orden_vuelve_1		;8725   ; si: adelante, a 0x8731: marcas del canal: 1
	call saca_vuelta		;8727   ; saca DE de la pila del canal
	ld (ix+011h),e		;872a   ; guarda la partitura
	ld (ix+012h),d		;872d   ; guarda la partitura, byte alto
	ret			;8730   ; fin de orden_vuelve
orden_vuelve_1:
	ld (ix+000h),001h		;8731   ; marcas del canal: 1
	ld (ix+015h),000h		;8735   ; volumen, a cero
	ret			;8739   ; fin de orden_vuelve
orden_psg:		; Escribe en un registro del PSG
	pop hl			;873a   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;873b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;873c   ; lee el byte que toca
	inc hl			;873d   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;873e   ; valor para al_registro
	push hl			;873f   ; guarda HL mientras llama a al_registro
	call al_registro		;8740   ; C al registro A del PSG
	jp orden_psg_1		;8743   ; adelante, a 0x8746: la partitura
orden_psg_1:
	pop hl			;8746   ; HL otra vez: la partitura
sigue_tras_orden:		; Guarda por donde va la partitura
	inc hl			;8747   ; HL al byte siguiente, para la proxima
	ld (ix+011h),l		;8748   ; guarda la partitura
	ld (ix+012h),h		;874b   ; guarda la partitura, byte alto
	ret			;874e   ; fin de sigue_tras_orden
guarda_vuelta:		; Guarda DE en la pila del canal
	ld l,(ix+013h)		;874f   ; su pila
	ld h,(ix+014h)		;8752   ; su pila, byte alto
	ld (hl),e			;8755
	inc hl			;8756   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8757
	inc hl			;8758   ; HL al byte siguiente, para la proxima
	ld (ix+013h),l		;8759   ; guarda su pila
	ld (ix+014h),h		;875c   ; guarda su pila, byte alto
	ret			;875f   ; fin de guarda_vuelta
saca_vuelta:		; Saca DE de la pila del canal
	ld l,(ix+013h)		;8760   ; su pila
	ld h,(ix+014h)		;8763   ; su pila, byte alto
	dec hl			;8766   ; HL, al byte de antes
	ld d,(hl)			;8767
	dec hl			;8768   ; HL, al byte de antes
	ld e,(hl)			;8769
	ld (ix+013h),l		;876a   ; guarda su pila
	ld (ix+014h),h		;876d   ; guarda su pila, byte alto
	ret			;8770   ; fin de saca_vuelta
orden_repite:		; Empieza una repeticion de B vueltas
	pop hl			;8771   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8772   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8773
	ex de,hl			;8774   ; HL pasa a DE, y al reves
	call guarda_vuelta		;8775   ; guarda DE en la pila del canal
	call guarda_cuenta		;8778   ; guarda B en la pila del canal
	ex de,hl			;877b   ; HL pasa a DE: B en la pila del canal
	jr sigue_tras_orden		;877c   ; guarda por donde va la partitura
orden_otra_vez:		; Otra vuelta de la repeticion
	call saca_cuenta		;877e   ; saca B de la pila del canal
	call saca_vuelta		;8781   ; saca DE de la pila del canal
	dec b			;8784
	jr z,orden_psg_1		;8785   ; si: atras, a 0x8746: la partitura
	pop hl			;8787   ; saca HL, que se guardo antes de llegar aqui
	ld l,e			;8788
	ld h,d			;8789
	push hl			;878a   ; guarda HL: se saca mas adelante, en otra parte
	call guarda_vuelta		;878b   ; guarda DE en la pila del canal
	call guarda_cuenta		;878e   ; guarda B en la pila del canal
	jr orden_psg_1		;8791   ; atras, a 0x8746: la partitura
guarda_cuenta:		; Guarda B en la pila del canal
	ld l,(ix+013h)		;8793   ; su pila
	ld h,(ix+014h)		;8796   ; su pila, byte alto
	ld (hl),b			;8799
	inc hl			;879a   ; HL al byte siguiente, para la proxima
	jr saca_cuenta_1		;879b   ; adelante, a 0x87A5: su pila
saca_cuenta:		; Saca B de la pila del canal
	ld l,(ix+013h)		;879d   ; su pila
	ld h,(ix+014h)		;87a0   ; su pila, byte alto
	dec hl			;87a3   ; HL, al byte de antes
	ld b,(hl)			;87a4
saca_cuenta_1:
	ld (ix+013h),l		;87a5   ; guarda su pila
	ld (ix+014h),h		;87a8   ; guarda su pila, byte alto
	ret			;87ab   ; fin de saca_cuenta
orden_con_ruido:		; Ruido en el canal
	ld hl,08d10h		;87ac   ; la mezcla del PSG
	ld a,(08d11h)		;87af   ; que canal se esta llevando
	cp 003h		;87b2   ; que canal se esta llevando: 3?
	jr nz,orden_con_ruido_1		;87b4   ; no: adelante, a 0x87BB
	res 3,(hl)		;87b6   ; quita el bit 3 de la mezcla del PSG
	jp orden_psg_1		;87b8   ; atras, a 0x8746: la partitura
orden_con_ruido_1:
	cp 002h		;87bb   ; que canal se esta llevando: 2?
	jr nz,orden_con_ruido_2		;87bd   ; no: adelante, a 0x87C4
	res 4,(hl)		;87bf   ; quita el bit 4 de la mezcla del PSG
	jp orden_psg_1		;87c1   ; atras, a 0x8746: la partitura
orden_con_ruido_2:
	res 5,(hl)		;87c4   ; quita el bit 5 de la mezcla del PSG
	jp orden_psg_1		;87c6   ; atras, a 0x8746: la partitura
orden_sin_volumen:		; El volumen con que empiezan las notas
	pop hl			;87c9   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;87ca   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;87cb   ; lee el byte que toca: volumen de cada nota
	ld (ix+016h),a		;87cc   ; guarda volumen de cada nota
	jp sigue_tras_orden		;87cf   ; guarda por donde va la partitura
orden_sin_ruido:		; Quita el ruido del canal
	ld hl,08d10h		;87d2   ; la mezcla del PSG
	ld a,(08d11h)		;87d5   ; que canal se esta llevando
	cp 003h		;87d8   ; que canal se esta llevando: 3?
	jr nz,orden_sin_ruido_1		;87da   ; no: adelante, a 0x87E1
	set 3,(hl)		;87dc   ; pone el bit 3 de la mezcla del PSG
	jp orden_psg_1		;87de   ; atras, a 0x8746: la partitura
orden_sin_ruido_1:
	cp 002h		;87e1   ; que canal se esta llevando: 2?
	jr nz,orden_sin_ruido_2		;87e3   ; no: adelante, a 0x87EA
	set 4,(hl)		;87e5   ; pone el bit 4 de la mezcla del PSG
	jp orden_psg_1		;87e7   ; atras, a 0x8746: la partitura
orden_sin_ruido_2:
	set 5,(hl)		;87ea   ; pone el bit 5 de la mezcla del PSG
	jp orden_psg_1		;87ec   ; atras, a 0x8746: la partitura
orden_fin:		; Se acaba la partitura
	pop hl			;87ef   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),001h		;87f0   ; marcas del canal: 1
	ld (ix+015h),000h		;87f4   ; volumen, a cero
	ret			;87f8   ; fin de orden_fin
cuenta_cuadros:		; Cuenta el cuadro y acaba la interrupcion
	ld a,(096d4h)		;87f9   ; cuenta atras que nadie mira
	or a			;87fc   ; cuenta atras que nadie mira: es cero?
	jr z,cuenta_cuadros_1		;87fd   ; si: adelante, a 0x8803
	dec a			;87ff   ; cuenta atras que nadie mira - 1
	ld (096d4h),a		;8800   ; guarda cuenta atras que nadie mira
cuenta_cuadros_1:
	rst 38h			;8803
	rst 38h			;8804
	rst 38h			;8805
	rst 38h			;8806
	rst 38h			;8807
pon_interrupcion:		; Pone los dos ganchos
	di			;8808   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,0fd9fh		;8809   ; H.TIMI: el gancho de la interrupcion
	ld de,cuenta_cuadros_1		;880c   ; la rutina: sigue en cuenta_cuadros
	ld bc,00005h		;880f   ; 5 bytes
	ldir		;8812   ; copia H.TIMI: el gancho de la interrupcion en: la rutina: sigue en cuenta_cuadros
	ld a,0c3h		;8814   ; 0xC3, para H.TIMI: el gancho de la interrupcion
	ld hl,en_cada_cuadro		;8816   ; la rutina: el gancho
	ld (0fd9fh),a		;8819   ; guarda H.TIMI: el gancho de la interrupcion
	ld (0fda0h),hl		;881c   ; guarda H.TIMI, la direccion
	ld hl,la_interrupcion		;881f   ; la rutina: guarda todo y llama a la rutina 0x0038 de la BIOS
	ld (00038h),a		;8822
	ld (00039h),hl		;8825
	ei			;8828   ; vuelven las interrupciones, y con ellas la musica
	ret			;8829   ; fin de pon_interrupcion
la_interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	di			;882a   ; sin interrupciones: va a usar la pila o el VDP
	push ix		;882b   ; guarda IX mientras llama a llama_bios
	push iy		;882d   ; guarda IY mientras llama a llama_bios
	push hl			;882f   ; guarda HL mientras llama a llama_bios
	push bc			;8830   ; guarda BC mientras llama a llama_bios
	push de			;8831   ; guarda DE mientras llama a llama_bios
	push af			;8832   ; guarda A y banderas mientras llama a llama_bios
	exx			;8833   ; cambia al otro juego de registros
	push hl			;8834   ; guarda HL mientras llama a llama_bios
	push bc			;8835   ; guarda BC mientras llama a llama_bios
	push de			;8836   ; guarda DE mientras llama a llama_bios
	ex af,af'			;8837   ; guarda A en el otro juego: la rutina IX de la BIOS
	push af			;8838   ; guarda A y banderas mientras llama a llama_bios
	ld ix,00038h		;8839
	call llama_bios		;883d   ; la rutina IX de la BIOS
	pop af			;8840   ; A y banderas otra vez, como en 0x8838
	ex af,af'			;8841   ; recupera el A guardado
	pop de			;8842   ; DE otra vez, como en 0x8836
	pop bc			;8843   ; BC otra vez, como en 0x8835
	pop hl			;8844   ; HL otra vez, como en 0x8834
	exx			;8845   ; vuelve a los de antes
	pop af			;8846   ; A y banderas otra vez, como en 0x8832
	pop de			;8847   ; DE otra vez, como en 0x8831
	pop bc			;8848   ; BC otra vez, como en 0x8830
	pop hl			;8849   ; HL otra vez, como en 0x882F
	pop iy		;884a   ; IY otra vez, como en 0x882D
	pop ix		;884c   ; IX otra vez, como en 0x882B
	ret			;884e   ; fin de la_interrupcion
quita_gancho:		; Repone el gancho; nadie la llama
	di			;884f   ; sin interrupciones mientras: la rutina: sigue en cuenta_cuadros
	ld hl,cuenta_cuadros_1		;8850   ; la rutina: sigue en cuenta_cuadros
	ld de,0fd9fh		;8853   ; H.TIMI: el gancho de la interrupcion
	ld bc,00005h		;8856   ; 5 bytes
	ldir		;8859   ; copia la rutina: sigue en cuenta_cuadros en: H.TIMI: el gancho de la interrupcion
	ret			;885b   ; fin de quita_gancho
en_cada_cuadro:		; El gancho: cuenta el cuadro y toca la musica
	ld a,(08c65h)		;885c   ; cuadros desde que se espero
	inc a			;885f   ; cuadros desde que se espero + 1
	ld (08c65h),a		;8860   ; guarda cuadros desde que se espero
	ld a,(08c66h)		;8863   ; cuadros que han pasado
	inc a			;8866   ; cuadros que han pasado + 1
	ld (08c66h),a		;8867   ; guarda cuadros que han pasado
	call toca		;886a   ; un cuadro de musica
	jp cuenta_cuadros		;886d   ; cuenta el cuadro y acaba la interrupcion
espera_cuadro:		; Espera al cuadro siguiente; nadie la llama
	ei			;8870   ; vuelven las interrupciones, y con ellas la musica
	xor a			;8871   ; A a cero, para cuadros desde que se espero
	ld (08c65h),a		;8872   ; guarda cuadros desde que se espero
espera_cuadro_1:
	ld a,(08c65h)		;8875   ; cuadros desde que se espero
	or a			;8878   ; cuadros desde que se espero: es cero?
	jr z,espera_cuadro_1		;8879   ; si: atras, a 0x8875: cuadros desde que se espero
	ret			;887b   ; fin de espera_cuadro
lee_mando:		; Teclas y mandos, en 0x8C4E
	ld hl,067d2h		;887c   ; las ocho teclas
	call lee_teclas		;887f   ; C, las teclas de la lista HL
	push bc			;8882   ; guarda BC mientras llama a lee_palancas
	call lee_palancas		;8883   ; las dos palancas y el cursor
	pop bc			;8886   ; BC otra vez: las teclas de ahora
	or c			;8887   ; la palanca, junto con C
	ld (08c4eh),a		;8888   ; guarda las teclas de ahora
	ret			;888b   ; fin de lee_mando
lee_teclas:		; C, las teclas de la lista HL
	ld c,000h		;888c
	ld b,(hl)			;888e
lee_teclas_1:
	inc hl			;888f   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8890   ; bit de la tecla para mira_tecla
	inc hl			;8891   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8892   ; lee el byte que toca
	rlc c		;8893   ; C: gira a la izquierda
	push bc			;8895   ; guarda BC mientras llama a mira_tecla
	push hl			;8896   ; guarda HL mientras llama a mira_tecla
	call mira_tecla		;8897   ; fila A del teclado, teclas E
	pop hl			;889a   ; HL otra vez, como en 0x8896
	pop bc			;889b   ; BC otra vez, como en 0x8895
	jr z,lee_teclas_2		;889c   ; si: adelante, a 0x88A0
	set 0,c		;889e   ; pone el bit 0 de C
lee_teclas_2:
	djnz lee_teclas_1		;88a0   ; repite desde 0x888F, B vueltas
	ld a,c			;88a2
	ret			;88a3   ; fin de lee_teclas
lee_palancas:		; Las dos palancas y el cursor
	ld b,003h		;88a4   ; 3 vueltas
	ld c,000h		;88a6
lee_palancas_1:
	ld a,b			;88a8   ; 3 vueltas, a A
	dec a			;88a9   ; 3 vueltas - 1
	push bc			;88aa   ; guarda BC mientras llama a llama_bios
	ld ix,000d5h		;88ab   ; GTSTCK: la palanca
	call llama_bios		;88af   ; la rutina IX de la BIOS
	pop bc			;88b2   ; BC otra vez: los bits de una direccion de la palanca
	or a			;88b3   ; sin acarreo
	call nz,suma_direccion		;88b4   ; los bits de una direccion de la palanca
	ld a,b			;88b7
	dec a			;88b8
	push bc			;88b9   ; guarda BC mientras llama a llama_bios
	ld ix,000d8h		;88ba   ; GTTRIG: el disparo
	call llama_bios		;88be   ; la rutina IX de la BIOS
	pop bc			;88c1   ; BC otra vez, como en 0x88B9
	or a			;88c2   ; A es cero?
	jr z,lee_palancas_2		;88c3   ; si: adelante, a 0x88C7
	set 4,c		;88c5   ; pone el bit 4 de C
lee_palancas_2:
	djnz lee_palancas_1		;88c7   ; repite desde 0x88A8, 3 vueltas: la rutina IX de la BIOS
	ld a,c			;88c9
	ret			;88ca   ; fin de lee_palancas
suma_direccion:		; Los bits de una direccion de la palanca
	ld hl,l88d6h		;88cb
	add a,l			;88ce
	ld l,a			;88cf
	jr nc,suma_direccion_1		;88d0   ; no: adelante, a 0x88D3
	inc h			;88d2
suma_direccion_1:
	ld a,(hl)			;88d3   ; lee el byte que toca
	or c			;88d4
	ld c,a			;88d5
L_88D6:
	ret			;88d6   ; fin de suma_direccion

; ----------------------------------------------------------------------
; DATOS palancas: Los bits de cada direccion de la palanca
;   0x88d7..0x88df  (8 bytes)
DATA_palancas:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; 88d7  ........

; ----------------------------------------------------------------------
; DATOS suelto_3: Un ret al que no llega nadie
;   0x88df..0x88e0  (1 bytes)
DATA_suelto_3:
	defb 0c9h	; 88df

; ======================================================================
; CODIGO 0x88e0..0x8b9f  (703 bytes)
; ======================================================================


mira_tecla:		; Fila A del teclado, teclas E
	ld ix,00141h		;88e0   ; SNSMAT: una fila del teclado
	call llama_bios		;88e4   ; la rutina IX de la BIOS
	xor 0ffh		;88e7   ; A, con los bits de 0xFF del reves
	and e			;88e9
	ret			;88ea   ; fin de mira_tecla
pon_colores_bios:		; Fondo y borde negros
	ld a,000h		;88eb   ; 0, para BDRCLR: el color del borde
	ld (0f3ebh),a		;88ed   ; guarda BDRCLR: el color del borde
	ld ix,00062h		;88f0   ; CHGCLR: cambia los colores
	call llama_bios		;88f4   ; la rutina IX de la BIOS
	ret			;88f7   ; fin de pon_colores_bios
pon_pantalla:		; SCREEN 2, sprites de 16 y la VRAM a cero
	ld a,(0f3e0h)		;88f8   ; RG1SAV: el registro 1 del VDP
	or 002h		;88fb   ; RG1SAV: el registro 1 del VDP, con los bits de 2 puestos
	ld (0f3e0h),a		;88fd   ; guarda RG1SAV: el registro 1 del VDP
	ld a,002h		;8900
	ld ix,0005fh		;8902   ; CHGMOD: cambia de pantalla
	call llama_bios		;8906   ; la rutina IX de la BIOS
	ld hl,00000h		;8909   ; lo que recibe la BIOS: 0
	ld bc,01800h		;890c   ; cuantos bytes: 0x1800
	ld a,000h		;890f
	ld ix,00056h		;8911   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;8915   ; la rutina IX de la BIOS
	ld hl,02000h		;8918   ; lo que recibe la BIOS: 0x2000
	ld bc,01800h		;891b   ; cuantos bytes: 0x1800
	ld a,0e0h		;891e
	ld ix,00056h		;8920   ; FILVRM: llena un trozo de VRAM
	jp llama_bios		;8924   ; la rutina IX de la BIOS
al_registro:		; C al registro A del PSG
	out (0a0h),a		;8927   ; elige el registro del PSG
	push af			;8929   ; guarda A y banderas: hace falta para otra cosa (su valor)
	ld a,c			;892a
	out (0a1h),a		;892b   ; su valor
	pop af			;892d   ; A y banderas otra vez, como en 0x8929
	ret			;892e   ; fin de al_registro
llama_bios:		; La rutina IX de la BIOS
	ex af,af'			;892f   ; guarda A en el otro juego
	push af			;8930   ; guarda A y banderas mientras llama a la BIOS
	ex af,af'			;8931   ; recupera el A guardado: EXPTBL: la ranura de la BIOS
	push iy		;8932   ; guarda IY mientras llama a la BIOS
	ld iy,(0fcc0h)		;8934   ; EXPTBL: la ranura de la BIOS
	call 0001ch		;8938   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	pop iy		;893b   ; IY otra vez, como en 0x8932
	ex af,af'			;893d   ; guarda A en el otro juego
	pop af			;893e   ; A y banderas otra vez, como en 0x8930
	ex af,af'			;893f   ; recupera el A guardado
	ret			;8940   ; fin de llama_bios
a_vram:		; A en la direccion HL de la VRAM
	di			;8941   ; sin interrupciones mientras: al VDP
	push af			;8942   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;8943
	out (099h),a		;8944   ; al VDP
	ld a,h			;8946
	and 03fh		;8947   ; solo 14 bits de direccion
	or 040h		;8949   ; bit 6: es para escribir
	out (099h),a		;894b   ; al VDP
	ex (sp),hl			;894d   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;894e   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;894f   ; A y banderas otra vez: a la VRAM
	out (098h),a		;8950   ; a la VRAM
	ei			;8952   ; vuelven las interrupciones, y con ellas la musica
	ret			;8953   ; fin de a_vram
de_vram:		; A, lo que hay en la direccion HL
	di			;8954   ; sin interrupciones mientras: al VDP
	ld a,l			;8955
	out (099h),a		;8956   ; al VDP
	ld a,h			;8958
	and 03fh		;8959   ; solo 14 bits de direccion
	out (099h),a		;895b   ; al VDP
	ex (sp),hl			;895d   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;895e   ; tiempo muerto: el VDP no va mas deprisa
	in a,(098h)		;895f   ; a la VRAM
	ei			;8961   ; vuelven las interrupciones, y con ellas la musica
	ret			;8962   ; fin de de_vram
copia_a_vram:		; BC bytes de HL a la VRAM; nadie la llama
	di			;8963   ; sin interrupciones mientras: al VDP
	ld a,e			;8964   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8965   ; al VDP
	ld a,d			;8967   ; la direccion de la VRAM, byte alto
	and 03fh		;8968   ; solo 14 bits de direccion
	or 040h		;896a   ; bit 6: es para escribir
	out (099h),a		;896c   ; al VDP
	ex (sp),hl			;896e   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;896f   ; tiempo muerto: el VDP no va mas deprisa
copia_a_vram_1:
	ld a,(hl)			;8970   ; lee el byte que toca: a la VRAM
	out (098h),a		;8971   ; a la VRAM
	inc hl			;8973   ; HL al byte siguiente, para la proxima
	dec bc			;8974   ; BC, al byte de antes
	ld a,c			;8975
	or b			;8976
	jr nz,copia_a_vram_1		;8977   ; no: atras, a 0x8970: a la VRAM
	ei			;8979   ; vuelven las interrupciones, y con ellas la musica
	ret			;897a   ; fin de copia_a_vram
prepara:		; Variables, pantalla y marcador
	ld hl,096f4h		;897b   ; fin de las variables
	ld de,08c44h		;897e   ; la primera fila de la pieza, desde la columna que toca
	call borra_de_a		;8981   ; de DE a HL, a cero
	call prepara_pantalla		;8984   ; colores, SCREEN 2 e interrupcion
	call pinta_marcador		;8987   ; el marcador, de la tabla 0x9D74
	ret			;898a   ; fin de prepara
prepara_pantalla:		; Colores, SCREEN 2 e interrupcion
	call pon_colores_bios		;898b   ; fondo y borde negros
	call pon_pantalla		;898e   ; SCREEN 2, sprites de 16 y la VRAM a cero
	jp pon_interrupcion		;8991   ; pone los dos ganchos
borra_de_a:		; De DE a HL, a cero
	or a			;8994   ; sin acarreo, para restar bien
	sbc hl,de		;8995   ; HL - DE
	ld c,l			;8997
	ld b,h			;8998
	dec bc			;8999   ; BC, al byte de antes
	push de			;899a   ; DE pasa a HL
	pop hl			;899b   ; y ya esta en HL
	ld (hl),000h		;899c
	inc de			;899e   ; DE al byte siguiente, para la proxima
	ldir		;899f   ; copia BC bytes de HL a DE
	ret			;89a1   ; fin de borra_de_a
escribe_texto:		; Un texto con sus ordenes; nadie la llama
	ld a,(iy+000h)		;89a2   ; la letra, o una orden
	or a			;89a5   ; la letra, o una orden: es cero?
	ret z			;89a6   ; sale de escribe_texto si es cero: la letra, o una orden
	cp 0ffh		;89a7   ; es 0xFF?
	jr nz,escribe_texto_1		;89a9   ; no: adelante, a 0x89BD: donde va la letra
	ld b,(iy+001h)		;89ab   ; su fila
	ld c,(iy+002h)		;89ae   ; su columna
	ld de,00003h		;89b1   ; 3: para sumarlo
	add iy,de		;89b4   ; IY, 3 mas: a lo que sigue
	call dir_vram		;89b6   ; DE, la direccion de B y C en la pantalla
	ld (08c57h),de		;89b9   ; guarda donde va la letra
escribe_texto_1:
	ld de,(08c57h)		;89bd   ; donde va la letra
	ld a,(iy+000h)		;89c1   ; la letra, o una orden
	cp 020h		;89c4   ; la letra, o una orden: 0x20?
	call nz,escribe_letra		;89c6   ; la letra A, en DE
	ld hl,(08c57h)		;89c9   ; donde va la letra
	ld de,00008h		;89cc   ; 8: para sumarlo
	add hl,de			;89cf   ; donde va la letra + 8: para sumarlo
	ld (08c57h),hl		;89d0   ; guarda donde va la letra
	inc iy		;89d3   ; IY al byte siguiente
	jr escribe_texto		;89d5   ; un texto con sus ordenes
dibujo_de_letra:		; HL, el dibujo de la letra A; nadie la llama
	ld h,000h		;89d7   ; H a cero, para multiplicar solo L
	cp 041h		;89d9   ; 0x41?
	jr nc,dibujo_de_letra_1		;89db   ; no: las letras, detras de las cifras
	ld bc,071d1h		;89dd
	sub 030h		;89e0   ; A - 0x30
dibujo_de_letra_2:
	ld l,a			;89e2
	add hl,hl			;89e3   ; HL x 2, y quedan 2
	add hl,hl			;89e4   ; HL x 2, y quedan 1
	add hl,hl			;89e5   ; HL x 2, y ya esta
	add hl,bc			;89e6   ; HL + las diez cifras del marcador
	ret			;89e7   ; fin de dibujo_de_letra
dibujo_de_letra_1:		; Las letras, detras de las cifras
	sub 041h		;89e8   ; A - 0x41
	ld bc,07221h		;89ea
	jr dibujo_de_letra_2		;89ed   ; atras, a 0x89E2
letra_en_cuadro:		; La letra A, en el cuadro; nadie la llama
	push af			;89ef   ; guarda A y banderas mientras llama a dir_cuadro
	call dir_cuadro		;89f0   ; DE, la direccion de B y C en el cuadro
	pop af			;89f3   ; A y banderas otra vez: HL, el dibujo de la letra A
escribe_letra:		; La letra A, en DE; nadie la llama
	call dibujo_de_letra		;89f4   ; HL, el dibujo de la letra A
	jp ocho_a_vram		;89f7   ; ocho bytes de HL a la VRAM
letra_en_celda:		; La letra A, en la fila B y columna C; nadie la llama
	push af			;89fa   ; guarda A y banderas mientras llama a dir_vram
	call dir_vram		;89fb   ; DE, la direccion de B y C en la pantalla
	pop af			;89fe   ; A y banderas otra vez: HL, el dibujo de la letra A
	call dibujo_de_letra		;89ff   ; HL, el dibujo de la letra A
	jr ocho_a_vram		;8a02   ; ocho bytes de HL a la VRAM
letra_al_cuadro:		; Ocho bytes al cuadro montado; nadie la llama
	ex de,hl			;8a04   ; HL pasa a DE, y al reves
	ld bc,00020h		;8a05   ; 32: una fila del mapa mas abajo
	ld a,(de)			;8a08   ; lee el byte que toca
	ld (hl),a			;8a09   ; lo guarda donde apunta HL
	inc de			;8a0a   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8a0b   ; HL + 32: una fila del mapa mas abajo
	ld a,(de)			;8a0c   ; lee el byte que toca
	ld (hl),a			;8a0d   ; lo guarda donde apunta HL
	inc de			;8a0e   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8a0f   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;8a10   ; lee el byte que toca
	ld (hl),a			;8a11   ; lo guarda donde apunta HL
	inc de			;8a12   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8a13   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;8a14   ; lee el byte que toca
	ld (hl),a			;8a15   ; lo guarda donde apunta HL
	inc de			;8a16   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8a17   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;8a18   ; lee el byte que toca
	ld (hl),a			;8a19   ; lo guarda donde apunta HL
	inc de			;8a1a   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8a1b   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;8a1c   ; lee el byte que toca
	ld (hl),a			;8a1d   ; lo guarda donde apunta HL
	inc de			;8a1e   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8a1f   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;8a20   ; lee el byte que toca
	ld (hl),a			;8a21   ; lo guarda donde apunta HL
	inc de			;8a22   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8a23   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;8a24   ; lee el byte que toca
	ld (hl),a			;8a25   ; lo guarda donde apunta HL
	ret			;8a26   ; fin de letra_al_cuadro
ocho_a_vram:		; Ocho bytes de HL a la VRAM; nadie la llama
	di			;8a27   ; sin interrupciones mientras: al VDP
	ld a,e			;8a28   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8a29   ; al VDP
	ld a,d			;8a2b   ; la direccion de la VRAM, byte alto
	and 03fh		;8a2c   ; solo 14 bits de direccion
	or 040h		;8a2e   ; bit 6: es para escribir
	out (099h),a		;8a30   ; al VDP
	ex (sp),hl			;8a32   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8a33   ; tiempo muerto: el VDP no va mas deprisa
	ld b,008h		;8a34   ; 8 vueltas
ocho_a_vram_1:
	ld a,(hl)			;8a36   ; lee el byte que toca: a la VRAM
	out (098h),a		;8a37   ; a la VRAM
	inc hl			;8a39   ; HL al byte siguiente, para la proxima
	djnz ocho_a_vram_1		;8a3a   ; repite desde 0x8A36, 8 vueltas: a la VRAM
	ei			;8a3c   ; vuelven las interrupciones, y con ellas la musica
	ret			;8a3d   ; fin de ocho_a_vram
borra_celdas:		; Pone celdas a A en la VRAM; nadie la llama
	push bc			;8a3e   ; guarda BC mientras llama a a_vram y linea_de_abajo
	srl b		;8a3f   ; B: entre 2
	jr nc,borra_celdas_1		;8a41   ; no: adelante, a 0x8A44: A en la direccion HL de la VRAM
	inc b			;8a43
borra_celdas_1:
	push bc			;8a44   ; guarda BC mientras llama a a_vram y linea_de_abajo
	push af			;8a45   ; guarda A y banderas mientras llama a a_vram y linea_de_abajo
	push hl			;8a46   ; guarda HL mientras llama a a_vram
	ld de,00008h		;8a47
borra_celdas_2:
	call a_vram		;8a4a   ; A en la direccion HL de la VRAM
	add hl,de			;8a4d   ; HL + DE
	djnz borra_celdas_2		;8a4e   ; repite desde 0x8A4A, B vueltas: A en la direccion HL de la VRAM
	pop hl			;8a50   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8a51   ; HL, la linea siguiente de la pantalla
	pop af			;8a54   ; A y banderas otra vez, como en 0x8A45
	pop bc			;8a55   ; BC otra vez, como en 0x8A44
	dec c			;8a56
	jr nz,borra_celdas_1		;8a57   ; no: atras, a 0x8A44: A en la direccion HL de la VRAM
	pop bc			;8a59   ; BC otra vez, como en 0x8A3E
	ret			;8a5a   ; fin de borra_celdas
pinta_celdas:		; Pone un rectangulo de losetas; nadie la llama
	srl b		;8a5b   ; B: entre 2
	ld e,a			;8a5d
pinta_celdas_1:
	push bc			;8a5e   ; guarda BC mientras llama a fila_del_mapa
	push hl			;8a5f   ; guarda HL: el bucle lo gasta
pinta_celdas_2:
	ld (hl),e			;8a60
	inc hl			;8a61   ; HL al byte siguiente, para la proxima
	djnz pinta_celdas_2		;8a62   ; repite desde 0x8A60, B vueltas: la fila siguiente del mapa
	pop hl			;8a64   ; HL otra vez: la fila siguiente del mapa
	call fila_del_mapa		;8a65   ; la fila siguiente del mapa
	pop bc			;8a68   ; BC otra vez, como en 0x8A5E
	dec c			;8a69
	jr nz,pinta_celdas_1		;8a6a   ; no: atras, a 0x8A5E
	ret			;8a6c   ; fin de pinta_celdas
borra_filas:		; Filas enteras, con FILVRM; nadie la llama
	push ix		;8a6d   ; guarda IX mientras llama a llama_bios
	sla b		;8a6f   ; B: x 2
	sla b		;8a71   ; B: x 2
	sla b		;8a73   ; B: x 2
borra_filas_1:
	push bc			;8a75   ; guarda BC mientras llama a llama_bios
	push hl			;8a76   ; guarda HL mientras llama a llama_bios
	push af			;8a77   ; guarda A y banderas mientras llama a llama_bios
	ld c,b			;8a78
	ld b,000h		;8a79   ; 0 vueltas
	ld ix,00056h		;8a7b   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;8a7f   ; la rutina IX de la BIOS
	pop af			;8a82   ; A y banderas otra vez, como en 0x8A77
	pop hl			;8a83   ; HL otra vez, como en 0x8A76
	inc h			;8a84
	pop bc			;8a85   ; BC otra vez, como en 0x8A75
	dec c			;8a86
	jr nz,borra_filas_1		;8a87   ; no: atras, a 0x8A75: 0 vueltas
	pop ix		;8a89   ; IX otra vez, como en 0x8A6D
	ret			;8a8b   ; fin de borra_filas
suelto_2:		; Un ret al que no llega nadie
	ret			;8a8c   ; nada que hacer aqui
pinta_el_mapa:		; Pinta el mapa entero; nadie la llama
	ld bc,00000h		;8a8d   ; linea 0, columna 0
	call dir_cuadro		;8a90   ; DE, la direccion de B y C en el cuadro
	ex de,hl			;8a93   ; HL pasa a DE: DE, la direccion de B y C en el cuadro
	ld a,(073edh)		;8a94   ; ancho de la ventana, en medias losetas
	ld b,a			;8a97   ; ancho de la ventana, en medias losetas, a B
	ld a,(073ebh)		;8a98   ; alto de la ventana, en puntos
	ld c,a			;8a9b   ; alto de la ventana, en puntos, a C
	xor a			;8a9c   ; A a cero, para pone un rectangulo de losetas
	jp pinta_celdas		;8a9d   ; pone un rectangulo de losetas
fila_del_mapa:		; La fila siguiente del mapa; nadie la llama
	ld a,020h		;8aa0
	add a,l			;8aa2
	ld l,a			;8aa3
	ret nc			;8aa4   ; sale de fila_del_mapa si no hay acarreo
	inc h			;8aa5
	ret			;8aa6   ; fin de fila_del_mapa
linea_de_abajo:		; HL, la linea siguiente de la pantalla
	inc l			;8aa7
	ld a,l			;8aa8
	and 007h		;8aa9   ; A: solo los bits de 7
	ret nz			;8aab   ; sale de linea_de_abajo si no es cero
	dec l			;8aac
	ld a,l			;8aad
	and 0f8h		;8aae   ; A: solo los bits de 0xF8
	ld l,a			;8ab0
	inc h			;8ab1
	ret			;8ab2   ; fin de linea_de_abajo
pinta_losetas_de:		; 128 losetas de la lista HL
	ld b,080h		;8ab3   ; 128 vueltas
pinta_losetas_de_1:
	push bc			;8ab5   ; guarda BC mientras llama a a_vram
	push de			;8ab6   ; guarda DE mientras llama a a_vram
	push hl			;8ab7   ; guarda HL mientras llama a a_vram
	ld l,(hl)			;8ab8
	ld h,000h		;8ab9   ; H a cero, para multiplicar solo L
	add hl,hl			;8abb   ; HL x 2, y quedan 3
	add hl,hl			;8abc   ; HL x 2, y quedan 2
	add hl,hl			;8abd   ; HL x 2, y quedan 1
	add hl,hl			;8abe   ; HL x 2, y ya esta
	ld bc,097f4h		;8abf   ; los dibujos y colores del marcador
	add hl,bc			;8ac2   ; HL + los dibujos y colores del marcador
	ld b,008h		;8ac3   ; 8 vueltas
	ex de,hl			;8ac5   ; HL pasa a DE: 8 vueltas
	push hl			;8ac6   ; guarda HL mientras llama a a_vram
pinta_losetas_de_2:
	ld a,(de)			;8ac7   ; lee el byte que toca: A en la direccion HL de la VRAM
	call a_vram		;8ac8   ; A en la direccion HL de la VRAM
	inc hl			;8acb   ; HL al byte siguiente, para la proxima
	inc de			;8acc   ; DE al byte siguiente, para la proxima
	djnz pinta_losetas_de_2		;8acd   ; repite desde 0x8AC7, 8 vueltas: A en la direccion HL de la VRAM
	pop hl			;8acf   ; HL otra vez: 8 vueltas
	set 5,h		;8ad0   ; pone el bit 5 de H
	ld b,008h		;8ad2   ; 8 vueltas
pinta_losetas_de_3:
	ld a,(de)			;8ad4   ; lee el byte que toca: A en la direccion HL de la VRAM
	call a_vram		;8ad5   ; A en la direccion HL de la VRAM
	inc hl			;8ad8   ; HL al byte siguiente, para la proxima
	inc de			;8ad9   ; DE al byte siguiente, para la proxima
	djnz pinta_losetas_de_3		;8ada   ; repite desde 0x8AD4, 8 vueltas: A en la direccion HL de la VRAM
	pop hl			;8adc   ; HL otra vez, como en 0x8AB7
	inc hl			;8add   ; HL al byte siguiente, para la proxima
	pop de			;8ade   ; DE otra vez, como en 0x8AB6
	ld a,e			;8adf
	add a,008h		;8ae0   ; A + 8
	ld e,a			;8ae2
	jr nc,pinta_losetas_de_4		;8ae3   ; no: adelante, a 0x8AE6
	inc d			;8ae5
pinta_losetas_de_4:
	pop bc			;8ae6   ; BC otra vez, como en 0x8AB5
	djnz pinta_losetas_de_1		;8ae7   ; repite desde 0x8AB5, 128 vueltas
	ret			;8ae9   ; fin de pinta_losetas_de
pinta_en_medias:		; Un dibujo de media loseta de ancho por paso
	ld b,(hl)			;8aea
	inc hl			;8aeb   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8aec
	inc hl			;8aed   ; HL al byte siguiente, para la proxima
	ex de,hl			;8aee   ; HL pasa a DE, y al reves
pinta_en_medias_1:
	push bc			;8aef   ; guarda BC mientras llama a linea_de_medias y linea_de_abajo
	push de			;8af0   ; guarda DE mientras llama a linea_de_medias y linea_de_abajo
	push hl			;8af1   ; guarda HL mientras llama a linea_de_medias
	call linea_de_medias		;8af2   ; una linea de ese dibujo
	pop hl			;8af5   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8af6   ; HL, la linea siguiente de la pantalla
	pop de			;8af9   ; DE otra vez, como en 0x8AF0
	pop bc			;8afa   ; BC otra vez, como en 0x8AEF
	ld a,b			;8afb
	add a,e			;8afc
	ld e,a			;8afd
	jr nc,pinta_en_medias_2		;8afe   ; no: adelante, a 0x8B01
	inc d			;8b00
pinta_en_medias_2:
	dec c			;8b01
	jr nz,pinta_en_medias_1		;8b02   ; no: atras, a 0x8AEF: una linea de ese dibujo
	ret			;8b04   ; fin de pinta_en_medias
linea_de_medias:		; Una linea de ese dibujo
	ld a,(08c9dh)		;8b05   ; el resto de la X, en medias losetas
	or a			;8b08   ; el resto de la X, en medias losetas: es cero?
	jr z,linea_de_medias_2		;8b09   ; si: adelante, a 0x8B24: A, lo que hay en la direccion HL
linea_de_medias_1:
	ld a,(de)			;8b0b   ; lee el byte que toca
	rlca			;8b0c   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;8b0d   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;8b0e   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;8b0f   ; el resto de la X, en medias losetas: gira a la izquierda
	and 00fh		;8b10   ; el resto de la X, en medias losetas: solo los bits de 0x0F
	ld c,a			;8b12   ; el resto de la X, en medias losetas, a C
	call de_vram		;8b13   ; A, lo que hay en la direccion HL
	and 0f0h		;8b16   ; lo que hay en la VRAM: solo los bits de 0xF0
	or c			;8b18   ; lo que hay en la VRAM, junto con C
	call a_vram		;8b19   ; A en la direccion HL de la VRAM
	ld a,l			;8b1c
	add a,008h		;8b1d   ; A + 8
	ld l,a			;8b1f
	inc de			;8b20   ; DE al byte siguiente, para la proxima
	djnz linea_de_medias_2		;8b21   ; repite desde 0x8A24, B vueltas
	ret			;8b23   ; fin de linea_de_medias
linea_de_medias_2:
	ld a,(de)			;8b24   ; lee el byte que toca
	and 0f0h		;8b25   ; el resto de la X, en medias losetas: solo los bits de 0xF0
	ld c,a			;8b27   ; el resto de la X, en medias losetas, a C
	call de_vram		;8b28   ; A, lo que hay en la direccion HL
	and 00fh		;8b2b   ; lo que hay en la VRAM: solo los bits de 0x0F
	or c			;8b2d   ; lo que hay en la VRAM, junto con C
	call a_vram		;8b2e   ; A en la direccion HL de la VRAM
	inc de			;8b31   ; DE al byte siguiente, para la proxima
	djnz linea_de_medias_1		;8b32   ; repite desde 0x8B0B, B vueltas
	ret			;8b34   ; fin de linea_de_medias
pinta_losetas_lista:		; Un rectangulo de losetas con su mapa; nadie la llama
	ld (08b9fh),hl		;8b35   ; guarda los dibujos que se usan
	ld (08ba1h),de		;8b38   ; guarda los colores que se usan
	call dir_vram		;8b3c   ; DE, la direccion de B y C en la pantalla
	ld b,(iy+000h)		;8b3f   ; la loseta
	ld c,(iy+001h)		;8b42   ; filas
	inc iy		;8b45   ; IY al byte siguiente
	inc iy		;8b47   ; IY al byte siguiente
pinta_losetas_lista_1:
	push bc			;8b49   ; guarda BC mientras llama a ocho_a_vram y linea_de_abajo
	push de			;8b4a   ; guarda DE, que saldra en HL
	push ix		;8b4b   ; guarda IX mientras llama a ocho_a_vram
pinta_losetas_lista_2:
	push bc			;8b4d   ; guarda BC mientras llama a ocho_a_vram
	push de			;8b4e   ; guarda DE mientras llama a ocho_a_vram
	ld a,(iy+000h)		;8b4f   ; la loseta
	ld l,a			;8b52   ; la loseta, a L
	ld h,000h		;8b53
	ld bc,(08ba1h)		;8b55   ; los colores que se usan
	add hl,bc			;8b59   ; HL + los colores que se usan
	ld a,(hl)			;8b5a   ; lee el byte que toca: el color de esa celda
	ld (ix+000h),a		;8b5b   ; guarda el color de esa celda
	ld a,(iy+000h)		;8b5e   ; la loseta
	or a			;8b61   ; la loseta: es cero?
	ld l,a			;8b62   ; la loseta, a L
	ld h,000h		;8b63   ; H a cero, para multiplicar solo L
	add hl,hl			;8b65   ; x 8: la loseta
	add hl,hl			;8b66   ; x 8: la loseta
	add hl,hl			;8b67   ; x 8: la loseta
	ld bc,(08b9fh)		;8b68   ; los dibujos que se usan
	add hl,bc			;8b6c   ; HL + los dibujos que se usan
	call ocho_a_vram		;8b6d   ; ocho bytes de HL a la VRAM
	inc ix		;8b70   ; IX al byte siguiente
	inc iy		;8b72   ; IY al byte siguiente
	pop de			;8b74   ; DE otra vez, como en 0x8B4E
	pop bc			;8b75   ; BC otra vez, como en 0x8B4D
	inc de			;8b76   ; DE al byte siguiente, para la proxima
	djnz pinta_losetas_lista_2		;8b77   ; repite desde 0x8B4D, B vueltas: la loseta
	pop ix		;8b79   ; IX otra vez: HL, la linea siguiente de la pantalla
	ld bc,00020h		;8b7b   ; 32: una fila del mapa mas abajo
	add ix,bc		;8b7e   ; IX, 32 mas: a lo que sigue
	pop hl			;8b80   ; HL, con lo que habia en DE
	call linea_de_abajo		;8b81   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8b84   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8b87   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8b8a   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8b8d   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8b90   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8b93   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8b96   ; HL, la linea siguiente de la pantalla
	ex de,hl			;8b99   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop bc			;8b9a   ; BC otra vez, como en 0x8B49
	dec c			;8b9b
	jr nz,pinta_losetas_lista_1		;8b9c   ; no: atras, a 0x8B49
	ret			;8b9e   ; fin de pinta_losetas_lista

; ----------------------------------------------------------------------
; DATOS que_dibujos: Los dibujos y colores de la rutina de antes
;   0x8b9f..0x8ba3  (4 bytes)
DATA_que_dibujos:
	defb 0ffh,0ffh,0ffh,0ffh	; 8b9f

; ======================================================================
; CODIGO 0x8ba3..0x8c15  (114 bytes)
; ======================================================================


pinta_marcador:		; El marcador, de la tabla 0x9D74
	ld de,01400h		;8ba3   ; donde van: 0x1400
	ld hl,09d74h		;8ba6   ; las losetas del marcador
	jp pinta_losetas_de		;8ba9   ; 128 losetas de la lista HL
intercambia:		; Cambia B bytes de HL por los de DE
	ld a,(de)			;8bac   ; lee el byte que toca
	ld c,(hl)			;8bad
	ld (hl),a			;8bae   ; lo guarda en las losetas del marcador
	ld a,c			;8baf
	ld (de),a			;8bb0   ; lo guarda donde apunta DE
	inc hl			;8bb1   ; HL al byte siguiente de las losetas del marcador
	inc de			;8bb2   ; DE al byte siguiente, para la proxima
	djnz intercambia		;8bb3   ; repite desde 0x8BAC, B vueltas
	ret			;8bb5   ; fin de intercambia
anima_agua:		; Las losetas del agua, por turnos
	ld hl,(08d73h)		;8bb6   ; la X del heroe
	ld de,00ec0h		;8bb9   ; el agua empieza en la X 3.776
	or a			;8bbc   ; sin acarreo, para restar bien
	sbc hl,de		;8bbd   ; la X del heroe - el agua empieza en la X 3.776
	ret c			;8bbf   ; sale de anima_agua si hay acarreo
	push iy		;8bc0   ; guarda IY mientras llama a intercambia
	ld iy,067b9h		;8bc2   ; las parejas de losetas del agua que se cambian entre si
	ld b,005h		;8bc6   ; cinco parejas de losetas
anima_agua_1:
	push bc			;8bc8   ; guarda BC mientras llama a intercambia
	ld l,(iy+000h)		;8bc9   ; una loseta
	ld h,(iy+001h)		;8bcc   ; una loseta, byte alto
	ld e,(iy+002h)		;8bcf   ; con la que se cambia
	ld d,(iy+003h)		;8bd2   ; con la que se cambia, byte alto
	ld b,008h		;8bd5   ; cuantos bytes: 8
	call intercambia		;8bd7   ; cambia B bytes de HL por los de DE
	ld de,00004h		;8bda   ; 4: para sumarlo
	add iy,de		;8bdd   ; IY, 4 mas: a lo que sigue
	pop bc			;8bdf   ; BC otra vez, como en 0x8BC8
	djnz anima_agua_1		;8be0   ; repite desde 0x8BC8, 5 vueltas: una loseta
	pop iy		;8be2   ; IY otra vez, como en 0x8BC0
	ret			;8be4   ; fin de anima_agua
escribe_numero:		; HL, con las cifras que siguen a la E
	push ix		;8be5   ; guarda IX mientras llama a a_decimal y escribe_cifras
	push bc			;8be7   ; guarda BC mientras llama a a_decimal
	push de			;8be8   ; guarda DE mientras llama a a_decimal
	call a_decimal		;8be9   ; HL en cinco cifras, en 0x8C67
	pop de			;8bec   ; DE otra vez: cifras de 0x8C67 hasta
	pop bc			;8bed   ; BC otra vez: cifras de 0x8C67 hasta
	add ix,de		;8bee   ; IX + DE
	call escribe_cifras		;8bf0   ; cifras de 0x8C67 hasta 0xFF
	pop ix		;8bf3   ; IX otra vez, como en 0x8BE5
	ret			;8bf5   ; fin de escribe_numero
escribe_cifras:		; Cifras de 0x8C67 hasta 0xFF
	ld a,(ix+000h)		;8bf6   ; la cifra
	bit 7,a		;8bf9   ; bit 7 de la cifra?
	ret nz			;8bfb   ; sale de escribe_cifras si no es cero: la cifra
	add a,a			;8bfc   ; x 2: la cifra
	ld hl,08c15h		;8bfd   ; donde esta cada cifra
	ld e,a			;8c00   ; la cifra + la cifra, a E
	ld d,000h		;8c01   ; D a cero: solo cuenta E
	add hl,de			;8c03   ; donde esta cada cifra + DE
	ld e,(hl)			;8c04   ; E, byte bajo de donde esta cada cifra
	inc hl			;8c05   ; HL al byte siguiente de donde esta cada cifra
	ld d,(hl)			;8c06   ; D, byte alto de donde esta cada cifra
	ex de,hl			;8c07   ; HL pasa a DE: donde esta cada cifra
	push bc			;8c08   ; guarda BC mientras llama a pinta_cifra
	call pinta_cifra		;8c09   ; el dibujo, en su sitio de la VRAM
	pop bc			;8c0c   ; BC otra vez, como en 0x8C08
	ld a,004h		;8c0d
	add a,c			;8c0f
	ld c,a			;8c10
	inc ix		;8c11   ; IX al byte siguiente
	jr escribe_cifras		;8c13   ; cifras de 0x8C67 hasta 0xFF

; ----------------------------------------------------------------------
; DATOS tabla_cifras: Donde esta cada cifra
;   0x8c15..0x8c29  (20 bytes)
DATA_tabla_cifras:
	defb 0d1h,071h,003h,072h,035h,072h,067h,072h,099h,072h,0cbh,072h,0fdh,072h,02fh,073h	; 8c15  .q.r5rgr.r.r.r/s
	defb 061h,073h,093h,073h	; 8c25

; ======================================================================
; CODIGO 0x8c29..0x8c44  (27 bytes)
; ======================================================================


pinta_cifra:		; El dibujo, en su sitio de la VRAM
	push hl			;8c29   ; guarda HL mientras llama a dir_vram
	call dir_vram		;8c2a   ; DE, la direccion de B y C en la pantalla
	pop hl			;8c2d   ; HL otra vez, como en 0x8C29
	jp pinta_en_medias		;8c2e   ; un dibujo de media loseta de ancho por paso
truco:		; E y V a la vez: energia, 99
	ld hl,067cdh		;8c31   ; el truco
	push ix		;8c34   ; guarda IX mientras llama a lee_teclas
	call lee_teclas		;8c36   ; C, las teclas de la lista HL
	pop ix		;8c39   ; IX otra vez: las dos teclas a la vez
	xor 003h		;8c3b   ; las dos teclas a la vez
	ret nz			;8c3d   ; sale de truco si no es cero: las dos teclas a la vez
	ld a,063h		;8c3e   ; 99 de energia
	ld (096f2h),a		;8c40   ; guarda la energia
	ret			;8c43   ; fin de truco

; ----------------------------------------------------------------------
; DATOS memoria: Las variables, las fichas y los mapas; en la cinta, 0xFF
;   0x8c44..0x97f4  (2992 bytes)
DATA_memoria:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ca4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ce4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8da4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8db4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8de4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8df4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ea4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8eb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ec4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ed4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ee4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ef4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fa4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fe4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ff4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9004  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9014  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9024  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9034  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9044  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9054  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9064  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9074  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9084  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9094  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9104  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9114  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9124  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9134  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9144  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9154  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9164  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9174  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9184  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9194  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9204  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9214  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9224  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9234  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9244  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9254  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9264  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9274  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9284  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9294  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9304  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9314  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9324  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9334  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9344  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9354  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9364  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9374  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9384  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9394  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9404  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9414  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9424  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9434  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9444  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9454  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9464  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9474  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9484  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9494  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9504  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9514  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9524  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9534  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9544  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9554  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9564  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9574  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9584  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9594  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9604  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9614  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9624  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9634  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9644  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9654  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9664  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9674  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9684  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9694  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9704  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9714  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9724  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9734  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9744  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9754  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9764  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9774  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9784  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9794  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97e4  ................

; ----------------------------------------------------------------------
; DATOS dibujos_marcador: Las losetas del marcador: dibujo y color, 16 bytes
;   cada una
;   0x97f4..0x9d74  (1408 bytes)
DATA_dibujos_marcador:
	defb 000h,000h,000h,000h,000h,000h,000h,003h,011h,011h,011h,011h,011h,011h,011h,061h	; 97f4  ...............a
	defb 000h,000h,000h,003h,00fh,03ch,0f0h,0c0h,011h,011h,011h,061h,061h,061h,061h,061h	; 9804  .....<.....aaaaa
	defb 000h,000h,000h,0c0h,0f0h,0fch,0fch,0fch,011h,011h,011h,061h,061h,061h,061h,061h	; 9814  ...........aaaaa
	defb 000h,000h,000h,003h,00fh,03fh,0f3h,0f3h,011h,011h,011h,061h,061h,061h,061h,061h	; 9824  .....?.....aaaaa
	defb 000h,000h,000h,0c0h,0f3h,0f3h,0f3h,0f3h,011h,011h,011h,061h,061h,061h,061h,061h	; 9834  ...........aaaaa
	defb 000h,000h,000h,0c3h,003h,003h,033h,033h,011h,011h,011h,061h,061h,061h,061h,061h	; 9844  ......33...aaaaa
	defb 000h,000h,000h,000h,0c0h,0f0h,0f3h,0f3h,011h,011h,011h,011h,061h,061h,061h,061h	; 9854  ............aaaa
	defb 000h,000h,000h,00fh,03fh,0ffh,0cfh,0cfh,011h,011h,011h,061h,061h,061h,061h,061h	; 9864  ....?......aaaaa
	defb 000h,000h,000h,000h,0c0h,0c0h,0c3h,00fh,011h,011h,011h,011h,061h,061h,061h,061h	; 9874  ............aaaa
	defb 000h,000h,000h,00eh,03fh,0ffh,0dfh,01fh,011h,011h,011h,061h,061h,061h,061h,061h	; 9884  ....?......aaaaa
	defb 000h,007h,00ch,00ch,00ch,00ch,00ch,00ch,011h,051h,051h,051h,051h,051h,051h,051h	; 9894  .........QQQQQQQ
	defb 000h,01eh,033h,033h,033h,033h,033h,033h,011h,051h,051h,051h,051h,051h,051h,051h	; 98a4  ..333333.QQQQQQQ
	defb 000h,03fh,033h,03ch,033h,030h,030h,000h,011h,051h,051h,051h,051h,051h,051h,011h	; 98b4  .?3<300..QQQQQQ.
	defb 000h,03ch,030h,00ch,03ch,000h,000h,000h,011h,051h,051h,051h,051h,011h,011h,011h	; 98c4  .<0.<....QQQQ...
	defb 000h,078h,0cch,0fch,0cch,000h,000h,000h,011h,051h,051h,051h,051h,011h,011h,011h	; 98d4  .x.......QQQQ...
	defb 000h,0fch,0cch,0f0h,0cch,000h,000h,000h,011h,051h,051h,051h,051h,011h,011h,011h	; 98e4  .........QQQQ...
	defb 000h,0c7h,0cch,0cch,0cch,0cch,00ch,00ch,011h,051h,051h,051h,051h,051h,051h,051h	; 98f4  .........QQQQQQQ
	defb 000h,087h,0cch,0cch,0cch,0c7h,0c3h,0c3h,011h,051h,051h,051h,051h,051h,051h,051h	; 9904  .........QQQQQQQ
	defb 000h,000h,000h,000h,003h,00fh,03ch,030h,011h,011h,011h,011h,061h,061h,061h,061h	; 9914  ......<0....aaaa
	defb 000h,000h,000h,0f0h,0fch,03fh,03fh,03fh,011h,011h,011h,061h,061h,061h,061h,061h	; 9924  .....???...aaaaa
	defb 000h,000h,000h,000h,003h,00fh,03ch,03ch,011h,011h,011h,011h,061h,061h,061h,061h	; 9934  ......<<....aaaa
	defb 000h,000h,000h,0f0h,0fch,0fch,0fch,0f0h,011h,011h,011h,061h,061h,061h,061h,061h	; 9944  ...........aaaaa
	defb 000h,000h,000h,0c0h,0f0h,0f0h,0f3h,0f3h,011h,011h,011h,061h,061h,061h,061h,061h	; 9954  ...........aaaaa
	defb 000h,000h,000h,00fh,03fh,0ffh,0cfh,0cch,011h,011h,011h,061h,061h,061h,061h,061h	; 9964  ....?......aaaaa
	defb 000h,000h,000h,000h,0c0h,0c3h,00fh,00fh,011h,011h,011h,011h,061h,061h,061h,061h	; 9974  ............aaaa
	defb 000h,000h,000h,03ch,0ffh,0ffh,03fh,03ch,011h,011h,011h,061h,061h,061h,061h,061h	; 9984  ...<..?<...aaaaa
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,011h,011h,011h,011h,011h,011h	; 9994  ................
	defb 000h,000h,000h,00ch,000h,00ch,03fh,0ffh,011h,011h,011h,0f1h,011h,0f1h,0f1h,0f1h	; 99a4  ......?.........
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,011h,011h,011h,011h,011h,011h,011h,0f1h	; 99b4  ................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,081h,081h,081h,081h,081h,081h,081h,081h	; 99c4  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c3h,081h,081h,081h,081h,081h,081h,081h,081h	; 99d4  ................
	defb 0fch,0fch,0fch,0fch,0fch,0f0h,0c0h,000h,081h,081h,081h,081h,081h,081h,081h,011h	; 99e4  ................
	defb 0f3h,0f3h,0f3h,0f3h,0f3h,03ch,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 99f4  .....<..........
	defb 0f3h,0f3h,0f3h,0c3h,003h,003h,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9a04  ................
	defb 033h,033h,033h,033h,0cfh,08ch,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9a14  3333............
	defb 0f3h,0f3h,0f3h,0c3h,003h,000h,000h,000h,081h,081h,081h,081h,081h,011h,011h,011h	; 9a24  ................
	defb 0cch,0f0h,0c0h,0c3h,0cch,0f0h,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9a34  ................
	defb 00fh,00fh,0cfh,00fh,00fh,00fh,00fh,00fh,081h,081h,081h,081h,081h,081h,081h,081h	; 9a44  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01eh,01ch,081h,081h,081h,081h,081h,081h,081h,081h	; 9a54  ................
	defb 00ch,00ch,00ch,00ch,00ch,00fh,00ch,000h,041h,041h,041h,041h,041h,041h,041h,011h	; 9a64  ........AAAAAAA.
	defb 033h,033h,03ch,030h,0c0h,000h,000h,000h,041h,041h,041h,041h,041h,011h,011h,011h	; 9a74  33<0....AAAAA...
	defb 0e0h,03ch,00fh,000h,003h,00fh,03eh,0f8h,0f1h,0f1h,0f1h,011h,0f1h,0f1h,0f1h,0f1h	; 9a84  .<....>.........
	defb 000h,003h,00fh,000h,0e0h,0c0h,023h,023h,011h,0f1h,0f1h,011h,0f1h,0f1h,0f1h,0f1h	; 9a94  ......##........
	defb 0e0h,0c0h,000h,000h,000h,000h,000h,0c0h,0f1h,0f1h,011h,011h,011h,011h,011h,0f1h	; 9aa4  ................
	defb 007h,001h,000h,000h,000h,000h,000h,000h,041h,041h,011h,011h,011h,011h,011h,011h	; 9ab4  ........AA......
	defb 0c3h,0c3h,053h,00fh,003h,000h,000h,000h,041h,041h,041h,041h,041h,011h,011h,011h	; 9ac4  ..S.....AAAAA...
	defb 030h,030h,030h,030h,030h,030h,030h,00ch,081h,081h,081h,081h,081h,081h,081h,081h	; 9ad4  0000000.........
	defb 03fh,03fh,03ch,030h,0c0h,000h,000h,000h,081h,081h,081h,081h,081h,011h,011h,011h	; 9ae4  ??<0............
	defb 03ch,03ch,03ch,03ch,03ch,01fh,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9af4  <<<<<...........
	defb 0c0h,000h,00ch,030h,0c0h,000h,000h,000h,081h,011h,081h,081h,081h,011h,011h,011h	; 9b04  ...0............
	defb 0f0h,0cch,0c3h,0c3h,0c3h,0c3h,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9b14  ................
	defb 00fh,00fh,00fh,0cfh,0cfh,003h,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9b24  ................
	defb 030h,0c0h,003h,00ch,030h,0c0h,000h,000h,081h,081h,081h,081h,081h,081h,011h,011h	; 9b34  0...0...........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,0f1h,011h,011h,011h,011h,011h,011h,011h	; 9b44  ................
	defb 0ffh,0ffh,03fh,00ch,000h,00ch,000h,000h,0f1h,0f1h,0f1h,0f1h,011h,0f1h,011h,011h	; 9b54  ..?.............
	defb 0ffh,0c0h,000h,000h,000h,000h,000h,000h,0f1h,0f1h,011h,011h,011h,011h,011h,011h	; 9b64  ................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,0f1h,011h,011h,011h,011h,011h,011h,011h	; 9b74  ................
	defb 003h,003h,003h,003h,00fh,033h,003h,003h,081h,081h,081h,081h,081h,081h,081h,081h	; 9b84  .....3..........
	defb 0cch,0f0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,081h,081h,081h,081h,081h,081h,081h,081h	; 9b94  ................
	defb 003h,00ch,030h,030h,030h,030h,030h,030h,071h,071h,071h,071h,071h,071h,071h,071h	; 9ba4  ..000000qqqqqqqq
	defb 0c0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,071h,071h,071h,071h,071h,071h,071h,071h	; 9bb4  ........qqqqqqqq
	defb 00fh,00fh,00fh,00fh,03fh,0cfh,00fh,00fh,081h,081h,081h,081h,081h,081h,081h,081h	; 9bc4  ....?...........
	defb 030h,0c0h,030h,00ch,003h,003h,003h,003h,081h,081h,081h,081h,081h,081h,081h,081h	; 9bd4  0.0.............
	defb 000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,011h,011h,011h,011h,011h,081h,081h,081h	; 9be4  ................
	defb 000h,000h,000h,020h,010h,008h,004h,01ah,011h,011h,011h,0a1h,0a1h,0a1h,0a1h,0a1h	; 9bf4  ... ............
	defb 001h,003h,006h,035h,0e5h,085h,002h,001h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9c04  ...5............
	defb 020h,0c0h,040h,040h,040h,040h,040h,0c0h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9c14   .@@@@@.........
	defb 020h,020h,020h,000h,01fh,000h,003h,00ch,0f1h,0f1h,0f1h,011h,0f1h,011h,0f1h,0f1h	; 9c24     .............
	defb 0f0h,03ch,00fh,003h,0e0h,0d0h,010h,0d0h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9c34  .<..............
	defb 000h,000h,000h,0c0h,0f0h,03ch,000h,000h,011h,011h,011h,0f1h,0f1h,0f1h,011h,011h	; 9c44  .....<..........
	defb 000h,000h,000h,000h,010h,020h,040h,0b0h,011h,011h,011h,011h,0a1h,0a1h,0a1h,0a1h	; 9c54  ..... @.........
	defb 003h,000h,000h,000h,000h,000h,000h,000h,081h,011h,011h,011h,011h,011h,011h,011h	; 9c64  ................
	defb 000h,0c0h,030h,03ch,03fh,03fh,03fh,03fh,011h,081h,081h,081h,081h,081h,081h,081h	; 9c74  ..0<????........
	defb 003h,003h,003h,003h,003h,003h,00ch,030h,091h,091h,091h,091h,091h,091h,091h,091h	; 9c84  .......0........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,091h,091h,091h,091h,091h,011h,011h,011h	; 9c94  ................
	defb 030h,030h,030h,030h,030h,033h,00fh,000h,071h,071h,071h,071h,071h,071h,071h,011h	; 9ca4  000003..qqqqqqq.
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0c0h,000h,000h,071h,071h,071h,071h,071h,071h,011h,011h	; 9cb4  ........qqqqqq..
	defb 00fh,00fh,00fh,00fh,00fh,00ch,030h,0c0h,091h,091h,091h,091h,091h,091h,091h,091h	; 9cc4  ......0.........
	defb 003h,003h,003h,003h,003h,003h,000h,000h,091h,091h,091h,091h,091h,091h,011h,011h	; 9cd4  ................
	defb 071h,0c2h,082h,04ch,030h,000h,000h,000h,0a1h,0a1h,0a1h,0a1h,0a1h,011h,011h,011h	; 9ce4  q..L0...........
	defb 000h,0ffh,080h,0afh,09fh,0afh,080h,0ffh,011h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9cf4  ................
	defb 033h,0d7h,057h,054h,057h,05ch,050h,0c0h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 9d04  3.WTW\P.........
	defb 0d0h,0d0h,030h,0c0h,000h,000h,000h,000h,0f1h,0f1h,0f1h,0f1h,011h,011h,011h,011h	; 9d14  ..0.............
	defb 001h,002h,005h,001h,000h,000h,000h,000h,0a1h,0a1h,0a1h,0a1h,011h,011h,011h,011h	; 9d24  ................
	defb 03ch,00eh,006h,001h,088h,070h,000h,000h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,011h,011h	; 9d34  <....p..........
	defb 000h,000h,040h,030h,00ch,003h,000h,000h,011h,011h,091h,091h,091h,091h,011h,011h	; 9d44  ..@0............
	defb 03fh,03fh,03fh,03ch,030h,0c0h,000h,000h,091h,091h,091h,091h,091h,091h,011h,011h	; 9d54  ???<0...........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0c0h,000h,000h,071h,071h,071h,071h,071h,071h,011h,011h	; 9d64  ........qqqqqq..

; ----------------------------------------------------------------------
; DATOS marcador: El marcador: que loseta va en cada celda
;   0x9d74..0x9df4  (128 bytes)
DATA_marcador:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 9d74  ................
	defb 010h,011h,012h,013h,014h,015h,003h,016h,017h,018h,019h,01ah,01ah,01bh,01ch,01ah	; 9d84  ................
	defb 01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,027h,028h,01ah,029h,02ah,02bh	; 9d94  ... !"#$%&'(.)*+
	defb 02ch,02dh,02eh,02fh,030h,031h,020h,023h,032h,033h,034h,01ah,035h,036h,037h,038h	; 9da4  ,-./01 #234.5678
	defb 039h,03ah,03bh,03ch,03bh,03ch,03bh,03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h	; 9db4  9:;<;<;<=>?@ABCD
	defb 045h,046h,047h,048h,03bh,03ch,03bh,03ch,03bh,03ch,03bh,03ch,03bh,03ch,03bh,03ch	; 9dc4  EFGH;<;<;<;<;<;<
	defb 049h,04ah,04bh,04ch,04bh,04ch,04bh,04ch,04dh,04eh,04ah,04fh,01ah,050h,051h,052h	; 9dd4  IJKLKLKLMNJO.PQR
	defb 053h,054h,055h,056h,04bh,04ch,04bh,04ch,04bh,04ch,04bh,04ch,04bh,04ch,04bh,04ch	; 9de4  STUVKLKLKLKLKLKL

; ----------------------------------------------------------------------
; DATOS cuadro: Aqui se monta el cuadro, desde 0xA000; en la cinta, 0xFF
;   0x9df4..0xb000  (4620 bytes)
DATA_cuadro:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9df4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ea4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9eb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ec4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ed4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ee4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ef4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fa4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fe4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ff4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a004  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a014  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a024  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a034  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a044  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a054  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a064  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a074  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a084  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a094  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a104  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a114  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a124  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a134  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a144  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a154  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a164  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a174  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a184  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a194  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a204  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a214  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a224  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a234  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a244  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a254  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a264  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a274  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a284  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a294  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a304  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a314  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a324  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a334  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a344  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a354  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a364  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a374  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a384  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a394  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a404  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a414  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a424  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a434  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a444  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a454  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a464  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a474  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a484  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a494  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a504  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a514  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a524  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a534  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a544  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a554  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a564  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a574  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a584  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a594  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a604  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a614  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a624  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a634  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a644  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a654  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a664  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a674  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a684  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a694  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a704  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a714  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a724  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a734  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a744  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a754  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a764  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a774  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a784  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a794  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a804  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a814  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a824  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a834  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a844  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a854  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a864  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a874  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a884  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a894  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a904  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a914  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a924  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a934  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a944  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a954  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a964  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a974  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a984  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a994  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaa4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aab4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aac4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aad4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aae4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aba4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abe4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aca4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ace4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ada4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; add4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ade4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aea4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aed4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aef4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afa4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afe4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aff4  ............
