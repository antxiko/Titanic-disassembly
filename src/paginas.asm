; ==========================================================================
; TITANIC - MSX (Topo Soft) - el que pone la RAM en cada pagina
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0deac


; ----------------------------------------------------------------------
; DATOS suelto_DEAC: Las otras tres entradas de lo que sigue, para las ranuras
;   de antes
;   0xdeac..0xdebb  (15 bytes)
DATA_suelto_DEAC:
	defb 021h,091h,0e2h,018h,019h,021h,091h,0e2h,018h,01ah,021h,091h,0e2h,018h,01bh	; deac  !....!....!....

; ======================================================================
; CODIGO 0xdebb..0xdef2  (55 bytes)
; ======================================================================


ranura_de_la_pagina_0:		; La que encontro ranuras.asm
	ld hl,0e293h		;debb   ; la tabla que dejo ranuras.asm
	jr ranura_de_la_pagina_2_1		;debe   ; los bits de la pagina 0
ranura_de_la_pagina_1:		; La que encontro ranuras.asm
	ld hl,0e293h		;dec0   ; la tabla que dejo ranuras.asm
	jr ranura_de_la_pagina_2_2		;dec3   ; los bits de la pagina 1
ranura_de_la_pagina_2:		; La que encontro ranuras.asm
	ld hl,0e293h		;dec5   ; la tabla que dejo ranuras.asm
	jr ranura_de_la_pagina_2_3		;dec8   ; los bits de la pagina 2
ranura_de_la_pagina_2_1:
	ld d,003h		;deca   ; los dos bits de esa pagina
	ld e,0fch		;decc
	jr cambia_esa_ranura		;dece   ; con su subranura
ranura_de_la_pagina_2_2:
	ld d,00ch		;ded0   ; los dos bits de esa pagina
	ld e,0f3h		;ded2
	jr cambia_esa_ranura		;ded4   ; con su subranura
ranura_de_la_pagina_2_3:
	ld d,030h		;ded6   ; los dos bits de esa pagina
	ld e,0cfh		;ded8
cambia_esa_ranura:		; Con su subranura
	di			;deda   ; sin interrupciones: va a usar la pila o el VDP
	ld a,(hl)			;dedb   ; lee la tabla que dejo ranuras.asm
	and d			;dedc
	ld b,a			;dedd
	ld a,(0ffffh)		;dede
	cpl			;dee1
	and e			;dee2
	or b			;dee3
	ld (0ffffh),a		;dee4
	dec hl			;dee7
	ld a,(hl)			;dee8   ; lee la tabla que dejo ranuras.asm
	and d			;dee9
	ld b,a			;deea
	in a,(0a8h)		;deeb   ; las ranuras de las cuatro paginas
	and e			;deed
	or b			;deee
	out (0a8h),a		;deef   ; las ranuras de las cuatro paginas
	ret			;def1   ; fin de cambia_esa_ranura
