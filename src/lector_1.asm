; ==========================================================================
; TITANIC - MSX (Topo Soft) - el que lee los cuatro bloques, cara A
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0fa00


; ======================================================================
; CODIGO 0xfa00..0xfaf2  (242 bytes)
; ======================================================================


carga_los_cuatro_bloques:		; Los tres de datos, el programa y a jugar
	ld sp,04e20h		;fa00   ; la pila, por debajo de los datos
	ld ix,061a8h		;fa03   ; el primer bloque de datos
	ld de,01e58h		;fa07
	ld a,0ffh		;fa0a
	scf			;fa0c   ; con la marca de datos
	call lee_un_bloque		;fa0d   ; leer, no comprobar
	ld ix,08000h		;fa10   ; el segundo bloque: las ultimas piezas y el mapa
	ld de,00f80h		;fa14   ; 3.968 bytes
	ld a,0ffh		;fa17
	scf			;fa19   ; con la marca de datos
	call lee_un_bloque		;fa1a   ; leer, no comprobar
	ld ix,08f80h		;fa1d   ; el tercero: el marco, que se pisa luego, y las figuras
	ld de,037a3h		;fa21
	ld a,0ffh		;fa24
	scf			;fa26   ; con la marca de datos
	call lee_un_bloque		;fa27   ; leer, no comprobar
	ld ix,0cd42h		;fa2a   ; el programa
	ld de,02be6h		;fa2e
	ld a,0ffh		;fa31
	scf			;fa33   ; con la marca de datos
	call lee_un_bloque		;fa34   ; leer, no comprobar
	jp 0cd42h		;fa37
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,fin_de_lectura		;fa3a   ; la rutina: apaga el motor y repone el borde
	push hl			;fa3d   ; guarda HL: se saca mas adelante, en otra parte
	push af			;fa3e   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,008h		;fa3f
	out (0abh),a		;fa41
	ld a,00eh		;fa43
	out (0a0h),a		;fa45   ; elige el registro del PSG
	pop af			;fa47   ; A y banderas otra vez, como en 0xFA3E
	inc d			;fa48
	ex af,af'			;fa49   ; guarda A en el otro juego
	dec d			;fa4a
	di			;fa4b   ; sin interrupciones mientras: mide medio pulso y cambia el borde
	ld a,005h		;fa4c
	ld c,a			;fa4e
	cp a			;fa4f
espera_el_tono:		; Hasta oirlo
	call un_flanco		;fa50   ; mide medio pulso y cambia el borde
	jr nc,espera_el_tono		;fa53   ; no: hasta oirlo
	ld hl,00415h		;fa55
espera_el_tono_1:
	djnz espera_el_tono_1		;fa58   ; repite desde 0xFA58, B vueltas
	dec hl			;fa5a
	ld a,h			;fa5b   ; queda algo en HL?
	or l			;fa5c   ; cero si los dos bytes de HL lo son
	jr nz,espera_el_tono_1		;fa5d   ; no: atras, a 0xFA58
	call dos_flancos		;fa5f   ; mide un pulso entero
	jr nc,espera_el_tono		;fa62   ; no: hasta oirlo
espera_el_tono_2:
	ld b,09ch		;fa64
	call dos_flancos		;fa66   ; mide un pulso entero
	jr nc,espera_el_tono		;fa69   ; no: hasta oirlo
	ld a,0c6h		;fa6b
	cp b			;fa6d
	jr nc,espera_el_tono		;fa6e   ; no: hasta oirlo
	inc h			;fa70
	jr nz,espera_el_tono_2		;fa71   ; no: atras, a 0xFA64: mide un pulso entero
busca_el_sincronismo:		; El pulso corto
	ld b,0c9h		;fa73
	call un_flanco		;fa75   ; mide medio pulso y cambia el borde
	jr nc,espera_el_tono		;fa78   ; no: hasta oirlo
	ld a,b			;fa7a
	cp 0d4h		;fa7b
	jr nc,busca_el_sincronismo		;fa7d   ; no: el pulso corto
	call un_flanco		;fa7f   ; mide medio pulso y cambia el borde
	ret nc			;fa82   ; sale de busca_el_sincronismo si un_flanco vuelve con NC
	ld h,000h		;fa83
	ld b,0b0h		;fa85
	jr busca_el_sincronismo_5		;fa87   ; adelante, a 0xFAA1: mide un pulso entero
busca_el_sincronismo_1:
	ex af,af'			;fa89   ; guarda A en el otro juego
	jr nz,busca_el_sincronismo_2		;fa8a   ; no: adelante, a 0xFA91
	ld (ix+000h),l		;fa8c
	jr busca_el_sincronismo_3		;fa8f   ; adelante, a 0xFA9B
busca_el_sincronismo_2:
	rr c		;fa91
	xor l			;fa93
	ret nz			;fa94   ; sale de busca_el_sincronismo si no es cero
	ld a,c			;fa95
	rla			;fa96
	ld c,a			;fa97
	inc de			;fa98   ; DE al byte siguiente, para la proxima
	jr busca_el_sincronismo_4		;fa99   ; adelante, a 0xFA9D: mide un pulso entero
busca_el_sincronismo_3:
	inc ix		;fa9b   ; IX al byte siguiente
busca_el_sincronismo_4:
	dec de			;fa9d
	ex af,af'			;fa9e   ; recupera el A guardado: mide un pulso entero
	ld b,0b2h		;fa9f
busca_el_sincronismo_5:
	ld l,001h		;faa1
busca_el_sincronismo_6:
	call dos_flancos		;faa3   ; mide un pulso entero
	ret nc			;faa6   ; sale de busca_el_sincronismo si dos_flancos vuelve con NC
	ld a,0cbh		;faa7
	cp b			;faa9
	rl l		;faaa
	ld b,0b0h		;faac
	jp nc,busca_el_sincronismo_6		;faae   ; no: atras, a 0xFAA3: mide un pulso entero
	ld a,h			;fab1
	xor l			;fab2
	ld h,a			;fab3
	ld a,d			;fab4   ; DE es cero?
	or e			;fab5   ; cero si los dos bytes de DE lo son
	jr nz,busca_el_sincronismo_1		;fab6   ; no: atras, a 0xFA89
	ld a,h			;fab8
	cp 001h		;fab9   ; con acarreo, la suma cuadra; quien llama no lo mira, y el juego arranca igual
	ret			;fabb   ; sale con las banderas de esa comparacion de busca_el_sincronismo
dos_flancos:		; Mide un pulso entero
	call un_flanco		;fabc   ; mide medio pulso y cambia el borde
	ret nc			;fabf   ; sale de dos_flancos si un_flanco vuelve con NC
un_flanco:		; Mide medio pulso y cambia el borde
	ld a,016h		;fac0
un_flanco_1:
	dec a			;fac2
	jr nz,un_flanco_1		;fac3   ; no: atras, a 0xFAC2
	and a			;fac5   ; mira si A es cero
un_flanco_2:
	inc b			;fac6
	nop			;fac7
	ret z			;fac8   ; sale de un_flanco si es cero
	ld a,000h		;fac9
	in a,(0a2h)		;facb
	cpl			;facd
	xor c			;face
	and 080h		;facf
	jp z,un_flanco_2		;fad1   ; si: atras, a 0xFAC6
	ld a,c			;fad4
	cpl			;fad5
	ld c,a			;fad6
	ld a,r		;fad7   ; un numero cualquiera
	and 00fh		;fad9
	out (099h),a		;fadb   ; al color del borde: las rayas de la carga
	ld a,087h		;fadd
	out (099h),a		;fadf   ; al VDP
	scf			;fae1   ; acarreo: un_flanco dice que no
	ret			;fae2   ; sale con acarreo de un_flanco
fin_de_lectura:		; Apaga el motor y repone el borde
	ld e,013h		;fae3
	ld a,009h		;fae5
	out (0abh),a		;fae7
	ld a,001h		;fae9
	out (099h),a		;faeb   ; al VDP
	ld a,087h		;faed
	out (099h),a		;faef   ; al VDP
	ret			;faf1   ; fin de fin_de_lectura
