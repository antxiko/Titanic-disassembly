; ==========================================================================
; TITANIC - MSX (Topo Soft) - el arranque del cargador, cara A
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dda0


; ======================================================================
; CODIGO 0xdda0..0xddba  (26 bytes)
; ======================================================================


arranque:		; Busca la RAM, la pone en las cuatro paginas, copia el lector a su sitio y salta a el
	call 0c350h		;dda0   ; la RAM de cada pagina, a 0xE291
	call 0debbh		;dda3   ; la pone en la pagina 0
	call 0dec0h		;dda6   ; en la 1
	call 0dec5h		;dda9   ; y en la 2
	ld hl,0ddbah		;ddac   ; el lector, tal como viene en la cinta
	ld de,0fa00h		;ddaf   ; adonde se ejecuta, por encima de todo lo que va a cargar
	ld bc,000f2h		;ddb2   ; 242 bytes
	ldir		;ddb5   ; el lector, a su sitio
	jp 0fa00h		;ddb7   ; y a leer el juego
