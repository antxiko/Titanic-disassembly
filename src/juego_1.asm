; ==========================================================================
; TITANIC - MSX (Topo Soft) - la cueva: el programa de la cara A
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0cd42


; ======================================================================
; CODIGO 0xcd42..0xcf30  (494 bytes)
; ======================================================================


programa:		; Pinta el marco y pasa al menu
	di			;cd42   ; las interrupciones de la BIOS ya no sirven
	ld sp,061a7h		;cd43   ; la pila, por debajo de los datos
	call 08f80h		;cd46   ; pinta el marco de la escafandra, que solo esta en memoria al empezar
vuelve_al_menu:		; Tras perder la partida o llegar al barco, otra vez el menu
	ld sp,061a7h		;cd49   ; la pila otra vez arriba: aqui se llega con saltos desde cualquier sitio
	call pon_la_interrupcion_del_menu		;cd4c   ; Y arranca la musica
	call menu		;cd4f   ; teclado, palanca, redefinir o jugar
	call calla_la_musica		;cd52   ; las tres voces
	call pon_la_interrupcion_de_la_partida		;cd55   ; un jp en 0x0038
	call pon_las_vidas		;cd58   ; tres en reserva
empieza_una_vida:		; Oxigeno y arpones llenos, y todos los objetos en su sitio
	call llena_el_oxigeno		;cd5b   ; el reloj, al principio
	call llena_los_arpones		;cd5e   ; los once
	call pon_todo_en_su_sitio		;cd61   ; copia el estado del principio, 824 bytes, y la vista arriba a la izquierda
vuelta_principal:		; Mover la vista, pintar el fondo, los bichos y el buzo, y esperar a la interrupcion
	call mira_el_truco		;cd64   ; con 2, 3, 5 y 8 a la vez, las vidas dejan de gastarse
	call mueve_la_vista		;cd67   ; de casilla en casilla, mientras quede algo pendiente
	call pon_al_dia_el_marcador		;cd6a   ; vidas, arpones y oxigeno
	call pinta_el_fondo		;cd6d   ; cinco filas de ocho piezas del mapa, los puntos y los colores
	call mueve_a_los_bichos		;cd70   ; las dos clases que persiguen y las dos que dan vueltas
	call mueve_las_plantas		;cd73   ; dos clases que no se mueven del sitio
	call pinta_lo_que_se_recoge		;cd76   ; botellas y cajas de arpones
	call mueve_al_buzo		;cd79   ; segun lo que se pulse, si no esta girando
	call mueve_el_arpon		;cd7c   ; dos casillas por vuelta, hasta la pared o el canto de la ventana
	call el_arpon_contra_los_bichos		;cd7f   ; si le da a alguno, lo revienta
	call mira_lo_que_toca_el_buzo		;cd82   ; el barco, los barriles, lo que se recoge y los bichos
	ld a,001h		;cd85   ; 1, para la ventana esta lista para la pantalla
	ld (0efe3h),a		;cd87   ; guarda la ventana esta lista para la pantalla
	halt			;cd8a   ; espera a que la interrupcion haya copiado la ventana
	call pausa		;cd8b   ; la tecla HOLD para el juego hasta que se toque otra
	jp vuelta_principal		;cd8e   ; mover la vista, pintar el fondo, los bichos y el buzo, y esperar a la interrupcion
mueve_la_vista:		; De casilla en casilla, mientras quede algo pendiente
	ld a,(0cf6dh)		;cd91   ; lo que falta por mover la vista a lo ancho
	and a			;cd94   ; es cero? (lo que falta por mover la vista a lo ancho)
	jr z,mueve_la_vista_a_lo_alto		;cd95   ; si: de casilla en casilla, mientras quede algo pendiente
	jp m,mueve_la_vista_1		;cd97   ; si es negativo, hacia la izquierda
	ld a,(0cf6fh)		;cd9a   ; la columna del mapa que se ve a la izquierda
	cp 0e0h		;cd9d   ; 0xE0 y 28 que se ven: 252 casillas, el ancho del mapa
	jr nc,mueve_la_vista_a_lo_alto		;cd9f   ; no: de casilla en casilla, mientras quede algo pendiente
	inc a			;cda1   ; la columna del mapa que se ve a la izquierda + 1
	ld (0cf6fh),a		;cda2   ; guarda la columna del mapa que se ve a la izquierda
	ld a,(0cf6dh)		;cda5   ; lo que falta por mover la vista a lo ancho
	dec a			;cda8   ; lo que falta por mover la vista a lo ancho - 1
	ld (0cf6dh),a		;cda9   ; guarda lo que falta por mover la vista a lo ancho
	jr mueve_la_vista_a_lo_alto		;cdac   ; de casilla en casilla, mientras quede algo pendiente
mueve_la_vista_1:
	ld a,(0cf6fh)		;cdae   ; la columna del mapa que se ve a la izquierda
	and a			;cdb1   ; es cero? (la columna del mapa que se ve a la izquierda)
	jr z,mueve_la_vista_a_lo_alto		;cdb2   ; si: de casilla en casilla, mientras quede algo pendiente
	dec a			;cdb4   ; una casilla a la izquierda
	ld (0cf6fh),a		;cdb5   ; guarda la columna del mapa que se ve a la izquierda
	ld a,(0cf6dh)		;cdb8   ; lo que falta por mover la vista a lo ancho
	inc a			;cdbb   ; lo que falta por mover la vista a lo ancho + 1
	ld (0cf6dh),a		;cdbc   ; guarda lo que falta por mover la vista a lo ancho
mueve_la_vista_a_lo_alto:		; De casilla en casilla, mientras quede algo pendiente
	ld a,(0cf6eh)		;cdbf   ; lo que falta por mover la vista a lo alto
	and a			;cdc2   ; es cero? (lo que falta por mover la vista a lo alto)
	ret z			;cdc3   ; sale de mueve_la_vista_a_lo_alto si es cero: lo que falta por mover la vista a lo alto
	jp m,mueve_la_vista_a_lo_alto_1		;cdc4   ; si es negativo, hacia arriba
	ld a,(0cf70h)		;cdc7   ; la fila del mapa que se ve arriba
	cp 050h		;cdca   ; 0x50 y 16 que se ven: 96 casillas, el alto del mapa
	ret nc			;cdcc   ; sale de mueve_la_vista_a_lo_alto si es mayor o igual (0x50 y 16 que se ven)
	inc a			;cdcd   ; la fila del mapa que se ve arriba + 1
	ld (0cf70h),a		;cdce   ; guarda la fila del mapa que se ve arriba
	ld a,(0cf6eh)		;cdd1   ; lo que falta por mover la vista a lo alto
	dec a			;cdd4   ; lo que falta por mover la vista a lo alto - 1
	ld (0cf6eh),a		;cdd5   ; guarda lo que falta por mover la vista a lo alto
	ret			;cdd8   ; fin de mueve_la_vista_a_lo_alto
mueve_la_vista_a_lo_alto_1:
	ld a,(0cf70h)		;cdd9   ; la fila del mapa que se ve arriba
	and a			;cddc   ; es cero? (la fila del mapa que se ve arriba)
	ret z			;cddd   ; sale de mueve_la_vista_a_lo_alto si es cero: la fila del mapa que se ve arriba
	dec a			;cdde   ; una casilla mas arriba
	ld (0cf70h),a		;cddf   ; guarda la fila del mapa que se ve arriba
	ld a,(0cf6eh)		;cde2   ; lo que falta por mover la vista a lo alto
	inc a			;cde5   ; lo que falta por mover la vista a lo alto + 1
	ld (0cf6eh),a		;cde6   ; guarda lo que falta por mover la vista a lo alto
	ret			;cde9   ; fin de mueve_la_vista_a_lo_alto
pinta_el_fondo:		; Cinco filas de ocho piezas del mapa, los puntos y los colores
	call sitio_en_el_mapa		;cdea   ; la pieza de arriba a la izquierda
	ld de,08f80h		;cded   ; el bufer de los puntos
	exx			;cdf0   ; cambia al otro juego de registros: el bufer de los colores
	ld de,0a380h		;cdf1   ; el bufer de los colores
	exx			;cdf4   ; vuelve a los de antes: cinco filas de piezas
	ld b,005h		;cdf5   ; cinco filas de piezas: una mas de las que se ven, para poder correrlo
una_fila_de_piezas:		; Ocho piezas de 32 por 32 puntos
	push bc			;cdf7   ; guarda BC mientras llama a dibujo_de_la_pieza y copia_los_puntos
	exx			;cdf8   ; cambia al otro juego de registros: ocho por fila, tambien una de mas
	push de			;cdf9   ; guarda DE mientras llama a dibujo_de_la_pieza y copia_los_puntos
	exx			;cdfa   ; vuelve a los de antes: ocho por fila, tambien una de mas
	push de			;cdfb   ; guarda DE mientras llama a dibujo_de_la_pieza y copia_los_puntos
	ld b,008h		;cdfc   ; ocho por fila, tambien una de mas
una_pieza:		; Con el bit 7 del mapa va del reves, de arriba abajo
	push bc			;cdfe   ; guarda BC mientras llama a dibujo_de_la_pieza y copia_los_puntos
	push de			;cdff   ; guarda DE mientras llama a dibujo_de_la_pieza y copia_los_puntos
	exx			;ce00   ; cambia al otro juego de registros: la pieza del mapa que toca
	push de			;ce01   ; guarda DE mientras llama a dibujo_de_la_pieza y copia_los_puntos
	exx			;ce02   ; vuelve a los de antes: la pieza del mapa que toca
	ld hl,(0cf71h)		;ce03   ; la pieza del mapa que toca
	bit 7,(hl)		;ce06   ; el bit 7 es que va del reves
	jr nz,una_pieza_1		;ce08   ; no: adelante, a 0xCE19: HL = 0x6590 mas 144 por la pieza
	call dibujo_de_la_pieza		;ce0a   ; HL = 0x6590 mas 144 por la pieza
	call copia_los_puntos		;ce0d   ; 32 lineas de cuatro bytes
	exx			;ce10   ; cambia al otro juego de registros: los 16 que van detras de sus puntos
	call colores_de_la_pieza		;ce11   ; los 16 que van detras de sus puntos
	call copia_los_colores		;ce14   ; cuatro filas de cuatro casillas
	jr una_pieza_2		;ce17   ; adelante, a 0xCE26: la pieza del mapa que toca
una_pieza_1:
	call dibujo_de_la_pieza		;ce19   ; HL = 0x6590 mas 144 por la pieza
	call copia_los_puntos_del_reves		;ce1c   ; empieza por abajo y cambia en el codigo lo que se suma a cada linea
	exx			;ce1f   ; vuelve a los de antes: los 16 que van detras de sus puntos
	call colores_de_la_pieza		;ce20   ; los 16 que van detras de sus puntos
	call copia_los_colores_del_reves		;ce23   ; empieza por abajo y cambia en el codigo lo que se suma a cada fila
una_pieza_2:
	ld hl,(0cf71h)		;ce26   ; la pieza del mapa que toca
	inc hl			;ce29   ; HL al byte siguiente de la pieza del mapa que toca
	ld (0cf71h),hl		;ce2a   ; guarda la pieza del mapa que toca
	pop de			;ce2d   ; DE otra vez: cuatro casillas mas alla, los colores
	inc de			;ce2e   ; cuatro casillas mas alla, los colores
	inc de			;ce2f   ; DE al byte siguiente, para la proxima
	inc de			;ce30   ; DE al byte siguiente, para la proxima
	inc de			;ce31   ; DE al byte siguiente, para la proxima
	exx			;ce32   ; cambia al otro juego de registros: cuatro casillas mas alla, los puntos
	pop de			;ce33   ; DE otra vez: cuatro casillas mas alla, los puntos
	inc de			;ce34   ; cuatro casillas mas alla, los puntos
	inc de			;ce35   ; DE al byte siguiente, para la proxima
	inc de			;ce36   ; DE al byte siguiente, para la proxima
	inc de			;ce37   ; DE al byte siguiente, para la proxima
	pop bc			;ce38   ; BC otra vez: la pieza del mapa que toca
	djnz una_pieza		;ce39   ; repite desde 0xCDFE, 8 vueltas
	ld hl,(0cf71h)		;ce3b   ; la pieza del mapa que toca
	ld bc,00037h		;ce3e   ; 55 y las 8 pintadas: una fila del mapa, 63
	add hl,bc			;ce41   ; la pieza del mapa que toca + 55 y las 8 pintadas
	ld (0cf71h),hl		;ce42   ; guarda la pieza del mapa que toca
	pop de			;ce45   ; la fila de piezas siguiente
	inc d			;ce46   ; 32 lineas mas abajo
	inc d			;ce47   ; cada linea del bufer son 32 bytes
	inc d			;ce48   ; 1.024 bytes en total
	inc d			;ce49
	exx			;ce4a   ; vuelve a los de antes: cuatro filas de colores
	pop de			;ce4b   ; DE otra vez: cuatro filas de colores
	ld hl,00080h		;ce4c   ; cuatro filas de colores
	add hl,de			;ce4f   ; cuatro filas de colores + DE
	ex de,hl			;ce50   ; HL pasa a DE: cuatro filas de colores
	exx			;ce51   ; cambia al otro juego de registros
	pop bc			;ce52   ; BC otra vez, como en 0xCDF7
	djnz una_fila_de_piezas		;ce53   ; repite desde 0xCDF7, 5 vueltas
	ret			;ce55   ; fin de una_pieza
copia_los_puntos:		; 32 lineas de cuatro bytes
	ld a,020h		;ce56   ; 32 lineas
copia_los_puntos_1:
	ldi		;ce58   ; copia un byte
	ldi		;ce5a   ; copia un byte
	ldi		;ce5c   ; copia un byte
	ldi		;ce5e   ; copia un byte
	ex de,hl			;ce60   ; HL pasa a DE, y al reves
	ld bc,0001ch		;ce61   ; 32 bytes por linea, menos los cuatro copiados
	add hl,bc			;ce64   ; HL + 32 bytes por linea
	ex de,hl			;ce65   ; HL pasa a DE: 32 bytes por linea, menos los cuatro copiados
	dec a			;ce66   ; una linea menos
	jp nz,copia_los_puntos_1		;ce67   ; no: atras, a 0xCE58
	ret			;ce6a   ; fin de copia_los_puntos
copia_los_puntos_del_reves:		; Empieza por abajo y cambia en el codigo lo que se suma a cada linea
	ld bc,003e0h		;ce6b   ; 31 lineas mas abajo: a la ultima
	ex de,hl			;ce6e   ; HL pasa a DE: 31 lineas mas abajo: a la ultima
	add hl,bc			;ce6f   ; HL + 31 lineas mas abajo: a la ultima
	ex de,hl			;ce70   ; HL pasa a DE, y al reves
	ld a,0dch		;ce71   ; desde ahi, 32 bytes hacia atras cada vez: -36
	ld (0ce62h),a		;ce73   ; guarda lo que se suma a cada linea de puntos
	ld a,0ffh		;ce76   ; 0xFF, para lo que se suma, byte alto
	ld (0ce63h),a		;ce78   ; guarda lo que se suma, byte alto
	call copia_los_puntos		;ce7b   ; 32 lineas de cuatro bytes
	ld a,01ch		;ce7e   ; y lo deja como estaba, 28
	ld (0ce62h),a		;ce80   ; guarda lo que se suma a cada linea de puntos
	xor a			;ce83   ; A a cero, para lo que se suma, byte alto
	ld (0ce63h),a		;ce84   ; guarda lo que se suma, byte alto
	ret			;ce87   ; fin de copia_los_puntos_del_reves
copia_los_colores:		; Cuatro filas de cuatro casillas
	ld a,004h		;ce88   ; cuatro filas de casillas
copia_los_colores_1:
	ldi		;ce8a   ; copia un byte
	ldi		;ce8c   ; copia un byte
	ldi		;ce8e   ; copia un byte
	ldi		;ce90   ; copia un byte
	ex de,hl			;ce92   ; HL pasa a DE, y al reves
	ld bc,0001ch		;ce93   ; 32 casillas por fila, menos las cuatro copiadas
	add hl,bc			;ce96   ; HL + 32 casillas por fila
	ex de,hl			;ce97   ; HL pasa a DE: 32 casillas por fila
	dec a			;ce98   ; una fila menos
	jp nz,copia_los_colores_1		;ce99   ; no: atras, a 0xCE8A
	ret			;ce9c   ; fin de copia_los_colores
copia_los_colores_del_reves:		; Empieza por abajo y cambia en el codigo lo que se suma a cada fila
	ld bc,00060h		;ce9d   ; tres filas mas abajo: a la ultima
	ex de,hl			;cea0   ; HL pasa a DE: tres filas mas abajo: a la ultima
	add hl,bc			;cea1   ; HL + tres filas mas abajo: a la ultima
	ex de,hl			;cea2   ; HL pasa a DE, y al reves
	ld a,0dch		;cea3   ; desde ahi, hacia atras: -36
	ld (0ce94h),a		;cea5   ; guarda lo que se suma a cada fila de colores
	ld a,0ffh		;cea8   ; 0xFF, para lo que se suma, byte alto
	ld (0ce95h),a		;ceaa   ; guarda lo que se suma, byte alto
	call copia_los_colores		;cead   ; cuatro filas de cuatro casillas
	ld a,01ch		;ceb0   ; y lo deja como estaba, 28
	ld (0ce94h),a		;ceb2   ; guarda lo que se suma a cada fila de colores
	xor a			;ceb5   ; A a cero, para lo que se suma, byte alto
	ld (0ce95h),a		;ceb6   ; guarda lo que se suma, byte alto
	ret			;ceb9   ; fin de copia_los_colores_del_reves
dibujo_de_la_pieza:		; HL = 0x6590 mas 144 por la pieza
	push de			;ceba   ; guarda DE: hace falta para otra cosa (la pieza del mapa que toca)
	ld hl,(0cf71h)		;cebb   ; la pieza del mapa que toca
	ld a,(hl)			;cebe   ; lee la pieza del mapa que toca
	and 07fh		;cebf   ; el bit 7 no cuenta
	ld l,a			;cec1   ; la pieza del mapa que toca, a L
	ld h,000h		;cec2   ; H a cero, para multiplicar solo L
	add hl,hl			;cec4   ; x 16: el bit 7 no cuenta
	add hl,hl			;cec5   ; x 16: el bit 7 no cuenta
	add hl,hl			;cec6   ; x 16: el bit 7 no cuenta
	add hl,hl			;cec7   ; por 16
	ld e,l			;cec8   ; la pieza del mapa que toca, a E
	ld d,h			;cec9   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;ceca   ; x 8: por 16
	add hl,hl			;cecb   ; x 8: por 16
	add hl,hl			;cecc   ; por 128
	add hl,de			;cecd   ; por 144: 128 de puntos y 16 de colores
	ld de,06590h		;cece   ; donde empiezan las piezas
	add hl,de			;ced1   ; HL + donde empiezan las piezas
	pop de			;ced2   ; DE otra vez, como en 0xCEBA
	ret			;ced3   ; fin de dibujo_de_la_pieza
colores_de_la_pieza:		; Los 16 que van detras de sus puntos
	call dibujo_de_la_pieza		;ced4   ; HL = 0x6590 mas 144 por la pieza
	push de			;ced7   ; guarda DE: hace falta para otra cosa (detras de los 128 bytes de puntos)
	ld de,00080h		;ced8   ; detras de los 128 bytes de puntos
	add hl,de			;cedb   ; HL + detras de los 128 bytes de puntos
	pop de			;cedc   ; DE otra vez, como en 0xCED7
	ret			;cedd   ; fin de colores_de_la_pieza
sitio_en_el_mapa:		; La pieza de arriba a la izquierda: 63 por fila
	ld a,(0cf70h)		;cede   ; la fila del mapa que se ve arriba
	srl a		;cee1   ; entre 4: la fila del mapa que se ve arriba
	srl a		;cee3   ; cuatro casillas por pieza
	ld l,a			;cee5   ; la fila del mapa que se ve arriba, a L
	ld h,000h		;cee6   ; H a cero, para multiplicar solo L
	ld d,000h		;cee8   ; la fila, para restarla luego
	ld e,a			;ceea   ; la fila del mapa que se ve arriba, a E
	add hl,hl			;ceeb   ; x 64: la fila, para restarla luego
	add hl,hl			;ceec   ; x 64: la fila, para restarla luego
	add hl,hl			;ceed   ; x 64: la fila, para restarla luego
	add hl,hl			;ceee   ; x 64: la fila, para restarla luego
	add hl,hl			;ceef   ; x 64: la fila, para restarla luego
	add hl,hl			;cef0   ; HL x 2, y ya esta
	xor a			;cef1   ; A a cero, y sin acarreo
	sbc hl,de		;cef2   ; por 64 menos una: 63 piezas por fila
	ld a,(0cf6fh)		;cef4   ; la columna del mapa que se ve a la izquierda
	srl a		;cef7   ; entre 4: la columna del mapa que se ve a la izquierda
	srl a		;cef9   ; cuatro casillas por pieza
	ld e,a			;cefb   ; la columna del mapa que se ve a la izquierda, a E
	ld d,000h		;cefc   ; D a cero: solo cuenta E
	add hl,de			;cefe   ; HL + DE
	ld de,08990h		;ceff   ; donde empieza el mapa
	add hl,de			;cf02   ; la primera pieza que se ve
	ld (0cf71h),hl		;cf03   ; guarda la pieza del mapa que toca
	ret			;cf06   ; fin de sitio_en_el_mapa
lee_el_teclado:		; Un bit de E por tecla, de mas alto a mas bajo; fuego, arriba, abajo, izquierda y derecha
	ld ix,0cf30h		;cf07   ; fuego, arriba, abajo, izquierda y derecha
	ld e,000h		;cf0b   ; ninguna pulsada
	ld b,005h		;cf0d   ; 5 vueltas
lee_esas_teclas:		; B teclas de la lista IX, en los bits de E
	di			;cf0f   ; sin interrupciones mientras: con Z si esta pulsada
	call una_tecla		;cf10   ; con Z si esta pulsada
	jr nz,lee_esas_teclas_1		;cf13   ; no: adelante, a 0xCF1A
	scf			;cf15   ; acarreo: lee_esas_teclas dice que no
	rl e		;cf16   ; E: a la izquierda, con el acarreo
	jr lee_esas_teclas_2		;cf18   ; adelante, a 0xCF1D
lee_esas_teclas_1:
	and a			;cf1a   ; mira si A es cero
	rl e		;cf1b   ; E: a la izquierda, con el acarreo
lee_esas_teclas_2:
	inc ix		;cf1d   ; IX al byte siguiente
	inc ix		;cf1f   ; IX al byte siguiente
	djnz lee_esas_teclas		;cf21   ; repite desde 0xCF0F, 5 vueltas: con Z si esta pulsada
	ei			;cf23   ; vuelven las interrupciones, y con ellas la musica
	ret			;cf24   ; fin de lee_esas_teclas
una_tecla:		; Con Z si esta pulsada
	ld a,(ix+000h)		;cf25   ; la fila de la tecla
	out (0aah),a		;cf28   ; elige esa fila en el teclado
	in a,(0a9h)		;cf2a   ; un 0 es una tecla pulsada
	and (ix+001h)		;cf2c   ; su bit
	ret			;cf2f   ; fin de una_tecla

; ----------------------------------------------------------------------
; DATOS teclas_del_mando: Fuego, arriba, abajo, izquierda y derecha: fila y
;   bit
;   0xcf30..0xcf3a  (10 bytes)
DATA_teclas_del_mando:
	defb 0f8h,001h,0f4h,040h,0f2h,040h,0f4h,010h,0f4h,020h	; cf30  ...@.@... 

; ----------------------------------------------------------------------
; DATOS tecla_de_la_pausa: ESC, mientras no se cambie
;   0xcf3a..0xcf3c  (2 bytes)
DATA_tecla_de_la_pausa:
	defb 0f7h,004h	; cf3a

; ======================================================================
; CODIGO 0xcf3c..0xcf6d  (49 bytes)
; ======================================================================


lee_la_palanca_de_mando:		; Los mismos bits que el teclado, del puerto que dejo elegido la BIOS, el 2
	ld a,007h		;cf3c   ; el registro 7, el de la mezcla
	out (0a0h),a		;cf3e   ; elige el registro del PSG
	in a,(0a2h)		;cf40
	or 0c0h		;cf42   ; los puertos de los mandos, como hacen falta
	push af			;cf44   ; guarda A y banderas: hace falta para otra cosa (el registro 7)
	ld a,007h		;cf45   ; el registro 7
	out (0a0h),a		;cf47   ; elige el registro del PSG
	pop af			;cf49   ; A y banderas otra vez: su valor
	out (0a1h),a		;cf4a   ; su valor
	ld a,00eh		;cf4c   ; el registro 14: el puerto del mando
	out (0a0h),a		;cf4e   ; elige el registro del PSG
	in a,(0a2h)		;cf50   ; un 0 es que se pulsa
	ld e,000h		;cf52   ; nada pulsado
	rra			;cf54   ; el primer bit, arriba
	jr c,lee_la_palanca_de_mando_1		;cf55   ; si: adelante, a 0xCF59: el segundo, abajo
	set 3,e		;cf57   ; pone el bit 3 de nada pulsado
lee_la_palanca_de_mando_1:
	rra			;cf59   ; el segundo, abajo
	jr c,lee_la_palanca_de_mando_2		;cf5a   ; si: adelante, a 0xCF5E: el tercero, a la izquierda
	set 2,e		;cf5c   ; pone el bit 2 de nada pulsado
lee_la_palanca_de_mando_2:
	rra			;cf5e   ; el tercero, a la izquierda
	jr c,lee_la_palanca_de_mando_3		;cf5f   ; si: adelante, a 0xCF63: el cuarto, a la derecha
	set 1,e		;cf61   ; pone el bit 1 de nada pulsado
lee_la_palanca_de_mando_3:
	rra			;cf63   ; el cuarto, a la derecha
	jr c,lee_la_palanca_de_mando_4		;cf64   ; si: adelante, a 0xCF68: y el quinto, el disparo
	set 0,e		;cf66   ; pone el bit 0 de nada pulsado
lee_la_palanca_de_mando_4:
	rra			;cf68   ; y el quinto, el disparo
	ret c			;cf69   ; sale de lee_la_palanca_de_mando si hay acarreo: y el quinto, el disparo
	set 4,e		;cf6a   ; pone el bit 4 de nada pulsado
	ret			;cf6c   ; fin de lee_la_palanca_de_mando

; ----------------------------------------------------------------------
; DATOS variables: La vista, la figura que se pinta, los arpones, las vidas y
;   el oxigeno
;   0xcf6d..0xcf85  (24 bytes)
DATA_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf7d  ........

; ----------------------------------------------------------------------
; DATOS hueco_CF85: A cero; nadie lo usa
;   0xcf85..0xd0b5  (304 bytes)
DATA_hueco_CF85:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfa5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfb5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfc5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfd5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfe5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cff5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d005  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d015  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d025  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d035  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d045  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d055  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d065  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d075  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d085  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d095  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0a5  ................

; ======================================================================
; CODIGO 0xd0b5..0xd254  (415 bytes)
; ======================================================================


vuelca_la_ventana:		; El bufer a la pantalla, 28 por 16 casillas; se llama desde la interrupcion
	ld a,(0cf70h)		;d0b5   ; la fila del mapa que se ve arriba
	and 003h		;d0b8   ; lo que sobra de cuatro en cuatro: la vista cae a mitad de una pieza
	ld hl,08f80h		;d0ba   ; el bufer de los puntos
	jr z,vuelca_la_ventana_2		;d0bd   ; si: adelante, a 0xD0C3: la columna del mapa que se ve a la izquierda
vuelca_la_ventana_1:
	inc h			;d0bf   ; 256 bytes: una fila de casillas
	dec a			;d0c0   ; la fila del mapa que se ve arriba - 1
	jr nz,vuelca_la_ventana_1		;d0c1   ; no: atras, a 0xD0BF: 256 bytes: una fila de casillas
vuelca_la_ventana_2:
	ld a,(0cf6fh)		;d0c3   ; la columna del mapa que se ve a la izquierda
	and 003h		;d0c6   ; la columna del mapa que se ve a la izquierda: solo los bits de 3
	jr z,vuelca_la_ventana_3		;d0c8   ; si: adelante, a 0xD0CE: la VRAM: segunda fila, tercera columna
	ld e,a			;d0ca   ; la columna del mapa que se ve a la izquierda, a E
	ld d,000h		;d0cb   ; D a cero: solo cuenta E
	add hl,de			;d0cd   ; tantas columnas a la derecha
vuelca_la_ventana_3:
	ld de,00210h		;d0ce   ; la VRAM: segunda fila, tercera columna
	exx			;d0d1   ; cambia al otro juego de registros: la fila del mapa que se ve arriba
	ld a,(0cf70h)		;d0d2   ; la fila del mapa que se ve arriba
	and 003h		;d0d5   ; la fila del mapa que se ve arriba: solo los bits de 3
	ld hl,0a380h		;d0d7   ; el bufer de los colores
	jr z,vuelca_la_ventana_5		;d0da   ; si: adelante, a 0xD0E3: la columna del mapa que se ve a la izquierda
	ld de,00020h		;d0dc   ; 32: para sumarlo
vuelca_la_ventana_4:
	add hl,de			;d0df   ; el bufer de los colores + 32: para sumarlo
	dec a			;d0e0   ; la fila del mapa que se ve arriba - 1
	jr nz,vuelca_la_ventana_4		;d0e1   ; no: atras, a 0xD0DF: la columna del mapa que se ve a la izquierda
vuelca_la_ventana_5:
	ld a,(0cf6fh)		;d0e3   ; la columna del mapa que se ve a la izquierda
	and 003h		;d0e6   ; la columna del mapa que se ve a la izquierda: solo los bits de 3
	jr z,vuelca_la_ventana_6		;d0e8   ; si: adelante, a 0xD0EE: la VRAM de los colores
	ld e,a			;d0ea   ; la columna del mapa que se ve a la izquierda, a E
	ld d,000h		;d0eb   ; D a cero: solo cuenta E
	add hl,de			;d0ed   ; el bufer de los colores + DE
vuelca_la_ventana_6:
	ld de,02210h		;d0ee   ; la VRAM de los colores: segunda fila, tercera columna
	exx			;d0f1   ; vuelve a los de antes: dieciseis filas
	ld b,010h		;d0f2   ; dieciseis filas
vuelca_la_ventana_7:
	push bc			;d0f4   ; guarda BC mientras llama a sitio_en_la_vram y color_del_msx
	push hl			;d0f5   ; guarda HL mientras llama a sitio_en_la_vram y color_del_msx
	push de			;d0f6   ; guarda DE mientras llama a sitio_en_la_vram y color_del_msx
	exx			;d0f7   ; cambia al otro juego de registros
	push hl			;d0f8   ; guarda HL mientras llama a sitio_en_la_vram y color_del_msx
	push de			;d0f9   ; guarda DE mientras llama a sitio_en_la_vram y color_del_msx
	exx			;d0fa   ; vuelve a los de antes: para escribir en HL
	ex de,hl			;d0fb   ; HL pasa a DE, y al reves
	call sitio_en_la_vram		;d0fc   ; para escribir en HL
	ex de,hl			;d0ff   ; HL pasa a DE: para escribir en HL
	ld de,00020h		;d100   ; 32 bytes por linea
	ld b,01ch		;d103   ; 28 columnas
vuelca_la_ventana_8:
	push hl			;d105   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;d106   ; lee el byte que toca: a la VRAM
	out (098h),a		;d107   ; a la VRAM
	add hl,de			;d109   ; la linea de abajo
	ld a,(hl)			;d10a   ; lee el byte que toca: a la VRAM
	out (098h),a		;d10b   ; a la VRAM
	add hl,de			;d10d   ; la linea de abajo
	ld a,(hl)			;d10e   ; lee el byte que toca: a la VRAM
	out (098h),a		;d10f   ; a la VRAM
	add hl,de			;d111   ; la linea de abajo
	ld a,(hl)			;d112   ; lee el byte que toca: a la VRAM
	out (098h),a		;d113   ; a la VRAM
	add hl,de			;d115   ; la linea de abajo
	ld a,(hl)			;d116   ; lee el byte que toca: a la VRAM
	out (098h),a		;d117   ; a la VRAM
	add hl,de			;d119   ; la linea de abajo
	ld a,(hl)			;d11a   ; lee el byte que toca: a la VRAM
	out (098h),a		;d11b   ; a la VRAM
	add hl,de			;d11d   ; la linea de abajo
	ld a,(hl)			;d11e   ; lee el byte que toca: a la VRAM
	out (098h),a		;d11f   ; a la VRAM
	add hl,de			;d121   ; la linea de abajo
	ld a,(hl)			;d122   ; lee el byte que toca: a la VRAM
	out (098h),a		;d123   ; a la VRAM
	pop hl			;d125   ; HL otra vez, como en 0xD105
	inc hl			;d126   ; HL al byte siguiente, para la proxima
	djnz vuelca_la_ventana_8		;d127   ; repite desde 0xD105, 28 vueltas: a la VRAM
	exx			;d129   ; cambia al otro juego de registros: para escribir en HL
	ex de,hl			;d12a   ; HL pasa a DE, y al reves
	call sitio_en_la_vram		;d12b   ; para escribir en HL
	ex de,hl			;d12e   ; HL pasa a DE: para escribir en HL
	ld b,01ch		;d12f   ; 28 columnas
vuelca_la_ventana_9:
	push hl			;d131   ; guarda HL mientras llama a color_del_msx
	ld a,(hl)			;d132   ; lee el byte que toca: de un color como los del Spectrum
	call color_del_msx		;d133   ; de un color como los del Spectrum
	out (098h),a		;d136   ; el mismo color en las ocho lineas; los nop le dan tiempo al VDP
	nop			;d138
	nop			;d139
	nop			;d13a
	nop			;d13b
	out (098h),a		;d13c   ; a la VRAM
	nop			;d13e
	nop			;d13f
	nop			;d140
	nop			;d141
	out (098h),a		;d142   ; a la VRAM
	nop			;d144
	nop			;d145
	nop			;d146
	nop			;d147
	out (098h),a		;d148   ; a la VRAM
	nop			;d14a
	nop			;d14b
	nop			;d14c
	nop			;d14d
	out (098h),a		;d14e   ; a la VRAM
	nop			;d150
	nop			;d151
	nop			;d152
	nop			;d153
	out (098h),a		;d154   ; a la VRAM
	nop			;d156
	nop			;d157
	nop			;d158
	nop			;d159
	out (098h),a		;d15a   ; a la VRAM
	nop			;d15c
	nop			;d15d
	nop			;d15e
	nop			;d15f
	out (098h),a		;d160   ; a la VRAM
	pop hl			;d162   ; HL otra vez: la fila de abajo, en la VRAM
	inc hl			;d163   ; HL al byte siguiente, para la proxima
	djnz vuelca_la_ventana_9		;d164   ; repite desde 0xD131, 28 vueltas: de un color como los del Spectrum
	pop de			;d166   ; DE otra vez: la fila de abajo, en la VRAM
	inc d			;d167   ; la fila de abajo, en la VRAM
	pop hl			;d168   ; HL otra vez: la fila de abajo, en el bufer de los colores
	ld bc,00020h		;d169   ; la fila de abajo, en el bufer de los colores
	add hl,bc			;d16c   ; HL + la fila de abajo
	exx			;d16d   ; vuelve a los de antes: la fila de abajo, en la VRAM
	pop de			;d16e   ; DE otra vez: la fila de abajo, en la VRAM
	inc d			;d16f   ; la fila de abajo, en la VRAM
	pop hl			;d170   ; HL otra vez: la fila de abajo, en el bufer de los puntos
	inc h			;d171   ; la fila de abajo, en el bufer de los puntos
	pop bc			;d172   ; BC otra vez: una fila menos
	dec b			;d173   ; una fila menos
	jp nz,vuelca_la_ventana_7		;d174   ; no: atras, a 0xD0F4
	ret			;d177   ; fin de vuelca_la_ventana
llena_la_vram:		; BC bytes con A desde HL
	push af			;d178   ; guarda A y banderas mientras llama a sitio_en_la_vram
	call sitio_en_la_vram		;d179   ; para escribir en HL
	pop af			;d17c   ; A y banderas otra vez: la cuenta va en dos partes: B de 256, y C
	inc b			;d17d   ; la cuenta va en dos partes: B de 256, y C
llena_la_vram_1:
	out (098h),a		;d17e   ; a la VRAM
	dec c			;d180   ; una casilla de esos 256 menos
	jr nz,llena_la_vram_1		;d181   ; no: atras, a 0xD17E: a la VRAM
	djnz llena_la_vram_1		;d183   ; repite desde 0xD17E, B vueltas: a la VRAM
	ret			;d185   ; fin de llena_la_vram
copia_a_la_vram:		; BC bytes de HL a DE
	ex de,hl			;d186   ; HL pasa a DE, y al reves
	call sitio_en_la_vram		;d187   ; para escribir en HL
	ex de,hl			;d18a   ; HL pasa a DE: para escribir en HL
copia_a_la_vram_1:
	ld a,(hl)			;d18b   ; lee el byte que toca: a la VRAM
	out (098h),a		;d18c   ; a la VRAM
	inc hl			;d18e   ; HL al byte siguiente, para la proxima
	dec bc			;d18f   ; BC, una vuelta menos
	ld a,b			;d190   ; queda algo en BC?
	or c			;d191   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_la_vram_1		;d192   ; no: atras, a 0xD18B: a la VRAM
	ret			;d195   ; fin de copia_a_la_vram
color_del_msx:		; De un color como los del Spectrum
	push hl			;d196   ; las dos se conservan
	push bc			;d197   ; guarda BC: hace falta para otra cosa (el color del Spectrum, tal cual)
	ld b,a			;d198   ; el color del Spectrum, tal cual
	and 007h		;d199   ; la tinta, de 0 a 7
	ld c,a			;d19b   ; a C
	ld a,b			;d19c   ; el color otra vez
	and 078h		;d19d   ; el papel y el brillo
	rrca			;d19f   ; entre 8: el papel y el brillo
	rrca			;d1a0   ; entre 8: el papel y el brillo
	rrca			;d1a1   ; abajo del todo
	ld l,a			;d1a2   ; el papel, con el brillo en el bit 3
	and 008h		;d1a3   ; solo el brillo
	or c			;d1a5   ; y la tinta, con el mismo brillo
	ld c,a			;d1a6   ; a C
	ld a,l			;d1a7   ; el papel
	ld hl,0d792h		;d1a8   ; el color del MSX para cada uno, sin brillo y con brillo
	add a,l			;d1ab   ; A + el color del MSX para cada uno
	ld l,a			;d1ac
	ld b,(hl)			;d1ad   ; el papel, ya en color del MSX
	ld hl,0d792h		;d1ae   ; el color del MSX para cada uno, sin brillo y con brillo
	ld a,c			;d1b1   ; la tinta
	add a,l			;d1b2   ; A + el color del MSX para cada uno
	ld l,a			;d1b3
	ld a,(hl)			;d1b4   ; la tinta, ya en color del MSX
	rlca			;d1b5   ; los bits altos, abajo: la tinta, ya en color del MSX
	rlca			;d1b6   ; los bits altos, abajo: la tinta, ya en color del MSX
	rlca			;d1b7   ; los bits altos, abajo: la tinta, ya en color del MSX
	rlca			;d1b8   ; la tinta va en los cuatro bits de arriba
	or b			;d1b9   ; y el papel en los de abajo
	pop bc			;d1ba   ; BC otra vez, como en 0xD197
	pop hl			;d1bb   ; HL otra vez, como en 0xD196
	ret			;d1bc   ; fin de color_del_msx
sitio_en_la_vram:		; Para escribir en HL
	ld a,l			;d1bd   ; primero el byte bajo
	out (099h),a		;d1be   ; al VDP
	ld a,h			;d1c0   ; luego el alto
	and 03fh		;d1c1   ; solo 14 bits de direccion
	or 040h		;d1c3   ; bit 6: es para escribir
	out (099h),a		;d1c5   ; al VDP
	ex (sp),hl			;d1c7   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;d1c8   ; tiempo muerto: el VDP no va mas deprisa
	ret			;d1c9   ; fin de sitio_en_la_vram
mueve_al_buzo:		; Segun lo que se pulse, si no esta girando
	ld ix,0d9f9h		;d1ca   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	ld a,(ix+007h)		;d1ce   ; el giro que esta dando
	and a			;d1d1   ; es cero? (el giro que esta dando)
	jp nz,un_paso_del_giro		;d1d2   ; mientras gira no hace caso de los mandos
	push ix		;d1d5   ; guarda IX mientras llama a lee_el_teclado
	call lee_el_teclado		;d1d7   ; un bit de E por tecla, de mas alto a mas bajo
	pop ix		;d1da   ; IX otra vez: lo que se ha pulsado
	ld a,e			;d1dc
	ld (0cf77h),a		;d1dd   ; guarda lo que se ha pulsado
	and a			;d1e0   ; nada pulsado: nada en el sitio
	jr z,pinta_al_buzo_nadando		;d1e1   ; si: uno de cuatro pasos, segun hacia donde mire
	bit 4,a		;d1e3   ; el disparo
	call nz,dispara_el_arpon		;d1e5   ; si no hay otro en el agua y queda alguno
	jr hacia_donde_nada		;d1e8   ; una rutina por cada una de las ocho direcciones
pinta_al_buzo_nadando:		; Uno de cuatro pasos, segun hacia donde mire
	ld a,(ix+004h)		;d1ea   ; hacia donde mira: izquierda, derecha, arriba o abajo
	ld hl,0d254h		;d1ed   ; cuatro por postura
	and a			;d1f0   ; es cero? (hacia donde mira)
	jr z,pinta_al_buzo_nadando_1		;d1f1   ; si: adelante, a 0xD1F9: su paso
	add a,a			;d1f3   ; cuatro pasos por postura
	add a,a			;d1f4   ; cuatro figuras por postura
	ld e,a			;d1f5
	ld d,000h		;d1f6   ; D a cero: solo cuenta E
	add hl,de			;d1f8   ; cuatro por postura + DE
pinta_al_buzo_nadando_1:
	ld a,(ix+003h)		;d1f9   ; su paso
	inc a			;d1fc   ; su paso + 1
	and 003h		;d1fd   ; de 0 a 3
	ld (ix+003h),a		;d1ff   ; guarda su paso
	jr z,pinta_al_buzo_nadando_2		;d202   ; si: adelante, a 0xD208: la columna del buzo
	ld e,a			;d204   ; su paso, a E
	ld d,000h		;d205   ; D a cero: solo cuenta E
	add hl,de			;d207   ; cuatro por postura + DE
pinta_al_buzo_nadando_2:
	ld c,(ix+001h)		;d208   ; la columna del buzo
	ld a,c			;d20b   ; la columna del buzo, a A
	cp 0feh		;d20c   ; por la izquierda no pasa de la columna 0
	jr c,pinta_al_buzo_nadando_3		;d20e   ; si: adelante, a 0xD214: 247: por la derecha tampoco se sale del mapa
	ld c,000h		;d210
	jr pinta_al_buzo_nadando_4		;d212   ; adelante, a 0xD21A: la columna del buzo
pinta_al_buzo_nadando_3:
	cp 0f8h		;d214   ; 247: por la derecha tampoco se sale del mapa
	jr c,pinta_al_buzo_nadando_4		;d216   ; si: adelante, a 0xD21A: la columna del buzo
	ld c,0f7h		;d218   ; 0xF7, para la columna del buzo
pinta_al_buzo_nadando_4:
	ld (ix+001h),c		;d21a   ; guarda la columna del buzo
	ld b,(ix+002h)		;d21d   ; la fila del buzo
	ld a,(hl)			;d220   ; el dibujo de este paso
	jp pinta_una_figura		;d221   ; la A, en la casilla C, B
hacia_donde_nada:		; Una rutina por cada una de las ocho direcciones
	ld a,(0cf77h)		;d224   ; lo que se ha pulsado
	and 00fh		;d227   ; los cuatro de direccion
	cp 009h		;d229   ; arriba y derecha
	jp z,arriba_a_la_derecha		;d22b   ; si: en diagonal, sin girarse si ya mira a uno de los dos lados
	cp 005h		;d22e   ; abajo y derecha
	jp z,abajo_a_la_derecha		;d230   ; si: en diagonal, sin girarse si ya mira a uno de los dos lados
	cp 006h		;d233   ; abajo e izquierda
	jp z,abajo_a_la_izquierda		;d235   ; si: en diagonal, sin girarse si ya mira a uno de los dos lados
	cp 00ah		;d238   ; arriba e izquierda
	jp z,arriba_a_la_izquierda		;d23a   ; si: en diagonal, sin girarse si ya mira a uno de los dos lados
	cp 008h		;d23d   ; solo arriba
	jp z,hacia_arriba		;d23f   ; si: si ya mira hacia alli y hay sitio
	cp 004h		;d242   ; solo abajo
	jp z,hacia_abajo		;d244   ; si: si ya mira hacia alli y hay sitio
	cp 002h		;d247   ; solo a la izquierda
	jp z,a_la_izquierda		;d249   ; si: si ya mira hacia alli y hay sitio
	cp 001h		;d24c   ; solo a la derecha
	jp z,a_la_derecha		;d24e   ; si: si ya mira hacia alli y hay sitio
	jp pinta_al_buzo_nadando		;d251   ; cualquier otra mezcla no vale

; ----------------------------------------------------------------------
; DATOS pasos_nadando: Cuatro por postura: izquierda, derecha, arriba y abajo
;   0xd254..0xd264  (16 bytes)
DATA_pasos_nadando:
	defb 000h,001h,002h,001h,003h,004h,005h,004h,006h,007h,008h,007h,009h,00ah,00bh,00ah	; d254  ................

; ----------------------------------------------------------------------
; DATOS trozos_del_traje: Los dos dibujos del comido
;   0xd264..0xd266  (2 bytes)
DATA_trozos_del_traje:
	defb 019h,01ah	; d264

; ----------------------------------------------------------------------
; DATOS pasos_del_esqueleto: Se usan los cuatro primeros
;   0xd266..0xd26c  (6 bytes)
DATA_pasos_del_esqueleto:
	defb 016h,016h,017h,017h,018h,018h	; d266

; ----------------------------------------------------------------------
; DATOS pasos_de_los_giros: Una lista por giro, hasta 0xFF
;   0xd26c..0xd290  (36 bytes)
DATA_pasos_de_los_giros:
	defb 00eh,00fh,0ffh,00eh,0ffh,00eh,00fh,00ch,0ffh,00fh,00ch,00dh,0ffh,00fh,0ffh,00fh	; d26c  ................
	defb 00ch,0ffh,00ch,00dh,0ffh,00ch,00dh,00eh,0ffh,00ch,0ffh,00dh,0ffh,00dh,00eh,00fh	; d27c  ................
	defb 0ffh,00dh,00eh,0ffh	; d28c

; ----------------------------------------------------------------------
; DATOS fichas_de_las_figuras: Sesenta: donde estan sus puntos, alto y ancho
;   en casillas
;   0xd290..0xd380  (240 bytes)
DATA_fichas_de_las_figuras:
	defb 000h,0a6h,010h,005h,0a0h,0a6h,00fh,005h,036h,0a7h,010h,005h,0d6h,0a7h,010h,005h	; d290  ........6.......
	defb 076h,0a8h,00fh,005h,00ch,0a9h,010h,005h,0ach,0a9h,028h,002h,04ch,0aah,027h,002h	; d2a0  v.........(.L.'.
	defb 0e8h,0aah,028h,002h,088h,0abh,028h,002h,028h,0ach,028h,002h,0c8h,0ach,028h,002h	; d2b0  ..(...(.(.(...(.
	defb 068h,0adh,01ch,004h,048h,0aeh,01ch,004h,028h,0afh,01bh,004h,000h,0b0h,01bh,004h	; d2c0  h...H...(.......
	defb 0d8h,0b0h,004h,001h,0e0h,0b0h,004h,001h,0e8h,0b0h,008h,001h,0f8h,0b0h,008h,001h	; d2d0  ................
	defb 008h,0b1h,010h,002h,048h,0b1h,00fh,002h,084h,0b1h,010h,005h,024h,0b2h,010h,005h	; d2e0  ....H.......$...
	defb 0c4h,0b2h,010h,005h,064h,0b3h,01dh,004h,04ch,0b4h,01ch,004h,02ch,0b5h,00dh,005h	; d2f0  ....d...L...,...
	defb 0aeh,0b5h,00dh,005h,030h,0b6h,00dh,005h,0b2h,0b6h,00dh,005h,034h,0b7h,00dh,005h	; d300  ....0.......4...
	defb 0b6h,0b7h,00dh,005h,038h,0b8h,00eh,004h,0a8h,0b8h,00fh,004h,020h,0b9h,010h,004h	; d310  ....8....... ...
	defb 0a0h,0b9h,00eh,004h,010h,0bah,00fh,004h,088h,0bah,010h,004h,008h,0bbh,010h,002h	; d320  ................
	defb 048h,0bbh,00fh,002h,084h,0bbh,00eh,002h,0bch,0bbh,010h,002h,0fch,0bbh,00fh,002h	; d330  H...............
	defb 038h,0bch,00eh,002h,070h,0bch,00eh,002h,0a8h,0bch,00eh,002h,0e0h,0bch,00dh,002h	; d340  8...p...........
	defb 014h,0bdh,00eh,002h,04ch,0bdh,00eh,002h,084h,0bdh,00dh,002h,0b8h,0bdh,020h,004h	; d350  ....L......... .
	defb 0b8h,0beh,020h,004h,0b8h,0bfh,020h,004h,0b8h,0c0h,020h,004h,0b8h,0c1h,020h,004h	; d360  .. ... ... ... .
	defb 0b8h,0c2h,020h,004h,0b8h,0c3h,017h,003h,042h,0c4h,018h,003h,0d2h,0c4h,018h,003h	; d370  .. .....B.......

; ======================================================================
; CODIGO 0xd380..0xd792  (1042 bytes)
; ======================================================================


empieza_a_girar:		; Los pasos dependen de como estaba y de como quiere ponerse
	ld a,(ix+004h)		;d380   ; hacia donde mira: izquierda, derecha, arriba o abajo
	and a			;d383   ; mira a la izquierda?
	jr z,gira_desde_la_izquierda		;d384   ; si: mirando a la izquierda
	dec a			;d386   ; a la derecha?
	jr z,gira_desde_la_derecha		;d387   ; si: mirando a la derecha
	dec a			;d389   ; hacia arriba?
	jr z,gira_desde_arriba		;d38a   ; si: mirando hacia arriba
	jp gira_desde_abajo		;d38c   ; mirando hacia abajo
gira_desde_la_izquierda:		; Mirando a la izquierda
	ld a,(ix+007h)		;d38f   ; el giro que esta dando
	cp 002h		;d392   ; el giro que esta dando: 2?
	jr nz,gira_desde_la_izquierda_1		;d394   ; no: adelante, a 0xD39C: si hay sitio para girarse
	ld hl,0d26ch		;d396   ; una lista por giro, hasta 0xFF
	jp apunta_el_giro		;d399   ; hacia donde queda mirando y sus pasos
gira_desde_la_izquierda_1:
	cp 003h		;d39c   ; el giro que esta dando: 3?
	jr nz,gira_desde_la_izquierda_2		;d39e   ; no: adelante, a 0xD3B2: si hay sitio para girarse
	call cabe_de_pie		;d3a0   ; si hay sitio para girarse
	jp z,no_cabe_girado		;d3a3   ; si: se queda como estaba
	inc (ix+001h)		;d3a6   ; la columna del buzo, uno mas
	inc (ix+001h)		;d3a9   ; la columna del buzo, uno mas
	ld hl,0d26fh		;d3ac
	jp apunta_el_giro		;d3af   ; hacia donde queda mirando y sus pasos
gira_desde_la_izquierda_2:
	call cabe_de_pie		;d3b2   ; si hay sitio para girarse
	jp z,no_cabe_girado		;d3b5   ; si: se queda como estaba
	inc (ix+001h)		;d3b8   ; la columna del buzo, uno mas
	inc (ix+001h)		;d3bb   ; la columna del buzo, uno mas
	ld hl,0d271h		;d3be
	jr apunta_el_giro		;d3c1   ; hacia donde queda mirando y sus pasos
gira_desde_arriba:		; Mirando hacia arriba
	ld a,(ix+007h)		;d3c3   ; el giro que esta dando
	cp 001h		;d3c6   ; el giro que esta dando: 1?
	jr nz,gira_desde_arriba_1		;d3c8   ; no: adelante, a 0xD3D5: la columna del buzo, uno menos
	dec (ix+001h)		;d3ca   ; la columna del buzo, uno menos
	dec (ix+001h)		;d3cd   ; la columna del buzo, uno menos
	ld hl,0d275h		;d3d0
	jr apunta_el_giro		;d3d3   ; hacia donde queda mirando y sus pasos
gira_desde_arriba_1:
	cp 002h		;d3d5   ; el giro que esta dando: 2?
	jr nz,gira_desde_arriba_2		;d3d7   ; no: adelante, a 0xD3E4
	dec (ix+001h)		;d3d9   ; la columna del buzo, uno menos
	dec (ix+001h)		;d3dc   ; la columna del buzo, uno menos
	ld hl,0d279h		;d3df
	jr apunta_el_giro		;d3e2   ; hacia donde queda mirando y sus pasos
gira_desde_arriba_2:
	ld hl,0d27bh		;d3e4
	jr apunta_el_giro		;d3e7   ; hacia donde queda mirando y sus pasos
gira_desde_la_derecha:		; Mirando a la derecha
	ld a,(ix+007h)		;d3e9   ; el giro que esta dando
	cp 001h		;d3ec   ; el giro que esta dando: 1?
	jr nz,gira_desde_la_derecha_1		;d3ee   ; no: adelante, a 0xD3F5: si hay sitio para girarse
	ld hl,0d27eh		;d3f0
	jr apunta_el_giro		;d3f3   ; hacia donde queda mirando y sus pasos
gira_desde_la_derecha_1:
	cp 003h		;d3f5   ; el giro que esta dando: 3?
	jr nz,gira_desde_la_derecha_2		;d3f7   ; no: adelante, a 0xD409: si hay sitio para girarse
	call cabe_de_pie		;d3f9   ; si hay sitio para girarse
	jr z,no_cabe_girado		;d3fc   ; si: se queda como estaba
	inc (ix+001h)		;d3fe   ; la columna del buzo, uno mas
	inc (ix+001h)		;d401   ; la columna del buzo, uno mas
	ld hl,0d281h		;d404
	jr apunta_el_giro		;d407   ; hacia donde queda mirando y sus pasos
gira_desde_la_derecha_2:
	call cabe_de_pie		;d409   ; si hay sitio para girarse
	jr z,no_cabe_girado		;d40c   ; si: se queda como estaba
	inc (ix+001h)		;d40e   ; la columna del buzo, uno mas
	inc (ix+001h)		;d411   ; la columna del buzo, uno mas
	ld hl,0d285h		;d414
	jr apunta_el_giro		;d417   ; hacia donde queda mirando y sus pasos
gira_desde_abajo:		; Mirando hacia abajo
	ld a,(ix+007h)		;d419   ; el giro que esta dando
	cp 001h		;d41c   ; el giro que esta dando: 1?
	jr nz,gira_desde_abajo_1		;d41e   ; no: adelante, a 0xD42B: la columna del buzo, uno menos
	dec (ix+001h)		;d420   ; la columna del buzo, uno menos
	dec (ix+001h)		;d423   ; la columna del buzo, uno menos
	ld hl,0d287h		;d426
	jr apunta_el_giro		;d429   ; hacia donde queda mirando y sus pasos
gira_desde_abajo_1:
	cp 002h		;d42b   ; el giro que esta dando: 2?
	jr nz,gira_desde_abajo_2		;d42d   ; no: adelante, a 0xD43A: el giro pedido, de 1 a 4
	dec (ix+001h)		;d42f   ; la columna del buzo, uno menos
	dec (ix+001h)		;d432   ; la columna del buzo, uno menos
	ld hl,0d289h		;d435
	jr apunta_el_giro		;d438   ; hacia donde queda mirando y sus pasos
gira_desde_abajo_2:
	ld hl,0d28dh		;d43a
apunta_el_giro:		; Hacia donde queda mirando y sus pasos
	ld a,(ix+007h)		;d43d   ; el giro pedido, de 1 a 4
	dec a			;d440   ; menos uno es la postura en la que va a quedar
	ld (ix+004h),a		;d441   ; la postura cambia ya; los dibujos, vuelta a vuelta
	ld (ix+008h),l		;d444   ; guarda por donde va el giro
	ld (ix+009h),h		;d447   ; guarda por donde va el giro, byte alto
	jr un_paso_del_giro		;d44a   ; hasta que la lista da 0xFF
no_cabe_girado:		; Se queda como estaba
	ld (ix+007h),000h		;d44c   ; se olvida del giro
	jp pinta_al_buzo_nadando		;d450   ; uno de cuatro pasos, segun hacia donde mire
un_paso_del_giro:		; Hasta que la lista da 0xFF
	ld l,(ix+008h)		;d453   ; por donde va el giro
	ld h,(ix+009h)		;d456   ; por donde va el giro, byte alto
	push hl			;d459   ; guarda HL mientras llama a pinta_una_figura
	ld a,(hl)			;d45a   ; el dibujo de este paso
	ld b,(ix+002h)		;d45b   ; la fila del buzo
	ld c,(ix+001h)		;d45e   ; la columna del buzo
	call pinta_una_figura		;d461   ; la A, en la casilla C, B
	pop hl			;d464   ; HL otra vez: 0xFF: se acaba el giro
	inc hl			;d465   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;d466   ; lee el byte que toca: 0xFF: se acaba el giro
	cp 0ffh		;d467   ; 0xFF: se acaba el giro
	jr z,un_paso_del_giro_1		;d469   ; si: adelante, a 0xD472: ya puede hacer caso a los mandos
	ld (ix+008h),l		;d46b   ; guarda por donde va el giro
	ld (ix+009h),h		;d46e   ; guarda por donde va el giro, byte alto
	ret			;d471   ; fin de un_paso_del_giro
un_paso_del_giro_1:
	ld (ix+007h),000h		;d472   ; ya puede hacer caso a los mandos
	ret			;d476   ; fin de un_paso_del_giro
a_la_derecha:		; Si ya mira hacia alli y hay sitio; si no, se gira
	ld a,(ix+004h)		;d477   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 001h		;d47a   ; ya mira a la derecha?
	jr nz,a_la_derecha_2		;d47c   ; no: adelante, a 0xD48C: pide girarse a la derecha
	call cabe_a_la_derecha		;d47e   ; la pared no le deja
	jr z,a_la_derecha_1		;d481   ; si: adelante, a 0xD489: uno de cuatro pasos, segun hacia donde mire
	inc (ix+001h)		;d483   ; una casilla a la derecha
	call la_vista_le_sigue		;d486   ; y la vista detras, si hace falta
a_la_derecha_1:
	jp pinta_al_buzo_nadando		;d489   ; uno de cuatro pasos, segun hacia donde mire
a_la_derecha_2:
	ld (ix+007h),002h		;d48c   ; pide girarse a la derecha
	jp empieza_a_girar		;d490   ; los pasos dependen de como estaba y de como quiere ponerse
a_la_izquierda:		; Si ya mira hacia alli y hay sitio; si no, se gira
	ld a,(ix+004h)		;d493   ; hacia donde mira: izquierda, derecha, arriba o abajo
	and a			;d496   ; es cero? (hacia donde mira)
	jr nz,a_la_izquierda_2		;d497   ; no: adelante, a 0xD4A7: pide girarse a la izquierda
	call cabe_a_la_izquierda		;d499   ; la casilla que tiene delante
	jr z,a_la_izquierda_1		;d49c   ; si: adelante, a 0xD4A4: uno de cuatro pasos, segun hacia donde mire
	dec (ix+001h)		;d49e   ; la columna del buzo, uno menos
	call la_vista_le_sigue		;d4a1   ; cuando el buzo se acerca a un canto de la ventana
a_la_izquierda_1:
	jp pinta_al_buzo_nadando		;d4a4   ; uno de cuatro pasos, segun hacia donde mire
a_la_izquierda_2:
	ld (ix+007h),001h		;d4a7   ; pide girarse a la izquierda
	jp empieza_a_girar		;d4ab   ; los pasos dependen de como estaba y de como quiere ponerse
hacia_abajo:		; Si ya mira hacia alli y hay sitio; si no, se gira
	ld a,(ix+004h)		;d4ae   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 003h		;d4b1   ; hacia donde mira: 3?
	jr nz,hacia_abajo_2		;d4b3   ; no: adelante, a 0xD4C3: pide girarse hacia abajo
	call cabe_hacia_abajo		;d4b5   ; las dos casillas de debajo
	jr z,hacia_abajo_1		;d4b8   ; si: adelante, a 0xD4C0: uno de cuatro pasos, segun hacia donde mire
	inc (ix+002h)		;d4ba   ; la fila del buzo, uno mas
	call la_vista_le_sigue		;d4bd   ; cuando el buzo se acerca a un canto de la ventana
hacia_abajo_1:
	jp pinta_al_buzo_nadando		;d4c0   ; uno de cuatro pasos, segun hacia donde mire
hacia_abajo_2:
	ld (ix+007h),004h		;d4c3   ; pide girarse hacia abajo
	jp empieza_a_girar		;d4c7   ; los pasos dependen de como estaba y de como quiere ponerse
hacia_arriba:		; Si ya mira hacia alli y hay sitio; si no, se gira
	ld a,(ix+004h)		;d4ca   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 002h		;d4cd   ; hacia donde mira: 2?
	jr nz,hacia_arriba_2		;d4cf   ; no: adelante, a 0xD4DF: pide girarse hacia arriba
	call cabe_hacia_arriba		;d4d1   ; las dos casillas de encima
	jr z,hacia_arriba_1		;d4d4   ; si: adelante, a 0xD4DC: uno de cuatro pasos, segun hacia donde mire
	dec (ix+002h)		;d4d6   ; la fila del buzo, uno menos
	call la_vista_le_sigue		;d4d9   ; cuando el buzo se acerca a un canto de la ventana
hacia_arriba_1:
	jp pinta_al_buzo_nadando		;d4dc   ; uno de cuatro pasos, segun hacia donde mire
hacia_arriba_2:
	ld (ix+007h),003h		;d4df   ; pide girarse hacia arriba
	jp empieza_a_girar		;d4e3   ; los pasos dependen de como estaba y de como quiere ponerse
arriba_a_la_derecha:		; En diagonal, sin girarse si ya mira a uno de los dos lados
	ld a,(ix+004h)		;d4e6   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 001h		;d4e9   ; hacia donde mira: 1?
	jr nz,arriba_a_la_derecha_3		;d4eb   ; no: adelante, a 0xD4FE: cinco filas de dos
	call cabe_arriba_a_la_derecha		;d4ed   ; tumbado
	jr z,arriba_a_la_derecha_2		;d4f0   ; si: adelante, a 0xD4FB: uno de cuatro pasos, segun hacia donde mire
arriba_a_la_derecha_1:
	inc (ix+001h)		;d4f2   ; la columna del buzo, uno mas
	dec (ix+002h)		;d4f5   ; la fila del buzo, uno menos
	call la_vista_le_sigue		;d4f8   ; cuando el buzo se acerca a un canto de la ventana
arriba_a_la_derecha_2:
	jp pinta_al_buzo_nadando		;d4fb   ; uno de cuatro pasos, segun hacia donde mire
arriba_a_la_derecha_3:
	cp 002h		;d4fe   ; hacia donde mira: 2?
	jr nz,arriba_a_la_derecha_4		;d500   ; no: adelante, a 0xD509: el giro que esta dando: 2
	call cabe_arriba_a_la_derecha_de_pie		;d502   ; cinco filas de dos
	jr z,arriba_a_la_derecha_2		;d505   ; si: atras, a 0xD4FB: uno de cuatro pasos, segun hacia donde mire
	jr arriba_a_la_derecha_1		;d507   ; atras, a 0xD4F2: la columna del buzo, uno mas
arriba_a_la_derecha_4:
	ld (ix+007h),002h		;d509   ; el giro que esta dando: 2
	jp empieza_a_girar		;d50d   ; los pasos dependen de como estaba y de como quiere ponerse
abajo_a_la_derecha:		; En diagonal, sin girarse si ya mira a uno de los dos lados
	ld a,(ix+004h)		;d510   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 001h		;d513   ; hacia donde mira: 1?
	jr nz,abajo_a_la_derecha_3		;d515   ; no: adelante, a 0xD528: cinco filas de dos
	call cabe_abajo_a_la_derecha		;d517   ; tumbado
	jr z,abajo_a_la_derecha_2		;d51a   ; si: adelante, a 0xD525: uno de cuatro pasos, segun hacia donde mire
abajo_a_la_derecha_1:
	inc (ix+001h)		;d51c   ; la columna del buzo, uno mas
	inc (ix+002h)		;d51f   ; la fila del buzo, uno mas
	call la_vista_le_sigue		;d522   ; cuando el buzo se acerca a un canto de la ventana
abajo_a_la_derecha_2:
	jp pinta_al_buzo_nadando		;d525   ; uno de cuatro pasos, segun hacia donde mire
abajo_a_la_derecha_3:
	cp 003h		;d528   ; hacia donde mira: 3?
	jr nz,abajo_a_la_derecha_4		;d52a   ; no: adelante, a 0xD533: el giro que esta dando: 2
	call cabe_abajo_a_la_derecha_de_pie		;d52c   ; cinco filas de dos
	jr z,abajo_a_la_derecha_2		;d52f   ; si: atras, a 0xD525: uno de cuatro pasos, segun hacia donde mire
	jr abajo_a_la_derecha_1		;d531   ; atras, a 0xD51C: la columna del buzo, uno mas
abajo_a_la_derecha_4:
	ld (ix+007h),002h		;d533   ; el giro que esta dando: 2
	jp empieza_a_girar		;d537   ; los pasos dependen de como estaba y de como quiere ponerse
arriba_a_la_izquierda:		; En diagonal, sin girarse si ya mira a uno de los dos lados
	ld a,(ix+004h)		;d53a   ; hacia donde mira: izquierda, derecha, arriba o abajo
	and a			;d53d   ; es cero? (hacia donde mira)
	jr nz,arriba_a_la_izquierda_3		;d53e   ; no: adelante, a 0xD551: cinco filas de dos
	call cabe_arriba_a_la_izquierda		;d540   ; tumbado
	jr z,arriba_a_la_izquierda_2		;d543   ; si: adelante, a 0xD54E: uno de cuatro pasos, segun hacia donde mire
arriba_a_la_izquierda_1:
	dec (ix+001h)		;d545   ; la columna del buzo, uno menos
	dec (ix+002h)		;d548   ; la fila del buzo, uno menos
	call la_vista_le_sigue		;d54b   ; cuando el buzo se acerca a un canto de la ventana
arriba_a_la_izquierda_2:
	jp pinta_al_buzo_nadando		;d54e   ; uno de cuatro pasos, segun hacia donde mire
arriba_a_la_izquierda_3:
	cp 002h		;d551   ; 2?
	jr nz,arriba_a_la_izquierda_4		;d553   ; no: adelante, a 0xD55C: el giro que esta dando: 1
	call cabe_arriba_a_la_izquierda_de_pie		;d555   ; cinco filas de dos
	jr z,arriba_a_la_izquierda_2		;d558   ; si: atras, a 0xD54E: uno de cuatro pasos, segun hacia donde mire
	jr arriba_a_la_izquierda_1		;d55a   ; atras, a 0xD545: la columna del buzo, uno menos
arriba_a_la_izquierda_4:
	ld (ix+007h),001h		;d55c   ; el giro que esta dando: 1
	jp empieza_a_girar		;d560   ; los pasos dependen de como estaba y de como quiere ponerse
abajo_a_la_izquierda:		; En diagonal, sin girarse si ya mira a uno de los dos lados
	ld a,(ix+004h)		;d563   ; hacia donde mira: izquierda, derecha, arriba o abajo
	and a			;d566   ; es cero? (hacia donde mira)
	jr nz,abajo_a_la_izquierda_3		;d567   ; no: adelante, a 0xD57A: cinco filas de dos
	call cabe_abajo_a_la_izquierda		;d569   ; tumbado
	jr z,abajo_a_la_izquierda_2		;d56c   ; si: adelante, a 0xD577: uno de cuatro pasos, segun hacia donde mire
abajo_a_la_izquierda_1:
	dec (ix+001h)		;d56e   ; la columna del buzo, uno menos
	inc (ix+002h)		;d571   ; la fila del buzo, uno mas
	call la_vista_le_sigue		;d574   ; cuando el buzo se acerca a un canto de la ventana
abajo_a_la_izquierda_2:
	jp pinta_al_buzo_nadando		;d577   ; uno de cuatro pasos, segun hacia donde mire
abajo_a_la_izquierda_3:
	cp 003h		;d57a   ; 3?
	jr nz,abajo_a_la_izquierda_4		;d57c   ; no: adelante, a 0xD585: el giro que esta dando: 1
	call cabe_abajo_a_la_izquierda_de_pie		;d57e   ; cinco filas de dos
	jr z,abajo_a_la_izquierda_2		;d581   ; si: atras, a 0xD577: uno de cuatro pasos, segun hacia donde mire
	jr abajo_a_la_izquierda_1		;d583   ; atras, a 0xD56E: la columna del buzo, uno menos
abajo_a_la_izquierda_4:
	ld (ix+007h),001h		;d585   ; el giro que esta dando: 1
	jp empieza_a_girar		;d589   ; los pasos dependen de como estaba y de como quiere ponerse
dispara_el_arpon:		; Si no hay otro en el agua y queda alguno
	push ix		;d58c   ; guarda IX: hace falta para otra cosa (si lo hay, donde esta y hacia donde va)
	ld ix,0da03h		;d58e   ; si lo hay, donde esta y hacia donde va
	ld a,(ix+000h)		;d592   ; el arpon
	pop ix		;d595   ; IX otra vez: uno en el agua cada vez
	and a			;d597   ; es cero? (el arpon)
	ret nz			;d598   ; uno en el agua cada vez
	ld a,(0cf7ah)		;d599   ; los arpones que quedan, mas dos
	dec a			;d59c   ; los arpones que quedan, mas dos - 1
	dec a			;d59d   ; el que queda se cuenta con dos de mas
	ret z			;d59e   ; no quedan
	inc a			;d59f   ; los arpones que quedan, mas dos + 1
	ld (0cf7ah),a		;d5a0   ; guarda los arpones que quedan, mas dos
	ld a,002h		;d5a3   ; el sonido del disparo
	ld (0efe2h),a		;d5a5   ; guarda el sonido que se pide
	ld a,(ix+004h)		;d5a8   ; hacia donde mira: izquierda, derecha, arriba o abajo
	and a			;d5ab   ; es cero? (hacia donde mira)
	jr z,dispara_el_arpon_1		;d5ac   ; si: adelante, a 0xD5C0: la columna del buzo
	dec a			;d5ae   ; a la derecha?
	jr z,dispara_el_arpon_2		;d5af   ; si: adelante, a 0xD5CA: la columna del buzo
	dec a			;d5b1   ; hacia arriba?
	jr z,dispara_el_arpon_3		;d5b2   ; si: adelante, a 0xD5D6: la columna del buzo
	ld c,(ix+001h)		;d5b4   ; la columna del buzo
	ld a,(ix+002h)		;d5b7   ; la fila del buzo
	add a,003h		;d5ba   ; hacia abajo: sale por la cabeza, tres filas mas alla
	ld b,a			;d5bc   ; la fila del buzo, a B
	inc c			;d5bd   ; la columna del buzo + 1
	jr dispara_el_arpon_4		;d5be   ; adelante, a 0xD5DE: va hacia donde mira el buzo
dispara_el_arpon_1:
	ld c,(ix+001h)		;d5c0   ; la columna del buzo
	inc c			;d5c3   ; la columna del buzo + 1
	ld b,(ix+002h)		;d5c4   ; la fila del buzo
	inc b			;d5c7   ; la fila del buzo + 1
	jr dispara_el_arpon_4		;d5c8   ; adelante, a 0xD5DE: va hacia donde mira el buzo
dispara_el_arpon_2:
	ld a,(ix+001h)		;d5ca   ; la columna del buzo
	add a,003h		;d5cd   ; hacia la derecha: sale por la punta
	ld c,a			;d5cf   ; la columna del buzo, a C
	ld b,(ix+002h)		;d5d0   ; la fila del buzo
	inc b			;d5d3   ; la fila del buzo + 1
	jr dispara_el_arpon_4		;d5d4   ; adelante, a 0xD5DE: va hacia donde mira el buzo
dispara_el_arpon_3:
	ld c,(ix+001h)		;d5d6   ; la columna del buzo
	ld b,(ix+002h)		;d5d9   ; la fila del buzo
	inc b			;d5dc   ; la fila del buzo + 1
	inc c			;d5dd   ; la columna del buzo + 1
dispara_el_arpon_4:
	ld a,(ix+004h)		;d5de   ; va hacia donde mira el buzo
suelta_el_arpon:		; En la casilla C, B y hacia donde mira el buzo
	push ix		;d5e1   ; guarda IX: hace falta para otra cosa (si lo hay, donde esta y hacia donde va)
	ld ix,0da03h		;d5e3   ; si lo hay, donde esta y hacia donde va
	ld (ix+000h),002h		;d5e7   ; dos: hay arpon
	ld (ix+001h),c		;d5eb   ; guarda la columna del buzo
	ld (ix+002h),b		;d5ee   ; guarda la fila del buzo
	ld (ix+004h),a		;d5f1   ; guarda hacia donde mira: izquierda, derecha, arriba o abajo
	pop ix		;d5f4   ; IX otra vez, como en 0xD5E1
	ret			;d5f6   ; fin de suelta_el_arpon
la_vista_le_sigue:		; Cuando el buzo se acerca a un canto de la ventana
	ld a,(0cf70h)		;d5f7   ; la fila de arriba
	add a,004h		;d5fa   ; cuatro casillas de margen por arriba
	ld b,a			;d5fc   ; la fila del mapa que se ve arriba, a B
	add a,002h		;d5fd   ; y dos mas: por ahi se mueve sin arrastrar la vista
	ld c,a			;d5ff   ; la fila del mapa que se ve arriba, a C
	ld a,(0cf6fh)		;d600   ; la columna de la izquierda
	add a,008h		;d603   ; ocho casillas de margen
	ld d,a			;d605   ; la columna del mapa que se ve a la izquierda, a D
	add a,007h		;d606   ; y siete mas
	ld e,a			;d608   ; la columna del mapa que se ve a la izquierda, a E
	ld a,(ix+001h)		;d609   ; la columna del buzo
	cp 0feh		;d60c   ; si se ha salido por la izquierda, no se mira
	jr nc,la_vista_le_sigue_1		;d60e   ; no: adelante, a 0xD616: la fila del buzo
	cp d			;d610   ; se acerca al canto izquierdo
	jr c,la_vista_le_sigue_2		;d611   ; si: adelante, a 0xD620: una casilla a la izquierda
	cp e			;d613   ; se acerca al canto derecho
	jr nc,la_vista_le_sigue_3		;d614   ; no: adelante, a 0xD627: una a la derecha
la_vista_le_sigue_1:
	ld a,(ix+002h)		;d616   ; la fila del buzo
	cp b			;d619   ; se acerca al canto de arriba
	jr z,la_vista_le_sigue_4		;d61a   ; si: adelante, a 0xD62E: una hacia arriba
	cp c			;d61c   ; se acerca al de abajo
	jr z,la_vista_le_sigue_5		;d61d   ; si: adelante, a 0xD634: una hacia abajo
	ret			;d61f   ; fin de la_vista_le_sigue
la_vista_le_sigue_2:
	ld a,0ffh		;d620   ; una casilla a la izquierda, a la vuelta que viene
	ld (0cf6dh),a		;d622   ; guarda lo que falta por mover la vista a lo ancho
	jr la_vista_le_sigue_1		;d625   ; atras, a 0xD616: la fila del buzo
la_vista_le_sigue_3:
	ld a,001h		;d627   ; una a la derecha
	ld (0cf6dh),a		;d629   ; guarda lo que falta por mover la vista a lo ancho
	jr la_vista_le_sigue_1		;d62c   ; atras, a 0xD616: la fila del buzo
la_vista_le_sigue_4:
	ld a,0ffh		;d62e   ; una hacia arriba
	ld (0cf6eh),a		;d630   ; guarda lo que falta por mover la vista a lo alto
	ret			;d633   ; fin de la_vista_le_sigue
la_vista_le_sigue_5:
	ld a,001h		;d634   ; una hacia abajo
	ld (0cf6eh),a		;d636   ; guarda lo que falta por mover la vista a lo alto
	ret			;d639   ; fin de la_vista_le_sigue
pinta_una_figura:		; La A, en la casilla C, B; con el bit 7, del reves
	push af			;d63a   ; guarda A y banderas: hace falta para otra cosa (de la figura, para luego)
	ex af,af'			;d63b   ; guarda A en el otro juego: de la figura, para luego
	pop af			;d63c   ; el numero de la figura, para luego
	call ficha_de_la_figura		;d63d   ; DE, sus puntos
	ld a,d			;d640
	ld (0cf78h),a		;d641   ; guarda el alto de la figura
	ld a,e			;d644
	ld (0cf79h),a		;d645   ; guarda el ancho de la figura
	ld (0cf75h),hl		;d648   ; donde van sus puntos
	call mira_si_se_ve		;d64b   ; si no se ve, de aqui ya no se pasa
	call sitio_en_el_bufer		;d64e   ; su sitio en el bufer
	ex af,af'			;d651   ; recupera el A guardado: el bit 7: del reves
	bit 7,a		;d652   ; el bit 7: del reves
	jp nz,pinta_la_figura_del_reves		;d654   ; no: empieza por su ultima linea
	ld a,(0cf78h)		;d657   ; el alto de la figura
	ld b,a			;d65a   ; el alto de la figura, a B
	ld a,(0cf79h)		;d65b   ; el ancho de la figura
	ld c,a			;d65e   ; el ancho de la figura, a C
	ld de,(0cf75h)		;d65f   ; donde estan los puntos de la figura
una_linea_de_la_figura:		; Primero las mascaras y luego los puntos
	push bc			;d663   ; guarda BC: hace falta para otra cosa (la linea de la ventana)
	push hl			;d664   ; guarda HL: hace falta para otra cosa (la linea de la ventana)
	ld a,(0cf81h)		;d665   ; la linea de la ventana
	cp 0a0h		;d668   ; 160 lineas: por debajo no se pinta
	jr nc,una_linea_de_la_figura_4		;d66a   ; no: adelante, a 0xD694: el ancho de la figura
	push hl			;d66c   ; guarda HL: hace falta para otra cosa (la mascara deja lo que hay fuera)
	ld a,c			;d66d
	ex af,af'			;d66e   ; guarda A en el otro juego: la mascara deja lo que hay fuera de la figura
una_linea_de_la_figura_1:
	ld a,(de)			;d66f   ; la mascara deja lo que hay fuera de la figura
	and (hl)			;d670
	ld (hl),a			;d671   ; lo guarda donde apunta HL: la mascara deja lo que hay fuera
	inc hl			;d672   ; HL al byte siguiente, para la proxima
	inc de			;d673   ; DE al byte siguiente de donde estan los puntos de la figura
	dec c			;d674
	jp nz,una_linea_de_la_figura_1		;d675   ; no: atras, a 0xD66F: la mascara deja lo que hay fuera
	ex af,af'			;d678   ; recupera el A guardado: y encima, los puntos
	ld c,a			;d679
	pop hl			;d67a   ; HL otra vez: y encima, los puntos
una_linea_de_la_figura_2:
	ld a,(de)			;d67b   ; y encima, los puntos
	or (hl)			;d67c
	ld (hl),a			;d67d   ; lo guarda donde apunta HL: y encima, los puntos
	inc hl			;d67e   ; HL al byte siguiente, para la proxima
	inc de			;d67f   ; DE al byte siguiente de donde estan los puntos de la figura
	dec c			;d680
	jp nz,una_linea_de_la_figura_2		;d681   ; no: atras, a 0xD67B: y encima, los puntos
	pop hl			;d684   ; HL otra vez: la linea de abajo, en el bufer
	ld bc,00020h		;d685   ; 32: para sumarlo
	add hl,bc			;d688   ; la linea de abajo, en el bufer
una_linea_de_la_figura_3:
	ld a,(0cf81h)		;d689   ; la linea de la ventana en la que se pinta
	inc a			;d68c   ; la linea de la ventana en la que se pinta + 1
	ld (0cf81h),a		;d68d   ; guarda la linea de la ventana en la que se pinta
	pop bc			;d690   ; BC otra vez, como en 0xD663
	djnz una_linea_de_la_figura		;d691   ; repite desde 0xD663, B vueltas: la linea de la ventana
	ret			;d693   ; fin de una_linea_de_la_figura
una_linea_de_la_figura_4:
	ld a,(0cf79h)		;d694   ; el ancho de la figura
	add a,a			;d697   ; dos veces el ancho: se salta la mascara y los puntos
	ld l,a			;d698   ; el ancho de la figura + el ancho de la figura, a L
	ld h,000h		;d699
	add hl,de			;d69b   ; HL + DE
	ex de,hl			;d69c   ; HL pasa a DE, y al reves
	pop hl			;d69d   ; saca HL, que se guardo antes de llegar aqui
	jr una_linea_de_la_figura_3		;d69e   ; atras, a 0xD689: la linea de la ventana en la que se pinta
pinta_la_figura_del_reves:		; Empieza por su ultima linea
	ld a,(0cf79h)		;d6a0   ; el ancho de la figura
	add a,a			;d6a3   ; lo que ocupa cada linea
	push hl			;d6a4   ; guarda HL: hace falta para otra cosa (donde estan los puntos de la figura)
	ld hl,(0cf75h)		;d6a5   ; donde estan los puntos de la figura
	ld e,a			;d6a8   ; el ancho de la figura + el ancho de la figura, a E
	ld d,000h		;d6a9   ; D a cero: solo cuenta E
	ld a,(0cf78h)		;d6ab   ; el alto de la figura
	dec a			;d6ae   ; desde la ultima
pinta_la_figura_del_reves_1:
	add hl,de			;d6af   ; suma una linea entera cada vez
	dec a			;d6b0   ; el alto de la figura - 1
	jr nz,pinta_la_figura_del_reves_1		;d6b1   ; no: atras, a 0xD6AF: suma una linea entera cada vez
	ld (0cf75h),hl		;d6b3   ; guarda donde estan los puntos de la figura
	pop hl			;d6b6   ; HL otra vez: el alto de la figura
	ld a,(0cf78h)		;d6b7   ; el alto de la figura
	ld b,a			;d6ba   ; el alto de la figura, a B
	ld a,(0cf79h)		;d6bb   ; el ancho de la figura
	ld c,a			;d6be   ; el ancho de la figura, a C
	ld de,(0cf75h)		;d6bf   ; donde estan los puntos de la figura
una_linea_del_reves:		; Primero las mascaras y luego los puntos
	push bc			;d6c3   ; guarda BC: hace falta para otra cosa (la linea de la ventana)
	push hl			;d6c4   ; guarda HL: hace falta para otra cosa (la linea de la ventana)
	ld a,(0cf81h)		;d6c5   ; la linea de la ventana en la que se pinta
	cp 0a0h		;d6c8   ; la linea de la ventana en la que se pinta: 0xA0?
	jr nc,una_linea_del_reves_4		;d6ca   ; no: adelante, a 0xD700: el ancho de la figura
	push hl			;d6cc   ; guarda HL: hace falta para otra cosa
	ld a,c			;d6cd
	ex af,af'			;d6ce   ; guarda A en el otro juego
una_linea_del_reves_1:
	ld a,(de)			;d6cf   ; lee donde estan los puntos de la figura
	and (hl)			;d6d0
	ld (hl),a			;d6d1   ; lo guarda donde apunta HL
	inc hl			;d6d2   ; HL al byte siguiente, para la proxima
	inc de			;d6d3   ; DE al byte siguiente de donde estan los puntos de la figura
	dec c			;d6d4
	jp nz,una_linea_del_reves_1		;d6d5   ; no: atras, a 0xD6CF
	ex af,af'			;d6d8   ; recupera el A guardado
	ld c,a			;d6d9
	pop hl			;d6da   ; HL otra vez, como en 0xD6CC
una_linea_del_reves_2:
	ld a,(de)			;d6db   ; lee donde estan los puntos de la figura
	or (hl)			;d6dc
	ld (hl),a			;d6dd   ; lo guarda donde apunta HL
	inc hl			;d6de   ; HL al byte siguiente, para la proxima
	inc de			;d6df   ; DE al byte siguiente de donde estan los puntos de la figura
	dec c			;d6e0
	jp nz,una_linea_del_reves_2		;d6e1   ; no: atras, a 0xD6DB
	pop hl			;d6e4   ; HL otra vez: el ancho de la figura
	ld bc,00020h		;d6e5   ; 32: para sumarlo
	add hl,bc			;d6e8   ; HL + 32: para sumarlo
	ld a,(0cf79h)		;d6e9   ; el ancho de la figura
	add a,a			;d6ec   ; dos lineas hacia atras: la que se acaba de leer y la anterior
una_linea_del_reves_3:
	add a,a			;d6ed   ; por cuatro el ancho
	ld c,a			;d6ee   ; el ancho de la figura + el + el ancho de la, a C
	ld b,000h		;d6ef
	ex de,hl			;d6f1   ; HL pasa a DE, y al reves
	sbc hl,bc		;d6f2   ; HL - BC
	ex de,hl			;d6f4   ; HL pasa a DE, y al reves
	ld a,(0cf81h)		;d6f5   ; la linea de la ventana en la que se pinta
	inc a			;d6f8   ; la linea de la ventana en la que se pinta + 1
	ld (0cf81h),a		;d6f9   ; guarda la linea de la ventana en la que se pinta
	pop bc			;d6fc   ; BC otra vez, como en 0xD6C3
	djnz una_linea_del_reves		;d6fd   ; repite desde 0xD6C3, B vueltas: la linea de la ventana
	ret			;d6ff   ; fin de una_linea_del_reves
una_linea_del_reves_4:
	ld a,(0cf79h)		;d700   ; el ancho de la figura
	pop hl			;d703   ; saca HL, que se guardo antes de llegar aqui
	jr una_linea_del_reves_3		;d704   ; atras, a 0xD6ED: por cuatro el ancho
mira_si_se_ve:		; Si no toca la ventana, no vuelve a quien la llama: vuelve al de antes
	ld a,(0cf70h)		;d706   ; la fila del mapa que se ve arriba
	and 0fch		;d709   ; la fila de arriba, de cuatro en cuatro
	ld e,a			;d70b   ; la fila del mapa que se ve arriba, a E
	ld a,b			;d70c
	sub e			;d70d   ; en que fila de la ventana cae
	sla a		;d70e   ; A: x 2
	sla a		;d710   ; A: x 2
	sla a		;d712   ; por ocho: en lineas
	ld (0cf81h),a		;d714   ; guarda la linea de la ventana en la que se pinta
	jr nc,mira_si_se_ve_1		;d717   ; empieza por encima de la ventana?
	ld e,a			;d719
	ld a,(0cf78h)		;d71a   ; el alto de la figura
	add a,e			;d71d   ; el alto de la figura + E
	jr nc,mira_si_se_ve_4		;d71e   ; si acaba tambien por encima, no se ve
	ld b,000h		;d720   ; se ve a medias, desde la fila 0
	jr mira_si_se_ve_2		;d722   ; adelante, a 0xD72F: de momento, no se sale
mira_si_se_ve_1:
	cp 0a0h		;d724   ; por debajo no se ve
	jr nc,mira_si_se_ve_4		;d726   ; no: adelante, a 0xD74E: quita de la pila la vuelta
	srl a		;d728   ; A: entre 2
	srl a		;d72a   ; A: entre 2
	srl a		;d72c   ; A: entre 2
	ld b,a			;d72e
mira_si_se_ve_2:
	xor a			;d72f   ; de momento, no se sale
	ld (0cf82h),a		;d730   ; guarda las columnas que la figura se sale por la izquierda
	ld a,(0cf6fh)		;d733   ; la columna del mapa que se ve a la izquierda
	ld e,a			;d736   ; la columna del mapa que se ve a la izquierda, a E
	ld a,c			;d737
	sub e			;d738   ; en que columna de la ventana cae
	jr nc,mira_si_se_ve_3		;d739   ; si es negativa, se sale por la izquierda
	ld (0cf82h),a		;d73b   ; guarda las columnas que la figura se sale por la izquierda
	ld e,a			;d73e
	ld a,(0cf79h)		;d73f   ; el ancho de la figura
	add a,e			;d742   ; si acaba tambien por la izquierda, no se ve
	jr nc,mira_si_se_ve_4		;d743   ; no: adelante, a 0xD74E: quita de la pila la vuelta
	ld c,000h		;d745   ; se ve a medias, desde la columna 0
	ret			;d747   ; fin de mira_si_se_ve
mira_si_se_ve_3:
	cp 01ch		;d748   ; 28 columnas: mas alla no se ve
	jr nc,mira_si_se_ve_4		;d74a   ; no: adelante, a 0xD74E: quita de la pila la vuelta
	ld c,a			;d74c
	ret			;d74d   ; fin de mira_si_se_ve
mira_si_se_ve_4:
	pop af			;d74e   ; quita de la pila la vuelta a pinta_una_figura: vuelve a quien la llamo
	ret			;d74f   ; fin de mira_si_se_ve
ficha_de_la_figura:		; DE, sus puntos; D, su alto; E, su ancho
	ld hl,0d290h		;d750   ; sesenta
	and 07fh		;d753   ; el bit 7 no cuenta
	jr z,ficha_de_la_figura_1		;d755   ; si: adelante, a 0xD75D
	add a,a			;d757   ; x 4: el bit 7 no cuenta
	add a,a			;d758   ; x 4: el bit 7 no cuenta
	ld e,a			;d759   ; cuatro bytes por figura
	ld d,000h		;d75a   ; D a cero: solo cuenta E
	add hl,de			;d75c   ; sesenta + DE
ficha_de_la_figura_1:
	ld e,(hl)			;d75d   ; E, byte bajo de sesenta
	inc hl			;d75e   ; HL al byte siguiente de sesenta
	ld d,(hl)			;d75f   ; D, byte alto de sesenta
	inc hl			;d760   ; HL al byte siguiente de sesenta
	ld a,(hl)			;d761   ; lee sesenta
	inc hl			;d762   ; HL al byte siguiente de sesenta
	ld l,(hl)			;d763   ; L, de sesenta
	ld h,a			;d764   ; el alto
	ex de,hl			;d765   ; DE, los puntos
	ret			;d766   ; fin de ficha_de_la_figura
sitio_en_el_bufer:		; HL, para la linea B y la columna C
	sla b		;d767   ; B: x 2
	sla b		;d769   ; B: x 2
	sla b		;d76b   ; por ocho: a lineas
	ld l,b			;d76d
	ld h,000h		;d76e   ; H a cero, para multiplicar solo L
	add hl,hl			;d770   ; x 32: por ocho: a lineas
	add hl,hl			;d771   ; x 32: por ocho: a lineas
	add hl,hl			;d772   ; x 32: por ocho: a lineas
	add hl,hl			;d773   ; x 32: por ocho: a lineas
	add hl,hl			;d774   ; 32 bytes por linea
	ld b,000h		;d775   ; B a cero: solo cuenta C
	add hl,bc			;d777   ; HL + BC
	ld bc,08f80h		;d778   ; 28800 menos, al sumarlo
	add hl,bc			;d77b   ; el bufer de los puntos
	ld a,(0cf6fh)		;d77c   ; la columna del mapa que se ve a la izquierda
	and 003h		;d77f   ; lo que la vista tiene de mas sobre la pieza
	ld c,a			;d781   ; la columna del mapa que se ve a la izquierda, a C
	ld b,000h		;d782   ; B a cero: solo cuenta C
	add hl,bc			;d784   ; 28800 menos, al sumarlo + BC
	push af			;d785   ; guarda A y banderas: hace falta para otra cosa (las columnas que la figura se sale)
	ld a,(0cf82h)		;d786   ; las columnas que la figura se sale por la izquierda
	neg		;d789   ; las columnas que la figura se sale por la, con el signo cambiado
	ld c,a			;d78b   ; las columnas que la figura se sale por la, a C
	xor a			;d78c   ; A a cero, y sin acarreo
	ld b,a			;d78d
	sbc hl,bc		;d78e   ; lo que se sale por la izquierda, para restarlo
	pop af			;d790   ; A y banderas otra vez, como en 0xD785
	ret			;d791   ; fin de sitio_en_el_bufer

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El color del MSX para cada uno, sin brillo y con
;   brillo
;   0xd792..0xd7a2  (16 bytes)
DATA_colores_del_spectrum:
	defb 001h,004h,006h,00dh,00ch,005h,00ah,00eh,001h,004h,006h,008h,002h,007h,00bh,00fh	; d792  ................

; ======================================================================
; CODIGO 0xd7a2..0xd9f9  (599 bytes)
; ======================================================================


cabe_a_la_derecha:		; La casilla que tiene delante
	ld b,(ix+002h)		;d7a2   ; la fila del buzo
	ld c,(ix+001h)		;d7a5   ; la columna del buzo
	ld a,005h		;d7a8   ; lo que ocupa tumbado: cinco columnas
	ld (0cf79h),a		;d7aa   ; guarda el ancho de la figura
	ld a,010h		;d7ad   ; y dieciseis lineas
	ld (0cf78h),a		;d7af   ; guarda el alto de la figura
	call mira_si_se_ve		;d7b2   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d7b5   ; la fila de en medio
	ld a,005h		;d7b6   ; cinco columnas mas alla
	add a,c			;d7b8   ; cinco columnas mas alla + C
	ld c,a			;d7b9
	ld h,001h		;d7ba   ; una fila y una columna
	ld l,001h		;d7bc
	jp mira_ese_hueco		;d7be   ; H filas de L casillas
cabe_a_la_izquierda:		; La casilla que tiene delante
	ld b,(ix+002h)		;d7c1   ; la fila del buzo
	ld c,(ix+001h)		;d7c4   ; la columna del buzo
	ld a,005h		;d7c7   ; 5, para el ancho de la figura
	ld (0cf79h),a		;d7c9   ; guarda el ancho de la figura
	ld a,010h		;d7cc   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;d7ce   ; guarda el alto de la figura
	call mira_si_se_ve		;d7d1   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d7d4
	dec c			;d7d5
	ld h,001h		;d7d6
	ld l,001h		;d7d8
	jp mira_ese_hueco		;d7da   ; H filas de L casillas
cabe_hacia_abajo:		; Las dos casillas de debajo
	ld b,(ix+002h)		;d7dd   ; la fila del buzo
	ld c,(ix+001h)		;d7e0   ; la columna del buzo
	ld a,002h		;d7e3   ; lo que ocupa de pie: dos columnas
	ld (0cf79h),a		;d7e5   ; guarda el ancho de la figura
	ld a,028h		;d7e8   ; y cuarenta lineas
	ld (0cf78h),a		;d7ea   ; guarda el alto de la figura
	call mira_si_se_ve		;d7ed   ; si no toca la ventana, no vuelve a quien la llama
	ld a,005h		;d7f0   ; cinco filas mas abajo
	add a,b			;d7f2   ; cinco filas mas abajo + B
	ld b,a			;d7f3
	ld h,001h		;d7f4   ; una fila y dos columnas
	ld l,002h		;d7f6
	jp mira_ese_hueco		;d7f8   ; H filas de L casillas
cabe_hacia_arriba:		; Las dos casillas de encima
	ld b,(ix+002h)		;d7fb   ; la fila del buzo
	ld c,(ix+001h)		;d7fe   ; la columna del buzo
	ld a,002h		;d801   ; 2, para el ancho de la figura
	ld (0cf79h),a		;d803   ; guarda el ancho de la figura
	ld a,028h		;d806   ; 0x28, para el alto de la figura
	ld (0cf78h),a		;d808   ; guarda el alto de la figura
	call mira_si_se_ve		;d80b   ; si no toca la ventana, no vuelve a quien la llama
	dec b			;d80e
	ld h,001h		;d80f   ; una fila y dos columnas
	ld l,002h		;d811
	jp mira_ese_hueco		;d813   ; H filas de L casillas
cabe_arriba_a_la_derecha:		; Tumbado: dos filas de cinco
	ld b,(ix+002h)		;d816   ; la fila del buzo
	ld c,(ix+001h)		;d819   ; la columna del buzo
	ld a,005h		;d81c   ; 5, para el ancho de la figura
	ld (0cf79h),a		;d81e   ; guarda el ancho de la figura
	ld a,010h		;d821   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;d823   ; guarda el alto de la figura
	call mira_si_se_ve		;d826   ; si no toca la ventana, no vuelve a quien la llama
	inc c			;d829
	dec b			;d82a
	ld h,002h		;d82b   ; dos filas y cinco columnas
	ld l,005h		;d82d
	jp mira_ese_hueco		;d82f   ; H filas de L casillas
cabe_abajo_a_la_derecha:		; Tumbado: una fila de cinco
	ld b,(ix+002h)		;d832   ; la fila del buzo
	ld c,(ix+001h)		;d835   ; la columna del buzo
	ld a,005h		;d838   ; 5, para el ancho de la figura
	ld (0cf79h),a		;d83a   ; guarda el ancho de la figura
	ld a,010h		;d83d   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;d83f   ; guarda el alto de la figura
	call mira_si_se_ve		;d842   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d845
	inc b			;d846
	inc c			;d847
	ld h,001h		;d848
	ld l,005h		;d84a
	jp mira_ese_hueco		;d84c   ; H filas de L casillas
cabe_arriba_a_la_izquierda:		; Tumbado: dos filas de cinco
	ld b,(ix+002h)		;d84f   ; la fila del buzo
	ld c,(ix+001h)		;d852   ; la columna del buzo
	ld a,005h		;d855   ; 5, para el ancho de la figura
	ld (0cf79h),a		;d857   ; guarda el ancho de la figura
	ld a,010h		;d85a   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;d85c   ; guarda el alto de la figura
	call mira_si_se_ve		;d85f   ; si no toca la ventana, no vuelve a quien la llama
	dec c			;d862
	dec b			;d863
	ld h,002h		;d864
	ld l,005h		;d866
	jp mira_ese_hueco		;d868   ; H filas de L casillas
cabe_abajo_a_la_izquierda:		; Tumbado: una fila de cinco
	ld b,(ix+002h)		;d86b   ; la fila del buzo
	ld c,(ix+001h)		;d86e   ; la columna del buzo
	ld a,005h		;d871   ; 5, para el ancho de la figura
	ld (0cf79h),a		;d873   ; guarda el ancho de la figura
	ld a,010h		;d876   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;d878   ; guarda el alto de la figura
	call mira_si_se_ve		;d87b   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d87e
	inc b			;d87f
	dec c			;d880
	ld h,001h		;d881
	ld l,005h		;d883
	jp mira_ese_hueco		;d885   ; H filas de L casillas
cabe_arriba_a_la_derecha_de_pie:		; Cinco filas de dos
	ld b,(ix+002h)		;d888   ; la fila del buzo
	ld c,(ix+001h)		;d88b   ; la columna del buzo
	ld a,002h		;d88e   ; 2, para el ancho de la figura
	ld (0cf79h),a		;d890   ; guarda el ancho de la figura
	ld a,028h		;d893   ; 0x28, para el alto de la figura
	ld (0cf78h),a		;d895   ; guarda el alto de la figura
	call mira_si_se_ve		;d898   ; si no toca la ventana, no vuelve a quien la llama
	dec b			;d89b
	inc c			;d89c
	ld h,005h		;d89d
	ld l,002h		;d89f
	jp mira_ese_hueco		;d8a1   ; H filas de L casillas
cabe_arriba_a_la_izquierda_de_pie:		; Cinco filas de dos
	ld b,(ix+002h)		;d8a4   ; la fila del buzo
	ld c,(ix+001h)		;d8a7   ; la columna del buzo
	ld a,002h		;d8aa   ; 2, para el ancho de la figura
	ld (0cf79h),a		;d8ac   ; guarda el ancho de la figura
	ld a,028h		;d8af   ; 0x28, para el alto de la figura
	ld (0cf78h),a		;d8b1   ; guarda el alto de la figura
	call mira_si_se_ve		;d8b4   ; si no toca la ventana, no vuelve a quien la llama
	dec b			;d8b7
	dec c			;d8b8
	ld h,005h		;d8b9
	ld l,002h		;d8bb
	jp mira_ese_hueco		;d8bd   ; H filas de L casillas
cabe_abajo_a_la_derecha_de_pie:		; Cinco filas de dos
	ld b,(ix+002h)		;d8c0   ; la fila del buzo
	ld c,(ix+001h)		;d8c3   ; la columna del buzo
	ld a,002h		;d8c6   ; 2, para el ancho de la figura
	ld (0cf79h),a		;d8c8   ; guarda el ancho de la figura
	ld a,028h		;d8cb   ; 0x28, para el alto de la figura
	ld (0cf78h),a		;d8cd   ; guarda el alto de la figura
	call mira_si_se_ve		;d8d0   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d8d3
	inc c			;d8d4
	ld h,005h		;d8d5
	ld l,002h		;d8d7
	jp mira_ese_hueco		;d8d9   ; H filas de L casillas
cabe_abajo_a_la_izquierda_de_pie:		; Cinco filas de dos
	ld b,(ix+002h)		;d8dc   ; la fila del buzo
	ld c,(ix+001h)		;d8df   ; la columna del buzo
	ld a,002h		;d8e2   ; 2, para el ancho de la figura
	ld (0cf79h),a		;d8e4   ; guarda el ancho de la figura
	ld a,028h		;d8e7   ; 0x28, para el alto de la figura
	ld (0cf78h),a		;d8e9   ; guarda el alto de la figura
	call mira_si_se_ve		;d8ec   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d8ef
	dec c			;d8f0
	ld h,005h		;d8f1
	ld l,002h		;d8f3
	jp mira_ese_hueco		;d8f5   ; H filas de L casillas
cabe_de_pie:		; Si hay sitio para girarse
	ld b,(ix+002h)		;d8f8   ; la fila del buzo
	ld c,(ix+001h)		;d8fb   ; la columna del buzo
	inc c			;d8fe   ; la columna del buzo + 1
	inc c			;d8ff   ; la columna del buzo + 1
	ld a,005h		;d900   ; 5, para el ancho de la figura
	ld (0cf79h),a		;d902   ; guarda el ancho de la figura
	ld a,010h		;d905   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;d907   ; guarda el alto de la figura
	call mira_si_se_ve		;d90a   ; si no toca la ventana, no vuelve a quien la llama
	ld h,005h		;d90d
	ld l,002h		;d90f
	jp mira_ese_hueco		;d911   ; H filas de L casillas
mira_ese_hueco:		; H filas de L casillas; con Z, hay pared
	call color_de_esa_casilla		;d914   ; HL, su sitio en el bufer de los colores
	ex de,hl			;d917   ; HL pasa a DE: HL, su sitio en el bufer de los colores
mira_ese_hueco_1:
	push de			;d918   ; guarda DE: hace falta para otra cosa (cada pared lleva el mismo color)
	push hl			;d919   ; guarda HL: hace falta para otra cosa (cada pared lleva el mismo color)
mira_ese_hueco_2:
	ld a,(hl)			;d91a   ; cada pared lleva el mismo color, rojo con brillo: 0x42
	cp 042h		;d91b   ; 0x42?
	jr z,mira_ese_hueco_3		;d91d   ; si: adelante, a 0xD92E: con Z: hay pared
	inc hl			;d91f   ; la casilla de al lado
	dec e			;d920   ; una columna menos
	jr nz,mira_ese_hueco_2		;d921   ; no: atras, a 0xD91A: cada pared lleva el mismo color
	pop hl			;d923   ; HL otra vez: 32 casillas por fila
	ld bc,00020h		;d924   ; 32 casillas por fila
	add hl,bc			;d927   ; HL + 32 casillas por fila
	pop de			;d928   ; DE otra vez: una fila menos
	dec d			;d929   ; una fila menos
	jr nz,mira_ese_hueco_1		;d92a   ; no: atras, a 0xD918: cada pared lleva el mismo color
	inc d			;d92c   ; con NZ: hay sitio
	ret			;d92d   ; fin de mira_ese_hueco
mira_ese_hueco_3:
	pop hl			;d92e   ; con Z: hay pared
	pop de			;d92f   ; saca DE, que se guardo antes de llegar aqui
	ret			;d930   ; fin de mira_ese_hueco
color_de_esa_casilla:		; HL, su sitio en el bufer de los colores
	push hl			;d931   ; guarda HL: hace falta para otra cosa (32 casillas por fila)
	ld l,b			;d932
	ld h,000h		;d933   ; H a cero, para multiplicar solo L
	add hl,hl			;d935   ; HL x 2, y quedan 4
	add hl,hl			;d936   ; HL x 2, y quedan 3
	add hl,hl			;d937   ; 32 casillas por fila
	add hl,hl			;d938   ; x 32: 32 casillas por fila
	add hl,hl			;d939   ; x 32: 32 casillas por fila
	ld b,000h		;d93a   ; B a cero: solo cuenta C
	add hl,bc			;d93c   ; HL + BC
	ld bc,0a380h		;d93d   ; el bufer de los colores
	add hl,bc			;d940   ; HL + el bufer de los colores
	ld a,(0cf6fh)		;d941   ; la columna del mapa que se ve a la izquierda
	and 003h		;d944   ; lo que la vista tiene de mas sobre la pieza
	ld c,a			;d946   ; la columna del mapa que se ve a la izquierda, a C
	ld b,000h		;d947   ; B a cero: solo cuenta C
	add hl,bc			;d949   ; el bufer de los colores + BC
	ld a,(0cf82h)		;d94a   ; las columnas que la figura se sale por la izquierda
	neg		;d94d   ; las columnas que la figura se sale por la, con el signo cambiado
	ld c,a			;d94f   ; las columnas que la figura se sale por la, a C
	xor a			;d950   ; A a cero, y sin acarreo
	ld b,a			;d951
	sbc hl,bc		;d952   ; lo que se sale por la izquierda, para restarlo
	ex de,hl			;d954   ; HL pasa a DE: lo que se sale por la izquierda, para restarlo
	pop hl			;d955   ; HL otra vez, como en 0xD931
	ret			;d956   ; fin de color_de_esa_casilla
mueve_el_arpon:		; Dos casillas por vuelta, hasta la pared o el canto de la ventana
	ld ix,0da03h		;d957   ; si lo hay, donde esta y hacia donde va
	ld a,(ix+000h)		;d95b   ; si hay un arpon en el agua
	and a			;d95e   ; es cero? (si hay un arpon en el agua)
	ret z			;d95f   ; sale de mueve_el_arpon si es cero: si hay un arpon en el agua
	ld b,(ix+002h)		;d960   ; la fila del arpon
	ld c,(ix+001h)		;d963   ; la columna del arpon
	ld a,001h		;d966   ; ocupa una casilla
	ld (0cf79h),a		;d968   ; guarda el ancho de la figura
	ld a,008h		;d96b   ; y ocho lineas
	ld (0cf78h),a		;d96d   ; guarda el alto de la figura
	call mira_si_se_ve		;d970   ; si no toca la ventana, no vuelve a quien la llama
	ld h,001h		;d973
	ld l,001h		;d975
	call mira_ese_hueco		;d977   ; H filas de L casillas
	jr z,quita_el_arpon		;d97a   ; si topa con la pared, se acabo
	ld a,(0cf6fh)		;d97c   ; la columna del mapa que se ve a la izquierda
	ld c,a			;d97f   ; la columna del mapa que se ve a la izquierda, a C
	ld a,(0cf70h)		;d980   ; la fila del mapa que se ve arriba
	ld b,a			;d983   ; la fila del mapa que se ve arriba, a B
	ld a,(ix+004h)		;d984   ; hacia donde va
	and a			;d987   ; a la izquierda?
	jr z,mueve_el_arpon_1		;d988   ; si: adelante, a 0xD9AB: dos casillas a la izquierda
	dec a			;d98a   ; a la derecha?
	jr z,mueve_el_arpon_2		;d98b   ; si: adelante, a 0xD9C2: dos casillas a la derecha
	dec a			;d98d   ; hacia arriba?
	jr z,mueve_el_arpon_3		;d98e   ; si: adelante, a 0xD9DD: dos casillas hacia arriba
	inc (ix+002h)		;d990   ; dos casillas hacia abajo
	inc (ix+002h)		;d993   ; la fila del arpon, uno mas
	ld a,b			;d996   ; la fila del mapa que se ve arriba, a A
	add a,010h		;d997   ; dieciseis filas mas abajo acaba la ventana
	ld b,a			;d999   ; la fila del mapa que se ve arriba, a B
	ld a,(ix+002h)		;d99a   ; la fila del arpon
	cp b			;d99d   ; la fila del arpon, contra la fila del mapa que se ve arriba
	jr nc,quita_el_arpon		;d99e   ; no: ya se puede tirar otro
	ld a,013h		;d9a0   ; la punta hacia abajo
	ld b,(ix+002h)		;d9a2   ; la fila del arpon
	ld c,(ix+001h)		;d9a5   ; la columna del arpon
	jp pinta_una_figura		;d9a8   ; la A, en la casilla C, B
mueve_el_arpon_1:
	dec (ix+001h)		;d9ab   ; dos casillas a la izquierda
	dec (ix+001h)		;d9ae   ; la columna del arpon, uno menos
	ld a,(ix+001h)		;d9b1   ; la columna del arpon
	cp c			;d9b4   ; la columna del arpon, contra la columna del mapa que se ve a la
	jr c,quita_el_arpon		;d9b5   ; si: ya se puede tirar otro
	ld a,010h		;d9b7   ; la punta a la izquierda
	ld b,(ix+002h)		;d9b9   ; la fila del arpon
	ld c,(ix+001h)		;d9bc   ; la columna del arpon
	jp pinta_una_figura		;d9bf   ; la A, en la casilla C, B
mueve_el_arpon_2:
	inc (ix+001h)		;d9c2   ; dos casillas a la derecha
	inc (ix+001h)		;d9c5   ; la columna del arpon, uno mas
	ld a,c			;d9c8   ; la columna del mapa que se ve a la izquierda, a A
	add a,01ch		;d9c9   ; 28 columnas mas alla acaba la ventana
	ld c,a			;d9cb   ; la columna del mapa que se ve a la izquierda, a C
	ld a,(ix+001h)		;d9cc   ; la columna del arpon
	cp c			;d9cf   ; la columna del arpon, contra la columna del mapa que se ve a la
	jr nc,quita_el_arpon		;d9d0   ; no: ya se puede tirar otro
	ld a,011h		;d9d2   ; la punta a la derecha
	ld b,(ix+002h)		;d9d4   ; la fila del arpon
	ld c,(ix+001h)		;d9d7   ; la columna del arpon
	jp pinta_una_figura		;d9da   ; la A, en la casilla C, B
mueve_el_arpon_3:
	dec (ix+002h)		;d9dd   ; dos casillas hacia arriba
	dec (ix+002h)		;d9e0   ; la fila del arpon, uno menos
	ld a,(ix+002h)		;d9e3   ; la fila del arpon
	cp b			;d9e6   ; la fila del arpon, contra la fila del mapa que se ve arriba
	jr c,quita_el_arpon		;d9e7   ; si: ya se puede tirar otro
	ld a,012h		;d9e9   ; la punta hacia arriba
	ld b,(ix+002h)		;d9eb   ; la fila del arpon
	ld c,(ix+001h)		;d9ee   ; la columna del arpon
	jp pinta_una_figura		;d9f1   ; la A, en la casilla C, B
quita_el_arpon:		; Ya se puede tirar otro
	ld (ix+000h),000h		;d9f4   ; si hay un arpon en el agua, a cero
	ret			;d9f8   ; fin de quita_el_arpon

; ----------------------------------------------------------------------
; DATOS el_buzo: Donde esta, su paso, hacia donde mira y el giro que esta
;   dando
;   0xd9f9..0xda03  (10 bytes)
DATA_el_buzo:
	defb 001h,008h,008h,000h,001h,000h,000h,000h,000h,000h	; d9f9  ..........

; ----------------------------------------------------------------------
; DATOS el_arpon: Si lo hay, donde esta y hacia donde va
;   0xda03..0xda08  (5 bytes)
DATA_el_arpon:
	defb 000h,000h,000h,000h,000h	; da03

; ----------------------------------------------------------------------
; DATOS los_objetos: Nueve tiburones, nueve peces gordos, veinte y veinte
;   peces, treinta algas, treinta plantas, cinco botellas y diez cajas
;   0xda08..0xdd31  (809 bytes)
DATA_los_objetos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da08  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da28  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da38  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da48  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da58  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da68  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da78  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da88  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da98  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; daa8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dab8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dac8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dad8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dae8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; daf8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db08  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db28  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db38  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db48  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db58  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db68  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db78  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db88  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db98  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dba8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbb8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbc8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbd8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbe8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbf8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc08  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc28  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc38  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc48  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc58  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc68  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc78  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc88  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc98  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dca8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcb8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcc8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcd8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dce8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcf8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd08  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd28  .........

; ----------------------------------------------------------------------
; DATOS estado_del_principio: Lo que se copia a 0xD9F9 en cada vida
;   0xdd31..0xe069  (824 bytes)
DATA_estado_del_principio:
	defb 001h,008h,008h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; dd31  ................
	defb 074h,004h,000h,001h,000h,000h,000h,003h,090h,014h,000h,001h,000h,000h,000h,003h	; dd41  t...............
	defb 0e4h,013h,000h,001h,000h,000h,000h,003h,054h,024h,000h,001h,000h,000h,000h,003h	; dd51  ........T$......
	defb 0c9h,034h,000h,001h,000h,000h,000h,003h,030h,046h,000h,001h,000h,000h,000h,003h	; dd61  .4......0F......
	defb 088h,047h,000h,001h,000h,000h,000h,003h,024h,056h,000h,001h,000h,000h,000h,003h	; dd71  .G......$V......
	defb 0bbh,056h,000h,001h,000h,000h,000h,004h,0d2h,005h,000h,001h,000h,000h,000h,004h	; dd81  .V..............
	defb 077h,02bh,000h,001h,000h,000h,000h,004h,0ddh,024h,000h,001h,000h,000h,000h,004h	; dd91  w+.......$......
	defb 030h,034h,000h,001h,000h,000h,000h,004h,0e4h,033h,000h,001h,000h,000h,000h,004h	; dda1  04.......3......
	defb 05ah,048h,000h,001h,000h,000h,000h,004h,054h,054h,000h,001h,000h,000h,000h,004h	; ddb1  ZH......TT......
	defb 095h,054h,000h,001h,000h,000h,000h,004h,0e4h,051h,000h,001h,000h,000h,000h,005h	; ddc1  .T.......Q......
	defb 029h,004h,000h,001h,000h,000h,000h,005h,03ch,007h,000h,001h,000h,000h,000h,005h	; ddd1  ).......<.......
	defb 05dh,00bh,000h,001h,000h,000h,000h,005h,0a4h,004h,000h,001h,000h,000h,000h,005h	; dde1  ]...............
	defb 0b8h,008h,000h,001h,000h,000h,000h,005h,0e4h,008h,000h,001h,000h,000h,000h,005h	; ddf1  ................
	defb 004h,015h,000h,001h,000h,000h,000h,005h,078h,013h,000h,001h,000h,000h,000h,005h	; de01  ........x.......
	defb 020h,026h,000h,001h,000h,000h,000h,005h,092h,02ch,000h,001h,000h,000h,000h,005h	; de11   &.......,......
	defb 0c8h,026h,000h,001h,000h,000h,000h,005h,0ach,030h,000h,001h,000h,000h,000h,005h	; de21  .&.......0......
	defb 010h,048h,000h,001h,000h,000h,000h,005h,043h,042h,000h,001h,000h,000h,000h,005h	; de31  .H......CB......
	defb 080h,049h,000h,001h,000h,000h,000h,005h,095h,042h,000h,001h,000h,000h,000h,005h	; de41  .I.......B......
	defb 0b4h,042h,000h,001h,000h,000h,000h,005h,0e4h,043h,000h,001h,000h,000h,000h,005h	; de51  .B.......C......
	defb 068h,054h,000h,001h,000h,000h,000h,005h,090h,052h,000h,001h,000h,000h,000h,006h	; de61  hT.......R......
	defb 03ah,004h,000h,001h,000h,000h,000h,006h,091h,008h,000h,001h,000h,000h,000h,006h	; de71  :...............
	defb 0e8h,004h,000h,001h,000h,000h,000h,006h,016h,017h,000h,001h,000h,000h,000h,006h	; de81  ................
	defb 05ch,013h,000h,001h,000h,000h,000h,006h,0aah,014h,000h,001h,000h,000h,000h,006h	; de91  \...............
	defb 0cah,017h,000h,001h,000h,000h,000h,006h,004h,028h,000h,001h,000h,000h,000h,006h	; dea1  .........(......
	defb 038h,026h,000h,001h,000h,000h,000h,006h,03ch,039h,000h,001h,000h,000h,000h,006h	; deb1  8&......<9......
	defb 058h,035h,000h,001h,000h,000h,000h,006h,074h,03bh,000h,001h,000h,000h,000h,006h	; dec1  X5......t;......
	defb 094h,034h,000h,001h,000h,000h,000h,006h,074h,047h,000h,001h,000h,000h,000h,006h	; ded1  .4......tG......
	defb 0aah,04ah,000h,001h,000h,000h,000h,006h,0c4h,046h,000h,001h,000h,000h,000h,006h	; dee1  .J.......F......
	defb 06ch,058h,000h,001h,000h,000h,000h,006h,074h,056h,000h,001h,000h,000h,000h,006h	; def1  lX......tV......
	defb 0a0h,053h,000h,001h,000h,000h,000h,006h,03eh,056h,000h,001h,000h,000h,000h,007h	; df01  .S......>V......
	defb 021h,00bh,000h,000h,007h,082h,00bh,000h,000h,007h,0abh,007h,000h,000h,007h,047h	; df11  !..............G
	defb 015h,000h,001h,007h,0c5h,016h,000h,000h,007h,0e2h,011h,000h,001h,007h,0e8h,01bh	; df21  ................
	defb 000h,000h,007h,036h,021h,000h,001h,007h,056h,02bh,000h,000h,007h,0a3h,023h,000h	; df31  ...6!...V+....#.
	defb 000h,007h,0b1h,027h,000h,000h,007h,0d6h,027h,000h,000h,007h,021h,033h,000h,000h	; df41  ...'....'...!3..
	defb 007h,030h,03bh,000h,000h,007h,068h,038h,000h,000h,007h,0a9h,02eh,000h,001h,007h	; df51  .0;...h8........
	defb 0e1h,02eh,000h,001h,007h,0e9h,036h,000h,000h,007h,012h,042h,000h,001h,007h,018h	; df61  ......6....B....
	defb 04bh,000h,000h,007h,04ch,04bh,000h,000h,007h,06bh,047h,000h,000h,007h,072h,04bh	; df71  K...LK...kG...rK
	defb 000h,000h,007h,0adh,045h,000h,001h,007h,0d3h,047h,000h,000h,007h,0ddh,047h,000h	; df81  ....E....G....G.
	defb 000h,007h,02ch,05bh,000h,000h,007h,05ch,051h,000h,001h,007h,07fh,05bh,000h,000h	; df91  ..,[...\Q....[..
	defb 007h,09ah,05bh,000h,000h,008h,04fh,007h,000h,000h,008h,092h,005h,000h,001h,008h	; dfa1  ..[...O.........
	defb 0c9h,005h,000h,001h,008h,00fh,011h,000h,001h,008h,078h,01bh,000h,000h,008h,08eh	; dfb1  ..........x.....
	defb 01bh,000h,000h,008h,016h,021h,000h,001h,008h,038h,02ch,000h,000h,008h,06eh,021h	; dfc1  .....!...8,...n!
	defb 000h,001h,008h,0bah,025h,000h,001h,008h,0beh,02bh,000h,000h,008h,0e7h,027h,000h	; dfd1  ....%....+....'.
	defb 000h,008h,04ah,036h,000h,001h,008h,05ch,03bh,000h,000h,008h,07fh,031h,000h,001h	; dfe1  ..J6...\;....1..
	defb 008h,0a5h,037h,000h,000h,008h,0c6h,037h,000h,000h,008h,0f0h,02eh,000h,001h,008h	; dff1  ..7....7........
	defb 00ah,049h,000h,001h,008h,033h,042h,000h,001h,008h,032h,04fh,000h,000h,008h,046h	; e001  .I...3B...2O...F
	defb 041h,000h,001h,008h,062h,04bh,000h,000h,008h,07eh,041h,000h,001h,008h,0beh,04dh	; e011  A...bK...~A....M
	defb 000h,001h,008h,0c2h,041h,000h,001h,008h,0f0h,03dh,000h,001h,008h,03eh,051h,000h	; e021  ....A....=...>Q.
	defb 001h,008h,052h,057h,000h,000h,008h,0aeh,051h,000h,001h,00ah,087h,009h,00ah,0c3h	; e031  ..RW....Q.......
	defb 00dh,00ah,014h,039h,00ah,0f8h,035h,00ah,066h,05ch,009h,08eh,00ch,009h,072h,01ch	; e041  ...9..5.f\....r.
	defb 009h,0f8h,018h,009h,012h,02dh,009h,073h,035h,009h,0bch,034h,009h,024h,04ch,009h	; e051  .....-.s5..4.$L.
	defb 068h,04ch,009h,0f3h,045h,009h,0ach,058h	; e061  hL..E..X

; ======================================================================
; CODIGO 0xe069..0xe1a2  (313 bytes)
; ======================================================================


mueve_a_los_bichos:		; Las dos clases que persiguen y las dos que dan vueltas; solo los que se ven
	ld ix,0da08h		;e069   ; nueve tiburones, nueve peces gordos, veinte y veinte peces, treinta algas, treinta plantas, cinco botellas y diez cajas
	ld b,009h		;e06d   ; nueve tiburones
mueve_a_los_bichos_1:
	push bc			;e06f   ; guarda BC mientras llama a esta_en_la_ventana y tiburon
	ld a,(ix+000h)		;e070   ; su clase; 11, reventado
	and a			;e073   ; es cero? (su clase; 11, reventado)
	jr z,mueve_a_los_bichos_3		;e074   ; si: adelante, a 0xE085: ocho bytes por bicho
	cp 00bh		;e076   ; el 11 es que esta reventado
	jr z,mueve_a_los_bichos_2		;e078   ; si: adelante, a 0xE082: nueve pasos y desaparece
	call esta_en_la_ventana		;e07a   ; con NZ si se ve
	call nz,tiburon		;e07d   ; va a por el buzo
	jr mueve_a_los_bichos_3		;e080   ; adelante, a 0xE085: ocho bytes por bicho
mueve_a_los_bichos_2:
	call burbujas_del_reventado		;e082   ; nueve pasos y desaparece
mueve_a_los_bichos_3:
	ld bc,00008h		;e085   ; ocho bytes por bicho
	add ix,bc		;e088   ; IX, 8 mas: a lo que sigue
	pop bc			;e08a   ; BC otra vez: nueve peces gordos
	djnz mueve_a_los_bichos_1		;e08b   ; repite desde 0xE06F, 9 vueltas: su clase; 11, reventado
	ld b,009h		;e08d   ; nueve peces gordos
mueve_a_los_bichos_4:
	push bc			;e08f   ; guarda BC mientras llama a esta_en_la_ventana y pez_gordo
	ld a,(ix+000h)		;e090   ; su clase; 11, reventado
	and a			;e093   ; es cero? (su clase; 11, reventado)
	jr z,mueve_a_los_bichos_6		;e094   ; si: adelante, a 0xE0A5: veinte peces de aletas
	cp 00bh		;e096   ; 0x0B?
	jr z,mueve_a_los_bichos_5		;e098   ; si: adelante, a 0xE0A2: nueve pasos y desaparece
	call esta_en_la_ventana		;e09a   ; con NZ si se ve
	call nz,pez_gordo		;e09d   ; va a por el buzo
	jr mueve_a_los_bichos_6		;e0a0   ; adelante, a 0xE0A5: veinte peces de aletas
mueve_a_los_bichos_5:
	call burbujas_del_reventado		;e0a2   ; nueve pasos y desaparece
mueve_a_los_bichos_6:
	ld bc,00008h		;e0a5   ; 8: para sumarlo
	add ix,bc		;e0a8   ; IX, 8 mas: a lo que sigue
	pop bc			;e0aa   ; BC otra vez: veinte peces de aletas
	djnz mueve_a_los_bichos_4		;e0ab   ; repite desde 0xE08F, 9 vueltas: su clase; 11, reventado
	ld b,014h		;e0ad   ; veinte peces de aletas
mueve_a_los_bichos_7:
	push bc			;e0af   ; guarda BC mientras llama a esta_en_la_ventana y pez_de_aletas
	ld a,(ix+000h)		;e0b0   ; su clase; 11, reventado
	and a			;e0b3   ; es cero? (su clase; 11, reventado)
	jr z,mueve_a_los_bichos_9		;e0b4   ; si: adelante, a 0xE0C5: veinte peces redondos
	cp 00bh		;e0b6   ; 0x0B?
	jr z,mueve_a_los_bichos_8		;e0b8   ; si: adelante, a 0xE0C2: nueve pasos y desaparece
	call esta_en_la_ventana		;e0ba   ; con NZ si se ve
	call nz,pez_de_aletas		;e0bd   ; da vueltas sin mirar al buzo ni a las paredes
	jr mueve_a_los_bichos_9		;e0c0   ; adelante, a 0xE0C5: veinte peces redondos
mueve_a_los_bichos_8:
	call burbujas_del_reventado		;e0c2   ; nueve pasos y desaparece
mueve_a_los_bichos_9:
	ld bc,00008h		;e0c5   ; 8: para sumarlo
	add ix,bc		;e0c8   ; IX, 8 mas: a lo que sigue
	pop bc			;e0ca   ; BC otra vez: veinte peces redondos
	djnz mueve_a_los_bichos_7		;e0cb   ; repite desde 0xE0AF, 20 vueltas: su clase; 11, reventado
	ld b,014h		;e0cd   ; veinte peces redondos
mueve_a_los_bichos_10:
	push bc			;e0cf   ; guarda BC mientras llama a esta_en_la_ventana y pez_redondo
	ld a,(ix+000h)		;e0d0   ; su clase; 11, reventado
	and a			;e0d3   ; es cero? (su clase; 11, reventado)
	jr z,mueve_a_los_bichos_12		;e0d4   ; si: adelante, a 0xE0E5
	cp 00bh		;e0d6   ; 0x0B?
	jr z,mueve_a_los_bichos_11		;e0d8   ; si: adelante, a 0xE0E2: nueve pasos y desaparece
	call esta_en_la_ventana		;e0da   ; con NZ si se ve
	call nz,pez_redondo		;e0dd   ; da vueltas sin mirar al buzo ni a las paredes
	jr mueve_a_los_bichos_12		;e0e0   ; adelante, a 0xE0E5
mueve_a_los_bichos_11:
	call burbujas_del_reventado		;e0e2   ; nueve pasos y desaparece
mueve_a_los_bichos_12:
	ld bc,00008h		;e0e5   ; 8: para sumarlo
	add ix,bc		;e0e8   ; IX, 8 mas: a lo que sigue
	pop bc			;e0ea   ; BC otra vez, como en 0xE0CF
	djnz mueve_a_los_bichos_10		;e0eb   ; repite desde 0xE0CF, 20 vueltas: su clase; 11, reventado
	ret			;e0ed   ; fin de mueve_a_los_bichos
mueve_las_plantas:		; Dos clases que no se mueven del sitio
	ld ix,0dbd8h		;e0ee
	ld b,01eh		;e0f2   ; treinta algas
mueve_las_plantas_1:
	push bc			;e0f4   ; guarda BC mientras llama a esta_en_la_ventana y algas
	ld a,(ix+000h)		;e0f5   ; su clase; 11, reventado
	and a			;e0f8   ; es cero? (su clase; 11, reventado)
	jr z,mueve_las_plantas_2		;e0f9   ; si: adelante, a 0xE101: cinco bytes por planta
	call esta_en_la_ventana		;e0fb   ; con NZ si se ve
	call nz,algas		;e0fe   ; cuatro pasos
mueve_las_plantas_2:
	ld bc,00005h		;e101   ; cinco bytes por planta
	add ix,bc		;e104   ; IX, 5 mas: a lo que sigue
	pop bc			;e106   ; BC otra vez: treinta plantas
	djnz mueve_las_plantas_1		;e107   ; repite desde 0xE0F4, 30 vueltas: su clase; 11, reventado
	ld b,01eh		;e109   ; treinta plantas
mueve_las_plantas_3:
	push bc			;e10b   ; guarda BC mientras llama a esta_en_la_ventana y planta_de_brazos
	ld a,(ix+000h)		;e10c   ; su clase; 11, reventado
	and a			;e10f   ; es cero? (su clase; 11, reventado)
	jr z,mueve_las_plantas_4		;e110   ; si: adelante, a 0xE118
	call esta_en_la_ventana		;e112   ; con NZ si se ve
	call nz,planta_de_brazos		;e115   ; cuatro pasos
mueve_las_plantas_4:
	ld bc,00005h		;e118   ; 5: para sumarlo
	add ix,bc		;e11b   ; IX, 5 mas: a lo que sigue
	pop bc			;e11d   ; BC otra vez, como en 0xE10B
	djnz mueve_las_plantas_3		;e11e   ; repite desde 0xE10B, 30 vueltas: su clase; 11, reventado
	ret			;e120   ; fin de mueve_las_plantas
pinta_lo_que_se_recoge:		; Botellas y cajas de arpones
	ld ix,0dd04h		;e121
	ld b,005h		;e125   ; cinco botellas
pinta_lo_que_se_recoge_1:
	push bc			;e127   ; guarda BC mientras llama a esta_en_la_ventana y botella_de_oxigeno
	ld a,(ix+000h)		;e128   ; su clase; 11, reventado
	and a			;e12b   ; es cero? (su clase; 11, reventado)
	jr z,pinta_lo_que_se_recoge_2		;e12c   ; si: adelante, a 0xE134: tres bytes cada
	call esta_en_la_ventana		;e12e   ; con NZ si se ve
	call nz,botella_de_oxigeno		;e131   ; solo se pinta
pinta_lo_que_se_recoge_2:
	ld bc,00003h		;e134   ; tres bytes cada una
	add ix,bc		;e137   ; IX, 3 mas: a lo que sigue
	pop bc			;e139   ; BC otra vez: diez cajas de arpones
	djnz pinta_lo_que_se_recoge_1		;e13a   ; repite desde 0xE127, 5 vueltas: su clase; 11, reventado
	ld b,00ah		;e13c   ; diez cajas de arpones
pinta_lo_que_se_recoge_3:
	push bc			;e13e   ; guarda BC mientras llama a esta_en_la_ventana y caja_de_arpones
	ld a,(ix+000h)		;e13f   ; su clase; 11, reventado
	and a			;e142   ; es cero? (su clase; 11, reventado)
	jr z,pinta_lo_que_se_recoge_4		;e143   ; si: adelante, a 0xE14B
	call esta_en_la_ventana		;e145   ; con NZ si se ve
	call nz,caja_de_arpones		;e148   ; solo se pinta
pinta_lo_que_se_recoge_4:
	ld bc,00003h		;e14b   ; 3: para sumarlo
	add ix,bc		;e14e   ; IX, 3 mas: a lo que sigue
	pop bc			;e150   ; BC otra vez, como en 0xE13E
	djnz pinta_lo_que_se_recoge_3		;e151   ; repite desde 0xE13E, 10 vueltas: su clase; 11, reventado
	ret			;e153   ; fin de pinta_lo_que_se_recoge
esta_en_la_ventana:		; Con NZ si se ve
	ld a,(0cf70h)		;e154   ; la fila del mapa que se ve arriba
	ld e,a			;e157   ; la fila del mapa que se ve arriba, a E
	ld a,(0cf6fh)		;e158   ; la columna del mapa que se ve a la izquierda
	ld d,a			;e15b   ; la columna del mapa que se ve a la izquierda, a D
	ld a,(ix+001h)		;e15c   ; su columna
	sub d			;e15f   ; la distancia a la columna de la izquierda
	jr nc,esta_en_la_ventana_1		;e160   ; no: adelante, a 0xE168: 28 columnas,
	add a,004h		;e162   ; a la izquierda de la ventana, aun puede asomar cuatro casillas
	jr nc,esta_en_la_ventana_5		;e164   ; no: adelante, a 0xE17F: con Z: no se ve
	jr esta_en_la_ventana_2		;e166   ; adelante, a 0xE16C: su fila
esta_en_la_ventana_1:
	cp 01dh		;e168   ; 28 columnas, y una
	jr nc,esta_en_la_ventana_5		;e16a   ; no: adelante, a 0xE17F: con Z: no se ve
esta_en_la_ventana_2:
	ld a,(ix+002h)		;e16c   ; su fila
	sub e			;e16f   ; la distancia a la fila de arriba
	jr nc,esta_en_la_ventana_3		;e170   ; no: adelante, a 0xE178: 24 filas
	add a,004h		;e172   ; por encima, aun puede asomar cuatro casillas
	jr nc,esta_en_la_ventana_5		;e174   ; no: adelante, a 0xE17F: con Z: no se ve
	jr esta_en_la_ventana_4		;e176   ; adelante, a 0xE17C: con NZ: se ve
esta_en_la_ventana_3:
	cp 018h		;e178   ; 24 filas
	jr nc,esta_en_la_ventana_5		;e17a   ; no: adelante, a 0xE17F: con Z: no se ve
esta_en_la_ventana_4:
	xor a			;e17c   ; A a cero, y sin acarreo
	inc a			;e17d   ; con NZ: se ve
	ret			;e17e   ; fin de esta_en_la_ventana
esta_en_la_ventana_5:
	xor a			;e17f   ; con Z: no se ve
	ret			;e180   ; sale con A a cero y Z de esta_en_la_ventana
burbujas_del_reventado:		; Nueve pasos y desaparece
	ld a,(ix+003h)		;e181   ; su paso
	inc a			;e184   ; su paso + 1
	ld (ix+003h),a		;e185   ; guarda su paso
	ld hl,0e1a2h		;e188   ; nueve y 0xFF
	ld e,a			;e18b   ; su paso, a E
	ld d,000h		;e18c   ; D a cero: solo cuenta E
	add hl,de			;e18e   ; que burbujas tocan
	ld a,(hl)			;e18f   ; 0xFF: ya no queda nada
	cp 0ffh		;e190   ; es 0xFF? (0xFF: ya no queda nada)
	jr z,burbujas_del_reventado_1		;e192   ; si: adelante, a 0xE19D: desaparece
	ld b,(ix+002h)		;e194   ; su fila
	ld c,(ix+001h)		;e197   ; su columna
	jp pinta_una_figura		;e19a   ; la A, en la casilla C, B
burbujas_del_reventado_1:
	ld (ix+000h),000h		;e19d   ; desaparece
	ret			;e1a1   ; fin de burbujas_del_reventado

; ----------------------------------------------------------------------
; DATOS pasos_de_las_burbujas: Nueve y 0xFF
;   0xe1a2..0xe1ac  (10 bytes)
DATA_pasos_de_las_burbujas:
	defb 039h,03ah,03bh,039h,03ah,03bh,039h,03ah,03bh,0ffh	; e1a2  9:;9:;9:;.

; ======================================================================
; CODIGO 0xe1ac..0xe1e4  (56 bytes)
; ======================================================================


botella_de_oxigeno:		; Solo se pinta
	ld a,014h		;e1ac   ; el dibujo de la botella
	ld b,(ix+002h)		;e1ae   ; su fila
	ld c,(ix+001h)		;e1b1   ; su columna
	jp pinta_una_figura		;e1b4   ; la A, en la casilla C, B
caja_de_arpones:		; Solo se pinta
	ld a,015h		;e1b7   ; el dibujo de la caja
	ld b,(ix+002h)		;e1b9   ; su fila
	ld c,(ix+001h)		;e1bc   ; su columna
	jp pinta_una_figura		;e1bf   ; la A, en la casilla C, B
algas:		; Cuatro pasos; las hay del reves
	ld a,(ix+003h)		;e1c2   ; su paso
	inc a			;e1c5   ; su paso + 1
	and 003h		;e1c6   ; de 0 a 3
	ld (ix+003h),a		;e1c8   ; guarda su paso
	ld hl,0e1e4h		;e1cb   ; cuatro
	ld e,a			;e1ce   ; su paso, a E
	ld d,000h		;e1cf   ; D a cero: solo cuenta E
	add hl,de			;e1d1   ; cuatro + DE
	ld a,(hl)			;e1d2   ; lee cuatro
	ld b,(ix+002h)		;e1d3   ; su fila
	ld c,(ix+001h)		;e1d6   ; su columna
	bit 0,(ix+004h)		;e1d9   ; colgadas del techo
	jr z,algas_1		;e1dd   ; si: adelante, a 0xE1E1: la A, en la casilla C, B
	set 7,a		;e1df   ; del reves
algas_1:
	jp pinta_una_figura		;e1e1   ; la A, en la casilla C, B

; ----------------------------------------------------------------------
; DATOS pasos_de_las_algas: Cuatro
;   0xe1e4..0xe1e8  (4 bytes)
DATA_pasos_de_las_algas:
	defb 033h,034h,035h,034h	; e1e4

; ======================================================================
; CODIGO 0xe1e8..0xe20a  (34 bytes)
; ======================================================================


planta_de_brazos:		; Cuatro pasos; las hay del reves
	ld a,(ix+003h)		;e1e8   ; su paso
	inc a			;e1eb   ; su paso + 1
	and 003h		;e1ec   ; su paso: solo los bits de 3
	ld (ix+003h),a		;e1ee   ; guarda su paso
	ld hl,0e20ah		;e1f1   ; cuatro
	ld e,a			;e1f4   ; su paso, a E
	ld d,000h		;e1f5   ; D a cero: solo cuenta E
	add hl,de			;e1f7   ; cuatro + DE
	ld a,(hl)			;e1f8   ; lee cuatro
	ld b,(ix+002h)		;e1f9   ; su fila
	ld c,(ix+001h)		;e1fc   ; su columna
	bit 0,(ix+004h)		;e1ff   ; mira el bit 0: si va del reves
	jr z,planta_de_brazos_1		;e203   ; si: adelante, a 0xE207: la A, en la casilla C, B
	set 7,a		;e205   ; pone el bit 7 de cuatro
planta_de_brazos_1:
	jp pinta_una_figura		;e207   ; la A, en la casilla C, B

; ----------------------------------------------------------------------
; DATOS pasos_de_la_planta: Cuatro
;   0xe20a..0xe20e  (4 bytes)
DATA_pasos_de_la_planta:
	defb 036h,037h,038h,037h	; e20a

; ======================================================================
; CODIGO 0xe20e..0xe353  (325 bytes)
; ======================================================================


pon_todo_en_su_sitio:		; Copia el estado del principio, 824 bytes, y la vista arriba a la izquierda
	ld hl,0dd31h		;e20e   ; lo que se copia a 0xD9F9 en cada vida
	ld de,0d9f9h		;e211   ; al sitio de siempre
	ld bc,00338h		;e214   ; el buzo, el arpon y todos los objetos
	ldir		;e217   ; lo reventado y lo recogido vuelve a estar
	xor a			;e219   ; A a cero, para la columna del mapa que se ve a la izquierda
	ld (0cf6fh),a		;e21a   ; guarda la columna del mapa que se ve a la izquierda
	ld (0cf70h),a		;e21d   ; guarda la fila del mapa que se ve arriba
	ret			;e220   ; fin de pon_todo_en_su_sitio
tiburon:		; Va a por el buzo
	ld hl,0e353h		;e221   ; cuatro a la izquierda y cuatro a la derecha
	ld (0cf83h),hl		;e224   ; guarda los pasos de ese bicho
	jr persigue_al_buzo		;e227   ; una casilla cada dos vueltas, primero a lo alto y luego a lo ancho
pez_gordo:		; Va a por el buzo
	ld hl,0e35bh		;e229   ; cuatro a la izquierda y cuatro a la derecha
	ld (0cf83h),hl		;e22c   ; guarda los pasos de ese bicho
persigue_al_buzo:		; Una casilla cada dos vueltas, primero a lo alto y luego a lo ancho
	push ix		;e22f   ; guarda IX: hace falta para otra cosa (el buzo)
	ld ix,0d9f9h		;e231   ; el buzo
	ld b,(ix+002h)		;e235   ; la fila del buzo
	ld c,(ix+001h)		;e238   ; la columna del buzo
	pop ix		;e23b   ; IX otra vez: una vuelta si y otra no
	ld a,(ix+005h)		;e23d   ; una vuelta si y otra no
	xor 001h		;e240   ; una vuelta si y otra no, con los bits de 1 del reves
	ld (ix+005h),a		;e242   ; guarda una vuelta si y otra no
	jp z,pinta_al_que_persigue		;e245   ; solo se mueve una vuelta de cada dos
	ld a,(ix+003h)		;e248   ; su paso
	inc a			;e24b   ; su paso + 1
	and 003h		;e24c   ; su paso: solo los bits de 3
	ld (ix+003h),a		;e24e   ; guarda su paso
	ld a,(ix+001h)		;e251   ; su columna
	cp c			;e254   ; a su derecha o a su izquierda?
	jr nc,persigue_al_buzo_1		;e255   ; no: adelante, a 0xE25D: mira hacia la izquierda
	ld (ix+004h),001h		;e257   ; hacia donde va: 1
	jr persigue_al_buzo_2		;e25b   ; adelante, a 0xE261: su fila
persigue_al_buzo_1:
	ld (ix+004h),000h		;e25d   ; mira hacia la izquierda
persigue_al_buzo_2:
	ld a,(ix+002h)		;e261   ; su fila
	cp b			;e264   ; la suya, contra la del buzo
	jr z,persigue_al_buzo_4		;e265   ; esta a la misma altura?
	jr nc,persigue_al_buzo_3		;e267   ; no: adelante, a 0xE273: las cuatro casillas de encima
	call cabe_el_bicho_hacia_abajo		;e269   ; las cuatro casillas de debajo
	jr z,persigue_al_buzo_4		;e26c   ; si: adelante, a 0xE27D: donde esta
	inc (ix+002h)		;e26e   ; su fila, uno mas
	jr pinta_al_que_persigue		;e271   ; si no tiene una pared encima
persigue_al_buzo_3:
	call cabe_el_bicho_hacia_arriba		;e273   ; las cuatro casillas de encima
	jr z,persigue_al_buzo_4		;e276   ; si: adelante, a 0xE27D: donde esta
	dec (ix+002h)		;e278   ; su fila, uno menos
	jr pinta_al_que_persigue		;e27b   ; si no tiene una pared encima
persigue_al_buzo_4:
	push ix		;e27d   ; guarda IX: hace falta para otra cosa (donde esta)
	ld ix,0d9f9h		;e27f   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	ld b,(ix+002h)		;e283   ; la fila del buzo
	ld c,(ix+001h)		;e286   ; la columna del buzo
	pop ix		;e289   ; IX otra vez: mira al centro del buzo
	inc c			;e28b   ; mira al centro del buzo
	ld a,(ix+001h)		;e28c   ; su columna
	cp c			;e28f   ; la suya, contra la del buzo
	jr nc,persigue_al_buzo_5		;e290   ; no: adelante, a 0xE29C: las dos casillas de delante
	call cabe_el_bicho_a_la_derecha		;e292   ; las dos casillas de delante
	jr z,pinta_al_que_persigue		;e295   ; si: si no tiene una pared encima
	inc (ix+001h)		;e297   ; su columna, uno mas
	jr pinta_al_que_persigue		;e29a   ; si no tiene una pared encima
persigue_al_buzo_5:
	call cabe_el_bicho_a_la_izquierda		;e29c   ; las dos casillas de delante
	jr z,pinta_al_que_persigue		;e29f   ; si: si no tiene una pared encima
	dec (ix+001h)		;e2a1   ; su columna, uno menos
pinta_al_que_persigue:		; Si no tiene una pared encima
	call cabe_el_bicho		;e2a4   ; dos filas de cuatro casillas
	ret z			;e2a7   ; hay una pared delante: ni se mueve ni se pinta
	ld a,(ix+004h)		;e2a8   ; hacia donde va
	and a			;e2ab   ; es cero? (hacia donde va)
	jr z,pinta_al_que_persigue_1		;e2ac   ; si: adelante, a 0xE2B5: su paso
	ld a,(ix+003h)		;e2ae   ; mira hacia la derecha: los cuatro de despues
	add a,004h		;e2b1   ; mira hacia la derecha: los cuatro de despues + 4
	jr pinta_al_que_persigue_2		;e2b3   ; adelante, a 0xE2B8: los pasos de ese bicho
pinta_al_que_persigue_1:
	ld a,(ix+003h)		;e2b5   ; su paso
pinta_al_que_persigue_2:
	ld e,a			;e2b8   ; su paso, a E
	ld d,000h		;e2b9   ; D a cero: solo cuenta E
	ld hl,(0cf83h)		;e2bb   ; los pasos de ese bicho
	add hl,de			;e2be   ; los pasos de ese bicho + DE
	ld a,(hl)			;e2bf   ; lee los pasos de ese bicho
	ld b,(ix+002h)		;e2c0   ; su fila
	ld c,(ix+001h)		;e2c3   ; su columna
	jp pinta_una_figura		;e2c6   ; la A, en la casilla C, B
cabe_el_bicho:		; Dos filas de cuatro casillas
	ld b,(ix+002h)		;e2c9   ; su fila
	ld c,(ix+001h)		;e2cc   ; su columna
	ld a,010h		;e2cf   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;e2d1   ; guarda el alto de la figura
	ld a,004h		;e2d4   ; 4, para el ancho de la figura
	ld (0cf79h),a		;e2d6   ; guarda el ancho de la figura
	call mira_si_se_ve		;e2d9   ; si no toca la ventana, no vuelve a quien la llama
	ld h,002h		;e2dc
	ld l,004h		;e2de
	jp mira_ese_hueco		;e2e0   ; H filas de L casillas
cabe_el_bicho_a_la_derecha:		; Las dos casillas de delante
	ld b,(ix+002h)		;e2e3   ; su fila
	ld c,(ix+001h)		;e2e6   ; su columna
	ld a,010h		;e2e9   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;e2eb   ; guarda el alto de la figura
	ld a,004h		;e2ee   ; 4, para el ancho de la figura
	ld (0cf79h),a		;e2f0   ; guarda el ancho de la figura
	call mira_si_se_ve		;e2f3   ; si no toca la ventana, no vuelve a quien la llama
	ld a,004h		;e2f6
	add a,c			;e2f8
	ld c,a			;e2f9
	ld h,002h		;e2fa
	ld l,001h		;e2fc
	jp mira_ese_hueco		;e2fe   ; H filas de L casillas
cabe_el_bicho_a_la_izquierda:		; Las dos casillas de delante
	ld b,(ix+002h)		;e301   ; su fila
	ld c,(ix+001h)		;e304   ; su columna
	ld a,010h		;e307   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;e309   ; guarda el alto de la figura
	ld a,004h		;e30c   ; 4, para el ancho de la figura
	ld (0cf79h),a		;e30e   ; guarda el ancho de la figura
	call mira_si_se_ve		;e311   ; si no toca la ventana, no vuelve a quien la llama
	dec c			;e314
	ld h,002h		;e315
	ld l,001h		;e317
	jp mira_ese_hueco		;e319   ; H filas de L casillas
cabe_el_bicho_hacia_abajo:		; Las cuatro casillas de debajo
	ld b,(ix+002h)		;e31c   ; su fila
	ld c,(ix+001h)		;e31f   ; su columna
	ld a,010h		;e322   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;e324   ; guarda el alto de la figura
	ld a,004h		;e327   ; 4, para el ancho de la figura
	ld (0cf79h),a		;e329   ; guarda el ancho de la figura
	call mira_si_se_ve		;e32c   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;e32f
	inc b			;e330
	ld h,001h		;e331
	ld l,004h		;e333
	jp mira_ese_hueco		;e335   ; H filas de L casillas
cabe_el_bicho_hacia_arriba:		; Las cuatro casillas de encima
	ld b,(ix+002h)		;e338   ; su fila
	ld c,(ix+001h)		;e33b   ; su columna
	ld a,010h		;e33e   ; 0x10, para el alto de la figura
	ld (0cf78h),a		;e340   ; guarda el alto de la figura
	ld a,004h		;e343   ; 4, para el ancho de la figura
	ld (0cf79h),a		;e345   ; guarda el ancho de la figura
	call mira_si_se_ve		;e348   ; si no toca la ventana, no vuelve a quien la llama
	dec b			;e34b
	ld h,001h		;e34c
	ld l,004h		;e34e
	jp mira_ese_hueco		;e350   ; H filas de L casillas

; ----------------------------------------------------------------------
; DATOS pasos_del_tiburon: Cuatro a la izquierda y cuatro a la derecha
;   0xe353..0xe35b  (8 bytes)
DATA_pasos_del_tiburon:
	defb 01bh,01ch,01dh,01ch,01eh,01fh,020h,01fh	; e353  ...... .

; ----------------------------------------------------------------------
; DATOS pasos_del_pez_gordo: Cuatro a la izquierda y cuatro a la derecha
;   0xe35b..0xe363  (8 bytes)
DATA_pasos_del_pez_gordo:
	defb 021h,022h,023h,022h,024h,025h,026h,025h	; e35b  !"#"$%&%

; ----------------------------------------------------------------------
; DATOS pasos_del_pez_de_aletas: Cuatro y cuatro
;   0xe363..0xe36b  (8 bytes)
DATA_pasos_del_pez_de_aletas:
	defb 027h,028h,029h,028h,02ah,02bh,02ch,02bh	; e363  '()(*+,+

; ----------------------------------------------------------------------
; DATOS pasos_del_pez_redondo: Cuatro y cuatro
;   0xe36b..0xe373  (8 bytes)
DATA_pasos_del_pez_redondo:
	defb 02dh,02eh,02fh,02eh,030h,031h,032h,031h	; e36b  -./.0121

; ======================================================================
; CODIGO 0xe373..0xe712  (927 bytes)
; ======================================================================


pez_de_aletas:		; Da vueltas sin mirar al buzo ni a las paredes
	ld hl,0e363h		;e373   ; cuatro y cuatro
	ld (0cf83h),hl		;e376   ; guarda los pasos de ese bicho
	jr da_la_vuelta		;e379   ; un rectangulo de 14 casillas por 2
pez_redondo:		; Da vueltas sin mirar al buzo ni a las paredes
	ld hl,0e36bh		;e37b   ; cuatro y cuatro
	ld (0cf83h),hl		;e37e   ; guarda los pasos de ese bicho
da_la_vuelta:		; Un rectangulo de 14 casillas por 2
	jp z,pinta_al_que_da_vueltas		;e381   ; nunca salta: con Z no se llega aqui
	ld a,(ix+003h)		;e384   ; su paso
	inc a			;e387   ; su paso + 1
	and 003h		;e388   ; de 0 a 3
	ld (ix+003h),a		;e38a   ; guarda su paso
	ld a,(ix+004h)		;e38d   ; hacia donde iba
	and a			;e390   ; 0, a la izquierda
	jr z,vuelta_a_la_izquierda		;e391   ; si: hasta la esquina
	dec a			;e393   ; 1, a la derecha
	jr z,vuelta_a_la_derecha		;e394   ; si: hasta la esquina
	dec a			;e396   ; 2, hacia arriba
	jr z,vuelta_hacia_arriba		;e397   ; si: hasta la esquina
vuelta_hacia_abajo:		; Hasta la esquina
	ld a,(ix+007h)		;e399   ; lo que lleva andado en ese lado
	inc a			;e39c   ; lo que lleva andado en ese lado + 1
	cp 002h		;e39d   ; dos casillas a lo alto
	jr nz,vuelta_hacia_abajo_1		;e39f   ; no: adelante, a 0xE3AB: lo que lleva andado en ese lado
	ld (ix+007h),000h		;e3a1   ; lo que lleva andado en ese lado, a cero
	ld (ix+004h),000h		;e3a5   ; hacia donde va, a cero
	jr vuelta_a_la_izquierda		;e3a9   ; hasta la esquina
vuelta_hacia_abajo_1:
	ld (ix+007h),a		;e3ab   ; guarda lo que lleva andado en ese lado
	inc (ix+002h)		;e3ae   ; baja una
	jr pinta_al_que_da_vueltas		;e3b1   ; con el dibujo de su paso
vuelta_a_la_izquierda:		; Hasta la esquina
	ld a,(ix+007h)		;e3b3   ; lo que lleva andado en ese lado
	inc a			;e3b6   ; lo que lleva andado en ese lado + 1
	cp 00eh		;e3b7   ; catorce casillas a lo ancho
	jr nz,vuelta_a_la_izquierda_1		;e3b9   ; no: adelante, a 0xE3C5: lo que lleva andado en ese lado
	ld (ix+007h),000h		;e3bb   ; lo que lleva andado en ese lado, a cero
	ld (ix+004h),002h		;e3bf   ; hacia donde va: 2
	jr vuelta_hacia_arriba		;e3c3   ; hasta la esquina
vuelta_a_la_izquierda_1:
	ld (ix+007h),a		;e3c5   ; guarda lo que lleva andado en ese lado
	dec (ix+001h)		;e3c8   ; una a la izquierda
	jr pinta_al_que_da_vueltas		;e3cb   ; con el dibujo de su paso
vuelta_hacia_arriba:		; Hasta la esquina
	ld a,(ix+007h)		;e3cd   ; lo que lleva andado en ese lado
	inc a			;e3d0   ; lo que lleva andado en ese lado + 1
	cp 002h		;e3d1   ; dos casillas a lo alto
	jr nz,vuelta_hacia_arriba_1		;e3d3   ; no: adelante, a 0xE3DF: lo que lleva andado en ese lado
	ld (ix+007h),000h		;e3d5   ; lo que lleva andado en ese lado, a cero
	ld (ix+004h),001h		;e3d9   ; hacia donde va: 1
	jr vuelta_a_la_derecha		;e3dd   ; hasta la esquina
vuelta_hacia_arriba_1:
	ld (ix+007h),a		;e3df   ; guarda lo que lleva andado en ese lado
	dec (ix+002h)		;e3e2   ; sube una
	ld a,(ix+003h)		;e3e5   ; su paso
	add a,004h		;e3e8   ; su paso + 4
	ld (ix+003h),a		;e3ea   ; guarda su paso
	jr pinta_al_que_da_vueltas		;e3ed   ; con el dibujo de su paso
vuelta_a_la_derecha:		; Hasta la esquina
	ld a,(ix+007h)		;e3ef   ; lo que lleva andado en ese lado
	inc a			;e3f2   ; lo que lleva andado en ese lado + 1
	cp 00eh		;e3f3   ; catorce casillas a lo ancho
	jr nz,vuelta_a_la_derecha_1		;e3f5   ; no: adelante, a 0xE401: lo que lleva andado en ese lado
	ld (ix+007h),000h		;e3f7   ; lo que lleva andado en ese lado, a cero
	ld (ix+004h),003h		;e3fb   ; hacia donde va: 3
	jr vuelta_hacia_abajo		;e3ff   ; hasta la esquina
vuelta_a_la_derecha_1:
	ld (ix+007h),a		;e401   ; guarda lo que lleva andado en ese lado
	inc (ix+001h)		;e404   ; una a la derecha
	ld a,(ix+003h)		;e407   ; su paso
	add a,004h		;e40a   ; su paso + 4
	ld (ix+003h),a		;e40c   ; guarda su paso
pinta_al_que_da_vueltas:		; Con el dibujo de su paso
	ld a,(ix+003h)		;e40f   ; su paso
	ld e,a			;e412   ; su paso, a E
	ld d,000h		;e413   ; D a cero: solo cuenta E
	ld hl,(0cf83h)		;e415   ; los pasos de ese bicho
	add hl,de			;e418   ; los pasos de ese bicho + DE
	ld a,(hl)			;e419   ; lee los pasos de ese bicho
	ld b,(ix+002h)		;e41a   ; su fila
	ld c,(ix+001h)		;e41d   ; su columna
	jp pinta_una_figura		;e420   ; la A, en la casilla C, B
el_arpon_contra_los_bichos:		; Si le da a alguno, lo revienta
	ld ix,0da03h		;e423   ; si lo hay, donde esta y hacia donde va
	ld a,(ix+000h)		;e427   ; si hay un arpon en el agua
	and a			;e42a   ; es cero? (si hay un arpon en el agua)
	ret z			;e42b   ; sale de el_arpon_contra_los_bichos si es cero: si hay un arpon en el agua
	ld b,(ix+002h)		;e42c   ; la fila del arpon
	ld c,(ix+001h)		;e42f   ; la columna del arpon
	ld ix,0da08h		;e432   ; nueve tiburones, nueve peces gordos, veinte y veinte peces, treinta algas, treinta plantas, cinco botellas y diez cajas
	ld de,00008h		;e436   ; ocho bytes por bicho
	ld l,009h		;e439   ; nueve tiburones
arpon_contra_tiburon:		; Tres filas por cinco columnas
	ld a,(ix+000h)		;e43b   ; su clase; 11, reventado
	and a			;e43e   ; es cero? (su clase; 11, reventado)
	jr z,arpon_contra_tiburon_1		;e43f   ; si: adelante, a 0xE459: el bicho siguiente
	ld h,(ix+002h)		;e441   ; su fila
	ld a,b			;e444   ; lo que hay entre el arpon y el bicho, a lo alto
	sub h			;e445   ; A - su fila
	jr c,arpon_contra_tiburon_1		;e446   ; si: adelante, a 0xE459: el bicho siguiente
	cp 003h		;e448   ; tres filas
	jr nc,arpon_contra_tiburon_1		;e44a   ; no: adelante, a 0xE459: el bicho siguiente
	ld h,(ix+001h)		;e44c   ; su columna
	ld a,c			;e44f   ; a lo ancho
	sub h			;e450   ; A - su columna
	jr c,arpon_contra_tiburon_1		;e451   ; si: adelante, a 0xE459: el bicho siguiente
	cp 005h		;e453   ; cinco columnas
	jr nc,arpon_contra_tiburon_1		;e455   ; no: adelante, a 0xE459: el bicho siguiente
	jr revienta_al_bicho		;e457   ; pasa a ser burbujas y el arpon se pierde
arpon_contra_tiburon_1:
	add ix,de		;e459   ; el bicho siguiente
	dec l			;e45b
	jr nz,arpon_contra_tiburon		;e45c   ; no: tres filas por cinco columnas
	ld l,009h		;e45e   ; nueve peces gordos
arpon_contra_pez_gordo:		; Tres filas por cuatro columnas
	ld a,(ix+000h)		;e460   ; su clase; 11, reventado
	and a			;e463   ; es cero? (su clase; 11, reventado)
	jr z,arpon_contra_pez_gordo_1		;e464   ; si: adelante, a 0xE47E: cuarenta peces, los de las dos clases
	ld h,(ix+002h)		;e466   ; su fila
	ld a,b			;e469
	sub h			;e46a   ; A - su fila
	jr c,arpon_contra_pez_gordo_1		;e46b   ; si: adelante, a 0xE47E: cuarenta peces, los de las dos clases
	cp 003h		;e46d   ; 3?
	jr nc,arpon_contra_pez_gordo_1		;e46f   ; no: adelante, a 0xE47E: cuarenta peces, los de las dos clases
	ld h,(ix+001h)		;e471   ; su columna
	ld a,c			;e474
	sub h			;e475   ; A - su columna
	jr c,arpon_contra_pez_gordo_1		;e476   ; si: adelante, a 0xE47E: cuarenta peces, los de las dos clases
	cp 004h		;e478   ; 4?
	jr nc,arpon_contra_pez_gordo_1		;e47a   ; no: adelante, a 0xE47E: cuarenta peces, los de las dos clases
	jr revienta_al_bicho		;e47c   ; pasa a ser burbujas y el arpon se pierde
arpon_contra_pez_gordo_1:
	add ix,de		;e47e   ; IX + DE
	dec l			;e480
	jr nz,arpon_contra_pez_gordo		;e481   ; no: tres filas por cuatro columnas
	ld l,028h		;e483   ; cuarenta peces, los de las dos clases
arpon_contra_los_que_dan_vueltas:		; Dos filas por tres columnas
	ld a,(ix+000h)		;e485   ; su clase; 11, reventado
	and a			;e488   ; es cero? (su clase; 11, reventado)
	jr z,arpon_contra_los_que_dan_vueltas_1		;e489   ; si: adelante, a 0xE4A3
	ld h,(ix+002h)		;e48b   ; su fila
	ld a,b			;e48e
	sub h			;e48f   ; A - su fila
	jr c,arpon_contra_los_que_dan_vueltas_1		;e490   ; si: adelante, a 0xE4A3
	cp 002h		;e492   ; 2?
	jr nc,arpon_contra_los_que_dan_vueltas_1		;e494   ; no: adelante, a 0xE4A3
	ld h,(ix+001h)		;e496   ; su columna
	ld a,c			;e499
	sub h			;e49a   ; A - su columna
	jr c,arpon_contra_los_que_dan_vueltas_1		;e49b   ; si: adelante, a 0xE4A3
	cp 003h		;e49d   ; 3?
	jr nc,arpon_contra_los_que_dan_vueltas_1		;e49f   ; no: adelante, a 0xE4A3
	jr revienta_al_bicho		;e4a1   ; pasa a ser burbujas y el arpon se pierde
arpon_contra_los_que_dan_vueltas_1:
	add ix,de		;e4a3   ; IX + DE
	dec l			;e4a5
	jr nz,arpon_contra_los_que_dan_vueltas		;e4a6   ; no: dos filas por tres columnas
	ret			;e4a8   ; fin de arpon_contra_los_que_dan_vueltas
revienta_al_bicho:		; Pasa a ser burbujas y el arpon se pierde
	ld a,001h		;e4a9   ; el sonido de darle a uno
	ld (0efe2h),a		;e4ab   ; guarda el sonido que se pide
	ld (ix+000h),00bh		;e4ae   ; once: a partir de ahora, burbujas
	ld ix,0da03h		;e4b2   ; si lo hay, donde esta y hacia donde va
	ld (ix+000h),000h		;e4b6   ; sin uso, a cero
	ret			;e4ba   ; fin de revienta_al_bicho
mira_lo_que_toca_el_buzo:		; El barco, los barriles, lo que se recoge y los bichos
	ld ix,0d9f9h		;e4bb   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	ld a,(ix+002h)		;e4bf   ; la fila del buzo
	cp 05ah		;e4c2   ; la fila 90, abajo del todo
	jr c,mira_lo_que_toca_el_buzo_1		;e4c4   ; si: adelante, a 0xE4D0: la fila del buzo
	ld a,(ix+001h)		;e4c6   ; la columna del buzo
	cp 0edh		;e4c9   ; la columna 237, donde esta el Titanic
	jr c,mira_lo_que_toca_el_buzo_1		;e4cb   ; si: adelante, a 0xE4D0: la fila del buzo
	jp ha_llegado_al_barco		;e4cd   ; la clave de la segunda parte
mira_lo_que_toca_el_buzo_1:
	ld a,(ix+002h)		;e4d0   ; la fila del buzo
	cp 052h		;e4d3   ; la fila 82
	jr c,mira_lo_que_toca_el_buzo_2		;e4d5   ; si: adelante, a 0xE4E1: el sitio del buzo
	ld a,(ix+001h)		;e4d7   ; la columna del buzo
	cp 018h		;e4da   ; la columna 24, donde estan los barriles
	jr nc,mira_lo_que_toca_el_buzo_2		;e4dc   ; no: adelante, a 0xE4E1: el sitio del buzo
	jp se_acerca_a_los_barriles		;e4de   ; se queda en el esqueleto, entre fogonazos
mira_lo_que_toca_el_buzo_2:
	ld b,(ix+002h)		;e4e1   ; el sitio del buzo
	ld c,(ix+001h)		;e4e4   ; la columna del buzo
	ld ix,0dd04h		;e4e7
	ld de,00003h		;e4eb   ; tres bytes por cosa
	ld l,005h		;e4ee   ; cinco botellas
toca_una_botella:		; El oxigeno, lleno otra vez
	ld a,(ix+000h)		;e4f0   ; si esta
	and a			;e4f3   ; es cero? (si esta)
	jr z,toca_una_botella_1		;e4f4   ; si: adelante, a 0xE516: diez cajas de arpones
	ld a,(ix+002h)		;e4f6   ; su fila
	sub b			;e4f9   ; su fila - B
	jr c,toca_una_botella_1		;e4fa   ; si: adelante, a 0xE516: diez cajas de arpones
	cp 004h		;e4fc   ; 4?
	jr nc,toca_una_botella_1		;e4fe   ; no: adelante, a 0xE516: diez cajas de arpones
	ld a,(ix+001h)		;e500   ; su columna
	sub c			;e503   ; su columna - C
	jr c,toca_una_botella_1		;e504   ; si: adelante, a 0xE516: diez cajas de arpones
	cp 004h		;e506   ; 4?
	jr nc,toca_una_botella_1		;e508   ; no: adelante, a 0xE516: diez cajas de arpones
	ld (ix+000h),000h		;e50a   ; ya no esta
	ld a,004h		;e50e   ; el sonido de coger algo
	ld (0efe2h),a		;e510   ; guarda el sonido que se pide
	jp llena_el_oxigeno		;e513   ; el reloj, al principio
toca_una_botella_1:
	add ix,de		;e516   ; IX + DE
	dec l			;e518
	jr nz,toca_una_botella		;e519   ; no: el oxigeno, lleno otra vez
	ld l,00ah		;e51b   ; diez cajas de arpones
toca_una_caja:		; Los arpones, otra vez once
	ld a,(ix+000h)		;e51d   ; si esta
	and a			;e520   ; es cero? (si esta)
	jr z,toca_una_caja_1		;e521   ; si: adelante, a 0xE543: donde esta
	ld a,(ix+002h)		;e523   ; su fila
	sub b			;e526   ; su fila - B
	jr c,toca_una_caja_1		;e527   ; si: adelante, a 0xE543: donde esta
	cp 004h		;e529   ; 4?
	jr nc,toca_una_caja_1		;e52b   ; no: adelante, a 0xE543: donde esta
	ld a,(ix+001h)		;e52d   ; su columna
	sub c			;e530   ; su columna - C
	jr c,toca_una_caja_1		;e531   ; si: adelante, a 0xE543: donde esta
	cp 004h		;e533   ; 4?
	jr nc,toca_una_caja_1		;e535   ; no: adelante, a 0xE543: donde esta
	ld (ix+000h),000h		;e537   ; si esta, a cero
	ld a,004h		;e53b   ; 4, para el sonido que se pide
	ld (0efe2h),a		;e53d   ; guarda el sonido que se pide
	jp llena_los_arpones		;e540   ; los once
toca_una_caja_1:
	add ix,de		;e543   ; IX + DE
	dec l			;e545
	jr nz,toca_una_caja		;e546   ; no: los arpones, otra vez once
	ld ix,0d9f9h		;e548   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	ld a,(ix+004h)		;e54c   ; tumbado o de pie?
	cp 002h		;e54f   ; el buzo de pie se mira en otro sitio
tumbado_contra_los_bichos:		; El buzo nada a lo ancho
	jp nc,de_pie_contra_los_bichos		;e551   ; no: el buzo nada a lo alto
	inc b			;e554   ; el centro del cuerpo
	inc c			;e555
	ld ix,0da08h		;e556   ; nueve tiburones, nueve peces gordos, veinte y veinte peces, treinta algas, treinta plantas, cinco botellas y diez cajas
	ld de,00008h		;e55a
	ld l,009h		;e55d   ; nueve tiburones
	inc c			;e55f
	inc c			;e560
tumbado_contra_tiburon:		; Lo mata
	ld a,(ix+000h)		;e561   ; su clase; 11, reventado
	and a			;e564   ; es cero? (su clase; 11, reventado)
	jr z,tumbado_contra_tiburon_1		;e565   ; si: adelante, a 0xE584: nueve peces gordos
	cp 00bh		;e567   ; 0x0B?
	jr z,tumbado_contra_tiburon_1		;e569   ; si: adelante, a 0xE584: nueve peces gordos
	ld h,(ix+002h)		;e56b   ; su fila
	ld a,b			;e56e
	sub h			;e56f   ; A - su fila
	jr c,tumbado_contra_tiburon_1		;e570   ; si: adelante, a 0xE584: nueve peces gordos
	cp 002h		;e572   ; dos filas
	jr nc,tumbado_contra_tiburon_1		;e574   ; no: adelante, a 0xE584: nueve peces gordos
	ld h,(ix+001h)		;e576   ; su columna
	ld a,c			;e579
	sub h			;e57a   ; A - su columna
	jr c,tumbado_contra_tiburon_1		;e57b   ; si: adelante, a 0xE584: nueve peces gordos
	cp 007h		;e57d   ; y siete columnas
	jr nc,tumbado_contra_tiburon_1		;e57f   ; no: adelante, a 0xE584: nueve peces gordos
	jp se_lo_comen		;e581   ; quedan los trozos del traje
tumbado_contra_tiburon_1:
	add ix,de		;e584   ; IX + DE
	dec l			;e586
	jr nz,tumbado_contra_tiburon		;e587   ; no: lo mata
	ld l,009h		;e589   ; nueve peces gordos
tumbado_contra_pez_gordo:		; Lo mata
	ld a,(ix+000h)		;e58b   ; su clase; 11, reventado
	and a			;e58e   ; es cero? (su clase; 11, reventado)
	jr z,tumbado_contra_pez_gordo_1		;e58f   ; si: adelante, a 0xE5AE: cuarenta peces
	cp 00bh		;e591   ; 0x0B?
	jr z,tumbado_contra_pez_gordo_1		;e593   ; si: adelante, a 0xE5AE: cuarenta peces
	ld h,(ix+002h)		;e595   ; su fila
	ld a,b			;e598
	sub h			;e599   ; A - su fila
	jr c,tumbado_contra_pez_gordo_1		;e59a   ; si: adelante, a 0xE5AE: cuarenta peces
	cp 002h		;e59c   ; 2?
	jr nc,tumbado_contra_pez_gordo_1		;e59e   ; no: adelante, a 0xE5AE: cuarenta peces
	ld h,(ix+001h)		;e5a0   ; su columna
	ld a,c			;e5a3
	sub h			;e5a4   ; A - su columna
	jr c,tumbado_contra_pez_gordo_1		;e5a5   ; si: adelante, a 0xE5AE: cuarenta peces
	cp 006h		;e5a7   ; 6?
	jr nc,tumbado_contra_pez_gordo_1		;e5a9   ; no: adelante, a 0xE5AE: cuarenta peces
	jp se_lo_comen		;e5ab   ; quedan los trozos del traje
tumbado_contra_pez_gordo_1:
	add ix,de		;e5ae   ; IX + DE
	dec l			;e5b0
	jr nz,tumbado_contra_pez_gordo		;e5b1   ; no: lo mata
	ld l,028h		;e5b3   ; cuarenta peces
tumbado_contra_los_que_dan_vueltas:		; Le quita oxigeno
	ld a,(ix+000h)		;e5b5   ; su clase; 11, reventado
	and a			;e5b8   ; es cero? (su clase; 11, reventado)
	jr z,tumbado_contra_los_que_dan_vueltas_1		;e5b9   ; si: adelante, a 0xE5D8: cinco bytes por planta
	cp 00bh		;e5bb   ; 0x0B?
	jr z,tumbado_contra_los_que_dan_vueltas_1		;e5bd   ; si: adelante, a 0xE5D8: cinco bytes por planta
	ld h,(ix+002h)		;e5bf   ; su fila
	ld a,b			;e5c2
	sub h			;e5c3   ; A - su fila
	jr c,tumbado_contra_los_que_dan_vueltas_1		;e5c4   ; si: adelante, a 0xE5D8: cinco bytes por planta
	cp 002h		;e5c6   ; 2?
	jr nc,tumbado_contra_los_que_dan_vueltas_1		;e5c8   ; no: adelante, a 0xE5D8: cinco bytes por planta
	ld h,(ix+001h)		;e5ca   ; su columna
	ld a,c			;e5cd
	sub h			;e5ce   ; A - su columna
	jr c,tumbado_contra_los_que_dan_vueltas_1		;e5cf   ; si: adelante, a 0xE5D8: cinco bytes por planta
	cp 004h		;e5d1   ; 4?
	jr nc,tumbado_contra_los_que_dan_vueltas_1		;e5d3   ; no: adelante, a 0xE5D8: cinco bytes por planta
	jp adelanta_el_reloj		;e5d5   ; la raya siguiente cae en la vuelta que viene
tumbado_contra_los_que_dan_vueltas_1:
	add ix,de		;e5d8   ; IX + DE
	dec l			;e5da
	jr nz,tumbado_contra_los_que_dan_vueltas		;e5db   ; no: le quita oxigeno
	ld de,00005h		;e5dd   ; cinco bytes por planta
	ld l,03ch		;e5e0   ; sesenta plantas, las de las dos clases
	dec c			;e5e2
	dec c			;e5e3
tumbado_contra_las_plantas:		; Le quita oxigeno
	ld a,(ix+000h)		;e5e4   ; si esta
	and a			;e5e7   ; es cero? (si esta)
	jr z,tumbado_contra_las_plantas_1		;e5e8   ; si: adelante, a 0xE605
	ld h,(ix+002h)		;e5ea   ; su fila
	ld a,b			;e5ed
	sub h			;e5ee   ; A - su fila
	jr c,tumbado_contra_las_plantas_1		;e5ef   ; si: adelante, a 0xE605
	cp 004h		;e5f1   ; 4?
	jr nc,tumbado_contra_las_plantas_1		;e5f3   ; no: adelante, a 0xE605
	ld h,(ix+001h)		;e5f5   ; su columna
	ld a,c			;e5f8
	add a,002h		;e5f9   ; A + 2
	sub h			;e5fb   ; A - su columna
	jr c,tumbado_contra_las_plantas_1		;e5fc   ; si: adelante, a 0xE605
	cp 006h		;e5fe   ; 6?
	jr nc,tumbado_contra_las_plantas_1		;e600   ; no: adelante, a 0xE605
	jp adelanta_el_reloj		;e602   ; la raya siguiente cae en la vuelta que viene
tumbado_contra_las_plantas_1:
	add ix,de		;e605   ; IX + DE
	dec l			;e607
	jr nz,tumbado_contra_las_plantas		;e608   ; no: le quita oxigeno
	ret			;e60a   ; fin de tumbado_contra_las_plantas
de_pie_contra_los_bichos:		; El buzo nada a lo alto
	inc b			;e60b   ; a la altura del pecho
	inc b			;e60c
	inc b			;e60d
	ld ix,0da08h		;e60e   ; nueve tiburones, nueve peces gordos, veinte y veinte peces, treinta algas, treinta plantas, cinco botellas y diez cajas
	ld de,00008h		;e612
	ld l,009h		;e615   ; nueve tiburones
de_pie_contra_tiburon:		; Lo mata
	ld a,(ix+000h)		;e617   ; su clase; 11, reventado
	and a			;e61a   ; es cero? (su clase; 11, reventado)
	jr z,de_pie_contra_tiburon_1		;e61b   ; si: adelante, a 0xE63A: nueve peces gordos
	cp 00bh		;e61d   ; 0x0B?
	jr z,de_pie_contra_tiburon_1		;e61f   ; si: adelante, a 0xE63A: nueve peces gordos
	ld h,(ix+002h)		;e621   ; su fila
	ld a,b			;e624
	sub h			;e625   ; A - su fila
	jr c,de_pie_contra_tiburon_1		;e626   ; si: adelante, a 0xE63A: nueve peces gordos
	cp 004h		;e628   ; 4?
	jr nc,de_pie_contra_tiburon_1		;e62a   ; no: adelante, a 0xE63A: nueve peces gordos
	ld h,(ix+001h)		;e62c   ; su columna
	ld a,c			;e62f
	sub h			;e630   ; A - su columna
	jr c,de_pie_contra_tiburon_1		;e631   ; si: adelante, a 0xE63A: nueve peces gordos
	cp 004h		;e633   ; 4?
	jr nc,de_pie_contra_tiburon_1		;e635   ; no: adelante, a 0xE63A: nueve peces gordos
	jp se_lo_comen		;e637   ; quedan los trozos del traje
de_pie_contra_tiburon_1:
	add ix,de		;e63a   ; IX + DE
	dec l			;e63c
	jr nz,de_pie_contra_tiburon		;e63d   ; no: lo mata
	ld l,009h		;e63f   ; nueve peces gordos
de_pie_contra_pez_gordo:		; Lo mata
	ld a,(ix+000h)		;e641   ; su clase; 11, reventado
	and a			;e644   ; es cero? (su clase; 11, reventado)
	jr z,de_pie_contra_pez_gordo_1		;e645   ; si: adelante, a 0xE664: cuarenta peces
	cp 00bh		;e647   ; 0x0B?
	jr z,de_pie_contra_pez_gordo_1		;e649   ; si: adelante, a 0xE664: cuarenta peces
	ld h,(ix+002h)		;e64b   ; su fila
	ld a,b			;e64e
	sub h			;e64f   ; A - su fila
	jr c,de_pie_contra_pez_gordo_1		;e650   ; si: adelante, a 0xE664: cuarenta peces
	cp 004h		;e652   ; 4?
	jr nc,de_pie_contra_pez_gordo_1		;e654   ; no: adelante, a 0xE664: cuarenta peces
	ld h,(ix+001h)		;e656   ; su columna
	ld a,c			;e659
	sub h			;e65a   ; A - su columna
	jr c,de_pie_contra_pez_gordo_1		;e65b   ; si: adelante, a 0xE664: cuarenta peces
	cp 004h		;e65d   ; 4?
	jr nc,de_pie_contra_pez_gordo_1		;e65f   ; no: adelante, a 0xE664: cuarenta peces
	jp se_lo_comen		;e661   ; quedan los trozos del traje
de_pie_contra_pez_gordo_1:
	add ix,de		;e664   ; IX + DE
	dec l			;e666
	jr nz,de_pie_contra_pez_gordo		;e667   ; no: lo mata
	ld l,028h		;e669   ; cuarenta peces
	inc c			;e66b
	inc c			;e66c
de_pie_contra_los_que_dan_vueltas:		; Le quita oxigeno
	ld a,(ix+000h)		;e66d   ; su clase; 11, reventado
	and a			;e670   ; es cero? (su clase; 11, reventado)
	jr z,de_pie_contra_los_que_dan_vueltas_1		;e671   ; si: adelante, a 0xE690: sesenta plantas
	cp 00bh		;e673   ; 0x0B?
	jr z,de_pie_contra_los_que_dan_vueltas_1		;e675   ; si: adelante, a 0xE690: sesenta plantas
	ld h,(ix+002h)		;e677   ; su fila
	ld a,b			;e67a
	sub h			;e67b   ; A - su fila
	jr c,de_pie_contra_los_que_dan_vueltas_1		;e67c   ; si: adelante, a 0xE690: sesenta plantas
	cp 004h		;e67e   ; 4?
	jr nc,de_pie_contra_los_que_dan_vueltas_1		;e680   ; no: adelante, a 0xE690: sesenta plantas
	ld h,(ix+001h)		;e682   ; su columna
	ld a,c			;e685
	sub h			;e686   ; A - su columna
	jr c,de_pie_contra_los_que_dan_vueltas_1		;e687   ; si: adelante, a 0xE690: sesenta plantas
	cp 004h		;e689   ; 4?
	jr nc,de_pie_contra_los_que_dan_vueltas_1		;e68b   ; no: adelante, a 0xE690: sesenta plantas
	jp adelanta_el_reloj		;e68d   ; la raya siguiente cae en la vuelta que viene
de_pie_contra_los_que_dan_vueltas_1:
	add ix,de		;e690   ; IX + DE
	dec l			;e692
	jr nz,de_pie_contra_los_que_dan_vueltas		;e693   ; no: le quita oxigeno
	ld de,00005h		;e695
	ld l,03ch		;e698   ; sesenta plantas
	dec c			;e69a
	dec c			;e69b
de_pie_contra_las_plantas:		; Le quita oxigeno
	ld a,(ix+000h)		;e69c   ; si esta
	and a			;e69f   ; es cero? (si esta)
	jr z,de_pie_contra_las_plantas_1		;e6a0   ; si: adelante, a 0xE6BB
	ld h,(ix+002h)		;e6a2   ; su fila
	ld a,b			;e6a5
	sub h			;e6a6   ; A - su fila
	jr c,de_pie_contra_las_plantas_1		;e6a7   ; si: adelante, a 0xE6BB
	cp 006h		;e6a9   ; 6?
	jr nc,de_pie_contra_las_plantas_1		;e6ab   ; no: adelante, a 0xE6BB
	ld h,(ix+001h)		;e6ad   ; su columna
	ld a,c			;e6b0
	sub h			;e6b1   ; A - su columna
	jr c,de_pie_contra_las_plantas_1		;e6b2   ; si: adelante, a 0xE6BB
	cp 004h		;e6b4   ; 4?
	jr nc,de_pie_contra_las_plantas_1		;e6b6   ; no: adelante, a 0xE6BB
	jp adelanta_el_reloj		;e6b8   ; la raya siguiente cae en la vuelta que viene
de_pie_contra_las_plantas_1:
	add ix,de		;e6bb   ; IX + DE
	dec l			;e6bd
	jr nz,de_pie_contra_las_plantas		;e6be   ; no: le quita oxigeno
	ret			;e6c0   ; fin de de_pie_contra_las_plantas
pon_al_dia_el_marcador:		; Vidas, arpones y oxigeno
	di			;e6c1   ; sin interrupciones mientras: solo si han cambiado
	call pinta_las_vidas		;e6c2   ; solo si han cambiado
	di			;e6c5   ; sin interrupciones mientras: solo si han cambiado
	call pinta_los_arpones		;e6c6   ; solo si han cambiado
	ei			;e6c9   ; vuelven las interrupciones, y con ellas la musica
	jp gasta_oxigeno		;e6ca   ; una raya del reloj cada 150 vueltas
gasta_oxigeno:		; Una raya del reloj cada 150 vueltas; a las diez, se ahoga
	ld a,(0cf7eh)		;e6cd   ; lo que falta para la raya siguiente del reloj
	dec a			;e6d0   ; lo que falta para la raya siguiente del reloj - 1
	ld (0cf7eh),a		;e6d1   ; guarda lo que falta para la raya siguiente del reloj
	ret nz			;e6d4   ; todavia no toca
	xor a			;e6d5   ; A a cero, para el sonido del reloj: cero, el primero
	ld (0efe2h),a		;e6d6   ; el sonido del reloj: cero, el primero
	ld a,096h		;e6d9   ; 150 vueltas hasta la raya siguiente
	ld (0cf7eh),a		;e6db   ; guarda lo que falta para la raya siguiente del reloj
	ld a,(0cf7fh)		;e6de   ; las rayas del reloj de oxigeno, de 0 a 10
	inc a			;e6e1   ; las rayas del reloj de oxigeno, de 0 a 10 + 1
	ld (0cf7fh),a		;e6e2   ; guarda las rayas del reloj de oxigeno, de 0 a 10
	cp 00ah		;e6e5   ; las rayas del reloj de oxigeno, de 0 a 10: 0x0A?
	jp z,se_ahoga		;e6e7   ; diez rayas y se ahoga
	ld de,0c6a2h		;e6ea   ; la esfera, para borrar la aguja de antes
	ld hl,01338h		;e6ed   ; su sitio en la VRAM
	ld b,004h		;e6f0   ; de cuatro por cuatro casillas
	ld c,004h		;e6f2
	call pinta_un_dibujo		;e6f4   ; B por C casillas de DE, en la pantalla
	ld a,(0cf7fh)		;e6f7   ; las rayas del reloj de oxigeno, de 0 a 10
	add a,a			;e6fa   ; x 4: las rayas del reloj de oxigeno, de 0 a 10
	add a,a			;e6fb   ; x 4: las rayas del reloj de oxigeno, de 0 a 10
	ld e,a			;e6fc   ; cuatro bytes por raya
	ld d,000h		;e6fd   ; D a cero: solo cuenta E
	ld hl,0e712h		;e6ff   ; diez
	add hl,de			;e702   ; diez + DE
	ld e,(hl)			;e703   ; E, byte bajo de diez
	inc hl			;e704   ; HL al byte siguiente de diez
	ld d,(hl)			;e705   ; D, byte alto de diez
	inc hl			;e706   ; HL al byte siguiente de diez
	ld a,(hl)			;e707   ; lee diez
	inc hl			;e708   ; HL al byte siguiente de diez
	ld h,(hl)			;e709   ; H, de diez
	ld l,a			;e70a   ; su sitio en la pantalla, byte alto
	ld b,002h		;e70b   ; de dos por dos casillas
	ld c,002h		;e70d
	jp pinta_un_dibujo		;e70f   ; B por C casillas de DE, en la pantalla

; ----------------------------------------------------------------------
; DATOS rayas_del_reloj: Diez: el dibujo de la aguja y su sitio en la pantalla
;   0xe712..0xe73a  (40 bytes)
DATA_rayas_del_reloj:
	defb 062h,0c5h,038h,015h,082h,0c5h,038h,015h,0a2h,0c5h,038h,013h,0c2h,0c5h,038h,013h	; e712  b.8...8...8...8.
	defb 0e2h,0c5h,040h,013h,002h,0c6h,048h,013h,022h,0c6h,048h,013h,042h,0c6h,048h,013h	; e722  ..@...H.".H.B.H.
	defb 062h,0c6h,048h,015h,082h,0c6h,048h,015h	; e732  b.H...H.

; ======================================================================
; CODIGO 0xe73a..0xea46  (780 bytes)
; ======================================================================


pinta_las_vidas:		; Solo si han cambiado: apaga la que se acaba de perder
	ld a,(0cf7ch)		;e73a   ; las vidas que quedan, mas dos
	ld b,a			;e73d   ; las vidas que quedan, mas dos, a B
	ld a,(0cf7dh)		;e73e   ; las vidas que hay pintadas
	cp b			;e741   ; las vidas que hay pintadas, contra las vidas que quedan, mas dos
	ret z			;e742   ; sale de pinta_las_vidas si es igual (las vidas que hay pintadas)
	ld a,(0cf7ch)		;e743   ; las vidas que quedan, mas dos
	ld (0cf7dh),a		;e746   ; guarda las vidas que hay pintadas
	sub 002h		;e749   ; las dos de mas
	add a,a			;e74b   ; x 16: las dos de mas
	add a,a			;e74c   ; x 16: las dos de mas
	add a,a			;e74d   ; x 16: las dos de mas
	add a,a			;e74e   ; dieciseis bytes por vida
	ld e,a			;e74f   ; las vidas que quedan + las + + las vidas que, a E
	ld d,000h		;e750   ; D a cero: solo cuenta E
	ld hl,03588h		;e752   ; el sitio de la primera, en los colores
	add hl,de			;e755   ; el sitio de la primera, en los colores + DE
	ld a,0aah		;e756   ; amarillo sobre amarillo: el dibujo no se ve
	ld bc,00010h		;e758   ; dos casillas
	push hl			;e75b   ; guarda HL mientras llama a llena_la_vram
	push bc			;e75c   ; guarda BC mientras llama a llena_la_vram
	push af			;e75d   ; guarda A y banderas mientras llama a llena_la_vram
	call llena_la_vram		;e75e   ; BC bytes con A desde HL
	pop af			;e761   ; A y banderas otra vez: la fila de abajo
	pop bc			;e762   ; BC otra vez: la fila de abajo
	pop hl			;e763   ; HL otra vez: la fila de abajo
	inc h			;e764   ; la fila de abajo
	jp llena_la_vram		;e765   ; BC bytes con A desde HL
adelanta_el_reloj:		; La raya siguiente cae en la vuelta que viene
	ld a,001h		;e768   ; en la vuelta que viene le toca
	ld (0cf7eh),a		;e76a   ; guarda lo que falta para la raya siguiente del reloj
	ret			;e76d   ; fin de adelanta_el_reloj
pierde_una_vida:		; O se acaba la partida
	ld a,(0cf7ch)		;e76e   ; las vidas que quedan, mas dos
	dec a			;e771   ; las vidas que quedan, mas dos - 1
	dec a			;e772   ; si no quedaban mas, se acabo
	jp z,se_acabo_la_partida		;e773   ; si: TRY AGAIN y al menu
	inc a			;e776   ; una menos
	ld (0cf7ch),a		;e777   ; guarda las vidas que quedan, mas dos
	ld sp,061a7h		;e77a   ; se llega desde dentro de muchas llamadas: la pila, limpia
	call pinta_las_vidas		;e77d   ; solo si han cambiado
	jp empieza_una_vida		;e780   ; oxigeno y arpones llenos, y todos los objetos en su sitio
pinta_los_arpones:		; Solo si han cambiado: apaga el que se acaba de tirar
	ld a,(0cf7ah)		;e783   ; los arpones que quedan, mas dos
	ld b,a			;e786   ; los arpones que quedan, mas dos, a B
	ld a,(0cf7bh)		;e787   ; los arpones que hay pintados
	cp b			;e78a   ; los arpones que hay pintados, contra los arpones que quedan, mas dos
	ret z			;e78b   ; sale de pinta_los_arpones si es igual (los arpones que hay pintados)
	ld a,(0cf7ah)		;e78c   ; los arpones que quedan, mas dos
	ld (0cf7bh),a		;e78f   ; guarda los arpones que hay pintados
	sub 002h		;e792   ; las dos de mas
	add a,a			;e794   ; x 8: las dos de mas
	add a,a			;e795   ; x 8: las dos de mas
	add a,a			;e796   ; ocho bytes por arpon
	ld e,a			;e797   ; los arpones que quedan + los + los arpones que, a E
	ld d,000h		;e798   ; D a cero: solo cuenta E
	ld hl,03370h		;e79a   ; el sitio del primero, en los colores
	add hl,de			;e79d   ; el sitio del primero, en los colores + DE
	ld a,088h		;e79e   ; rojo sobre rojo: el dibujo no se ve
	ld bc,00008h		;e7a0   ; una casilla
	jp llena_la_vram		;e7a3   ; BC bytes con A desde HL
llena_el_oxigeno:		; El reloj, al principio
	ld a,096h		;e7a6   ; 150 vueltas por raya
	ld (0cf7eh),a		;e7a8   ; guarda lo que falta para la raya siguiente del reloj
	xor a			;e7ab   ; A a cero, para las rayas del reloj de oxigeno, de 0 a 10
	ld (0cf7fh),a		;e7ac   ; guarda las rayas del reloj de oxigeno, de 0 a 10
	ld de,0c6a2h		;e7af   ; la esfera
	ld hl,01338h		;e7b2   ; su sitio en la VRAM
	ld b,004h		;e7b5   ; de cuatro por cuatro casillas
	ld c,004h		;e7b7
	call pinta_un_dibujo		;e7b9   ; B por C casillas de DE, en la pantalla
	ld hl,0e712h		;e7bc   ; la primera raya
	ld e,(hl)			;e7bf   ; E, byte bajo de diez
	inc hl			;e7c0   ; HL al byte siguiente de diez
	ld d,(hl)			;e7c1   ; D, byte alto de diez
	inc hl			;e7c2   ; HL al byte siguiente de diez
	ld a,(hl)			;e7c3   ; lee diez
	inc hl			;e7c4   ; HL al byte siguiente de diez
	ld h,(hl)			;e7c5   ; H, de diez
	ld l,a			;e7c6   ; diez, a L
	ld b,002h		;e7c7   ; de dos por dos casillas
	ld c,002h		;e7c9
	jp pinta_un_dibujo		;e7cb   ; B por C casillas de DE, en la pantalla
llena_los_arpones:		; Los once
	ld a,00dh		;e7ce   ; once y las dos de mas
	ld (0cf7ah),a		;e7d0   ; guarda los arpones que quedan, mas dos
	ld (0cf7bh),a		;e7d3   ; guarda los arpones que hay pintados
	ld hl,03370h		;e7d6   ; su sitio en los colores
	ld a,0f8h		;e7d9   ; blanco sobre rojo
	ld bc,00058h		;e7db   ; once casillas
	jp llena_la_vram		;e7de   ; BC bytes con A desde HL
pon_las_vidas:		; Tres en reserva
	di			;e7e1   ; sin interrupciones mientras: tres en reserva y las dos de mas
	ld a,005h		;e7e2   ; tres en reserva y las dos de mas
	ld (0cf7ch),a		;e7e4   ; guarda las vidas que quedan, mas dos
	ld (0cf7dh),a		;e7e7   ; guarda las vidas que hay pintadas
	ld hl,03588h		;e7ea   ; su sitio en los colores
	ld a,01ah		;e7ed   ; negro sobre amarillo
	ld bc,00030h		;e7ef   ; seis casillas
	push hl			;e7f2   ; guarda HL mientras llama a llena_la_vram
	push bc			;e7f3   ; guarda BC mientras llama a llena_la_vram
	push af			;e7f4   ; guarda A y banderas mientras llama a llena_la_vram
	call llena_la_vram		;e7f5   ; BC bytes con A desde HL
	pop af			;e7f8   ; A y banderas otra vez, como en 0xE7F4
	pop bc			;e7f9   ; BC otra vez, como en 0xE7F3
	pop hl			;e7fa   ; HL otra vez, como en 0xE7F2
	inc h			;e7fb
	jp llena_la_vram		;e7fc   ; BC bytes con A desde HL
pinta_un_dibujo:		; B por C casillas de DE, en la pantalla
	ld a,c			;e7ff   ; las columnas: lo que hay entre una linea y otra
pinta_un_dibujo_1:
	push bc			;e800   ; guarda BC mientras llama a sitio_en_la_vram
	push hl			;e801   ; guarda HL mientras llama a sitio_en_la_vram
	push de			;e802   ; guarda DE mientras llama a sitio_en_la_vram
	push af			;e803   ; guarda A y banderas mientras llama a sitio_en_la_vram
	call sitio_en_la_vram		;e804   ; para escribir en HL
	pop af			;e807   ; A y banderas otra vez: la primera linea
una_casilla_del_dibujo:		; Ocho lineas
	push bc			;e808   ; guarda BC: hace falta para otra cosa (la primera linea)
	push de			;e809   ; guarda DE: hace falta para otra cosa (la primera linea)
	ex de,hl			;e80a   ; HL pasa a DE, y al reves
	ld b,(hl)			;e80b   ; la primera linea
	ld c,098h		;e80c   ; el puerto de los datos de la VRAM
	out (c),b		;e80e   ; un byte
	ld e,a			;e810
	ld d,000h		;e811   ; D a cero: solo cuenta E
	add hl,de			;e813   ; la linea de abajo
	ld b,(hl)			;e814
	ld c,098h		;e815
	out (c),b		;e817
	ld e,a			;e819
	ld d,000h		;e81a   ; D a cero: solo cuenta E
	add hl,de			;e81c   ; HL + DE
	ld b,(hl)			;e81d
	ld c,098h		;e81e
	out (c),b		;e820
	ld e,a			;e822
	ld d,000h		;e823   ; D a cero: solo cuenta E
	add hl,de			;e825   ; HL + DE
	ld b,(hl)			;e826
	ld c,098h		;e827
	out (c),b		;e829
	ld e,a			;e82b
	ld d,000h		;e82c   ; D a cero: solo cuenta E
	add hl,de			;e82e   ; HL + DE
	ld b,(hl)			;e82f
	ld c,098h		;e830
	out (c),b		;e832
	ld e,a			;e834
	ld d,000h		;e835   ; D a cero: solo cuenta E
	add hl,de			;e837   ; HL + DE
	ld b,(hl)			;e838
	ld c,098h		;e839
	out (c),b		;e83b
	ld e,a			;e83d
	ld d,000h		;e83e   ; D a cero: solo cuenta E
	add hl,de			;e840   ; HL + DE
	ld b,(hl)			;e841
	ld c,098h		;e842
	out (c),b		;e844
	ld e,a			;e846
	ld d,000h		;e847   ; D a cero: solo cuenta E
	add hl,de			;e849   ; HL + DE
	ld b,(hl)			;e84a
	ld c,098h		;e84b
	out (c),b		;e84d
	ex de,hl			;e84f   ; HL pasa a DE, y al reves
	pop de			;e850   ; DE otra vez: la casilla de al lado
	inc de			;e851   ; la casilla de al lado
	pop bc			;e852   ; BC otra vez: una columna menos
	dec c			;e853   ; una columna menos
	jr nz,una_casilla_del_dibujo		;e854   ; no: ocho lineas
	pop de			;e856   ; DE otra vez: ocho bytes por casilla
	push af			;e857   ; guarda A y banderas: hace falta para otra cosa (ocho bytes por casilla)
	add a,a			;e858   ; ocho bytes por casilla
	add a,a			;e859   ; una fila entera de casillas del dibujo
	add a,a			;e85a   ; ocho lineas mas abajo en el dibujo
	ld l,a			;e85b
	ld h,000h		;e85c
	add hl,de			;e85e   ; HL + DE
	ex de,hl			;e85f   ; HL pasa a DE, y al reves
	pop af			;e860   ; A y banderas otra vez: la fila de casillas siguiente
	pop hl			;e861   ; HL otra vez: la fila de casillas siguiente
	inc h			;e862   ; la fila de casillas siguiente
	pop bc			;e863   ; BC otra vez, como en 0xE800
	djnz pinta_un_dibujo_1		;e864   ; repite desde 0xE800, B vueltas: para escribir en HL
	ret			;e866   ; fin de una_casilla_del_dibujo
se_ahoga:		; Boca arriba, hacia abajo
	ld a,003h		;e867   ; el sonido de la muerte
	ld (0efe2h),a		;e869   ; guarda el sonido que se pide
	ld ix,0d9f9h		;e86c   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	call prepara_la_muerte		;e870   ; las cuentas a cero y ocho casillas a la izquierda, para el dibujo grande
	ld b,01bh		;e873   ; 27 vueltas
paso_del_ahogado:		; 27 vueltas, bajando cada tres
	push bc			;e875   ; guarda BC mientras llama a pinta_el_fondo y mueve_a_los_bichos
	push ix		;e876   ; guarda IX mientras llama a pinta_el_fondo y mueve_a_los_bichos
	call pinta_el_fondo		;e878   ; cinco filas de ocho piezas del mapa, los puntos y los colores
	call mueve_a_los_bichos		;e87b   ; las dos clases que persiguen y las dos que dan vueltas
	call mueve_las_plantas		;e87e   ; dos clases que no se mueven del sitio
	call pinta_lo_que_se_recoge		;e881   ; botellas y cajas de arpones
	call pausa		;e884   ; la tecla HOLD para el juego hasta que se toque otra
	call mueve_el_arpon		;e887   ; dos casillas por vuelta, hasta la pared o el canto de la ventana
	pop ix		;e88a   ; IX otra vez: su paso
	ld a,(ix+003h)		;e88c   ; su paso
	ld hl,0d254h		;e88f   ; cuatro por postura
	ld e,a			;e892   ; su paso, a E
	ld d,000h		;e893   ; D a cero: solo cuenta E
	add hl,de			;e895   ; cuatro por postura + DE
	ld b,(ix+002h)		;e896   ; la fila del buzo
	ld a,(ix+001h)		;e899   ; la columna del buzo
	add a,008h		;e89c   ; las ocho que le quito prepara_la_muerte
	ld c,a			;e89e   ; la columna del buzo, a C
	ld a,(hl)			;e89f   ; lee cuatro por postura
	set 7,a		;e8a0   ; del reves: boca arriba
	call pinta_una_figura		;e8a2   ; la A, en la casilla C, B
	ld a,(ix+005h)		;e8a5   ; la cuenta de la muerte
	inc a			;e8a8   ; la cuenta de la muerte + 1
	ld (ix+005h),a		;e8a9   ; guarda la cuenta de la muerte
	cp 003h		;e8ac   ; la cuenta de la muerte: 3?
	jr nz,paso_del_ahogado_1		;e8ae   ; baja una casilla cada tres vueltas
	ld (ix+005h),000h		;e8b0   ; la cuenta de la muerte, a cero
	inc (ix+002h)		;e8b4   ; la fila del buzo, uno mas
	ld a,(ix+003h)		;e8b7   ; su paso
	inc a			;e8ba   ; su paso + 1
	and 003h		;e8bb   ; su paso: solo los bits de 3
	ld (ix+003h),a		;e8bd   ; guarda su paso
paso_del_ahogado_1:
	di			;e8c0   ; sin interrupciones mientras: el bufer a la pantalla, 28 por 16 casillas
	call vuelca_la_ventana		;e8c1   ; el bufer a la pantalla, 28 por 16 casillas
	ei			;e8c4   ; vuelven las interrupciones, y con ellas la musica
	ld ix,0d9f9h		;e8c5   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	pop bc			;e8c9   ; BC otra vez, como en 0xE875
	djnz paso_del_ahogado		;e8ca   ; repite desde 0xE875, 27 vueltas: cinco filas de ocho piezas del mapa
	jp pierde_una_vida		;e8cc   ; O se acaba la partida
se_lo_comen:		; Quedan los trozos del traje
	ld a,003h		;e8cf   ; el sonido de la muerte
	ld (0efe2h),a		;e8d1   ; guarda el sonido que se pide
	ld ix,0d9f9h		;e8d4   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	call prepara_la_muerte		;e8d8   ; las cuentas a cero y ocho casillas a la izquierda, para el dibujo grande
	ld b,01bh		;e8db   ; 27 vueltas
paso_del_comido:		; 27 vueltas, bajando cada tres
	push bc			;e8dd   ; guarda BC mientras llama a pinta_el_fondo y mueve_a_los_bichos
	push ix		;e8de   ; guarda IX mientras llama a pinta_el_fondo y mueve_a_los_bichos
	call pinta_el_fondo		;e8e0   ; cinco filas de ocho piezas del mapa, los puntos y los colores
	call mueve_a_los_bichos		;e8e3   ; las dos clases que persiguen y las dos que dan vueltas
	call mueve_las_plantas		;e8e6   ; dos clases que no se mueven del sitio
	call pinta_lo_que_se_recoge		;e8e9   ; botellas y cajas de arpones
	call pausa		;e8ec   ; la tecla HOLD para el juego hasta que se toque otra
	call mueve_el_arpon		;e8ef   ; dos casillas por vuelta, hasta la pared o el canto de la ventana
	pop ix		;e8f2   ; IX otra vez: su paso
	ld a,(ix+003h)		;e8f4   ; su paso
	ld hl,0d264h		;e8f7   ; los dos dibujos del comido
	ld e,a			;e8fa   ; su paso, a E
	ld d,000h		;e8fb   ; D a cero: solo cuenta E
	add hl,de			;e8fd   ; los dos dibujos del comido + DE
	ld b,(ix+002h)		;e8fe   ; la fila del buzo
	ld a,(ix+001h)		;e901   ; la columna del buzo
	add a,008h		;e904   ; la columna del buzo + 8
	ld c,a			;e906   ; la columna del buzo, a C
	ld a,(hl)			;e907   ; lee los dos dibujos del comido
	call pinta_una_figura		;e908   ; la A, en la casilla C, B
	ld a,(ix+005h)		;e90b   ; la cuenta de la muerte
	inc a			;e90e   ; la cuenta de la muerte + 1
	ld (ix+005h),a		;e90f   ; guarda la cuenta de la muerte
	cp 003h		;e912   ; la cuenta de la muerte: 3?
	jr nz,paso_del_comido_1		;e914   ; baja una casilla cada tres vueltas
	ld (ix+005h),000h		;e916   ; la cuenta de la muerte, a cero
	inc (ix+002h)		;e91a   ; la fila del buzo, uno mas
	ld a,(ix+003h)		;e91d   ; su paso
	inc a			;e920   ; su paso + 1
	and 001h		;e921   ; de 0 a 1
	ld (ix+003h),a		;e923   ; guarda su paso
paso_del_comido_1:
	di			;e926   ; sin interrupciones mientras: el bufer a la pantalla, 28 por 16 casillas
	call vuelca_la_ventana		;e927   ; el bufer a la pantalla, 28 por 16 casillas
	ei			;e92a   ; vuelven las interrupciones, y con ellas la musica
	ld ix,0d9f9h		;e92b   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	pop bc			;e92f   ; BC otra vez, como en 0xE8DD
	djnz paso_del_comido		;e930   ; repite desde 0xE8DD, 27 vueltas: cinco filas de ocho piezas del mapa
	jp pierde_una_vida		;e932   ; O se acaba la partida
se_acerca_a_los_barriles:		; Se queda en el esqueleto, entre fogonazos
	ld a,003h		;e935   ; el sonido de la muerte
	ld (0efe2h),a		;e937   ; guarda el sonido que se pide
	xor a			;e93a   ; A a cero, para el negro pasa a ser transparente
	ld (0d792h),a		;e93b   ; el negro pasa a ser transparente: se ve el color del borde, y con el los fogonazos
	ld (0d79ah),a		;e93e   ; guarda el color del MSX para el negro con brillo
	ld ix,0d9f9h		;e941   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	call prepara_la_muerte		;e945   ; las cuentas a cero y ocho casillas a la izquierda, para el dibujo grande
	ld b,014h		;e948   ; 20 vueltas
paso_del_esqueleto:		; 20 vueltas, bajando cada cinco
	push bc			;e94a   ; guarda BC mientras llama a pinta_el_fondo y mueve_a_los_bichos
	push ix		;e94b   ; guarda IX mientras llama a pinta_el_fondo y mueve_a_los_bichos
	call pinta_el_fondo		;e94d   ; cinco filas de ocho piezas del mapa, los puntos y los colores
	call mueve_a_los_bichos		;e950   ; las dos clases que persiguen y las dos que dan vueltas
	call mueve_las_plantas		;e953   ; dos clases que no se mueven del sitio
	call pinta_lo_que_se_recoge		;e956   ; botellas y cajas de arpones
	call pausa		;e959   ; la tecla HOLD para el juego hasta que se toque otra
	call mueve_el_arpon		;e95c   ; dos casillas por vuelta, hasta la pared o el canto de la ventana
	pop ix		;e95f   ; IX otra vez: su paso
	ld a,(ix+003h)		;e961   ; su paso
	ld hl,0d266h		;e964   ; se usan los cuatro primeros
	ld e,a			;e967   ; su paso, a E
	ld d,000h		;e968   ; D a cero: solo cuenta E
	add hl,de			;e96a   ; se usan los cuatro primeros + DE
	ld b,(ix+002h)		;e96b   ; la fila del buzo
	ld a,(ix+001h)		;e96e   ; la columna del buzo
	add a,008h		;e971   ; la columna del buzo + 8
	ld c,a			;e973   ; la columna del buzo, a C
	ld a,(hl)			;e974   ; lee se usan los cuatro primeros
	call pinta_una_figura		;e975   ; la A, en la casilla C, B
	ld a,(ix+005h)		;e978   ; la cuenta de la muerte
	inc a			;e97b   ; la cuenta de la muerte + 1
	ld (ix+005h),a		;e97c   ; guarda la cuenta de la muerte
	cp 005h		;e97f   ; baja una casilla cada cinco vueltas
	jr nz,paso_del_esqueleto_1		;e981   ; no: adelante, a 0xE991: el bufer a la pantalla, 28 por 16 casillas
	ld (ix+005h),000h		;e983   ; la cuenta de la muerte, a cero
	inc (ix+002h)		;e987   ; la fila del buzo, uno mas
	ld a,(ix+003h)		;e98a   ; su paso
	inc a			;e98d   ; su paso + 1
	ld (ix+003h),a		;e98e   ; guarda su paso
paso_del_esqueleto_1:
	di			;e991   ; sin interrupciones mientras: el bufer a la pantalla, 28 por 16 casillas
	call vuelca_la_ventana		;e992   ; el bufer a la pantalla, 28 por 16 casillas
	ei			;e995   ; vuelven las interrupciones, y con ellas la musica
	call fogonazos		;e996   ; dieciseis colores de borde seguidos
	ld ix,0d9f9h		;e999   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	pop bc			;e99d   ; BC otra vez: el negro, otra vez negro
	djnz paso_del_esqueleto		;e99e   ; repite desde 0xE94A, 20 vueltas: cinco filas de ocho piezas del mapa
	ld a,001h		;e9a0   ; el negro, otra vez negro
	ld (0d792h),a		;e9a2   ; el color del MSX para cada uno, sin brillo y con brillo
	ld (0d79ah),a		;e9a5   ; guarda el color del MSX para el negro con brillo
	jp pierde_una_vida		;e9a8   ; O se acaba la partida
fogonazos:		; Dieciseis colores de borde seguidos
	ld d,001h		;e9ab   ; el primer color
	ld e,010h		;e9ad   ; dieciseis cambios
fogonazos_1:
	ld bc,005dch		;e9af   ; un rato con cada uno
fogonazos_2:
	dec bc			;e9b2   ; BC, una vuelta menos
	ld a,b			;e9b3   ; queda algo en BC?
	or c			;e9b4   ; cero si los dos bytes de BC lo son
	jr nz,fogonazos_2		;e9b5   ; no: atras, a 0xE9B2: el color
	ld a,d			;e9b7   ; el color
	and 00fh		;e9b8   ; de 0 a 15
	inc d			;e9ba   ; el primer color + 1
	out (099h),a		;e9bb   ; al registro 7, el del borde
	ld a,087h		;e9bd   ; el registro 7
	out (099h),a		;e9bf   ; al VDP
	dec e			;e9c1   ; un cambio menos
	jr nz,fogonazos_1		;e9c2   ; no: atras, a 0xE9AF: un rato con cada uno
	ret			;e9c4   ; fin de fogonazos
prepara_la_muerte:		; Las cuentas a cero y ocho casillas a la izquierda, para el dibujo grande
	ld (ix+005h),000h		;e9c5   ; la cuenta de la muerte, a cero
	ld (ix+003h),000h		;e9c9   ; su paso, a cero
	ld a,(ix+001h)		;e9cd   ; la columna del buzo
	sub 008h		;e9d0   ; pinta_una_figura mira la columna del dibujo, y este se sale por la izquierda
	ld (ix+001h),a		;e9d2   ; guarda la columna del buzo
	ret			;e9d5   ; fin de prepara_la_muerte
ensenia_los_creditos:		; Si nadie toca nada en el menu
	call escribe_los_creditos		;e9d6   ; trece trozos
	ld b,032h		;e9d9   ; cincuenta veces
espera_un_rato:		; Copia la memoria sobre si misma cincuenta veces
	push bc			;e9db   ; guarda BC: el bucle lo gasta
	ld bc,03ffch		;e9dc   ; 16.380 bytes
	ld hl,0c000h		;e9df   ; de un sitio
	ld de,0c000h		;e9e2   ; al mismo sitio: solo gasta tiempo
	ldir		;e9e5   ; copia de un sitio en: al mismo sitio: solo gasta tiempo
	pop bc			;e9e7   ; BC otra vez: 28 por 16 casillas en negro
	djnz espera_un_rato		;e9e8   ; repite desde 0xE9DB, 50 vueltas: 16.380 bytes
menu:		; Teclado, palanca, redefinir o jugar
	call borra_la_ventana		;e9ea   ; 28 por 16 casillas en negro
menu_1:
	ld bc,0012ch		;e9ed   ; 300 vueltas sin tocar nada
una_vuelta_del_menu:		; Hasta que se cansa y ensenia los creditos
	ld (0ef5fh),bc		;e9f0   ; guarda lo que falta para los creditos
	call escribe_el_menu		;e9f4   ; cuatro lineas
	call lee_las_opciones		;e9f7   ; un bit de E por tecla, de mas alto a mas bajo
	ld a,e			;e9fa
	and 00fh		;e9fb   ; las cuatro opciones
	push af			;e9fd   ; guarda A y banderas: hace falta para otra cosa (el 0: a jugar)
	bit 0,a		;e9fe   ; el 0: a jugar
	jr nz,una_vuelta_del_menu_2		;ea00   ; no: adelante, a 0xEA20
	bit 1,a		;ea02   ; el 3: redefinir
	jp nz,redefine_y_elige		;ea04   ; no: pregunta las teclas y deja puesto el teclado
	bit 2,a		;ea07   ; el 2: la palanca
	jp nz,elige_la_palanca		;ea09   ; no: cambia de donde se lee
	bit 3,a		;ea0c   ; el 1: el teclado
	jp nz,elige_el_teclado		;ea0e   ; no: cambia de donde se lee
una_vuelta_del_menu_1:
	pop af			;ea11   ; A y banderas otra vez: si se ha tocado algo
	and a			;ea12   ; si se ha tocado algo, la cuenta vuelve a empezar
	jr nz,menu_1		;ea13   ; no: atras, a 0xE9ED: 300 vueltas sin tocar nada
	ld bc,(0ef5fh)		;ea15   ; lo que falta para los creditos
	dec bc			;ea19   ; BC, una vuelta menos
	ld a,b			;ea1a   ; queda algo en BC?
	or c			;ea1b   ; cero si los dos bytes de BC lo son
	jr z,ensenia_los_creditos		;ea1c   ; si: si nadie toca nada en el menu
	jr una_vuelta_del_menu		;ea1e   ; hasta que se cansa y ensenia los creditos
una_vuelta_del_menu_2:
	pop af			;ea20   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;ea21   ; fin de una_vuelta_del_menu
escribe_el_menu:		; Cuatro lineas
	ld hl,00550h		;ea22
	ld de,0ea46h		;ea25   ; cuantas letras, el color y las letras
	call escribe		;ea28   ; el texto de DE en HL
	ld hl,00850h		;ea2b
	ld de,0ea53h		;ea2e
	call escribe		;ea31   ; el texto de DE en HL
	ld hl,00b50h		;ea34
	ld de,0ea61h		;ea37
	call escribe		;ea3a   ; el texto de DE en HL
	ld hl,00e50h		;ea3d
	ld de,0ea74h		;ea40
	jp escribe		;ea43   ; el texto de DE en HL

; ----------------------------------------------------------------------
; DATOS textos_del_menu: Cuantas letras, el color y las letras
;   0xea46..0xea7f  (57 bytes)
DATA_textos_del_menu:
	defb 00bh,061h,031h,02eh,02dh,020h,04bh,045h,059h,053h,020h,020h,020h,00ch,0a1h,032h	; ea46  .a1.- KEYS   ..2
	defb 02eh,02dh,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,011h,0a1h,033h,02eh,02dh	; ea56  .- JOYSTICK..3.-
	defb 020h,044h,045h,046h,049h,04eh,045h,020h,04bh,045h,059h,053h,020h,020h,009h,0c1h	; ea66   DEFINE KEYS  ..
	defb 030h,02eh,02dh,020h,050h,04ch,041h,059h,020h	; ea76  0.- PLAY 

; ======================================================================
; CODIGO 0xea7f..0xeadf  (96 bytes)
; ======================================================================


redefine_y_elige:		; Pregunta las teclas y deja puesto el teclado
	call redefine_las_teclas		;ea7f   ; fuego, arriba, abajo, izquierda, derecha y pausa
	ld a,061h		;ea82   ; rojo oscuro: es lo que esta puesto
	ld (0ea47h),a		;ea84   ; guarda el color de la linea del teclado
	ld a,0a1h		;ea87   ; amarillo
	ld (0ea54h),a		;ea89   ; guarda el color de la linea de la palanca
	ld hl,0cf07h		;ea8c   ; la rutina que se escribe dentro de la llamada
	ld (0d1d8h),hl		;ea8f   ; guarda la rutina que lee los mandos
	call borra_la_ventana		;ea92   ; 28 por 16 casillas en negro
	jp una_vuelta_del_menu_1		;ea95   ; atras, a 0xEA11: si se ha tocado algo
elige_la_palanca:		; Cambia de donde se lee
	ld hl,0cf3ch		;ea98   ; la rutina: los mismos bits que el teclado, del puerto que dejo elegido la BIOS, el 2
	ld (0d1d8h),hl		;ea9b   ; guarda la rutina que lee los mandos
	ld a,061h		;ea9e   ; 0x61, para el color de la linea de la palanca
	ld (0ea54h),a		;eaa0   ; guarda el color de la linea de la palanca
	ld a,0a1h		;eaa3   ; 0xA1, para el color de la linea del teclado
	ld (0ea47h),a		;eaa5   ; guarda el color de la linea del teclado
	jp una_vuelta_del_menu_1		;eaa8   ; atras, a 0xEA11: si se ha tocado algo
elige_el_teclado:		; Cambia de donde se lee
	ld hl,0cf07h		;eaab   ; la rutina: un bit de E por tecla, de mas alto a mas bajo
	ld (0d1d8h),hl		;eaae   ; guarda la rutina que lee los mandos
	ld a,061h		;eab1   ; 0x61, para el color de la linea del teclado
	ld (0ea47h),a		;eab3   ; guarda el color de la linea del teclado
	ld a,0a1h		;eab6   ; 0xA1, para el color de la linea de la palanca
	ld (0ea54h),a		;eab8   ; guarda el color de la linea de la palanca
	jp una_vuelta_del_menu_1		;eabb   ; atras, a 0xEA11: si se ha tocado algo
lee_las_opciones:		; Un bit de E por tecla, de mas alto a mas bajo; 1, 2, 3 y 0
	ld ix,0eadfh		;eabe   ; 1, 2, 3 y 0
	ld e,000h		;eac2   ; ninguna pulsada
	ld b,004h		;eac4   ; cuatro teclas
	jp lee_esas_teclas		;eac6   ; B teclas de la lista IX, en los bits de E
mira_el_truco:		; Con 2, 3, 5 y 8 a la vez, las vidas dejan de gastarse
	ld ix,0eae7h		;eac9   ; 2, 3, 5 y 8
	ld e,000h		;eacd   ; ninguna pulsada
	ld b,004h		;eacf   ; cuatro teclas
	call lee_esas_teclas		;ead1   ; B teclas de la lista IX, en los bits de E
	ld a,e			;ead4
	and 00fh		;ead5   ; solo cuentan esos cuatro bits
	cp 00fh		;ead7   ; las cuatro a la vez?
	ret nz			;ead9   ; no: sale de mira_el_truco
	xor a			;eada   ; un nop
	ld (0e771h),a		;eadb   ; en lugar de una de las dos restas de pierde_una_vida: perder una vida ya no la quita
	ret			;eade   ; fin de mira_el_truco

; ----------------------------------------------------------------------
; DATOS teclas_del_menu: 1, 2, 3 y 0
;   0xeadf..0xeae7  (8 bytes)
DATA_teclas_del_menu:
	defb 0f0h,002h,0f0h,004h,0f0h,008h,0f0h,001h	; eadf  ........

; ----------------------------------------------------------------------
; DATOS teclas_del_truco: 2, 3, 5 y 8
;   0xeae7..0xeaef  (8 bytes)
DATA_teclas_del_truco:
	defb 0f0h,004h,0f0h,008h,0f0h,020h,0f1h,001h	; eae7  ..... ..

; ======================================================================
; CODIGO 0xeaef..0xebd1  (226 bytes)
; ======================================================================


borra_la_ventana:		; 28 por 16 casillas en negro
	di			;eaef   ; sin interrupciones mientras: los colores de la segunda fila
	ld hl,02210h		;eaf0   ; los colores de la segunda fila, tercera columna
	ld b,010h		;eaf3   ; dieciseis filas
borra_la_ventana_1:
	push bc			;eaf5   ; guarda BC mientras llama a llena_la_vram
	push hl			;eaf6   ; guarda HL mientras llama a llena_la_vram
	ld a,001h		;eaf7   ; negro sobre negro
	ld bc,000e0h		;eaf9   ; 28 casillas
	call llena_la_vram		;eafc   ; BC bytes con A desde HL
	pop hl			;eaff   ; HL otra vez: la fila de abajo
	inc h			;eb00   ; la fila de abajo
	pop bc			;eb01   ; BC otra vez, como en 0xEAF5
	djnz borra_la_ventana_1		;eb02   ; repite desde 0xEAF5, 16 vueltas: negro sobre negro
	ei			;eb04   ; vuelven las interrupciones, y con ellas la musica
	ret			;eb05   ; fin de borra_la_ventana
pinta_una_letra:		; La A en HL, con el color de la otra A
	di			;eb06   ; sin interrupciones mientras: ocho bytes por letra
	push bc			;eb07   ; guarda BC mientras llama a copia_a_la_vram y llena_la_vram
	push hl			;eb08   ; guarda HL, que saldra en DE
	ld l,a			;eb09
	ld h,000h		;eb0a   ; H a cero, para multiplicar solo L
	add hl,hl			;eb0c   ; x 8: sin interrupciones mientras
	add hl,hl			;eb0d   ; ocho bytes por letra
	add hl,hl			;eb0e   ; x 8: ocho bytes por letra
	ld de,0629ch		;eb0f   ; contando desde el codigo 0
	add hl,de			;eb12   ; HL + contando desde el codigo 0
	pop de			;eb13   ; DE, con lo que habia en HL
	ld bc,00008h		;eb14   ; ocho lineas
	call copia_a_la_vram		;eb17   ; BC bytes de HL a DE
	ex de,hl			;eb1a   ; HL pasa a DE: BC bytes de HL a DE
	set 5,h		;eb1b   ; de los puntos a sus colores: 0x2000 mas alla
	ex af,af'			;eb1d   ; el color
	push af			;eb1e   ; guarda A y banderas mientras llama a llena_la_vram
	ld bc,00008h		;eb1f
	call llena_la_vram		;eb22   ; BC bytes con A desde HL
	pop af			;eb25   ; A y banderas otra vez, como en 0xEB1E
	ex af,af'			;eb26   ; recupera el A guardado
	pop bc			;eb27   ; BC otra vez, como en 0xEB07
	ei			;eb28   ; vuelven las interrupciones, y con ellas la musica
	ret			;eb29   ; fin de pinta_una_letra
escribe:		; El texto de DE en HL; lleva cuantas letras, su color y las letras
	ld a,(de)			;eb2a   ; lee el byte que toca: cuantas letras
	ld c,a			;eb2b   ; cuantas letras
	inc de			;eb2c   ; DE al byte siguiente: el color
	ex af,af'			;eb2d   ; guarda A en el otro juego: el color
	ld a,(de)			;eb2e   ; el color
	ex af,af'			;eb2f   ; recupera el A guardado: por debajo de 0x20 son huecos
	inc de			;eb30   ; DE al byte siguiente, que es el que toca
escribe_1:
	ld a,(de)			;eb31   ; lee el byte que toca: por debajo de 0x20 son huecos
	cp 020h		;eb32   ; por debajo de 0x20 son huecos
	jr c,deja_huecos		;eb34   ; es un hueco
	push hl			;eb36   ; guarda HL mientras llama a pinta_una_letra
	push de			;eb37   ; guarda DE mientras llama a pinta_una_letra
	call pinta_una_letra		;eb38   ; la A en HL, con el color de la otra A
	pop de			;eb3b   ; DE otra vez: una casilla a la derecha
	pop hl			;eb3c   ; HL otra vez: una casilla a la derecha
	ld a,008h		;eb3d   ; una casilla a la derecha
	add a,l			;eb3f   ; una casilla a la derecha + L
	ld l,a			;eb40
	ld a,h			;eb41   ; y con el acarreo
	adc a,000h		;eb42   ; A + 0, con el acarreo
	ld h,a			;eb44
escribe_2:
	inc de			;eb45   ; la siguiente
	dec c			;eb46   ; una menos
	jr nz,escribe_1		;eb47   ; no: atras, a 0xEB31: por debajo de 0x20 son huecos
	ret			;eb49   ; fin de escribe
deja_huecos:		; Los codigos por debajo de 0x20: tantas casillas
	push af			;eb4a   ; guarda A y banderas: hace falta para otra cosa (una casilla a la derecha)
	ld a,008h		;eb4b   ; una casilla a la derecha
	add a,l			;eb4d   ; una casilla a la derecha + L
	ld l,a			;eb4e
	pop af			;eb4f   ; A y banderas otra vez: un hueco menos
	dec a			;eb50
	jr nz,deja_huecos		;eb51   ; un hueco menos
	jr escribe_2		;eb53   ; atras, a 0xEB45: la siguiente
espera_una_tecla:		; Hasta que haya alguna
	call hay_alguna_tecla		;eb55   ; con NZ si la hay
	jr z,espera_una_tecla		;eb58   ; si: hasta que haya alguna
	ret			;eb5a   ; fin de espera_una_tecla
espera_que_suelten:		; Hasta que no haya ninguna
	call hay_alguna_tecla		;eb5b   ; con NZ si la hay
	jr nz,espera_que_suelten		;eb5e   ; no: hasta que no haya ninguna
	ret			;eb60   ; fin de espera_que_suelten
hay_alguna_tecla:		; Con NZ si la hay; mira las nueve primeras filas
	ld c,000h		;eb61   ; desde la fila 0
hay_alguna_tecla_1:
	in a,(0aah)		;eb63   ; el puerto que elige la fila
	and 0f0h		;eb65   ; los demas bits, como estaban
	add a,c			;eb67   ; con esta fila
	out (0aah),a		;eb68
	in a,(0a9h)		;eb6a
	cp 0ffh		;eb6c   ; 0xFF: ninguna de esa fila
	ret nz			;eb6e   ; sale de hay_alguna_tecla si no es igual (0xFF: ninguna de esa fila)
	inc c			;eb6f   ; la siguiente
	ld a,009h		;eb70   ; nueve filas
	cp c			;eb72   ; nueve filas, contra desde la fila 0
	ret z			;eb73   ; sale de hay_alguna_tecla si es igual (nueve filas)
	jr hay_alguna_tecla_1		;eb74   ; atras, a 0xEB63: el puerto que elige la fila
pausa:		; La tecla HOLD para el juego hasta que se toque otra
	ld ix,0cf3ah		;eb76   ; ESC, mientras no se cambie
	ld e,000h		;eb7a   ; solo la de la pausa
	ld b,001h		;eb7c   ; una tecla
	call lee_esas_teclas		;eb7e   ; B teclas de la lista IX, en los bits de E
	ld a,e			;eb81
	and 001h		;eb82   ; A: solo los bits de 1
	ret z			;eb84   ; sale de pausa si es cero
	call espera_que_suelten		;eb85   ; hasta que no haya ninguna
	jr espera_una_tecla		;eb88   ; hasta que haya alguna
se_acabo_la_partida:		; TRY AGAIN y al menu
	di			;eb8a   ; sin interrupciones mientras: 28 por 16 casillas en negro
	call borra_la_ventana		;eb8b   ; 28 por 16 casillas en negro
	ld hl,00658h		;eb8e
	ld de,0ebd1h		;eb91   ; YOUR SKELETON IS NOW PART OF THE COLD DEPTHS
	call escribe		;eb94   ; el texto de DE en HL
	ld hl,00848h		;eb97
	ld de,0ebddh		;eb9a
	call escribe		;eb9d   ; el texto de DE en HL
	ld hl,00a18h		;eba0
	ld de,0ebeeh		;eba3
	call escribe		;eba6   ; el texto de DE en HL
	ld hl,00c40h		;eba9
	ld de,0ec0ah		;ebac
	call escribe		;ebaf   ; el texto de DE en HL
	call espera_que_suelten		;ebb2   ; espera a que se suelte, y a la siguiente
	call espera_una_tecla		;ebb5   ; hasta que haya alguna
	jp vuelve_al_menu		;ebb8   ; tras perder la partida o llegar al barco, otra vez el menu
ha_llegado_al_barco:		; Dice la clave de la otra cara y vuelve al menu
	di			;ebbb   ; sin interrupciones mientras: 28 por 16 casillas en negro
	call borra_la_ventana		;ebbc   ; 28 por 16 casillas en negro
	ld hl,00968h		;ebbf
	ld de,0ec1dh		;ebc2   ; SUSIE
	call escribe		;ebc5   ; el texto de DE en HL
	call espera_que_suelten		;ebc8   ; hasta que no haya ninguna
	call espera_una_tecla		;ebcb   ; hasta que haya alguna
	jp vuelve_al_menu		;ebce   ; tras perder la partida o llegar al barco, otra vez el menu

; ----------------------------------------------------------------------
; DATOS textos_del_fracaso: YOUR SKELETON IS NOW PART OF THE COLD DEPTHS
;   0xebd1..0xec1d  (76 bytes)
DATA_textos_del_fracaso:
	defb 00ah,061h,020h,020h,020h,059h,04fh,055h,052h,020h,020h,020h,00fh,061h,053h,04bh	; ebd1  .a   YOUR   .aSK
	defb 045h,04ch,045h,054h,04fh,04eh,020h,049h,053h,020h,04eh,04fh,057h,01ah,061h,020h	; ebe1  ELETON IS NOW.a 
	defb 050h,041h,052h,054h,020h,04fh,046h,020h,054h,048h,045h,020h,043h,04fh,04ch,044h	; ebf1  PART OF THE COLD
	defb 020h,044h,045h,050h,054h,048h,053h,020h,020h,011h,061h,020h,020h,020h,054h,052h	; ec01   DEPTHS  .a   TR
	defb 059h,020h,041h,047h,041h,049h,04eh,020h,03eh,020h,020h,020h	; ec11  Y AGAIN >   

; ----------------------------------------------------------------------
; DATOS texto_de_la_clave: SUSIE
;   0xec1d..0xec24  (7 bytes)
DATA_texto_de_la_clave:
	defb 005h,0d1h,053h,055h,053h,049h,045h	; ec1d

; ======================================================================
; CODIGO 0xec24..0xed08  (228 bytes)
; ======================================================================


redefine_las_teclas:		; Fuego, arriba, abajo, izquierda, derecha y pausa
	call borra_la_ventana		;ec24   ; 28 por 16 casillas en negro
	call olvida_las_teclas		;ec27   ; ninguna usada
	ld hl,00448h		;ec2a
	ld de,0ed0fh		;ec2d   ; donde va el nombre de la tecla, en la pantalla
	call escribe		;ec30   ; el texto de DE en HL
	call pide_una_tecla		;ec33   ; que no este usada
	ld a,0e1h		;ec36
	ex af,af'			;ec38   ; guarda A en el otro juego: el codigo de la tecla
	ld a,(0ee78h)		;ec39   ; el codigo de la tecla
	ld hl,004a8h		;ec3c
	cp 024h		;ec3f   ; el codigo de la tecla: 0x24?
	push af			;ec41   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;ec42   ; si no es una letra ni una cifra
	pop af			;ec45   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_1		;ec46   ; si: adelante, a 0xEC4B: el texto de DE en HL
	call pinta_una_letra		;ec48   ; la A en HL, con el color de la otra A
redefine_las_teclas_1:
	ld hl,00648h		;ec4b
	ld de,0ed16h		;ec4e
	call escribe		;ec51   ; el texto de DE en HL
	call pide_una_tecla		;ec54   ; que no este usada
	ld a,0e1h		;ec57
	ex af,af'			;ec59   ; recupera el A guardado: el codigo de la tecla
	ld a,(0ee78h)		;ec5a   ; el codigo de la tecla
	ld hl,006a8h		;ec5d
	cp 024h		;ec60   ; el codigo de la tecla: 0x24?
	push af			;ec62   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;ec63   ; si no es una letra ni una cifra
	pop af			;ec66   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_2		;ec67   ; si: adelante, a 0xEC6C: el texto de DE en HL
	call pinta_una_letra		;ec69   ; la A en HL, con el color de la otra A
redefine_las_teclas_2:
	ld hl,00848h		;ec6c
	ld de,0ed1eh		;ec6f
	call escribe		;ec72   ; el texto de DE en HL
	call pide_una_tecla		;ec75   ; que no este usada
	ld a,0e1h		;ec78
	ex af,af'			;ec7a   ; guarda A en el otro juego: el codigo de la tecla
	ld a,(0ee78h)		;ec7b   ; el codigo de la tecla
	ld hl,008a8h		;ec7e
	cp 024h		;ec81   ; el codigo de la tecla: 0x24?
	push af			;ec83   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;ec84   ; si no es una letra ni una cifra
	pop af			;ec87   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_3		;ec88   ; si: adelante, a 0xEC8D: el texto de DE en HL
	call pinta_una_letra		;ec8a   ; la A en HL, con el color de la otra A
redefine_las_teclas_3:
	ld hl,00a48h		;ec8d
	ld de,0ed25h		;ec90
	call escribe		;ec93   ; el texto de DE en HL
	call pide_una_tecla		;ec96   ; que no este usada
	ld a,0e1h		;ec99
	ex af,af'			;ec9b   ; recupera el A guardado: el codigo de la tecla
	ld a,(0ee78h)		;ec9c   ; el codigo de la tecla
	ld hl,00aa8h		;ec9f
	cp 024h		;eca2   ; el codigo de la tecla: 0x24?
	push af			;eca4   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;eca5   ; si no es una letra ni una cifra
	pop af			;eca8   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_4		;eca9   ; si: adelante, a 0xECAE: el texto de DE en HL
	call pinta_una_letra		;ecab   ; la A en HL, con el color de la otra A
redefine_las_teclas_4:
	ld hl,00c48h		;ecae
	ld de,0ed30h		;ecb1
	call escribe		;ecb4   ; el texto de DE en HL
	call pide_una_tecla		;ecb7   ; que no este usada
	ld a,0e1h		;ecba
	ex af,af'			;ecbc   ; guarda A en el otro juego: el codigo de la tecla
	ld a,(0ee78h)		;ecbd   ; el codigo de la tecla
	ld hl,00ca8h		;ecc0
	cp 024h		;ecc3   ; el codigo de la tecla: 0x24?
	push af			;ecc5   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;ecc6   ; si no es una letra ni una cifra
	pop af			;ecc9   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_5		;ecca   ; si: adelante, a 0xECCF: HOLD, FIRE, UP, DOWN, LEFT y RIGHT
	call pinta_una_letra		;eccc   ; la A en HL, con el color de la otra A
redefine_las_teclas_5:
	ld hl,00e48h		;eccf
	ld de,0ed08h		;ecd2   ; HOLD, FIRE, UP, DOWN, LEFT y RIGHT
	call escribe		;ecd5   ; el texto de DE en HL
	call pide_una_tecla		;ecd8   ; que no este usada
	ld a,0e1h		;ecdb
	ex af,af'			;ecdd   ; recupera el A guardado: el codigo de la tecla
	ld a,(0ee78h)		;ecde   ; el codigo de la tecla
	ld hl,00ea8h		;ece1
	cp 024h		;ece4   ; el codigo de la tecla: 0x24?
	push af			;ece6   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;ece7   ; si no es una letra ni una cifra
	pop af			;ecea   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_6		;eceb   ; si: adelante, a 0xECF0: hasta que no haya ninguna
	call pinta_una_letra		;eced   ; la A en HL, con el color de la otra A
redefine_las_teclas_6:
	call espera_que_suelten		;ecf0   ; hasta que no haya ninguna
	jp espera_una_tecla		;ecf3   ; hasta que haya alguna
nombre_de_la_tecla:		; Si no es una letra ni una cifra
	ld d,000h		;ecf6   ; el nombre es una tira: longitud, color y letras
	push hl			;ecf8   ; guarda HL: el bucle lo gasta
	ld b,a			;ecf9
	ld hl,0ed5bh		;ecfa   ; las que no son letra ni cifra
nombre_de_la_tecla_1:
	ld e,(hl)			;ecfd   ; E, de las que no son letra ni cifra
	inc e			;ecfe   ; la longitud no cuenta los dos primeros bytes
	inc e			;ecff   ; las que no son letra ni cifra + 1
	add hl,de			;ed00   ; al nombre siguiente
	djnz nombre_de_la_tecla_1		;ed01   ; repite desde 0xECFD, B vueltas: la longitud no cuenta los dos primeros
	ex de,hl			;ed03   ; HL pasa a DE: las que no son letra ni cifra
	pop hl			;ed04   ; HL otra vez, como en 0xECF8
	jp escribe		;ed05   ; el texto de DE en HL

; ----------------------------------------------------------------------
; DATOS textos_de_las_teclas: HOLD, FIRE, UP, DOWN, LEFT y RIGHT
;   0xed08..0xed3a  (50 bytes)
DATA_textos_de_las_teclas:
	defb 005h,061h,048h,04fh,04ch,044h,020h,005h,061h,046h,049h,052h,045h,020h,006h,061h	; ed08  .aHOLD .aFIRE .a
	defb 055h,050h,020h,020h,020h,020h,005h,061h,044h,04fh,057h,04eh,020h,009h,061h,04ch	; ed18  UP    .aDOWN .aL
	defb 045h,046h,054h,020h,020h,020h,020h,020h,007h,061h,052h,049h,047h,048h,054h,020h	; ed28  EFT     .aRIGHT 
	defb 020h,007h	; ed38

; ----------------------------------------------------------------------
; DATOS nombres_del_spectrum: SPACE, S.SHIFT, C.SHIFT y ENTER: las teclas del
;   Spectrum; aqui nadie los lee
;   0xed3a..0xed5b  (33 bytes)
DATA_nombres_del_spectrum:
	defb 0e1h,053h,050h,041h,043h,045h,020h,020h,007h,0e1h,053h,02eh,053h,048h,049h,046h	; ed3a  .SPACE  ..S.SHIF
	defb 054h,007h,0e1h,043h,02eh,053h,048h,049h,046h,054h,005h,0e1h,045h,04eh,054h,045h	; ed4a  T..C.SHIFT..ENTE
	defb 052h	; ed5a

; ----------------------------------------------------------------------
; DATOS nombres_de_las_teclas: Las que no son letra ni cifra
;   0xed5b..0xeddc  (129 bytes)
DATA_nombres_de_las_teclas:
	defb 001h,001h,001h,005h,0e1h,053h,048h,049h,046h,054h,004h,0e1h,043h,054h,052h,04ch	; ed5b  .....SHIFT..CTRL
	defb 005h,0e1h,047h,052h,041h,050h,048h,004h,0e1h,043h,041h,050h,053h,001h,0e1h,020h	; ed6b  ..GRAPH..CAPS.. 
	defb 003h,0e1h,046h,020h,031h,003h,0e1h,046h,020h,032h,003h,0e1h,046h,020h,033h,003h	; ed7b  ..F 1..F 2..F 3.
	defb 0e1h,046h,020h,034h,003h,0e1h,046h,020h,035h,003h,0e1h,045h,053h,043h,003h,0e1h	; ed8b  .F 4..F 5..ESC..
	defb 054h,041h,042h,004h,0e1h,053h,054h,04fh,050h,002h,0e1h,042h,053h,006h,0e1h,053h	; ed9b  TAB..STOP..BS..S
	defb 045h,04ch,045h,043h,054h,005h,0e1h,045h,04eh,054h,045h,052h,007h,0e1h,053h,050h	; edab  ELECT..ENTER..SP
	defb 041h,043h,045h,020h,020h,004h,0e1h,048h,04fh,04dh,045h,003h,0e1h,049h,04eh,053h	; edbb  ACE  ..HOME..INS
	defb 003h,0e1h,044h,045h,04ch,001h,0e1h,021h,001h,0e1h,022h,001h,0e1h,023h,001h,0e1h	; edcb  ..DEL..!.."..#..
	defb 024h	; eddb

; ======================================================================
; CODIGO 0xeddc..0xee2e  (82 bytes)
; ======================================================================


olvida_las_teclas:		; Ninguna usada
	ld hl,0cf30h		;eddc   ; la primera de las teclas del mando
	ld (0ee76h),hl		;eddf   ; guarda donde se apunta la tecla siguiente
	ld hl,0ee2eh		;ede2   ; las 72 teclas
	ld b,048h		;ede5   ; 72 teclas
olvida_las_teclas_1:
	res 7,(hl)		;ede7   ; quita la marca de usada
	inc hl			;ede9   ; HL al byte siguiente de las 72 teclas
	djnz olvida_las_teclas_1		;edea   ; repite desde 0xEDE7, 72 vueltas: quita la marca de usada
	ret			;edec   ; fin de olvida_las_teclas
pide_una_tecla:		; Que no este usada
	ld hl,(0ee76h)		;eded   ; donde se apunta la tecla siguiente
	call espera_que_suelten		;edf0   ; hasta que no haya ninguna
pide_una_tecla_1:
	ld de,0f000h		;edf3   ; D, la fila; E, el numero de la tecla
pide_una_tecla_2:
	ld a,d			;edf6   ; D, la fila; E, el numero de la tecla, byte alto, a A
	out (0aah),a		;edf7
	in a,(0a9h)		;edf9
	ld b,008h		;edfb   ; ocho por fila
pide_una_tecla_3:
	rrca			;edfd   ; A: gira a la derecha
	jr nc,apunta_la_tecla		;edfe   ; un 0 es una tecla pulsada
	inc e			;ee00   ; la siguiente
	djnz pide_una_tecla_3		;ee01   ; repite desde 0xEDFD, 8 vueltas: un 0 es una tecla pulsada
	inc d			;ee03   ; la fila de abajo
	ld a,d			;ee04   ; D, la fila; E, el numero de la tecla, byte alto, a A
	cp 0f9h		;ee05   ; nueve filas
	jr nz,pide_una_tecla_2		;ee07   ; no: atras, a 0xEDF6: ocho por fila
	jr pide_una_tecla_1		;ee09   ; y vuelta a empezar
apunta_la_tecla:		; Su fila y su bit
	ld a,000h		;ee0b   ; el bit de esa tecla
	scf			;ee0d   ; acarreo: apunta_la_tecla dice que no
apunta_la_tecla_1:
	rra			;ee0e   ; lo lleva a su sitio
	djnz apunta_la_tecla_1		;ee0f   ; repite desde 0xEE0E, B vueltas: lo lleva a su sitio
	ld (hl),d			;ee11   ; la fila, tal como va al puerto
	inc hl			;ee12   ; HL al byte siguiente: y el bit
	ld (hl),a			;ee13   ; y el bit
	inc hl			;ee14   ; HL al byte siguiente, para la proxima
	push hl			;ee15   ; guarda HL: hace falta para otra cosa (las 72 teclas)
	ld d,000h		;ee16   ; D a cero: solo cuenta E
	ld hl,0ee2eh		;ee18   ; las 72 teclas
	add hl,de			;ee1b   ; las 72 teclas + DE
	ld a,(hl)			;ee1c   ; si esta usada, pide otra
	bit 7,a		;ee1d   ; bit 7 de las 72 teclas?
	jr z,apunta_la_tecla_2		;ee1f   ; no: adelante, a 0xEE24: el codigo de la tecla
	pop hl			;ee21   ; HL otra vez, como en 0xEE15
	jr pide_una_tecla		;ee22   ; que no este usada
apunta_la_tecla_2:
	ld (0ee78h),a		;ee24   ; guarda el codigo de la tecla
	set 7,(hl)		;ee27   ; ya esta usada
	pop hl			;ee29   ; saca HL, que se guardo antes de llegar aqui
	ld (0ee76h),hl		;ee2a   ; guarda donde se apunta la tecla siguiente
	ret			;ee2d   ; fin de apunta_la_tecla

; ----------------------------------------------------------------------
; DATOS teclado: Las 72 teclas; con el bit 7, ya usada
;   0xee2e..0xee76  (72 bytes)
DATA_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,05ch,07bh,07dh,03bh	; ee2e  0123456789-=\{};
	defb 03ah,020h,02ch,02eh,02fh,05eh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; ee3e  : ,./^ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; ee4e  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; ee5e  ................
	defb 011h,012h,013h,014h,015h,016h,017h,018h	; ee6e  ........

; ----------------------------------------------------------------------
; DATOS tecla_en_curso: Donde se apunta y su codigo
;   0xee76..0xee79  (3 bytes)
DATA_tecla_en_curso:
	defb 000h,000h,000h	; ee76

; ======================================================================
; CODIGO 0xee79..0xeee8  (111 bytes)
; ======================================================================


escribe_los_creditos:		; Trece trozos
	call borra_la_ventana		;ee79   ; 28 por 16 casillas en negro
	ld de,0eee8h		;ee7c   ; trece trozos
	ld hl,00318h		;ee7f
	call escribe		;ee82   ; el texto de DE en HL
	ld de,0eef9h		;ee85
	ld hl,00570h		;ee88
	call escribe		;ee8b   ; el texto de DE en HL
	ld de,0ef0ah		;ee8e
	ld hl,00718h		;ee91
	call escribe		;ee94   ; el texto de DE en HL
	ld de,0ef19h		;ee97
	ld hl,00970h		;ee9a
	call escribe		;ee9d   ; el texto de DE en HL
	ld de,0ef29h		;eea0
	ld hl,00b18h		;eea3
	call escribe		;eea6   ; el texto de DE en HL
	ld de,0ef36h		;eea9
	ld hl,00d70h		;eeac
	call escribe		;eeaf   ; el texto de DE en HL
	ld de,0ef41h		;eeb2
	ld hl,00f50h		;eeb5
	call escribe		;eeb8   ; el texto de DE en HL
	ld de,0ef47h		;eebb
	ld hl,01050h		;eebe
	call escribe		;eec1   ; el texto de DE en HL
	ld de,0ef59h		;eec4
	ld hl,01070h		;eec7
	call escribe		;eeca   ; el texto de DE en HL
	ld de,0ef4dh		;eecd
	ld hl,01160h		;eed0
	call escribe		;eed3   ; el texto de DE en HL
	ld de,0ef5ch		;eed6
	ld hl,01170h		;eed9
	call escribe		;eedc   ; el texto de DE en HL
	ld de,0ef51h		;eedf
	ld hl,01080h		;eee2
	jp escribe		;eee5   ; el texto de DE en HL

; ----------------------------------------------------------------------
; DATOS textos_de_los_creditos: Trece trozos
;   0xeee8..0xef5f  (119 bytes)
DATA_textos_de_los_creditos:
	defb 00fh,061h,050h,052h,04fh,047h,052h,041h,04dh,020h,042h,059h,03ah,020h,020h,020h	; eee8  .aPROGRAM BY:   
	defb 020h,00fh,0e1h,045h,04dh,049h,04ch,049h,04fh,020h,04dh,041h,052h,054h,049h,04eh	; eef8   ..EMILIO MARTIN
	defb 045h,05ah,00dh,061h,047h,052h,041h,050h,048h,049h,043h,053h,020h,042h,059h,03ah	; ef08  EZ.aGRAPHICS BY:
	defb 020h,00eh,0e1h,052h,049h,043h,041h,052h,044h,04fh,020h,043h,041h,04eh,043h,048h	; ef18   ..RICARDO CANCH
	defb 04fh,00bh,061h,04dh,055h,053h,049h,043h,020h,042h,059h,03ah,020h,020h,009h,0e1h	; ef28  O.aMUSIC BY:  ..
	defb 047h,04fh,04dh,049h,04eh,04fh,04ch,041h,053h,004h,051h,021h,022h,023h,024h,004h	; ef38  GOMINOLAS.Q!"#$.
	defb 0c1h,025h,026h,027h,028h,002h,061h,02ah,02bh,006h,0e1h,02fh,020h,031h,039h,038h	; ef48  .%&'(.a*+../ 198
	defb 038h,001h,0e1h,029h,001h,0e1h,02ch	; ef58

; ----------------------------------------------------------------------
; DATOS cuenta_del_menu: Lo que falta para los creditos
;   0xef5f..0xef61  (2 bytes)
DATA_cuenta_del_menu:
	defb 000h,000h	; ef5f

; ======================================================================
; CODIGO 0xef61..0xefe2  (129 bytes)
; ======================================================================


interrupcion_de_la_partida:		; Un sonido si lo hay, y la ventana si esta lista
	di			;ef61   ; sin interrupciones: va a usar la pila o el VDP
	push af			;ef62   ; guarda A y banderas mientras llama a manda_un_sonido y vuelca_la_ventana
	push ix		;ef63   ; guarda IX mientras llama a manda_un_sonido y vuelca_la_ventana
	push iy		;ef65   ; guarda IY mientras llama a manda_un_sonido y vuelca_la_ventana
	push hl			;ef67   ; guarda HL mientras llama a manda_un_sonido y vuelca_la_ventana
	push de			;ef68   ; guarda DE mientras llama a manda_un_sonido y vuelca_la_ventana
	push bc			;ef69   ; guarda BC mientras llama a manda_un_sonido y vuelca_la_ventana
	exx			;ef6a   ; cambia al otro juego de registros
	ex af,af'			;ef6b   ; guarda A en el otro juego
	push af			;ef6c   ; guarda A y banderas mientras llama a manda_un_sonido y vuelca_la_ventana
	push hl			;ef6d   ; guarda HL mientras llama a manda_un_sonido y vuelca_la_ventana
	push de			;ef6e   ; guarda DE mientras llama a manda_un_sonido y vuelca_la_ventana
	push bc			;ef6f   ; guarda BC mientras llama a manda_un_sonido y vuelca_la_ventana
	ld a,(0efe2h)		;ef70   ; un sonido pedido?
	cp 0ffh		;ef73   ; es 0xFF? (un sonido pedido)
	jr z,interrupcion_de_la_partida_1		;ef75   ; si: adelante, a 0xEF8B: la ventana esta lista para la pantalla
	add a,a			;ef77   ; dos bytes por sonido
	ld e,a			;ef78   ; el sonido que se pide + el sonido que se pide, a E
	ld d,000h		;ef79   ; D a cero: solo cuenta E
	ld hl,0efe4h		;ef7b   ; donde esta cada uno de los cinco
	add hl,de			;ef7e   ; donde esta cada uno de los cinco + DE
	ld e,(hl)			;ef7f   ; E, byte bajo de donde esta cada uno de los cinco
	inc hl			;ef80   ; HL al byte siguiente de donde esta cada uno de los cinco
	ld d,(hl)			;ef81   ; D, byte alto de donde esta cada uno de los cinco
	ex de,hl			;ef82   ; HL pasa a DE: donde esta cada uno de los cinco
	ld a,0ffh		;ef83   ; 0xFF: atendido
	ld (0efe2h),a		;ef85   ; guarda el sonido que se pide
	call manda_un_sonido		;ef88   ; parejas de registro y valor para el PSG
interrupcion_de_la_partida_1:
	ld a,(0efe3h)		;ef8b   ; la ventana esta lista para la pantalla
	and a			;ef8e   ; si el programa ha acabado de pintar
	jr z,interrupcion_de_la_partida_2		;ef8f   ; si: adelante, a 0xEF98
	call vuelca_la_ventana		;ef91   ; el bufer a la pantalla, 28 por 16 casillas
	xor a			;ef94   ; A a cero, para la ventana esta lista para la pantalla
	ld (0efe3h),a		;ef95   ; guarda la ventana esta lista para la pantalla
interrupcion_de_la_partida_2:
	pop bc			;ef98   ; BC otra vez, como en 0xEF6F
	pop de			;ef99   ; DE otra vez, como en 0xEF6E
	pop hl			;ef9a   ; HL otra vez, como en 0xEF6D
	pop af			;ef9b   ; A y banderas otra vez, como en 0xEF6C
	ex af,af'			;ef9c   ; recupera el A guardado
	exx			;ef9d   ; vuelve a los de antes
	pop bc			;ef9e   ; BC otra vez, como en 0xEF69
	pop de			;ef9f   ; DE otra vez: acepta la interrupcion
	pop hl			;efa0   ; HL otra vez: acepta la interrupcion
	pop iy		;efa1   ; IY otra vez: acepta la interrupcion
	pop ix		;efa3   ; IX otra vez: acepta la interrupcion
	in a,(099h)		;efa5   ; acepta la interrupcion
	ld a,0e2h		;efa7   ; el registro 1: pantalla encendida, con interrupciones
	out (099h),a		;efa9   ; al VDP
	ld a,081h		;efab
	out (099h),a		;efad   ; al VDP
	pop af			;efaf   ; A y banderas otra vez, como en 0xEF62
	ei			;efb0   ; vuelven las interrupciones, y con ellas la musica
	ret			;efb1   ; fin de interrupcion_de_la_partida
manda_un_sonido:		; Parejas de registro y valor para el PSG
	ld b,(hl)			;efb2   ; cuantas parejas
	inc hl			;efb3   ; HL al byte siguiente, que es el que toca
manda_un_sonido_1:
	push bc			;efb4   ; guarda BC: hace falta para otra cosa (elige el registro)
	ld a,(hl)			;efb5   ; lee el byte que toca
	inc hl			;efb6   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;efb7
	inc hl			;efb8   ; HL al byte siguiente, para la proxima
	out (0a0h),a		;efb9   ; elige el registro
	ld a,c			;efbb
	out (0a1h),a		;efbc   ; y su valor
	pop bc			;efbe   ; BC otra vez, como en 0xEFB4
	djnz manda_un_sonido_1		;efbf   ; repite desde 0xEFB4, B vueltas
	ret			;efc1   ; fin de manda_un_sonido
pon_la_interrupcion_del_menu:		; Y arranca la musica
	di			;efc2   ; sin interrupciones mientras: el codigo de jp
	ld a,0c3h		;efc3   ; el codigo de jp
	ld (00038h),a		;efc5   ; en 0x0038, donde salta la interrupcion
	ld hl,0f065h		;efc8   ; la rutina: la musica
	ld (00039h),hl		;efcb
	call arranca_la_musica		;efce   ; las tres voces
	ei			;efd1   ; vuelven las interrupciones, y con ellas la musica
	halt			;efd2   ; hasta que suene la primera nota
	ret			;efd3   ; fin de pon_la_interrupcion_del_menu
pon_la_interrupcion_de_la_partida:		; Un jp en 0x0038
	di			;efd4   ; sin interrupciones mientras: el codigo de jp
	ld a,0c3h		;efd5   ; el codigo de jp
	ld (00038h),a		;efd7
	ld hl,interrupcion_de_la_partida		;efda   ; la rutina: un sonido si lo hay, y la ventana si esta lista
	ld (00039h),hl		;efdd
	ei			;efe0   ; vuelven las interrupciones, y con ellas la musica
	ret			;efe1   ; fin de pon_la_interrupcion_de_la_partida

; ----------------------------------------------------------------------
; DATOS avisos_para_la_interrupcion: El sonido que se pide y si la ventana
;   esta lista
;   0xefe2..0xefe4  (2 bytes)
DATA_avisos_para_la_interrupcion:
	defb 0ffh,000h	; efe2

; ----------------------------------------------------------------------
; DATOS sonidos: Donde esta cada uno de los cinco
;   0xefe4..0xefee  (10 bytes)
DATA_sonidos:
	defb 019h,0f0h,0fdh,0efh,00ah,0f0h,0eeh,0efh,028h,0f0h	; efe4  ........(.

; ----------------------------------------------------------------------
; DATOS datos_de_los_sonidos: Cuantas parejas y, en cada una, el registro del
;   PSG y su valor
;   0xefee..0xf037  (73 bytes)
DATA_datos_de_los_sonidos:
	defb 007h,004h,000h,005h,00ah,00ah,010h,00bh,000h,00ch,032h,00dh,001h,007h,03bh,006h	; efee  ..........2...;.
	defb 006h,014h,009h,010h,00bh,0ffh,00ch,00fh,00dh,001h,007h,02fh,007h,004h,032h,005h	; effe  .........../..2.
	defb 002h,00ah,010h,00bh,032h,00ch,006h,00dh,001h,007h,03bh,007h,000h,000h,001h,001h	; f00e  ....2.....;.....
	defb 008h,010h,00bh,000h,00ch,008h,00dh,001h,007h,03eh,007h,002h,032h,003h,000h,009h	; f01e  .........>..2...
	defb 010h,00bh,000h,00ch,007h,00dh,001h,007h,03dh	; f02e  ........=

; ======================================================================
; CODIGO 0xf037..0xf49f  (1128 bytes)
; ======================================================================


arranca_la_musica:		; Las tres voces
	di			;f037   ; sin interrupciones mientras: la partitura, primera voz
	xor a			;f038   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,0f8e6h		;f039   ; la partitura, primera voz
	call prepara_la_voz		;f03c   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;f03f
	ld de,0f8f9h		;f040   ; la partitura, segunda voz
	call prepara_la_voz		;f043   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;f046
	ld de,0f912h		;f047   ; la partitura, tercera voz
	call prepara_la_voz		;f04a   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;f04d   ; fin de arranca_la_musica
calla_la_musica:		; Las tres voces
	di			;f04e   ; sin interrupciones mientras: cero: no hay partitura
	xor a			;f04f   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;f050   ; cero: no hay partitura
	push de			;f053   ; guarda DE mientras llama a prepara_la_voz
	call prepara_la_voz		;f054   ; borra la ficha de la voz A y le apunta la partitura DE
	pop de			;f057   ; DE otra vez: borra la ficha de la voz A y le apunta
	inc a			;f058
	push de			;f059   ; guarda DE mientras llama a prepara_la_voz
	call prepara_la_voz		;f05a   ; borra la ficha de la voz A y le apunta la partitura DE
	pop de			;f05d   ; DE otra vez: borra la ficha de la voz A y le apunta
	inc a			;f05e
	call prepara_la_voz		;f05f   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;f062   ; vuelven las interrupciones, y con ellas la musica
	halt			;f063
	ret			;f064   ; fin de calla_la_musica
interrupcion_del_menu:		; La musica
	di			;f065   ; sin interrupciones mientras: acepta la interrupcion
	push af			;f066   ; guarda A y banderas mientras llama a toca_la_musica
	in a,(099h)		;f067   ; acepta la interrupcion
	and a			;f069   ; el bit 7: es la del cuadro
	jp p,interrupcion_del_menu_1		;f06a   ; no es la del cuadro: se va sin tocar nada
	push bc			;f06d   ; guarda BC mientras llama a toca_la_musica
	push de			;f06e   ; guarda DE mientras llama a toca_la_musica
	push hl			;f06f   ; guarda HL mientras llama a toca_la_musica
	exx			;f070   ; cambia al otro juego de registros
	ex af,af'			;f071   ; guarda A en el otro juego
	push af			;f072   ; guarda A y banderas mientras llama a toca_la_musica
	push bc			;f073   ; guarda BC mientras llama a toca_la_musica
	push de			;f074   ; guarda DE mientras llama a toca_la_musica
	push hl			;f075   ; guarda HL mientras llama a toca_la_musica
	push ix		;f076   ; guarda IX mientras llama a toca_la_musica
	push iy		;f078   ; guarda IY mientras llama a toca_la_musica
	call toca_la_musica		;f07a   ; las tres voces, la envolvente del ruido y al PSG
	pop iy		;f07d   ; IY otra vez, como en 0xF078
	pop ix		;f07f   ; IX otra vez, como en 0xF076
	pop hl			;f081   ; HL otra vez, como en 0xF075
	pop de			;f082   ; DE otra vez, como en 0xF074
	pop bc			;f083   ; BC otra vez, como en 0xF073
	pop af			;f084   ; A y banderas otra vez, como en 0xF072
	exx			;f085   ; vuelve a los de antes
	ex af,af'			;f086   ; recupera el A guardado
	pop hl			;f087   ; HL otra vez, como en 0xF06F
	pop de			;f088   ; DE otra vez, como en 0xF06E
	pop bc			;f089   ; BC otra vez, como en 0xF06D
interrupcion_del_menu_1:
	pop af			;f08a   ; A y banderas otra vez, como en 0xF066
	ei			;f08b   ; vuelven las interrupciones, y con ellas la musica
	ret			;f08c   ; fin de interrupcion_del_menu
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;f08d   ; guarda A y banderas mientras llama a multiplica
	push de			;f08e   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;f08f
	call multiplica		;f092   ; HL = A por DE
	ld de,0f58ah		;f095   ; las fichas de las voces
	add hl,de			;f098   ; HL + las fichas de las voces
	push hl			;f099   ; guarda HL: el bucle lo gasta
	xor a			;f09a   ; A a cero, y sin acarreo
	ld b,02eh		;f09b   ; 46 vueltas
prepara_la_voz_1:
	ld (hl),a			;f09d   ; lo guarda donde apunta HL
	inc hl			;f09e   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_1		;f09f   ; repite desde 0xF09D, 46 vueltas
	pop hl			;f0a1   ; HL otra vez, como en 0xF099
	pop de			;f0a2   ; DE otra vez, como en 0xF08E
	ld (hl),e			;f0a3
	inc hl			;f0a4   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;f0a5
	inc hl			;f0a6   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;f0a7
	inc hl			;f0a8   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;f0a9
	pop af			;f0aa   ; A y banderas otra vez, como en 0xF08D
	ret			;f0ab   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;f0ac   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;f0ad
	xor a			;f0af   ; A a cero, y sin acarreo
	ld ix,0f58ah		;f0b0   ; las fichas de las voces
	ld de,0f57fh		;f0b4   ; la copia de los registros del PSG
	ld hl,0f587h		;f0b7   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;f0ba   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;f0bb   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;f0bc   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;f0bd   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (0f57dh),a		;f0be   ; guarda que voz es
	ld a,(ix+004h)		;f0c1   ; lo que queda de la nota
	or (ix+005h)		;f0c4   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;f0c7   ; no: un cuadro menos de esta nota
	xor a			;f0ca   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;f0cb   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;f0ce   ; por donde va la partitura
	ld b,(ix+003h)		;f0d1   ; por donde va, byte alto
	ld a,b			;f0d4   ; BC es cero? (por donde va, byte alto)
	or c			;f0d5   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;f0d6   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;f0d9
	cp 080h		;f0da   ; 0x80?
	jp c,es_una_nota		;f0dc   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;f0df   ; A - 0x80
	ld hl,0f55fh		;f0e1   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;f0e4   ; HL, la palabra A de la tabla HL
	jp (hl)			;f0e7   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;f0e8   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;f0e9   ; HL, donde se guarda
	pop af			;f0ec   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;f0ed
	ld hl,0f49fh		;f0ee   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;f0f1   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;f0f4   ; guarda el periodo
	ld (ix+00bh),h		;f0f7   ; guarda el periodo, byte alto
	inc bc			;f0fa   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;f0fb   ; si hay tono o ruido
	call mezcla_del_canal		;f0fe   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;f101   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;f104   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;f108   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;f10b   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;f10f   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;f113   ; guarda por donde va la partitura
	ld (ix+003h),b		;f116   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;f119   ; la duracion de las notas
	ld h,(ix+007h)		;f11c   ; la duracion, byte alto
	ld (ix+004h),l		;f11f   ; guarda lo que queda de la nota
	ld (ix+005h),h		;f122   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;f125   ; lo que queda de la nota
	ld h,(ix+005h)		;f128   ; lo que queda, byte alto
	dec hl			;f12b   ; HL, al byte de antes
	ld (ix+004h),l		;f12c   ; guarda lo que queda de la nota
	ld (ix+005h),h		;f12f   ; guarda lo que queda, byte alto
	push ix		;f132   ; IX pasa a IY
	pop iy		;f134   ; y ya esta en IY
	ld d,002h		;f136
	ld c,000h		;f138
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;f13a   ; espera del volumen
	or a			;f13d   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;f13e   ; si: adelante, a 0xF147: escalones de volumen que quedan
	dec a			;f140   ; espera del volumen - 1
	ld (iy+00ch),a		;f141   ; guarda espera del volumen
	inc c			;f144
	jr paso_de_volumen_3		;f145   ; adelante, a 0xF168: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;f147   ; escalones de volumen que quedan
	or a			;f14a   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;f14b   ; si: adelante, a 0xF163
	dec a			;f14d   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;f14e   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;f151   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;f154   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;f157   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;f15a   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;f15d   ; guarda espera del volumen
	inc c			;f160
	jr paso_de_volumen_3		;f161   ; adelante, a 0xF168: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;f163   ; IY al byte siguiente
	dec d			;f165
	jr nz,paso_de_volumen		;f166   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;f168
	or a			;f169   ; A es cero?
	jr nz,paso_de_volumen_4		;f16a   ; no: adelante, a 0xF173: espera del tono
	bit 0,(ix+02dh)		;f16c   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;f170   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;f173   ; IX pasa a IY
	pop iy		;f175   ; y ya esta en IY
	ld d,003h		;f177
	ld c,000h		;f179
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;f17b   ; espera del tono
	or a			;f17e   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;f17f   ; si: adelante, a 0xF188: escalones de tono que quedan
	dec a			;f181   ; espera del tono - 1
	ld (iy+010h),a		;f182   ; guarda espera del tono
	inc c			;f185
	jr paso_de_tono_5		;f186   ; adelante, a 0xF1D3: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;f188   ; escalones de tono que quedan
	or a			;f18b   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;f18c   ; si: adelante, a 0xF1CE
	dec a			;f18e   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;f18f   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;f192   ; lo que suma cada escalon de tono
	or a			;f195   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;f196   ; si el escalon es positivo, lo suma tal cual
	ld a,(iy+01dh)		;f199   ; lo que suma cada escalon de tono
	cpl			;f19c
	inc a			;f19d   ; lo que suma cada escalon de tono + 1
	ld e,a			;f19e   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;f19f   ; lo que suma la envolvente al periodo
	sub e			;f1a2   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;f1a3   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;f1a6   ; lo que suma al periodo, byte alto
	sbc a,000h		;f1a9   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;f1ab   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;f1ad   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;f1b0   ; adelante, a 0xF1C5: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;f1b2   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;f1b5   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;f1b8   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;f1bb   ; lo que suma al periodo, byte alto
	adc a,000h		;f1be   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;f1c0   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;f1c2   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;f1c5   ; cuadros por escalon de tono
	ld (iy+010h),a		;f1c8   ; guarda espera del tono
	inc c			;f1cb
	jr paso_de_tono_5		;f1cc   ; adelante, a 0xF1D3: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;f1ce   ; IY al byte siguiente
	dec d			;f1d0
	jr nz,paso_de_tono		;f1d1   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;f1d3
	or a			;f1d4   ; A es cero?
	jr nz,saca_la_voz		;f1d5   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;f1d7   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;f1db   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;f1de   ; BC otra vez: el volumen
	pop de			;f1df   ; DE otra vez: el volumen
	pop hl			;f1e0   ; HL otra vez: el volumen
	ld a,(ix+009h)		;f1e1   ; el volumen
	add a,(ix+02ah)		;f1e4   ; lo que suma la envolvente al volumen
	and 00fh		;f1e7   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;f1e9   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;f1ea   ; el periodo
	add a,(ix+02bh)		;f1ed   ; lo que suma la envolvente al periodo
	ld (de),a			;f1f0   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;f1f1   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;f1f2   ; el periodo, byte alto
	adc a,(ix+02ch)		;f1f5   ; lo que suma al periodo, byte alto
	ld (de),a			;f1f8   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;f1f9   ; DE al byte siguiente, para la proxima
	push de			;f1fa   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;f1fb   ; 46: para sumarlo
	add ix,de		;f1fe   ; IX, 46 mas: a lo que sigue
	pop de			;f200   ; DE otra vez, como en 0xF1FA
	pop af			;f201   ; A y banderas otra vez, como en 0xF0BA
	inc a			;f202
	inc hl			;f203   ; HL al byte siguiente, para la proxima
	dec b			;f204
	jp nz,una_voz		;f205   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,0f614h		;f208   ; las cuentas del ruido
	ld d,002h		;f20c
	ld c,000h		;f20e
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;f210   ; espera del ruido
	or a			;f213   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;f214   ; si: adelante, a 0xF21D: escalones del ruido que quedan
	dec a			;f216   ; espera del ruido - 1
	ld (iy+000h),a		;f217   ; guarda espera del ruido
	inc c			;f21a
	jr envolvente_del_ruido_3		;f21b   ; adelante, a 0xF23E: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;f21d   ; escalones del ruido que quedan
	or a			;f220   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;f221   ; si: adelante, a 0xF239
	dec a			;f223   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;f224   ; guarda escalones del ruido que quedan
	ld a,(0f620h)		;f227   ; lo que suma su envolvente
	add a,(iy+006h)		;f22a   ; lo que suma cada escalon de ruido
	ld (0f620h),a		;f22d   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;f230   ; cuadros por escalon de ruido
	ld (iy+000h),a		;f233   ; guarda espera del ruido
	inc c			;f236
	jr envolvente_del_ruido_3		;f237   ; adelante, a 0xF23E: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;f239   ; IY al byte siguiente
	dec d			;f23b
	jr nz,envolvente_del_ruido		;f23c   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;f23e
	or a			;f23f   ; A es cero?
	jr nz,envolvente_del_ruido_4		;f240   ; no: adelante, a 0xF24A: el ruido de base
	ld a,(0f61eh)		;f242   ; que envolventes se repiten
	bit 2,a		;f245   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;f247   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(0f61fh)		;f24a   ; el ruido de base
	ld e,a			;f24d   ; el ruido de base, a E
	ld a,(0f620h)		;f24e   ; lo que suma su envolvente
	add a,e			;f251   ; lo que suma su envolvente + el ruido de base
	ld (0f585h),a		;f252   ; guarda el periodo del ruido
	call manda_al_psg		;f255   ; los once primeros registros, de la copia al PSG
	pop af			;f258   ; A y banderas otra vez, como en 0xF0AC
	ret			;f259   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;f25a   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;f25c
arranca_el_volumen_1:
	ld a,(ix+020h)		;f25e   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;f261   ; guarda espera del volumen
	ld a,(ix+016h)		;f264   ; cuantos escalones de volumen
	ld (ix+00eh),a		;f267   ; guarda escalones de volumen que quedan
	inc ix		;f26a   ; IX al byte siguiente
	dec d			;f26c
	jr nz,arranca_el_volumen_1		;f26d   ; no: atras, a 0xF25E: cuadros por escalon de volumen
	pop ix		;f26f   ; IX otra vez, como en 0xF25A
	ret			;f271   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;f272
	push ix		;f274   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;f276   ; cuadros por escalon de tono
	ld (ix+010h),a		;f279   ; guarda espera del tono
	ld a,(ix+018h)		;f27c   ; cuantos escalones de tono
	ld (ix+013h),a		;f27f   ; guarda escalones de tono que quedan
	inc ix		;f282   ; IX al byte siguiente
	dec d			;f284
	jr nz,arranca_el_tono_1		;f285   ; no: atras, a 0xF276: cuadros por escalon de tono
	pop ix		;f287   ; IX otra vez, como en 0xF274
	ret			;f289   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;f28a
	push iy		;f28c   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,0f614h		;f28e   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;f292   ; cuadros por escalon de ruido
	ld (iy+000h),a		;f295   ; guarda espera del ruido
	ld a,(iy+004h)		;f298   ; cuantos escalones de ruido
	ld (iy+002h),a		;f29b   ; guarda escalones del ruido que quedan
	inc iy		;f29e   ; IY al byte siguiente
	dec d			;f2a0
	jr nz,arranca_el_ruido_1		;f2a1   ; no: atras, a 0xF292: cuadros por escalon de ruido
	pop iy		;f2a3   ; IY otra vez, como en 0xF28C
	ret			;f2a5   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;f2a6   ; BC, uno mas
	ld a,(bc)			;f2a7
	ld (ix+009h),a		;f2a8   ; guarda el volumen
	inc bc			;f2ab   ; BC, uno mas
	jp lee_la_partitura		;f2ac   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;f2af   ; BC, uno mas
	ld a,(bc)			;f2b0
	ld de,(0f57eh)		;f2b1   ; el tempo
	ld d,000h		;f2b5
	call multiplica		;f2b7   ; HL = A por DE
	ld (ix+006h),l		;f2ba   ; guarda la duracion de las notas
	ld (ix+007h),h		;f2bd   ; guarda la duracion, byte alto
	inc bc			;f2c0   ; BC, uno mas
	jp lee_la_partitura		;f2c1   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;f2c4   ; BC, uno mas
	ld a,(bc)			;f2c5
	and 009h		;f2c6   ; A: solo los bits de 9
	ld (ix+008h),a		;f2c8   ; guarda si hay tono o ruido
	inc bc			;f2cb   ; BC, uno mas
	jp lee_la_partitura		;f2cc   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;f2cf   ; IX pasa a HL
	pop hl			;f2d1   ; y ya esta en HL
	xor a			;f2d2   ; A a cero, y sin acarreo
	ld b,02eh		;f2d3   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;f2d5   ; lo guarda donde apunta HL
	inc hl			;f2d6   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;f2d7   ; repite desde 0xF2D5, 46 vueltas: que voz es
	ld a,(0f57dh)		;f2d9   ; que voz es
	ld hl,0f621h		;f2dc   ; que voz lleva el ruido
	xor (hl)			;f2df   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;f2e0   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,0f614h		;f2e3   ; las cuentas del ruido
	ld de,0f615h		;f2e6
	ld bc,0000ah		;f2e9   ; 10 bytes
	ld (hl),a			;f2ec   ; lo guarda en las cuentas del ruido
	ldir		;f2ed   ; copia las cuentas del ruido
	inc de			;f2ef   ; DE al byte siguiente, que es el que toca
	ld (de),a			;f2f0   ; lo guarda donde apunta DE
	jp saca_la_voz		;f2f1   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;f2f4   ; BC, uno mas
	ld a,(bc)			;f2f5
	push bc			;f2f6   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;f2f7
	call multiplica		;f2fa   ; HL = A por DE
	ld bc,00bb8h		;f2fd
	push hl			;f300   ; HL pasa a DE
	pop de			;f301   ; y ya esta en DE
	call divide		;f302   ; BC entre DE
	ld a,c			;f305
	ld (0f57eh),a		;f306   ; guarda el tempo
	pop bc			;f309   ; BC otra vez, como en 0xF2F6
	inc bc			;f30a   ; BC, uno mas
	jp lee_la_partitura		;f30b   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;f30e   ; BC, uno mas
	ld a,(bc)			;f30f
	push af			;f310   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;f311   ; A: solo los bits de 0x1F
	ld (0f61fh),a		;f313   ; guarda el ruido de base
	call arranca_el_ruido		;f316   ; carga las dos partes de la envolvente del ruido
	pop af			;f319   ; A y banderas otra vez: salta
	inc bc			;f31a   ; BC, uno mas
	or a			;f31b   ; sin acarreo
	jp m,lee_la_partitura		;f31c   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;f31f   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;f322   ; BC, uno mas
	jp deja_la_partitura		;f323   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;f326   ; el principio de la partitura
	ld b,(ix+001h)		;f329   ; el principio, byte alto
	ld (ix+002h),c		;f32c   ; guarda por donde va la partitura
	ld (ix+003h),b		;f32f   ; guarda por donde va, byte alto
	jp lee_la_partitura		;f332   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;f335   ; BC, uno mas
	ld a,(bc)			;f336
	inc bc			;f337   ; BC, uno mas
	ld de,00000h		;f338
orden_ligadura_1:
	push af			;f33b   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;f33c
	push de			;f33d   ; guarda DE mientras llama a multiplica
	ld de,(0f57eh)		;f33e   ; el tempo
	ld d,000h		;f342
	call multiplica		;f344   ; HL = A por DE
	pop de			;f347   ; DE otra vez, como en 0xF33D
	add hl,de			;f348   ; HL + DE
	ex de,hl			;f349   ; HL pasa a DE, y al reves
	inc bc			;f34a   ; BC, uno mas
	pop af			;f34b   ; A y banderas otra vez: la duracion de las notas
	dec a			;f34c
	jr nz,orden_ligadura_1		;f34d   ; no: atras, a 0xF33B: el tempo
	ld (ix+006h),l		;f34f   ; guarda la duracion de las notas
	ld (ix+007h),h		;f352   ; guarda la duracion, byte alto
	jp lee_la_partitura		;f355   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;f358   ; BC, uno mas
	ld a,(bc)			;f359
	ld e,a			;f35a
	or (ix+02dh)		;f35b   ; que envolventes dan vueltas
	ld (ix+02dh),a		;f35e   ; guarda que envolventes dan vueltas
	ld a,(0f61eh)		;f361   ; que envolventes se repiten
	or e			;f364   ; que envolventes se repiten, junto con E
	ld (0f61eh),a		;f365   ; guarda que envolventes se repiten
	inc bc			;f368   ; BC, uno mas
	jp lee_la_partitura		;f369   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;f36c   ; BC, uno mas
	res 0,(ix+02dh)		;f36d   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;f371   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;f375
	ld de,0000fh		;f376
	call multiplica		;f379   ; HL = A por DE
	ld de,0f62bh		;f37c   ; diez, de quince bytes
	add hl,de			;f37f   ; HL + diez, de quince bytes
	push ix		;f380   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;f382
orden_instrumento_1:
	ld a,(hl)			;f384   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;f385   ; guarda cuantos escalones de volumen
	inc hl			;f388   ; HL al byte siguiente, para la proxima
	inc ix		;f389   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;f38b
	jp nz,orden_instrumento_1		;f38c   ; no: atras, a 0xF384: cuantos escalones de volumen
	pop ix		;f38f   ; IX otra vez: espera del volumen, a cero
	inc bc			;f391   ; BC, uno mas
	ld (ix+00ch),000h		;f392   ; espera del volumen, a cero
	ld (ix+00dh),000h		;f396   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;f39a   ; espera del tono, a cero
	ld (ix+011h),000h		;f39e   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;f3a2   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;f3a6   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;f3aa   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;f3ae   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;f3b2   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;f3b5   ; BC, uno mas
	ld a,(0f61eh)		;f3b6   ; que envolventes se repiten
	res 2,a		;f3b9   ; quita el bit 2 de que envolventes se repiten
	ld (0f61eh),a		;f3bb   ; guarda que envolventes se repiten
	ld a,(bc)			;f3be
	ld de,00006h		;f3bf
	call multiplica		;f3c2   ; HL = A por DE
	ld de,0f6c1h		;f3c5   ; dos, de seis bytes
	add hl,de			;f3c8   ; HL + dos, de seis bytes
	ld iy,0f614h		;f3c9   ; las cuentas del ruido
	ld (iy+000h),000h		;f3cd   ; espera del ruido, a cero
	ld (iy+001h),000h		;f3d1   ; espera del ruido, parte 2, a cero
	ld d,006h		;f3d5
orden_instrumento_de_ruido_1:
	ld a,(hl)			;f3d7   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;f3d8   ; guarda cuantos escalones de ruido
	inc hl			;f3db   ; HL al byte siguiente, para la proxima
	inc iy		;f3dc   ; IY al byte siguiente
	dec d			;f3de
	jr nz,orden_instrumento_de_ruido_1		;f3df   ; no: atras, a 0xF3D7: cuantos escalones de ruido
	xor a			;f3e1   ; A a cero, para lo que suma su envolvente
	ld (0f620h),a		;f3e2   ; guarda lo que suma su envolvente
	inc bc			;f3e5   ; BC, uno mas
	ld a,(0f57dh)		;f3e6   ; que voz es
	ld (0f621h),a		;f3e9   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;f3ec   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;f3ef   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;f3f0
	ld e,a			;f3f1
	ld d,009h		;f3f2
	ld a,(0f57dh)		;f3f4   ; que voz es
mezcla_del_canal_1:
	dec a			;f3f7   ; que voz es - 1
	jp m,mezcla_del_canal_2		;f3f8   ; ya esta en el bit de esta voz
	scf			;f3fb   ; acarreo: mezcla_del_canal dice que no
	rl e		;f3fc   ; E: a la izquierda, con el acarreo
	sla d		;f3fe   ; D: x 2
	jr mezcla_del_canal_1		;f400   ; atras, a 0xF3F7: ya esta en el bit de esta voz
mezcla_del_canal_2:
	ld a,(0f586h)		;f402   ; la mezcla de los canales
	or d			;f405   ; la mezcla de los canales, junto con D
	and e			;f406   ; la mezcla de los canales, solo lo comun con E
	ld (0f586h),a		;f407   ; guarda la mezcla de los canales
	pop de			;f40a   ; DE otra vez, como en 0xF3EF
	ret			;f40b   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(0f57dh)		;f40c   ; que voz es
	inc bc			;f40f   ; BC, uno mas
	add a,a			;f410   ; x 2: que voz es
	ld l,a			;f411   ; que voz es + que voz es, a L
	ld h,000h		;f412
	ld a,(bc)			;f414
	inc bc			;f415   ; BC, uno mas
	ld de,0f622h		;f416   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;f419   ; HL + por donde seguir tras cada frase
	ld (hl),c			;f41a   ; guarda C en por donde seguir tras cada frase
	inc hl			;f41b   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;f41c   ; guarda B en por donde seguir tras cada frase
	ld hl,0f6cdh		;f41d   ; donde empieza cada una
	call elemento_de_la_tabla		;f420   ; HL, la palabra A de la tabla HL
	ld b,h			;f423
	ld c,l			;f424
	jp lee_la_partitura		;f425   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(0f57dh)		;f428   ; que voz es
	add a,a			;f42b   ; x 2: que voz es
	ld l,a			;f42c   ; que voz es + que voz es, a L
	ld h,000h		;f42d
	ld de,0f622h		;f42f   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;f432   ; HL + por donde seguir tras cada frase
	ld c,(hl)			;f433   ; C, byte bajo de la direccion leida
	inc hl			;f434   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;f435   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;f436   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;f439   ; BC, uno mas
	call transporte_de_la_voz		;f43a   ; HL, donde se guarda
	ld a,(bc)			;f43d
	inc bc			;f43e   ; BC, uno mas
	ld (hl),a			;f43f   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;f440   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(0f57dh)		;f443   ; que voz es
	ld l,a			;f446   ; que voz es, a L
	ld h,000h		;f447
	ld de,0f628h		;f449   ; 2520 menos, al sumarlo
	add hl,de			;f44c   ; HL + 2520 menos, al sumarlo
	ret			;f44d   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;f44e
	and a			;f451   ; mira si A es cero
	ret z			;f452   ; sale de multiplica si es cero
	push bc			;f453   ; guarda BC: el bucle lo gasta
	ld b,008h		;f454   ; 8 vueltas
multiplica_1:
	srl a		;f456   ; A: entre 2
	jr nc,multiplica_2		;f458   ; no: adelante, a 0xF45B
	add hl,de			;f45a   ; HL + DE
multiplica_2:
	sla e		;f45b   ; E: x 2
	rl d		;f45d   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;f45f   ; repite desde 0xF456, 8 vueltas
	pop bc			;f461   ; BC otra vez, como en 0xF453
	ret			;f462   ; fin de multiplica
divide:		; BC entre DE
	push af			;f463   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;f464
	ld a,b			;f467
	ld b,010h		;f468   ; 16 vueltas
divide_1:
	rl c		;f46a   ; C: a la izquierda, con el acarreo
	rla			;f46c   ; A: a la izquierda, con el acarreo
	adc hl,hl		;f46d   ; HL + HL
	sbc hl,de		;f46f   ; HL - DE
	jr nc,divide_2		;f471   ; no: adelante, a 0xF474
	add hl,de			;f473   ; HL + DE
divide_2:
	ccf			;f474   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;f475   ; repite desde 0xF46A, 16 vueltas
	rl c		;f477   ; C: a la izquierda, con el acarreo
	rla			;f479   ; A: a la izquierda, con el acarreo
	ld b,a			;f47a
	pop af			;f47b   ; A y banderas otra vez, como en 0xF463
	ret			;f47c   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;f47d   ; guarda A y banderas: hace falta para otra cosa (dos bytes por elemento)
	add a,a			;f47e   ; dos bytes por elemento
	add a,l			;f47f
	ld l,a			;f480
	jr nc,elemento_de_la_tabla_1		;f481   ; no: adelante, a 0xF484
	inc h			;f483
elemento_de_la_tabla_1:
	ld a,(hl)			;f484   ; lee el byte que toca
	inc hl			;f485   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;f486
	ld l,a			;f487
	pop af			;f488   ; A y banderas otra vez, como en 0xF47D
	ret			;f489   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,0f57fh		;f48a   ; la copia de los registros del PSG
	ld a,000h		;f48d
	ld d,00bh		;f48f
manda_al_psg_1:
	push af			;f491   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;f492   ; C, de la copia de los registros del PSG
	out (0a0h),a		;f493   ; elige el registro del PSG
	ld a,c			;f495   ; la copia de los registros del PSG, a A
	out (0a1h),a		;f496   ; su valor
	pop af			;f498   ; A y banderas otra vez, como en 0xF491
	inc a			;f499
	inc hl			;f49a   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;f49b
	jr nz,manda_al_psg_1		;f49c   ; no: atras, a 0xF491: elige el registro del PSG
	ret			;f49e   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0xf49f..0xf55f  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; f49f  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; f4af  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; f4bf  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; f4cf  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; f4df  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; f4ef  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; f4ff  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; f50f  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; f51f  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; f52f  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; f53f  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; f54f  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0xf55f..0xf57d  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 0a6h,0f2h,0c4h,0f2h,026h,0f3h,0afh,0f2h,022h,0f3h,0f4h,0f2h,035h,0f3h,06ch,0f3h	; f55f  ....&..."...5.l.
	defb 00eh,0f3h,0b5h,0f3h,058h,0f3h,0cfh,0f2h,00ch,0f4h,028h,0f4h,039h,0f4h	; f56f  ....X.....(.9.

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG, las tres fichas de 46 bytes y las cuentas del ruido
;   0xf57d..0xf622  (165 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f57d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f58d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f59d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f5ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f5bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f5cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f5dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f5ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f5fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f60d  ................
	defb 000h,000h,000h,000h,000h	; f61d

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_musica: Por donde seguir tras cada frase, y el
;   transporte de cada voz
;   0xf622..0xf62b  (9 bytes)
DATA_vueltas_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; f622  .........

; ----------------------------------------------------------------------
; DATOS instrumentos: Diez, de quince bytes
;   0xf62b..0xf6c1  (150 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; f62b  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,002h,000h,000h,000h,000h,006h,000h	; f63b  ................
	defb 01eh,000h,000h,0feh,000h,0e2h,000h,000h,001h,000h,001h,000h,000h,001h,001h,000h	; f64b  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; f65b  ................
	defb 000h,004h,0fch,002h,0feh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; f66b  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,007h,000h,001h,001h,000h,0ffh	; f67b  ................
	defb 000h,001h,0ffh,000h,002h,000h,001h,001h,000h,001h,001h,001h,001h,000h,002h,0fch	; f68b  ................
	defb 002h,0feh,000h,001h,001h,001h,001h,000h,008h,008h,001h,001h,000h,001h,0ffh,0fch	; f69b  ................
	defb 004h,000h,002h,002h,001h,001h,000h,001h,001h,000h,000h,000h,0feh,002h,000h,000h	; f6ab  ................
	defb 000h,001h,001h,000h,000h,000h	; f6bb

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Dos, de seis bytes
;   0xf6c1..0xf6cd  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,003h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; f6c1  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Donde empieza cada una; de la 6 a la 20, la misma
;   que la 0
;   0xf6cd..0xf6f7  (42 bytes)
DATA_frases_de_la_musica:
	defb 0f7h,0f6h,060h,0f7h,098h,0f7h,0b5h,0f7h,006h,0f8h,060h,0f8h,0f7h,0f6h,0f7h,0f6h	; f6cd  ..`.......`.....
	defb 0f7h,0f6h,0f7h,0f6h,0f7h,0f6h,0f7h,0f6h,0f7h,0f6h,0f7h,0f6h,0f7h,0f6h,0f7h,0f6h	; f6dd  ................
	defb 0f7h,0f6h,0f7h,0f6h,0f7h,0f6h,0f7h,0f6h,0f7h,0f6h	; f6ed  ..........

; ----------------------------------------------------------------------
; DATOS notas_de_las_frases: Seis frases
;   0xf6f7..0xf8e6  (495 bytes)
DATA_notas_de_las_frases:
	defb 087h,007h,081h,001h,08ah,003h,080h,00ch,083h,020h,024h,081h,009h,021h,081h,001h	; f6f7  ......... $..!..
	defb 023h,081h,009h,01fh,081h,001h,021h,081h,009h,01dh,081h,001h,01fh,081h,009h,01ch	; f707  #.....!.........
	defb 081h,001h,01dh,081h,009h,01ah,081h,001h,01ch,081h,009h,018h,081h,001h,01eh,081h	; f717  ................
	defb 009h,01ah,081h,001h,020h,081h,009h,01ah,081h,001h,024h,081h,009h,021h,081h,001h	; f727  .... .....$..!..
	defb 023h,081h,009h,01fh,081h,001h,021h,081h,009h,01dh,081h,001h,01fh,081h,009h,01ch	; f737  #.....!.........
	defb 081h,001h,01dh,081h,009h,01ah,081h,001h,01ch,081h,009h,018h,081h,001h,01ah,081h	; f747  ................
	defb 009h,01ch,081h,001h,021h,081h,001h,015h,08dh,087h,007h,081h,001h,08ah,003h,080h	; f757  ....!...........
	defb 00ch,083h,010h,084h,083h,020h,01ch,024h,01ch,023h,018h,021h,081h,009h,01ah,081h	; f767  ..... .$.#.!....
	defb 001h,01fh,015h,01dh,015h,01ch,015h,01eh,017h,020h,01ch,024h,01ch,023h,018h,021h	; f777  ......... .$.#.!
	defb 081h,009h,01ah,081h,001h,01fh,015h,01dh,015h,01ch,01eh,020h,01ch,083h,010h,009h	; f787  ........... ....
	defb 08dh,087h,008h,08ah,002h,080h,007h,081h,001h,083h,040h,08eh,00ch,021h,01fh,01dh	; f797  ..........@..!..
	defb 018h,01ah,015h,01ah,01ch,021h,01fh,01dh,018h,01ah,015h,01ch,015h,08dh,087h,006h	; f7a7  .....!..........
	defb 08ah,000h,080h,00eh,081h,001h,083h,010h,089h,000h,015h,015h,081h,009h,021h,081h	; f7b7  ..............!.
	defb 001h,015h,013h,013h,01fh,013h,011h,011h,01dh,011h,00ch,00ch,018h,00ch,00eh,00eh	; f7c7  ................
	defb 01ah,00eh,015h,015h,021h,015h,01ah,01ah,026h,01ah,01ch,01ch,028h,01ch,015h,015h	; f7d7  ....!...&...(...
	defb 021h,015h,013h,013h,01fh,013h,011h,011h,01dh,011h,00ch,00ch,018h,00ch,00eh,00eh	; f7e7  !...............
	defb 01ah,00eh,015h,015h,021h,015h,01ah,026h,01ch,028h,021h,01ch,015h,01ch,08dh,087h	; f7f7  ....!..&.(!.....
	defb 003h,080h,00bh,08ah,000h,081h,001h,083h,010h,021h,023h,024h,021h,023h,01fh,083h	; f807  .........!#$!#..
	defb 020h,01ch,083h,010h,01dh,01fh,021h,024h,01fh,01ch,083h,020h,018h,083h,010h,01dh	; f817   .....!$... ....
	defb 01ch,01ah,01dh,01ch,01ah,018h,015h,01ah,01ch,01dh,021h,020h,021h,023h,01ch,083h	; f827  ..........! !#..
	defb 010h,021h,023h,024h,021h,023h,01fh,083h,020h,01ch,083h,010h,01dh,01fh,021h,024h	; f837  .!#$!#.. .....!$
	defb 01fh,01ch,083h,020h,018h,083h,010h,01dh,01fh,021h,01ch,021h,024h,023h,021h,026h	; f847  ... .....!.!$#!&
	defb 029h,028h,026h,024h,023h,083h,020h,021h,08dh,087h,004h,08ah,002h,081h,001h,083h	; f857  )(&$#. !........
	defb 008h,024h,023h,083h,030h,021h,083h,008h,023h,021h,083h,030h,01fh,083h,008h,021h	; f867  .$#.0!..#!.0...!
	defb 01fh,083h,030h,01dh,083h,008h,01fh,01ch,083h,030h,018h,083h,008h,01dh,01ch,083h	; f877  ..0......0......
	defb 030h,01ah,083h,008h,01ch,018h,083h,030h,015h,083h,008h,01dh,01ch,083h,030h,01ah	; f887  0......0......0.
	defb 087h,003h,08ah,000h,081h,001h,083h,010h,01ch,020h,023h,026h,083h,010h,024h,083h	; f897  ......... #&..$.
	defb 008h,021h,023h,024h,023h,083h,010h,021h,083h,008h,023h,021h,01fh,021h,023h,01ch	; f8a7  .!#$#..!..#!.!#.
	defb 01dh,01fh,083h,010h,021h,083h,008h,01dh,01fh,021h,024h,023h,021h,01fh,018h,01ch	; f8b7  ....!....!$#!...
	defb 01fh,024h,028h,026h,024h,083h,010h,01dh,083h,008h,01ah,01ch,01dh,021h,020h,023h	; f8c7  .$(&$........! #
	defb 083h,010h,021h,01ch,024h,021h,026h,029h,028h,026h,024h,023h,021h,015h,08dh	; f8d7  ..!.$!&)(&$#!..

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0xf8e6..0xf8f9  (19 bytes)
DATA_musica_voz_1:
	defb 085h,064h,08eh,018h,08ch,000h,08ch,000h,08ch,000h,08ch,000h,08ch,000h,08eh,00ch	; f8e6  .d..............
	defb 08ch,002h,082h	; f8f6

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0xf8f9..0xf912  (25 bytes)
DATA_musica_voz_2:
	defb 085h,064h,08eh,000h,083h,080h,084h,084h,084h,084h,084h,084h,084h,084h,08ch,002h	; f8f9  .d..............
	defb 08ch,003h,08ch,003h,08ch,003h,08ch,003h,082h	; f909  .........

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La partitura, tercera voz
;   0xf912..0xf927  (21 bytes)
DATA_musica_voz_3:
	defb 085h,064h,08eh,018h,083h,010h,08ch,001h,08ch,001h,08ch,001h,08ch,004h,08ch,005h	; f912  .d..............
	defb 08eh,024h,08ch,005h,082h	; f922

; ----------------------------------------------------------------------
; DATOS suelto_F927: Un byte que nadie usa
;   0xf927..0xf928  (1 bytes)
DATA_suelto_F927:
	defb 038h	; f927
