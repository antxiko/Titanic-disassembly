; ==========================================================================
; TITANIC - MSX (Topo Soft) - el que lee los cuatro bloques, cara B
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0fde8


; ======================================================================
; CODIGO 0xfde8..0xfeda  (242 bytes)
; ======================================================================


carga_los_cuatro_bloques:		; Los tres de datos, el programa y a jugar
	ld sp,04e20h		;fde8   ; la pila, por debajo de los datos
	ld ix,0639ch		;fdeb   ; el primer bloque de datos
	ld de,01c64h		;fdef
	ld a,0ffh		;fdf2
	scf			;fdf4   ; con la marca de datos
	call lee_un_bloque		;fdf5   ; leer, no comprobar
	ld ix,08000h		;fdf8   ; el segundo bloque: las ultimas piezas y el mapa
	ld de,00f80h		;fdfc   ; 3.968 bytes
	ld a,0ffh		;fdff
	scf			;fe01   ; con la marca de datos
	call lee_un_bloque		;fe02   ; leer, no comprobar
	ld ix,08f80h		;fe05   ; el tercero: el marco, que se pisa luego, y las figuras
	ld de,03cd4h		;fe09
	ld a,0ffh		;fe0c
	scf			;fe0e   ; con la marca de datos
	call lee_un_bloque		;fe0f   ; leer, no comprobar
	ld ix,0cd42h		;fe12   ; el programa
	ld de,02ecah		;fe16
	ld a,0ffh		;fe19
	scf			;fe1b   ; con la marca de datos
	call lee_un_bloque		;fe1c   ; leer, no comprobar
	jp 0cd42h		;fe1f
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,fin_de_lectura		;fe22   ; la rutina: apaga el motor y repone el borde
	push hl			;fe25   ; guarda HL: se saca mas adelante, en otra parte
	push af			;fe26   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,008h		;fe27
	out (0abh),a		;fe29
	ld a,00eh		;fe2b
	out (0a0h),a		;fe2d   ; elige el registro del PSG
	pop af			;fe2f   ; A y banderas otra vez, como en 0xFE26
	inc d			;fe30
	ex af,af'			;fe31   ; guarda A en el otro juego
	dec d			;fe32
	di			;fe33   ; sin interrupciones mientras: mide medio pulso y cambia el borde
	ld a,005h		;fe34
	ld c,a			;fe36
	cp a			;fe37
espera_el_tono:		; Hasta oirlo
	call un_flanco		;fe38   ; mide medio pulso y cambia el borde
	jr nc,espera_el_tono		;fe3b   ; no: hasta oirlo
	ld hl,00415h		;fe3d
espera_el_tono_1:
	djnz espera_el_tono_1		;fe40   ; repite desde 0xFE40, B vueltas
	dec hl			;fe42
	ld a,h			;fe43   ; queda algo en HL?
	or l			;fe44   ; cero si los dos bytes de HL lo son
	jr nz,espera_el_tono_1		;fe45   ; no: atras, a 0xFE40
	call dos_flancos		;fe47   ; mide un pulso entero
	jr nc,espera_el_tono		;fe4a   ; no: hasta oirlo
espera_el_tono_2:
	ld b,09ch		;fe4c
	call dos_flancos		;fe4e   ; mide un pulso entero
	jr nc,espera_el_tono		;fe51   ; no: hasta oirlo
	ld a,0c6h		;fe53
	cp b			;fe55
	jr nc,espera_el_tono		;fe56   ; no: hasta oirlo
	inc h			;fe58
	jr nz,espera_el_tono_2		;fe59   ; no: atras, a 0xFE4C: mide un pulso entero
busca_el_sincronismo:		; El pulso corto
	ld b,0c9h		;fe5b
	call un_flanco		;fe5d   ; mide medio pulso y cambia el borde
	jr nc,espera_el_tono		;fe60   ; no: hasta oirlo
	ld a,b			;fe62
	cp 0d4h		;fe63
	jr nc,busca_el_sincronismo		;fe65   ; no: el pulso corto
	call un_flanco		;fe67   ; mide medio pulso y cambia el borde
	ret nc			;fe6a   ; sale de busca_el_sincronismo si un_flanco vuelve con NC
	ld h,000h		;fe6b
	ld b,0b0h		;fe6d
	jr busca_el_sincronismo_5		;fe6f   ; adelante, a 0xFE89: mide un pulso entero
busca_el_sincronismo_1:
	ex af,af'			;fe71   ; guarda A en el otro juego
	jr nz,busca_el_sincronismo_2		;fe72   ; no: adelante, a 0xFE79
	ld (ix+000h),l		;fe74
	jr busca_el_sincronismo_3		;fe77   ; adelante, a 0xFE83
busca_el_sincronismo_2:
	rr c		;fe79
	xor l			;fe7b
	ret nz			;fe7c   ; sale de busca_el_sincronismo si no es cero
	ld a,c			;fe7d
	rla			;fe7e
	ld c,a			;fe7f
	inc de			;fe80   ; DE al byte siguiente, para la proxima
	jr busca_el_sincronismo_4		;fe81   ; adelante, a 0xFE85: mide un pulso entero
busca_el_sincronismo_3:
	inc ix		;fe83   ; IX al byte siguiente
busca_el_sincronismo_4:
	dec de			;fe85
	ex af,af'			;fe86   ; recupera el A guardado: mide un pulso entero
	ld b,0b2h		;fe87
busca_el_sincronismo_5:
	ld l,001h		;fe89
busca_el_sincronismo_6:
	call dos_flancos		;fe8b   ; mide un pulso entero
	ret nc			;fe8e   ; sale de busca_el_sincronismo si dos_flancos vuelve con NC
	ld a,0cbh		;fe8f
	cp b			;fe91
	rl l		;fe92
	ld b,0b0h		;fe94
	jp nc,busca_el_sincronismo_6		;fe96   ; no: atras, a 0xFE8B: mide un pulso entero
	ld a,h			;fe99
	xor l			;fe9a
	ld h,a			;fe9b
	ld a,d			;fe9c   ; DE es cero?
	or e			;fe9d   ; cero si los dos bytes de DE lo son
	jr nz,busca_el_sincronismo_1		;fe9e   ; no: atras, a 0xFE71
	ld a,h			;fea0
	cp 001h		;fea1   ; con acarreo, la suma cuadra; quien llama no lo mira, y el juego arranca igual
	ret			;fea3   ; sale con las banderas de esa comparacion de busca_el_sincronismo
dos_flancos:		; Mide un pulso entero
	call un_flanco		;fea4   ; mide medio pulso y cambia el borde
	ret nc			;fea7   ; sale de dos_flancos si un_flanco vuelve con NC
un_flanco:		; Mide medio pulso y cambia el borde
	ld a,016h		;fea8
un_flanco_1:
	dec a			;feaa
	jr nz,un_flanco_1		;feab   ; no: atras, a 0xFEAA
	and a			;fead   ; mira si A es cero
un_flanco_2:
	inc b			;feae
	nop			;feaf
	ret z			;feb0   ; sale de un_flanco si es cero
	ld a,000h		;feb1
	in a,(0a2h)		;feb3
	cpl			;feb5
	xor c			;feb6
	and 080h		;feb7
	jp z,un_flanco_2		;feb9   ; si: atras, a 0xFEAE
	ld a,c			;febc
	cpl			;febd
	ld c,a			;febe
	ld a,r		;febf   ; un numero cualquiera
	and 00fh		;fec1
	out (099h),a		;fec3   ; al color del borde: las rayas de la carga
	ld a,087h		;fec5
	out (099h),a		;fec7   ; al VDP
	scf			;fec9   ; acarreo: un_flanco dice que no
	ret			;feca   ; sale con acarreo de un_flanco
fin_de_lectura:		; Apaga el motor y repone el borde
	ld e,013h		;fecb
	ld a,009h		;fecd
	out (0abh),a		;fecf
	ld a,001h		;fed1
	out (099h),a		;fed3   ; al VDP
	ld a,087h		;fed5
	out (099h),a		;fed7   ; al VDP
	ret			;fed9   ; fin de fin_de_lectura
