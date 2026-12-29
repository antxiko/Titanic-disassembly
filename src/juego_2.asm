; ==========================================================================
; TITANIC - MSX (Topo Soft) - el barco: el programa de la cara B
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0cd42


; ======================================================================
; CODIGO 0xcd42..0xcf46  (516 bytes)
; ======================================================================


programa:		; Pinta el marco y pide la clave
	di			;cd42   ; las interrupciones de la BIOS ya no sirven
	ld sp,061a7h		;cd43   ; la pila, por debajo de los datos
	call 08f80h		;cd46   ; pinta el marco de la escafandra, que solo esta en memoria al empezar
	call pon_la_interrupcion_de_la_partida		;cd49   ; un jp en 0x0038
	jp pide_la_clave		;cd4c   ; tres intentos
vuelve_al_menu:		; Tras acertar la clave, perder la partida o acabarla
	ld sp,061a7h		;cd4f   ; la pila otra vez arriba: aqui se llega con saltos desde cualquier sitio
	call pon_la_interrupcion_del_menu		;cd52   ; Y arranca la musica
	call menu		;cd55   ; teclado, palanca, redefinir o jugar
	call calla_la_musica		;cd58   ; las tres voces
	call pon_la_interrupcion_de_la_partida		;cd5b   ; un jp en 0x0038
	call quita_el_explosivo_del_marcador		;cd5e   ; lo pinta de negro sobre negro
	call cierra_las_puertas		;cd61   ; vuelve a poner las tres como al principio
	call pon_las_vidas		;cd64   ; tres en reserva
empieza_una_vida:		; Oxigeno y arpones llenos, y todos los objetos en su sitio
	call llena_el_oxigeno		;cd67   ; el reloj, al principio
	call llena_los_arpones		;cd6a   ; los once
	call pon_todo_en_su_sitio		;cd6d   ; copia el estado del principio, 864 bytes, y la vista sobre la escalera
vuelta_principal:		; Mover la vista, pintar el fondo, los bichos y el buzo, y esperar a la interrupcion
	ei			;cd70   ; vuelven las interrupciones, y con ellas la musica
	call mira_el_truco		;cd71   ; con 2, 3, 5 y 8 a la vez, las vidas dejan de gastarse
	call mueve_la_vista		;cd74   ; de casilla en casilla, mientras quede algo pendiente
	call pon_al_dia_el_marcador		;cd77   ; vidas, arpones, el explosivo y oxigeno
	call pinta_el_fondo		;cd7a   ; cinco filas de ocho piezas del mapa, los puntos y los colores
	call pinta_lo_que_se_recoge		;cd7d   ; botellas, cajas de arpones, el interruptor, el explosivo y la caja fuerte
	call mueve_a_los_bichos		;cd80   ; las dos clases que persiguen y las dos que dan vueltas
	call mueve_las_plantas		;cd83   ; dos clases que no se mueven del sitio
	call mueve_al_buzo		;cd86   ; segun lo que se pulse, si no esta girando
	call mueve_el_arpon		;cd89   ; dos casillas por vuelta, hasta la pared o el canto de la ventana
	call el_arpon_contra_los_bichos		;cd8c   ; si le da a alguno, lo revienta
	call mira_lo_que_toca_el_buzo		;cd8f   ; la caja fuerte, la camara frigorifica, lo que se recoge y los bichos
	ld a,001h		;cd92   ; 1, para la ventana esta lista para la pantalla
	ld (0f2c7h),a		;cd94   ; guarda la ventana esta lista para la pantalla
	ei			;cd97   ; vuelven las interrupciones, y con ellas la musica
	halt			;cd98   ; espera a que la interrupcion haya copiado la ventana
	call pausa		;cd99   ; la tecla HOLD para el juego hasta que se toque otra
	ld a,(0cf99h)		;cd9c   ; una vuelta si y otra no, para los parpadeos
	xor 001h		;cd9f   ; otra vuelta par o impar: asi parpadea lo que se recoge
	ld (0cf99h),a		;cda1   ; guarda una vuelta si y otra no, para los parpadeos
	jp vuelta_principal		;cda4   ; mover la vista, pintar el fondo, los bichos y el buzo, y esperar a la interrupcion
mueve_la_vista:		; De casilla en casilla, mientras quede algo pendiente
	ld a,(0cf83h)		;cda7   ; lo que falta por mover la vista a lo ancho
	and a			;cdaa   ; es cero? (lo que falta por mover la vista a lo ancho)
	jr z,mueve_la_vista_a_lo_alto		;cdab   ; si: de casilla en casilla, mientras quede algo pendiente
	jp m,mueve_la_vista_1		;cdad   ; si es negativo, hacia la izquierda
	ld a,(0cf85h)		;cdb0   ; la columna del mapa que se ve a la izquierda
	cp 0e0h		;cdb3   ; 0xE0 y 28 que se ven: 252 casillas, el ancho del mapa
	jr nc,mueve_la_vista_a_lo_alto		;cdb5   ; no: de casilla en casilla, mientras quede algo pendiente
	inc a			;cdb7   ; la columna del mapa que se ve a la izquierda + 1
	ld (0cf85h),a		;cdb8   ; guarda la columna del mapa que se ve a la izquierda
	ld a,(0cf83h)		;cdbb   ; lo que falta por mover la vista a lo ancho
	dec a			;cdbe   ; lo que falta por mover la vista a lo ancho - 1
	ld (0cf83h),a		;cdbf   ; guarda lo que falta por mover la vista a lo ancho
	jr mueve_la_vista_a_lo_alto		;cdc2   ; de casilla en casilla, mientras quede algo pendiente
mueve_la_vista_1:
	ld a,(0cf85h)		;cdc4   ; la columna del mapa que se ve a la izquierda
	and a			;cdc7   ; es cero? (la columna del mapa que se ve a la izquierda)
	jr z,mueve_la_vista_a_lo_alto		;cdc8   ; si: de casilla en casilla, mientras quede algo pendiente
	dec a			;cdca   ; una casilla a la izquierda
	ld (0cf85h),a		;cdcb   ; guarda la columna del mapa que se ve a la izquierda
	ld a,(0cf83h)		;cdce   ; lo que falta por mover la vista a lo ancho
	inc a			;cdd1   ; lo que falta por mover la vista a lo ancho + 1
	ld (0cf83h),a		;cdd2   ; guarda lo que falta por mover la vista a lo ancho
mueve_la_vista_a_lo_alto:		; De casilla en casilla, mientras quede algo pendiente
	ld a,(0cf84h)		;cdd5   ; lo que falta por mover la vista a lo alto
	and a			;cdd8   ; es cero? (lo que falta por mover la vista a lo alto)
	ret z			;cdd9   ; sale de mueve_la_vista_a_lo_alto si es cero: lo que falta por mover la vista a lo alto
	jp m,mueve_la_vista_a_lo_alto_1		;cdda   ; si es negativo, hacia arriba
	ld a,(0cf86h)		;cddd   ; la fila del mapa que se ve arriba
	cp 050h		;cde0   ; 0x50 y 16 que se ven: 96 casillas, el alto del mapa
	ret nc			;cde2   ; sale de mueve_la_vista_a_lo_alto si es mayor o igual (0x50 y 16 que se ven)
	inc a			;cde3   ; la fila del mapa que se ve arriba + 1
	ld (0cf86h),a		;cde4   ; guarda la fila del mapa que se ve arriba
	ld a,(0cf84h)		;cde7   ; lo que falta por mover la vista a lo alto
	dec a			;cdea   ; lo que falta por mover la vista a lo alto - 1
	ld (0cf84h),a		;cdeb   ; guarda lo que falta por mover la vista a lo alto
	ret			;cdee   ; fin de mueve_la_vista_a_lo_alto
mueve_la_vista_a_lo_alto_1:
	ld a,(0cf86h)		;cdef   ; la fila del mapa que se ve arriba
	and a			;cdf2   ; es cero? (la fila del mapa que se ve arriba)
	ret z			;cdf3   ; sale de mueve_la_vista_a_lo_alto si es cero: la fila del mapa que se ve arriba
	dec a			;cdf4   ; una casilla mas arriba
	ld (0cf86h),a		;cdf5   ; guarda la fila del mapa que se ve arriba
	ld a,(0cf84h)		;cdf8   ; lo que falta por mover la vista a lo alto
	inc a			;cdfb   ; lo que falta por mover la vista a lo alto + 1
	ld (0cf84h),a		;cdfc   ; guarda lo que falta por mover la vista a lo alto
	ret			;cdff   ; fin de mueve_la_vista_a_lo_alto
pinta_el_fondo:		; Cinco filas de ocho piezas del mapa, los puntos y los colores
	call sitio_en_el_mapa		;ce00   ; la pieza de arriba a la izquierda
	ld de,08f80h		;ce03   ; el bufer de los puntos
	exx			;ce06   ; cambia al otro juego de registros: el bufer de los colores
	ld de,0a380h		;ce07   ; el bufer de los colores
	exx			;ce0a   ; vuelve a los de antes: cinco filas de piezas
	ld b,005h		;ce0b   ; cinco filas de piezas: una mas de las que se ven, para poder correrlo
una_fila_de_piezas:		; Ocho piezas de 32 por 32 puntos
	push bc			;ce0d   ; guarda BC mientras llama a dibujo_de_la_pieza y copia_los_puntos
	exx			;ce0e   ; cambia al otro juego de registros: ocho por fila, tambien una de mas
	push de			;ce0f   ; guarda DE mientras llama a dibujo_de_la_pieza y copia_los_puntos
	exx			;ce10   ; vuelve a los de antes: ocho por fila, tambien una de mas
	push de			;ce11   ; guarda DE mientras llama a dibujo_de_la_pieza y copia_los_puntos
	ld b,008h		;ce12   ; ocho por fila, tambien una de mas
una_pieza:		; Con el bit 7 del mapa va del reves, de arriba abajo
	push bc			;ce14   ; guarda BC mientras llama a dibujo_de_la_pieza y copia_los_puntos
	push de			;ce15   ; guarda DE mientras llama a dibujo_de_la_pieza y copia_los_puntos
	exx			;ce16   ; cambia al otro juego de registros: la pieza del mapa que toca
	push de			;ce17   ; guarda DE mientras llama a dibujo_de_la_pieza y copia_los_puntos
	exx			;ce18   ; vuelve a los de antes: la pieza del mapa que toca
	ld hl,(0cf87h)		;ce19   ; la pieza del mapa que toca
	bit 7,(hl)		;ce1c   ; el bit 7 es que va del reves
	jr nz,una_pieza_1		;ce1e   ; no: adelante, a 0xCE2F: HL = 0x6590 mas 144 por la pieza
	call dibujo_de_la_pieza		;ce20   ; HL = 0x6590 mas 144 por la pieza
	call copia_los_puntos		;ce23   ; 32 lineas de cuatro bytes
	exx			;ce26   ; cambia al otro juego de registros: los 16 que van detras de sus puntos
	call colores_de_la_pieza		;ce27   ; los 16 que van detras de sus puntos
	call copia_los_colores		;ce2a   ; cuatro filas de cuatro casillas
	jr una_pieza_2		;ce2d   ; adelante, a 0xCE3C: la pieza del mapa que toca
una_pieza_1:
	call dibujo_de_la_pieza		;ce2f   ; HL = 0x6590 mas 144 por la pieza
	call copia_los_puntos_del_reves		;ce32   ; empieza por abajo y cambia en el codigo lo que se suma a cada linea
	exx			;ce35   ; vuelve a los de antes: los 16 que van detras de sus puntos
	call colores_de_la_pieza		;ce36   ; los 16 que van detras de sus puntos
	call copia_los_colores_del_reves		;ce39   ; empieza por abajo y cambia en el codigo lo que se suma a cada fila
una_pieza_2:
	ld hl,(0cf87h)		;ce3c   ; la pieza del mapa que toca
	inc hl			;ce3f   ; HL al byte siguiente de la pieza del mapa que toca
	ld (0cf87h),hl		;ce40   ; guarda la pieza del mapa que toca
	pop de			;ce43   ; DE otra vez: cuatro casillas mas alla, los colores
	inc de			;ce44   ; cuatro casillas mas alla, los colores
	inc de			;ce45   ; DE al byte siguiente, para la proxima
	inc de			;ce46   ; DE al byte siguiente, para la proxima
	inc de			;ce47   ; DE al byte siguiente, para la proxima
	exx			;ce48   ; cambia al otro juego de registros: cuatro casillas mas alla, los puntos
	pop de			;ce49   ; DE otra vez: cuatro casillas mas alla, los puntos
	inc de			;ce4a   ; cuatro casillas mas alla, los puntos
	inc de			;ce4b   ; DE al byte siguiente, para la proxima
	inc de			;ce4c   ; DE al byte siguiente, para la proxima
	inc de			;ce4d   ; DE al byte siguiente, para la proxima
	pop bc			;ce4e   ; BC otra vez: la pieza del mapa que toca
	djnz una_pieza		;ce4f   ; repite desde 0xCE14, 8 vueltas
	ld hl,(0cf87h)		;ce51   ; la pieza del mapa que toca
	ld bc,00037h		;ce54   ; 55 y las 8 pintadas: una fila del mapa, 63
	add hl,bc			;ce57   ; la pieza del mapa que toca + 55 y las 8 pintadas
	ld (0cf87h),hl		;ce58   ; guarda la pieza del mapa que toca
	pop de			;ce5b   ; la fila de piezas siguiente
	inc d			;ce5c   ; 32 lineas mas abajo
	inc d			;ce5d   ; cada linea del bufer son 32 bytes
	inc d			;ce5e   ; 1.024 bytes en total
	inc d			;ce5f
	exx			;ce60   ; vuelve a los de antes: cuatro filas de colores
	pop de			;ce61   ; DE otra vez: cuatro filas de colores
	ld hl,00080h		;ce62   ; cuatro filas de colores
	add hl,de			;ce65   ; cuatro filas de colores + DE
	ex de,hl			;ce66   ; HL pasa a DE: cuatro filas de colores
	exx			;ce67   ; cambia al otro juego de registros
	pop bc			;ce68   ; BC otra vez, como en 0xCE0D
	djnz una_fila_de_piezas		;ce69   ; repite desde 0xCE0D, 5 vueltas
	ret			;ce6b   ; fin de una_pieza
copia_los_puntos:		; 32 lineas de cuatro bytes
	ld a,020h		;ce6c   ; 32 lineas
copia_los_puntos_1:
	ldi		;ce6e   ; copia un byte
	ldi		;ce70   ; copia un byte
	ldi		;ce72   ; copia un byte
	ldi		;ce74   ; copia un byte
	ex de,hl			;ce76   ; HL pasa a DE, y al reves
	ld bc,0001ch		;ce77   ; 32 bytes por linea, menos los cuatro copiados
	add hl,bc			;ce7a   ; HL + 32 bytes por linea
	ex de,hl			;ce7b   ; HL pasa a DE: 32 bytes por linea, menos los cuatro copiados
	dec a			;ce7c   ; una linea menos
	jp nz,copia_los_puntos_1		;ce7d   ; no: atras, a 0xCE6E
	ret			;ce80   ; fin de copia_los_puntos
copia_los_puntos_del_reves:		; Empieza por abajo y cambia en el codigo lo que se suma a cada linea
	ld bc,003e0h		;ce81   ; 31 lineas mas abajo: a la ultima
	ex de,hl			;ce84   ; HL pasa a DE: 31 lineas mas abajo: a la ultima
	add hl,bc			;ce85   ; HL + 31 lineas mas abajo: a la ultima
	ex de,hl			;ce86   ; HL pasa a DE, y al reves
	ld a,0dch		;ce87   ; desde ahi, 32 bytes hacia atras cada vez: -36
	ld (0ce78h),a		;ce89   ; guarda lo que se suma a cada linea de puntos
	ld a,0ffh		;ce8c   ; 0xFF, para lo que se suma, byte alto
	ld (0ce79h),a		;ce8e   ; guarda lo que se suma, byte alto
	call copia_los_puntos		;ce91   ; 32 lineas de cuatro bytes
	ld a,01ch		;ce94   ; y lo deja como estaba, 28
	ld (0ce78h),a		;ce96   ; guarda lo que se suma a cada linea de puntos
	xor a			;ce99   ; A a cero, para lo que se suma, byte alto
	ld (0ce79h),a		;ce9a   ; guarda lo que se suma, byte alto
	ret			;ce9d   ; fin de copia_los_puntos_del_reves
copia_los_colores:		; Cuatro filas de cuatro casillas
	ld a,004h		;ce9e   ; cuatro filas de casillas
copia_los_colores_1:
	ldi		;cea0   ; copia un byte
	ldi		;cea2   ; copia un byte
	ldi		;cea4   ; copia un byte
	ldi		;cea6   ; copia un byte
	ex de,hl			;cea8   ; HL pasa a DE, y al reves
	ld bc,0001ch		;cea9   ; 32 casillas por fila, menos las cuatro copiadas
	add hl,bc			;ceac   ; HL + 32 casillas por fila
	ex de,hl			;cead   ; HL pasa a DE: 32 casillas por fila
	dec a			;ceae   ; una fila menos
	jp nz,copia_los_colores_1		;ceaf   ; no: atras, a 0xCEA0
	ret			;ceb2   ; fin de copia_los_colores
copia_los_colores_del_reves:		; Empieza por abajo y cambia en el codigo lo que se suma a cada fila
	ld bc,00060h		;ceb3   ; tres filas mas abajo: a la ultima
	ex de,hl			;ceb6   ; HL pasa a DE: tres filas mas abajo: a la ultima
	add hl,bc			;ceb7   ; HL + tres filas mas abajo: a la ultima
	ex de,hl			;ceb8   ; HL pasa a DE, y al reves
	ld a,0dch		;ceb9   ; desde ahi, hacia atras: -36
	ld (0ceaah),a		;cebb   ; guarda lo que se suma a cada fila de colores
	ld a,0ffh		;cebe   ; 0xFF, para lo que se suma, byte alto
	ld (0ceabh),a		;cec0   ; guarda lo que se suma, byte alto
	call copia_los_colores		;cec3   ; cuatro filas de cuatro casillas
	ld a,01ch		;cec6   ; y lo deja como estaba, 28
	ld (0ceaah),a		;cec8   ; guarda lo que se suma a cada fila de colores
	xor a			;cecb   ; A a cero, para lo que se suma, byte alto
	ld (0ceabh),a		;cecc   ; guarda lo que se suma, byte alto
	ret			;cecf   ; fin de copia_los_colores_del_reves
dibujo_de_la_pieza:		; HL = 0x6590 mas 144 por la pieza
	push de			;ced0   ; guarda DE: hace falta para otra cosa (la pieza del mapa que toca)
	ld hl,(0cf87h)		;ced1   ; la pieza del mapa que toca
	ld a,(hl)			;ced4   ; lee la pieza del mapa que toca
	and 07fh		;ced5   ; el bit 7 no cuenta
	ld l,a			;ced7   ; la pieza del mapa que toca, a L
	ld h,000h		;ced8   ; H a cero, para multiplicar solo L
	add hl,hl			;ceda   ; x 16: el bit 7 no cuenta
	add hl,hl			;cedb   ; x 16: el bit 7 no cuenta
	add hl,hl			;cedc   ; x 16: el bit 7 no cuenta
	add hl,hl			;cedd   ; por 16
	ld e,l			;cede   ; la pieza del mapa que toca, a E
	ld d,h			;cedf   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;cee0   ; x 8: por 16
	add hl,hl			;cee1   ; x 8: por 16
	add hl,hl			;cee2   ; por 128
	add hl,de			;cee3   ; por 144: 128 de puntos y 16 de colores
	ld de,06590h		;cee4   ; donde empiezan las piezas
	add hl,de			;cee7   ; HL + donde empiezan las piezas
	pop de			;cee8   ; DE otra vez, como en 0xCED0
	ret			;cee9   ; fin de dibujo_de_la_pieza
colores_de_la_pieza:		; Los 16 que van detras de sus puntos
	call dibujo_de_la_pieza		;ceea   ; HL = 0x6590 mas 144 por la pieza
	push de			;ceed   ; guarda DE: hace falta para otra cosa (detras de los 128 bytes de puntos)
	ld de,00080h		;ceee   ; detras de los 128 bytes de puntos
	add hl,de			;cef1   ; HL + detras de los 128 bytes de puntos
	pop de			;cef2   ; DE otra vez, como en 0xCEED
	ret			;cef3   ; fin de colores_de_la_pieza
sitio_en_el_mapa:		; La pieza de arriba a la izquierda: 63 por fila
	ld a,(0cf86h)		;cef4   ; la fila del mapa que se ve arriba
	srl a		;cef7   ; entre 4: la fila del mapa que se ve arriba
	srl a		;cef9   ; cuatro casillas por pieza
	ld l,a			;cefb   ; la fila del mapa que se ve arriba, a L
	ld h,000h		;cefc   ; H a cero, para multiplicar solo L
	ld d,000h		;cefe   ; la fila, para restarla luego
	ld e,a			;cf00   ; la fila del mapa que se ve arriba, a E
	add hl,hl			;cf01   ; x 64: la fila, para restarla luego
	add hl,hl			;cf02   ; x 64: la fila, para restarla luego
	add hl,hl			;cf03   ; x 64: la fila, para restarla luego
	add hl,hl			;cf04   ; x 64: la fila, para restarla luego
	add hl,hl			;cf05   ; x 64: la fila, para restarla luego
	add hl,hl			;cf06   ; HL x 2, y ya esta
	xor a			;cf07   ; A a cero, y sin acarreo
	sbc hl,de		;cf08   ; por 64 menos una: 63 piezas por fila
	ld a,(0cf85h)		;cf0a   ; la columna del mapa que se ve a la izquierda
	srl a		;cf0d   ; entre 4: la columna del mapa que se ve a la izquierda
	srl a		;cf0f   ; cuatro casillas por pieza
	ld e,a			;cf11   ; la columna del mapa que se ve a la izquierda, a E
	ld d,000h		;cf12   ; D a cero: solo cuenta E
	add hl,de			;cf14   ; HL + DE
	ld de,08990h		;cf15   ; donde empieza el mapa
	add hl,de			;cf18   ; la primera pieza que se ve
	ld (0cf87h),hl		;cf19   ; guarda la pieza del mapa que toca
	ret			;cf1c   ; fin de sitio_en_el_mapa
lee_el_teclado:		; Un bit de E por tecla, de mas alto a mas bajo; fuego, arriba, abajo, izquierda y derecha
	ld ix,0cf46h		;cf1d   ; fuego, arriba, abajo, izquierda y derecha
	ld e,000h		;cf21   ; ninguna pulsada
	ld b,005h		;cf23   ; 5 vueltas
lee_esas_teclas:		; B teclas de la lista IX, en los bits de E
	di			;cf25   ; sin interrupciones mientras: con Z si esta pulsada
	call una_tecla		;cf26   ; con Z si esta pulsada
	jr nz,lee_esas_teclas_1		;cf29   ; no: adelante, a 0xCF30
	scf			;cf2b   ; acarreo: lee_esas_teclas dice que no
	rl e		;cf2c   ; E: a la izquierda, con el acarreo
	jr lee_esas_teclas_2		;cf2e   ; adelante, a 0xCF33
lee_esas_teclas_1:
	and a			;cf30   ; mira si A es cero
	rl e		;cf31   ; E: a la izquierda, con el acarreo
lee_esas_teclas_2:
	inc ix		;cf33   ; IX al byte siguiente
	inc ix		;cf35   ; IX al byte siguiente
	djnz lee_esas_teclas		;cf37   ; repite desde 0xCF25, 5 vueltas: con Z si esta pulsada
	ei			;cf39   ; vuelven las interrupciones, y con ellas la musica
	ret			;cf3a   ; fin de lee_esas_teclas
una_tecla:		; Con Z si esta pulsada
	ld a,(ix+000h)		;cf3b   ; la fila de la tecla
	out (0aah),a		;cf3e   ; elige esa fila en el teclado
	in a,(0a9h)		;cf40   ; un 0 es una tecla pulsada
	and (ix+001h)		;cf42   ; su bit
	ret			;cf45   ; fin de una_tecla

; ----------------------------------------------------------------------
; DATOS teclas_del_mando: Fuego, arriba, abajo, izquierda y derecha: fila y
;   bit
;   0xcf46..0xcf50  (10 bytes)
DATA_teclas_del_mando:
	defb 0f8h,001h,0f4h,040h,0f2h,040h,0f4h,010h,0f4h,020h	; cf46  ...@.@... 

; ----------------------------------------------------------------------
; DATOS tecla_de_la_pausa: ESC, mientras no se cambie
;   0xcf50..0xcf52  (2 bytes)
DATA_tecla_de_la_pausa:
	defb 0f7h,004h	; cf50

; ======================================================================
; CODIGO 0xcf52..0xcf83  (49 bytes)
; ======================================================================


lee_la_palanca_de_mando:		; Los mismos bits que el teclado, del puerto que dejo elegido la BIOS, el 2
	ld a,007h		;cf52   ; el registro 7, el de la mezcla
	out (0a0h),a		;cf54   ; elige el registro del PSG
	in a,(0a2h)		;cf56
	or 0c0h		;cf58   ; los puertos de los mandos, como hacen falta
	push af			;cf5a   ; guarda A y banderas: hace falta para otra cosa (el registro 7)
	ld a,007h		;cf5b   ; el registro 7
	out (0a0h),a		;cf5d   ; elige el registro del PSG
	pop af			;cf5f   ; A y banderas otra vez: su valor
	out (0a1h),a		;cf60   ; su valor
	ld a,00eh		;cf62   ; el registro 14: el puerto del mando
	out (0a0h),a		;cf64   ; elige el registro del PSG
	in a,(0a2h)		;cf66   ; un 0 es que se pulsa
	ld e,000h		;cf68   ; nada pulsado
	rra			;cf6a   ; el primer bit, arriba
	jr c,lee_la_palanca_de_mando_1		;cf6b   ; si: adelante, a 0xCF6F: el segundo, abajo
	set 3,e		;cf6d   ; pone el bit 3 de nada pulsado
lee_la_palanca_de_mando_1:
	rra			;cf6f   ; el segundo, abajo
	jr c,lee_la_palanca_de_mando_2		;cf70   ; si: adelante, a 0xCF74: el tercero, a la izquierda
	set 2,e		;cf72   ; pone el bit 2 de nada pulsado
lee_la_palanca_de_mando_2:
	rra			;cf74   ; el tercero, a la izquierda
	jr c,lee_la_palanca_de_mando_3		;cf75   ; si: adelante, a 0xCF79: el cuarto, a la derecha
	set 1,e		;cf77   ; pone el bit 1 de nada pulsado
lee_la_palanca_de_mando_3:
	rra			;cf79   ; el cuarto, a la derecha
	jr c,lee_la_palanca_de_mando_4		;cf7a   ; si: adelante, a 0xCF7E: y el quinto, el disparo
	set 0,e		;cf7c   ; pone el bit 0 de nada pulsado
lee_la_palanca_de_mando_4:
	rra			;cf7e   ; y el quinto, el disparo
	ret c			;cf7f   ; sale de lee_la_palanca_de_mando si hay acarreo: y el quinto, el disparo
	set 4,e		;cf80   ; pone el bit 4 de nada pulsado
	ret			;cf82   ; fin de lee_la_palanca_de_mando

; ----------------------------------------------------------------------
; DATOS variables: La vista, la figura que se pinta, los arpones, las vidas,
;   el oxigeno y el explosivo
;   0xcf83..0xcf9c  (25 bytes)
DATA_variables:
	defb 000h,000h,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf83  ..p.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf93  .........

; ======================================================================
; CODIGO 0xcf9c..0xd15a  (446 bytes)
; ======================================================================


vuelca_la_ventana:		; El bufer a la pantalla, 28 por 16 casillas; se llama desde la interrupcion
	ld a,(0cf86h)		;cf9c   ; la fila del mapa que se ve arriba
	and 003h		;cf9f   ; lo que sobra de cuatro en cuatro: la vista cae a mitad de una pieza
	ld hl,08f80h		;cfa1   ; el bufer de los puntos
	jr z,vuelca_la_ventana_2		;cfa4   ; si: adelante, a 0xCFAA: la columna del mapa que se ve a la izquierda
vuelca_la_ventana_1:
	inc h			;cfa6   ; 256 bytes: una fila de casillas
	dec a			;cfa7   ; la fila del mapa que se ve arriba - 1
	jr nz,vuelca_la_ventana_1		;cfa8   ; no: atras, a 0xCFA6: 256 bytes: una fila de casillas
vuelca_la_ventana_2:
	ld a,(0cf85h)		;cfaa   ; la columna del mapa que se ve a la izquierda
	and 003h		;cfad   ; la columna del mapa que se ve a la izquierda: solo los bits de 3
	jr z,vuelca_la_ventana_3		;cfaf   ; si: adelante, a 0xCFB5: la VRAM: segunda fila, tercera columna
	ld e,a			;cfb1   ; la columna del mapa que se ve a la izquierda, a E
	ld d,000h		;cfb2   ; D a cero: solo cuenta E
	add hl,de			;cfb4   ; tantas columnas a la derecha
vuelca_la_ventana_3:
	ld de,00210h		;cfb5   ; la VRAM: segunda fila, tercera columna
	exx			;cfb8   ; cambia al otro juego de registros: la fila del mapa que se ve arriba
	ld a,(0cf86h)		;cfb9   ; la fila del mapa que se ve arriba
	and 003h		;cfbc   ; la fila del mapa que se ve arriba: solo los bits de 3
	ld hl,0a380h		;cfbe   ; el bufer de los colores
	jr z,vuelca_la_ventana_5		;cfc1   ; si: adelante, a 0xCFCA: la columna del mapa que se ve a la izquierda
	ld de,00020h		;cfc3   ; 32: para sumarlo
vuelca_la_ventana_4:
	add hl,de			;cfc6   ; el bufer de los colores + 32: para sumarlo
	dec a			;cfc7   ; la fila del mapa que se ve arriba - 1
	jr nz,vuelca_la_ventana_4		;cfc8   ; no: atras, a 0xCFC6: la columna del mapa que se ve a la izquierda
vuelca_la_ventana_5:
	ld a,(0cf85h)		;cfca   ; la columna del mapa que se ve a la izquierda
	and 003h		;cfcd   ; la columna del mapa que se ve a la izquierda: solo los bits de 3
	jr z,vuelca_la_ventana_6		;cfcf   ; si: adelante, a 0xCFD5: la VRAM de los colores
	ld e,a			;cfd1   ; la columna del mapa que se ve a la izquierda, a E
	ld d,000h		;cfd2   ; D a cero: solo cuenta E
	add hl,de			;cfd4   ; el bufer de los colores + DE
vuelca_la_ventana_6:
	ld de,02210h		;cfd5   ; la VRAM de los colores: segunda fila, tercera columna
	exx			;cfd8   ; vuelve a los de antes: dieciseis filas
	ld b,010h		;cfd9   ; dieciseis filas
vuelca_la_ventana_7:
	push bc			;cfdb   ; guarda BC mientras llama a sitio_en_la_vram y color_del_msx
	push hl			;cfdc   ; guarda HL mientras llama a sitio_en_la_vram y color_del_msx
	push de			;cfdd   ; guarda DE mientras llama a sitio_en_la_vram y color_del_msx
	exx			;cfde   ; cambia al otro juego de registros
	push hl			;cfdf   ; guarda HL mientras llama a sitio_en_la_vram y color_del_msx
	push de			;cfe0   ; guarda DE mientras llama a sitio_en_la_vram y color_del_msx
	exx			;cfe1   ; vuelve a los de antes: para escribir en HL
	ex de,hl			;cfe2   ; HL pasa a DE, y al reves
	call sitio_en_la_vram		;cfe3   ; para escribir en HL
	ex de,hl			;cfe6   ; HL pasa a DE: para escribir en HL
	ld de,00020h		;cfe7   ; 32 bytes por linea
	ld b,01ch		;cfea   ; 28 columnas
vuelca_la_ventana_8:
	push hl			;cfec   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;cfed   ; lee el byte que toca: a la VRAM
	out (098h),a		;cfee   ; a la VRAM
	add hl,de			;cff0   ; la linea de abajo
	ld a,(hl)			;cff1   ; lee el byte que toca: a la VRAM
	out (098h),a		;cff2   ; a la VRAM
	add hl,de			;cff4   ; la linea de abajo
	ld a,(hl)			;cff5   ; lee el byte que toca: a la VRAM
	out (098h),a		;cff6   ; a la VRAM
	add hl,de			;cff8   ; la linea de abajo
	ld a,(hl)			;cff9   ; lee el byte que toca: a la VRAM
	out (098h),a		;cffa   ; a la VRAM
	add hl,de			;cffc   ; la linea de abajo
	ld a,(hl)			;cffd   ; lee el byte que toca: a la VRAM
	out (098h),a		;cffe   ; a la VRAM
	add hl,de			;d000   ; la linea de abajo
	ld a,(hl)			;d001   ; lee el byte que toca: a la VRAM
	out (098h),a		;d002   ; a la VRAM
	add hl,de			;d004   ; la linea de abajo
	ld a,(hl)			;d005   ; lee el byte que toca: a la VRAM
	out (098h),a		;d006   ; a la VRAM
	add hl,de			;d008   ; la linea de abajo
	ld a,(hl)			;d009   ; lee el byte que toca: a la VRAM
	out (098h),a		;d00a   ; a la VRAM
	pop hl			;d00c   ; HL otra vez, como en 0xCFEC
	inc hl			;d00d   ; HL al byte siguiente, para la proxima
	djnz vuelca_la_ventana_8		;d00e   ; repite desde 0xCFEC, 28 vueltas: a la VRAM
	exx			;d010   ; cambia al otro juego de registros: para escribir en HL
	ex de,hl			;d011   ; HL pasa a DE, y al reves
	call sitio_en_la_vram		;d012   ; para escribir en HL
	ex de,hl			;d015   ; HL pasa a DE: para escribir en HL
	ld b,01ch		;d016   ; 28 columnas
vuelca_la_ventana_9:
	push hl			;d018   ; guarda HL mientras llama a color_del_msx
	ld a,(hl)			;d019   ; lee el byte que toca: de un color como los del Spectrum
	call color_del_msx		;d01a   ; de un color como los del Spectrum
	out (098h),a		;d01d   ; el mismo color en las ocho lineas; los nop le dan tiempo al VDP
	nop			;d01f
	nop			;d020
	nop			;d021
	nop			;d022
	out (098h),a		;d023   ; a la VRAM
	nop			;d025
	nop			;d026
	nop			;d027
	nop			;d028
	out (098h),a		;d029   ; a la VRAM
	nop			;d02b
	nop			;d02c
	nop			;d02d
	nop			;d02e
	out (098h),a		;d02f   ; a la VRAM
	nop			;d031
	nop			;d032
	nop			;d033
	nop			;d034
	out (098h),a		;d035   ; a la VRAM
	nop			;d037
	nop			;d038
	nop			;d039
	nop			;d03a
	out (098h),a		;d03b   ; a la VRAM
	nop			;d03d
	nop			;d03e
	nop			;d03f
	nop			;d040
	out (098h),a		;d041   ; a la VRAM
	nop			;d043
	nop			;d044
	nop			;d045
	nop			;d046
	out (098h),a		;d047   ; a la VRAM
	pop hl			;d049   ; HL otra vez: la fila de abajo, en la VRAM
	inc hl			;d04a   ; HL al byte siguiente, para la proxima
	djnz vuelca_la_ventana_9		;d04b   ; repite desde 0xD018, 28 vueltas: de un color como los del Spectrum
	pop de			;d04d   ; DE otra vez: la fila de abajo, en la VRAM
	inc d			;d04e   ; la fila de abajo, en la VRAM
	pop hl			;d04f   ; HL otra vez: la fila de abajo, en el bufer de los colores
	ld bc,00020h		;d050   ; la fila de abajo, en el bufer de los colores
	add hl,bc			;d053   ; HL + la fila de abajo
	exx			;d054   ; vuelve a los de antes: la fila de abajo, en la VRAM
	pop de			;d055   ; DE otra vez: la fila de abajo, en la VRAM
	inc d			;d056   ; la fila de abajo, en la VRAM
	pop hl			;d057   ; HL otra vez: la fila de abajo, en el bufer de los puntos
	inc h			;d058   ; la fila de abajo, en el bufer de los puntos
	pop bc			;d059   ; BC otra vez: una fila menos
	dec b			;d05a   ; una fila menos
	jp nz,vuelca_la_ventana_7		;d05b   ; no: atras, a 0xCFDB
	ret			;d05e   ; fin de vuelca_la_ventana
llena_la_vram:		; BC bytes con A desde HL
	push af			;d05f   ; guarda A y banderas mientras llama a sitio_en_la_vram
	call sitio_en_la_vram		;d060   ; para escribir en HL
	pop af			;d063   ; A y banderas otra vez: la cuenta va en dos partes: B de 256, y C
	inc b			;d064   ; la cuenta va en dos partes: B de 256, y C
llena_la_vram_1:
	out (098h),a		;d065   ; a la VRAM
	dec c			;d067   ; una casilla de esos 256 menos
	jr nz,llena_la_vram_1		;d068   ; no: atras, a 0xD065: a la VRAM
	djnz llena_la_vram_1		;d06a   ; repite desde 0xD065, B vueltas: a la VRAM
	ret			;d06c   ; fin de llena_la_vram
copia_a_la_vram:		; BC bytes de HL a DE
	ex de,hl			;d06d   ; HL pasa a DE, y al reves
	call sitio_en_la_vram		;d06e   ; para escribir en HL
	ex de,hl			;d071   ; HL pasa a DE: para escribir en HL
copia_a_la_vram_1:
	ld a,(hl)			;d072   ; lee el byte que toca: a la VRAM
	out (098h),a		;d073   ; a la VRAM
	inc hl			;d075   ; HL al byte siguiente, para la proxima
	dec bc			;d076   ; BC, una vuelta menos
	ld a,b			;d077   ; queda algo en BC?
	or c			;d078   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_la_vram_1		;d079   ; no: atras, a 0xD072: a la VRAM
	ret			;d07c   ; fin de copia_a_la_vram
color_del_msx:		; De un color como los del Spectrum
	push hl			;d07d   ; las dos se conservan
	push bc			;d07e   ; guarda BC: hace falta para otra cosa (el color del Spectrum, tal cual)
	ld b,a			;d07f   ; el color del Spectrum, tal cual
	and 007h		;d080   ; la tinta, de 0 a 7
	ld c,a			;d082   ; a C
	ld a,b			;d083   ; el color otra vez
	and 078h		;d084   ; el papel y el brillo
	rrca			;d086   ; entre 8: el papel y el brillo
	rrca			;d087   ; entre 8: el papel y el brillo
	rrca			;d088   ; abajo del todo
	ld l,a			;d089   ; el papel, con el brillo en el bit 3
	and 008h		;d08a   ; solo el brillo
	or c			;d08c   ; y la tinta, con el mismo brillo
	ld c,a			;d08d   ; a C
	ld a,l			;d08e   ; el papel
	ld hl,0d69ch		;d08f   ; el color del MSX para cada uno, sin brillo y con brillo
	add a,l			;d092   ; A + el color del MSX para cada uno
	ld l,a			;d093
	ld b,(hl)			;d094   ; el papel, ya en color del MSX
	ld hl,0d69ch		;d095   ; el color del MSX para cada uno, sin brillo y con brillo
	ld a,c			;d098   ; la tinta
	add a,l			;d099   ; A + el color del MSX para cada uno
	ld l,a			;d09a
	ld a,(hl)			;d09b   ; la tinta, ya en color del MSX
	rlca			;d09c   ; los bits altos, abajo: la tinta, ya en color del MSX
	rlca			;d09d   ; los bits altos, abajo: la tinta, ya en color del MSX
	rlca			;d09e   ; los bits altos, abajo: la tinta, ya en color del MSX
	rlca			;d09f   ; la tinta va en los cuatro bits de arriba
	or b			;d0a0   ; y el papel en los de abajo
	pop bc			;d0a1   ; BC otra vez, como en 0xD07E
	pop hl			;d0a2   ; HL otra vez, como en 0xD07D
	ret			;d0a3   ; fin de color_del_msx
sitio_en_la_vram:		; Para escribir en HL
	ld a,l			;d0a4   ; primero el byte bajo
	out (099h),a		;d0a5   ; al VDP
	ld a,h			;d0a7   ; luego el alto
	and 03fh		;d0a8   ; solo 14 bits de direccion
	or 040h		;d0aa   ; bit 6: es para escribir
	out (099h),a		;d0ac   ; al VDP
	ex (sp),hl			;d0ae   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;d0af   ; tiempo muerto: el VDP no va mas deprisa
	ret			;d0b0   ; fin de sitio_en_la_vram
mueve_al_buzo:		; Segun lo que se pulse, si no esta girando
	ld ix,0d904h		;d0b1   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	ld a,(ix+007h)		;d0b5   ; el giro que esta dando
	and a			;d0b8   ; es cero? (el giro que esta dando)
	jp nz,un_paso_del_giro		;d0b9   ; mientras gira no hace caso de los mandos
	push ix		;d0bc   ; guarda IX mientras llama a lee_el_teclado
	di			;d0be   ; sin interrupciones mientras: un bit de E por tecla, de mas alto a mas bajo
	call lee_el_teclado		;d0bf   ; un bit de E por tecla, de mas alto a mas bajo
	ei			;d0c2   ; vuelven las interrupciones, y con ellas la musica
	pop ix		;d0c3   ; IX otra vez: lo que se ha pulsado
	ld a,e			;d0c5
	ld (0cf8dh),a		;d0c6   ; guarda lo que se ha pulsado
	and a			;d0c9   ; nada pulsado: nada en el sitio
	jr z,pinta_al_buzo_nadando		;d0ca   ; si: uno de cuatro pasos, segun hacia donde mire
	bit 4,a		;d0cc   ; el disparo
	call nz,dispara_el_arpon		;d0ce   ; si no hay otro en el agua y queda alguno
	jr hacia_donde_nada		;d0d1   ; una rutina por cada una de las ocho direcciones
pinta_al_buzo_nadando:		; Uno de cuatro pasos, segun hacia donde mire
	ld a,(ix+004h)		;d0d3   ; hacia donde mira: izquierda, derecha, arriba o abajo
	ld hl,0d15ah		;d0d6   ; cuatro por postura
	and a			;d0d9   ; es cero? (hacia donde mira)
	jr z,pinta_al_buzo_nadando_1		;d0da   ; si: adelante, a 0xD0E2: su paso
	add a,a			;d0dc   ; cuatro pasos por postura
	add a,a			;d0dd   ; cuatro figuras por postura
	ld e,a			;d0de
	ld d,000h		;d0df   ; D a cero: solo cuenta E
	add hl,de			;d0e1   ; cuatro por postura + DE
pinta_al_buzo_nadando_1:
	ld a,(ix+003h)		;d0e2   ; su paso
	inc a			;d0e5   ; su paso + 1
	and 003h		;d0e6   ; de 0 a 3
	ld (ix+003h),a		;d0e8   ; guarda su paso
	jr z,pinta_al_buzo_nadando_2		;d0eb   ; si: adelante, a 0xD0F1: la columna del buzo
	ld e,a			;d0ed   ; su paso, a E
	ld d,000h		;d0ee   ; D a cero: solo cuenta E
	add hl,de			;d0f0   ; cuatro por postura + DE
pinta_al_buzo_nadando_2:
	ld c,(ix+001h)		;d0f1   ; la columna del buzo
	ld a,c			;d0f4   ; la columna del buzo, a A
	cp 0feh		;d0f5   ; por la izquierda no pasa de la columna 0
	jr c,pinta_al_buzo_nadando_3		;d0f7   ; si: adelante, a 0xD0FD: 247: por la derecha tampoco se sale del mapa
	ld c,000h		;d0f9
	jr pinta_al_buzo_nadando_4		;d0fb   ; adelante, a 0xD103: la columna del buzo
pinta_al_buzo_nadando_3:
	cp 0f8h		;d0fd   ; 247: por la derecha tampoco se sale del mapa
	jr c,pinta_al_buzo_nadando_4		;d0ff   ; si: adelante, a 0xD103: la columna del buzo
	ld c,0f7h		;d101   ; 0xF7, para la columna del buzo
pinta_al_buzo_nadando_4:
	ld (ix+001h),c		;d103   ; guarda la columna del buzo
	ld b,(ix+002h)		;d106   ; la fila del buzo
	ld a,(ix+004h)		;d109   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 002h		;d10c   ; tumbado o de pie?
	jr nc,no_pasa_del_suelo		;d10e   ; no: tope de abajo cuando va de pie
	ld a,b			;d110   ; la fila del buzo, a A
	cp 05fh		;d111   ; tumbado, no pasa de la fila 94
	jr c,no_pasa_del_suelo_1		;d113   ; si: adelante, a 0xD126: el dibujo de este paso
	ld b,05eh		;d115   ; 0x5E, para la fila del buzo
	ld (ix+002h),b		;d117   ; guarda la fila del buzo
	jr no_pasa_del_suelo_1		;d11a   ; adelante, a 0xD126: el dibujo de este paso
no_pasa_del_suelo:		; Tope de abajo cuando va de pie
	ld a,b			;d11c   ; la fila del buzo, a A
	cp 05ch		;d11d   ; de pie, no pasa de la 91
	jr c,no_pasa_del_suelo_1		;d11f   ; si: adelante, a 0xD126: el dibujo de este paso
	ld b,05bh		;d121   ; 0x5B, para la fila del buzo
	ld (ix+002h),b		;d123   ; guarda la fila del buzo
no_pasa_del_suelo_1:
	ld a,(hl)			;d126   ; el dibujo de este paso
	jp pinta_una_figura		;d127   ; la A, en la casilla C, B
hacia_donde_nada:		; Una rutina por cada una de las ocho direcciones
	ld a,(0cf8dh)		;d12a   ; lo que se ha pulsado
	and 00fh		;d12d   ; los cuatro de direccion
	cp 009h		;d12f   ; arriba y derecha
	jp z,arriba_a_la_derecha		;d131   ; si: en diagonal, sin girarse si ya mira a uno de los dos lados
	cp 005h		;d134   ; abajo y derecha
	jp z,abajo_a_la_derecha		;d136   ; si: en diagonal, sin girarse si ya mira a uno de los dos lados
	cp 006h		;d139   ; abajo e izquierda
	jp z,abajo_a_la_izquierda		;d13b   ; si: en diagonal, sin girarse si ya mira a uno de los dos lados
	cp 00ah		;d13e   ; arriba e izquierda
	jp z,arriba_a_la_izquierda		;d140   ; si: en diagonal, sin girarse si ya mira a uno de los dos lados
	cp 008h		;d143   ; solo arriba
	jp z,hacia_arriba		;d145   ; si: si ya mira hacia alli y hay sitio
	cp 004h		;d148   ; solo abajo
	jp z,hacia_abajo		;d14a   ; si: si ya mira hacia alli y hay sitio
	cp 002h		;d14d   ; solo a la izquierda
	jp z,a_la_izquierda		;d14f   ; si: si ya mira hacia alli y hay sitio
	cp 001h		;d152   ; solo a la derecha
	jp z,a_la_derecha		;d154   ; si: si ya mira hacia alli y hay sitio
	jp pinta_al_buzo_nadando		;d157   ; cualquier otra mezcla no vale

; ----------------------------------------------------------------------
; DATOS pasos_nadando: Cuatro por postura: izquierda, derecha, arriba y abajo
;   0xd15a..0xd16a  (16 bytes)
DATA_pasos_nadando:
	defb 000h,001h,002h,001h,003h,004h,005h,004h,006h,007h,008h,007h,009h,00ah,00bh,00ah	; d15a  ................

; ----------------------------------------------------------------------
; DATOS trozos_del_traje: Los dos dibujos del comido
;   0xd16a..0xd16c  (2 bytes)
DATA_trozos_del_traje:
	defb 019h,01ah	; d16a

; ----------------------------------------------------------------------
; DATOS pasos_del_congelado: Seis: cada vez con mas hielo
;   0xd16c..0xd172  (6 bytes)
DATA_pasos_del_congelado:
	defb 016h,016h,017h,017h,018h,018h	; d16c

; ----------------------------------------------------------------------
; DATOS pasos_de_los_giros: Una lista por giro, hasta 0xFF
;   0xd172..0xd196  (36 bytes)
DATA_pasos_de_los_giros:
	defb 00eh,00fh,0ffh,00eh,0ffh,00eh,00fh,00ch,0ffh,00fh,00ch,00dh,0ffh,00fh,0ffh,00fh	; d172  ................
	defb 00ch,0ffh,00ch,00dh,0ffh,00ch,00dh,00eh,0ffh,00ch,0ffh,00dh,0ffh,00dh,00eh,00fh	; d182  ................
	defb 0ffh,00dh,00eh,0ffh	; d192

; ----------------------------------------------------------------------
; DATOS fichas_de_las_figuras: Sesenta y una: donde estan sus puntos, alto y
;   ancho en casillas
;   0xd196..0xd28a  (244 bytes)
DATA_fichas_de_las_figuras:
	defb 000h,0a6h,010h,005h,0a0h,0a6h,00fh,005h,036h,0a7h,010h,005h,0d6h,0a7h,010h,005h	; d196  ........6.......
	defb 076h,0a8h,00fh,005h,00ch,0a9h,010h,005h,0ach,0a9h,028h,002h,04ch,0aah,027h,002h	; d1a6  v.........(.L.'.
	defb 0e8h,0aah,028h,002h,088h,0abh,028h,002h,028h,0ach,028h,002h,0c8h,0ach,028h,002h	; d1b6  ..(...(.(.(...(.
	defb 068h,0adh,01ch,004h,048h,0aeh,01ch,004h,028h,0afh,01bh,004h,000h,0b0h,01bh,004h	; d1c6  h...H...(.......
	defb 0d8h,0b0h,004h,001h,0e0h,0b0h,004h,001h,0e8h,0b0h,008h,001h,0f8h,0b0h,008h,001h	; d1d6  ................
	defb 008h,0b1h,010h,002h,048h,0b1h,00fh,002h,084h,0b1h,00fh,005h,01ah,0b2h,010h,005h	; d1e6  ....H...........
	defb 0bah,0b2h,010h,005h,05ah,0b3h,01dh,004h,042h,0b4h,01ch,004h,022h,0b5h,00bh,005h	; d1f6  ....Z...B..."...
	defb 090h,0b5h,00bh,005h,0feh,0b5h,00ch,005h,076h,0b6h,00bh,005h,0e4h,0b6h,00bh,005h	; d206  ........v.......
	defb 052h,0b7h,00ch,005h,0cah,0b7h,01fh,003h,084h,0b8h,01eh,003h,038h,0b9h,01fh,003h	; d216  R...........8...
	defb 0f2h,0b9h,01fh,003h,0ach,0bah,01eh,003h,060h,0bbh,01fh,003h,01ah,0bch,00eh,002h	; d226  ........`.......
	defb 052h,0bch,00fh,002h,08eh,0bch,00dh,002h,0c2h,0bch,00eh,002h,0fah,0bch,00fh,002h	; d236  R...............
	defb 036h,0bdh,00dh,002h,06ah,0bdh,010h,002h,0aah,0bdh,00fh,002h,0e6h,0bdh,00fh,002h	; d246  6...j...........
	defb 022h,0beh,020h,004h,022h,0bfh,020h,004h,022h,0c0h,020h,004h,022h,0c1h,020h,004h	; d256  ". .". .". .". .
	defb 022h,0c2h,020h,004h,022h,0c3h,020h,004h,022h,0c4h,017h,003h,0ach,0c4h,018h,003h	; d266  ". .". .".......
	defb 03ch,0c5h,018h,003h,0cch,0c5h,00fh,002h,008h,0c6h,00fh,002h,044h,0c6h,018h,003h	; d276  <...........D...
	defb 0d4h,0c6h,010h,002h	; d286

; ======================================================================
; CODIGO 0xd28a..0xd69c  (1042 bytes)
; ======================================================================


empieza_a_girar:		; Los pasos dependen de como estaba y de como quiere ponerse
	ld a,(ix+004h)		;d28a   ; hacia donde mira: izquierda, derecha, arriba o abajo
	and a			;d28d   ; mira a la izquierda?
	jr z,gira_desde_la_izquierda		;d28e   ; si: mirando a la izquierda
	dec a			;d290   ; a la derecha?
	jr z,gira_desde_la_derecha		;d291   ; si: mirando a la derecha
	dec a			;d293   ; hacia arriba?
	jr z,gira_desde_arriba		;d294   ; si: mirando hacia arriba
	jp gira_desde_abajo		;d296   ; mirando hacia abajo
gira_desde_la_izquierda:		; Mirando a la izquierda
	ld a,(ix+007h)		;d299   ; el giro que esta dando
	cp 002h		;d29c   ; el giro que esta dando: 2?
	jr nz,gira_desde_la_izquierda_1		;d29e   ; no: adelante, a 0xD2A6: si hay sitio para girarse
	ld hl,0d172h		;d2a0   ; una lista por giro, hasta 0xFF
	jp apunta_el_giro		;d2a3   ; hacia donde queda mirando y sus pasos
gira_desde_la_izquierda_1:
	cp 003h		;d2a6   ; el giro que esta dando: 3?
	jr nz,gira_desde_la_izquierda_2		;d2a8   ; no: adelante, a 0xD2BC: si hay sitio para girarse
	call cabe_de_pie		;d2aa   ; si hay sitio para girarse
	jp z,no_cabe_girado		;d2ad   ; si: se queda como estaba
	inc (ix+001h)		;d2b0   ; la columna del buzo, uno mas
	inc (ix+001h)		;d2b3   ; la columna del buzo, uno mas
	ld hl,0d175h		;d2b6
	jp apunta_el_giro		;d2b9   ; hacia donde queda mirando y sus pasos
gira_desde_la_izquierda_2:
	call cabe_de_pie		;d2bc   ; si hay sitio para girarse
	jp z,no_cabe_girado		;d2bf   ; si: se queda como estaba
	inc (ix+001h)		;d2c2   ; la columna del buzo, uno mas
	inc (ix+001h)		;d2c5   ; la columna del buzo, uno mas
	ld hl,0d177h		;d2c8
	jr apunta_el_giro		;d2cb   ; hacia donde queda mirando y sus pasos
gira_desde_arriba:		; Mirando hacia arriba
	ld a,(ix+007h)		;d2cd   ; el giro que esta dando
	cp 001h		;d2d0   ; el giro que esta dando: 1?
	jr nz,gira_desde_arriba_1		;d2d2   ; no: adelante, a 0xD2DF: la columna del buzo, uno menos
	dec (ix+001h)		;d2d4   ; la columna del buzo, uno menos
	dec (ix+001h)		;d2d7   ; la columna del buzo, uno menos
	ld hl,0d17bh		;d2da
	jr apunta_el_giro		;d2dd   ; hacia donde queda mirando y sus pasos
gira_desde_arriba_1:
	cp 002h		;d2df   ; el giro que esta dando: 2?
	jr nz,gira_desde_arriba_2		;d2e1   ; no: adelante, a 0xD2EE
	dec (ix+001h)		;d2e3   ; la columna del buzo, uno menos
	dec (ix+001h)		;d2e6   ; la columna del buzo, uno menos
	ld hl,0d17fh		;d2e9
	jr apunta_el_giro		;d2ec   ; hacia donde queda mirando y sus pasos
gira_desde_arriba_2:
	ld hl,0d181h		;d2ee
	jr apunta_el_giro		;d2f1   ; hacia donde queda mirando y sus pasos
gira_desde_la_derecha:		; Mirando a la derecha
	ld a,(ix+007h)		;d2f3   ; el giro que esta dando
	cp 001h		;d2f6   ; el giro que esta dando: 1?
	jr nz,gira_desde_la_derecha_1		;d2f8   ; no: adelante, a 0xD2FF: si hay sitio para girarse
	ld hl,0d184h		;d2fa
	jr apunta_el_giro		;d2fd   ; hacia donde queda mirando y sus pasos
gira_desde_la_derecha_1:
	cp 003h		;d2ff   ; el giro que esta dando: 3?
	jr nz,gira_desde_la_derecha_2		;d301   ; no: adelante, a 0xD313: si hay sitio para girarse
	call cabe_de_pie		;d303   ; si hay sitio para girarse
	jr z,no_cabe_girado		;d306   ; si: se queda como estaba
	inc (ix+001h)		;d308   ; la columna del buzo, uno mas
	inc (ix+001h)		;d30b   ; la columna del buzo, uno mas
	ld hl,0d187h		;d30e
	jr apunta_el_giro		;d311   ; hacia donde queda mirando y sus pasos
gira_desde_la_derecha_2:
	call cabe_de_pie		;d313   ; si hay sitio para girarse
	jr z,no_cabe_girado		;d316   ; si: se queda como estaba
	inc (ix+001h)		;d318   ; la columna del buzo, uno mas
	inc (ix+001h)		;d31b   ; la columna del buzo, uno mas
	ld hl,0d18bh		;d31e
	jr apunta_el_giro		;d321   ; hacia donde queda mirando y sus pasos
gira_desde_abajo:		; Mirando hacia abajo
	ld a,(ix+007h)		;d323   ; el giro que esta dando
	cp 001h		;d326   ; el giro que esta dando: 1?
	jr nz,gira_desde_abajo_1		;d328   ; no: adelante, a 0xD335: la columna del buzo, uno menos
	dec (ix+001h)		;d32a   ; la columna del buzo, uno menos
	dec (ix+001h)		;d32d   ; la columna del buzo, uno menos
	ld hl,0d18dh		;d330
	jr apunta_el_giro		;d333   ; hacia donde queda mirando y sus pasos
gira_desde_abajo_1:
	cp 002h		;d335   ; el giro que esta dando: 2?
	jr nz,gira_desde_abajo_2		;d337   ; no: adelante, a 0xD344: el giro pedido, de 1 a 4
	dec (ix+001h)		;d339   ; la columna del buzo, uno menos
	dec (ix+001h)		;d33c   ; la columna del buzo, uno menos
	ld hl,0d18fh		;d33f
	jr apunta_el_giro		;d342   ; hacia donde queda mirando y sus pasos
gira_desde_abajo_2:
	ld hl,0d193h		;d344
apunta_el_giro:		; Hacia donde queda mirando y sus pasos
	ld a,(ix+007h)		;d347   ; el giro pedido, de 1 a 4
	dec a			;d34a   ; menos uno es la postura en la que va a quedar
	ld (ix+004h),a		;d34b   ; la postura cambia ya; los dibujos, vuelta a vuelta
	ld (ix+008h),l		;d34e   ; guarda por donde va el giro
	ld (ix+009h),h		;d351   ; guarda por donde va el giro, byte alto
	jr un_paso_del_giro		;d354   ; hasta que la lista da 0xFF
no_cabe_girado:		; Se queda como estaba
	ld (ix+007h),000h		;d356   ; se olvida del giro
	jp pinta_al_buzo_nadando		;d35a   ; uno de cuatro pasos, segun hacia donde mire
un_paso_del_giro:		; Hasta que la lista da 0xFF
	ld l,(ix+008h)		;d35d   ; por donde va el giro
	ld h,(ix+009h)		;d360   ; por donde va el giro, byte alto
	push hl			;d363   ; guarda HL mientras llama a pinta_una_figura
	ld a,(hl)			;d364   ; el dibujo de este paso
	ld b,(ix+002h)		;d365   ; la fila del buzo
	ld c,(ix+001h)		;d368   ; la columna del buzo
	call pinta_una_figura		;d36b   ; la A, en la casilla C, B
	pop hl			;d36e   ; HL otra vez: 0xFF: se acaba el giro
	inc hl			;d36f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;d370   ; lee el byte que toca: 0xFF: se acaba el giro
	cp 0ffh		;d371   ; 0xFF: se acaba el giro
	jr z,un_paso_del_giro_1		;d373   ; si: adelante, a 0xD37C: ya puede hacer caso a los mandos
	ld (ix+008h),l		;d375   ; guarda por donde va el giro
	ld (ix+009h),h		;d378   ; guarda por donde va el giro, byte alto
	ret			;d37b   ; fin de un_paso_del_giro
un_paso_del_giro_1:
	ld (ix+007h),000h		;d37c   ; ya puede hacer caso a los mandos
	ret			;d380   ; fin de un_paso_del_giro
a_la_derecha:		; Si ya mira hacia alli y hay sitio; si no, se gira
	ld a,(ix+004h)		;d381   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 001h		;d384   ; ya mira a la derecha?
	jr nz,a_la_derecha_2		;d386   ; no: adelante, a 0xD396: pide girarse a la derecha
	call cabe_a_la_derecha		;d388   ; la pared no le deja
	jr z,a_la_derecha_1		;d38b   ; si: adelante, a 0xD393: uno de cuatro pasos, segun hacia donde mire
	inc (ix+001h)		;d38d   ; una casilla a la derecha
	call la_vista_le_sigue		;d390   ; y la vista detras, si hace falta
a_la_derecha_1:
	jp pinta_al_buzo_nadando		;d393   ; uno de cuatro pasos, segun hacia donde mire
a_la_derecha_2:
	ld (ix+007h),002h		;d396   ; pide girarse a la derecha
	jp empieza_a_girar		;d39a   ; los pasos dependen de como estaba y de como quiere ponerse
a_la_izquierda:		; Si ya mira hacia alli y hay sitio; si no, se gira
	ld a,(ix+004h)		;d39d   ; hacia donde mira: izquierda, derecha, arriba o abajo
	and a			;d3a0   ; es cero? (hacia donde mira)
	jr nz,a_la_izquierda_2		;d3a1   ; no: adelante, a 0xD3B1: pide girarse a la izquierda
	call cabe_a_la_izquierda		;d3a3   ; la casilla que tiene delante
	jr z,a_la_izquierda_1		;d3a6   ; si: adelante, a 0xD3AE: uno de cuatro pasos, segun hacia donde mire
	dec (ix+001h)		;d3a8   ; la columna del buzo, uno menos
	call la_vista_le_sigue		;d3ab   ; cuando el buzo se acerca a un canto de la ventana
a_la_izquierda_1:
	jp pinta_al_buzo_nadando		;d3ae   ; uno de cuatro pasos, segun hacia donde mire
a_la_izquierda_2:
	ld (ix+007h),001h		;d3b1   ; pide girarse a la izquierda
	jp empieza_a_girar		;d3b5   ; los pasos dependen de como estaba y de como quiere ponerse
hacia_abajo:		; Si ya mira hacia alli y hay sitio; si no, se gira
	ld a,(ix+004h)		;d3b8   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 003h		;d3bb   ; hacia donde mira: 3?
	jr nz,hacia_abajo_2		;d3bd   ; no: adelante, a 0xD3CD: pide girarse hacia abajo
	call cabe_hacia_abajo		;d3bf   ; las dos casillas de debajo
	jr z,hacia_abajo_1		;d3c2   ; si: adelante, a 0xD3CA: uno de cuatro pasos, segun hacia donde mire
	inc (ix+002h)		;d3c4   ; la fila del buzo, uno mas
	call la_vista_le_sigue		;d3c7   ; cuando el buzo se acerca a un canto de la ventana
hacia_abajo_1:
	jp pinta_al_buzo_nadando		;d3ca   ; uno de cuatro pasos, segun hacia donde mire
hacia_abajo_2:
	ld (ix+007h),004h		;d3cd   ; pide girarse hacia abajo
	jp empieza_a_girar		;d3d1   ; los pasos dependen de como estaba y de como quiere ponerse
hacia_arriba:		; Si ya mira hacia alli y hay sitio; si no, se gira
	ld a,(ix+004h)		;d3d4   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 002h		;d3d7   ; hacia donde mira: 2?
	jr nz,hacia_arriba_2		;d3d9   ; no: adelante, a 0xD3E9: pide girarse hacia arriba
	call cabe_hacia_arriba		;d3db   ; las dos casillas de encima
	jr z,hacia_arriba_1		;d3de   ; si: adelante, a 0xD3E6: uno de cuatro pasos, segun hacia donde mire
	dec (ix+002h)		;d3e0   ; la fila del buzo, uno menos
	call la_vista_le_sigue		;d3e3   ; cuando el buzo se acerca a un canto de la ventana
hacia_arriba_1:
	jp pinta_al_buzo_nadando		;d3e6   ; uno de cuatro pasos, segun hacia donde mire
hacia_arriba_2:
	ld (ix+007h),003h		;d3e9   ; pide girarse hacia arriba
	jp empieza_a_girar		;d3ed   ; los pasos dependen de como estaba y de como quiere ponerse
arriba_a_la_derecha:		; En diagonal, sin girarse si ya mira a uno de los dos lados
	ld a,(ix+004h)		;d3f0   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 001h		;d3f3   ; hacia donde mira: 1?
	jr nz,arriba_a_la_derecha_3		;d3f5   ; no: adelante, a 0xD408: cinco filas de dos
	call cabe_arriba_a_la_derecha		;d3f7   ; tumbado
	jr z,arriba_a_la_derecha_2		;d3fa   ; si: adelante, a 0xD405: uno de cuatro pasos, segun hacia donde mire
arriba_a_la_derecha_1:
	inc (ix+001h)		;d3fc   ; la columna del buzo, uno mas
	dec (ix+002h)		;d3ff   ; la fila del buzo, uno menos
	call la_vista_le_sigue		;d402   ; cuando el buzo se acerca a un canto de la ventana
arriba_a_la_derecha_2:
	jp pinta_al_buzo_nadando		;d405   ; uno de cuatro pasos, segun hacia donde mire
arriba_a_la_derecha_3:
	cp 002h		;d408   ; hacia donde mira: 2?
	jr nz,arriba_a_la_derecha_4		;d40a   ; no: adelante, a 0xD413: el giro que esta dando: 2
	call cabe_arriba_a_la_derecha_de_pie		;d40c   ; cinco filas de dos
	jr z,arriba_a_la_derecha_2		;d40f   ; si: atras, a 0xD405: uno de cuatro pasos, segun hacia donde mire
	jr arriba_a_la_derecha_1		;d411   ; atras, a 0xD3FC: la columna del buzo, uno mas
arriba_a_la_derecha_4:
	ld (ix+007h),002h		;d413   ; el giro que esta dando: 2
	jp empieza_a_girar		;d417   ; los pasos dependen de como estaba y de como quiere ponerse
abajo_a_la_derecha:		; En diagonal, sin girarse si ya mira a uno de los dos lados
	ld a,(ix+004h)		;d41a   ; hacia donde mira: izquierda, derecha, arriba o abajo
	cp 001h		;d41d   ; hacia donde mira: 1?
	jr nz,abajo_a_la_derecha_3		;d41f   ; no: adelante, a 0xD432: cinco filas de dos
	call cabe_abajo_a_la_derecha		;d421   ; tumbado
	jr z,abajo_a_la_derecha_2		;d424   ; si: adelante, a 0xD42F: uno de cuatro pasos, segun hacia donde mire
abajo_a_la_derecha_1:
	inc (ix+001h)		;d426   ; la columna del buzo, uno mas
	inc (ix+002h)		;d429   ; la fila del buzo, uno mas
	call la_vista_le_sigue		;d42c   ; cuando el buzo se acerca a un canto de la ventana
abajo_a_la_derecha_2:
	jp pinta_al_buzo_nadando		;d42f   ; uno de cuatro pasos, segun hacia donde mire
abajo_a_la_derecha_3:
	cp 003h		;d432   ; hacia donde mira: 3?
	jr nz,abajo_a_la_derecha_4		;d434   ; no: adelante, a 0xD43D: el giro que esta dando: 2
	call cabe_abajo_a_la_derecha_de_pie		;d436   ; cinco filas de dos
	jr z,abajo_a_la_derecha_2		;d439   ; si: atras, a 0xD42F: uno de cuatro pasos, segun hacia donde mire
	jr abajo_a_la_derecha_1		;d43b   ; atras, a 0xD426: la columna del buzo, uno mas
abajo_a_la_derecha_4:
	ld (ix+007h),002h		;d43d   ; el giro que esta dando: 2
	jp empieza_a_girar		;d441   ; los pasos dependen de como estaba y de como quiere ponerse
arriba_a_la_izquierda:		; En diagonal, sin girarse si ya mira a uno de los dos lados
	ld a,(ix+004h)		;d444   ; hacia donde mira: izquierda, derecha, arriba o abajo
	and a			;d447   ; es cero? (hacia donde mira)
	jr nz,arriba_a_la_izquierda_3		;d448   ; no: adelante, a 0xD45B: cinco filas de dos
	call cabe_arriba_a_la_izquierda		;d44a   ; tumbado
	jr z,arriba_a_la_izquierda_2		;d44d   ; si: adelante, a 0xD458: uno de cuatro pasos, segun hacia donde mire
arriba_a_la_izquierda_1:
	dec (ix+001h)		;d44f   ; la columna del buzo, uno menos
	dec (ix+002h)		;d452   ; la fila del buzo, uno menos
	call la_vista_le_sigue		;d455   ; cuando el buzo se acerca a un canto de la ventana
arriba_a_la_izquierda_2:
	jp pinta_al_buzo_nadando		;d458   ; uno de cuatro pasos, segun hacia donde mire
arriba_a_la_izquierda_3:
	cp 002h		;d45b   ; 2?
	jr nz,arriba_a_la_izquierda_4		;d45d   ; no: adelante, a 0xD466: el giro que esta dando: 1
	call cabe_arriba_a_la_izquierda_de_pie		;d45f   ; cinco filas de dos
	jr z,arriba_a_la_izquierda_2		;d462   ; si: atras, a 0xD458: uno de cuatro pasos, segun hacia donde mire
	jr arriba_a_la_izquierda_1		;d464   ; atras, a 0xD44F: la columna del buzo, uno menos
arriba_a_la_izquierda_4:
	ld (ix+007h),001h		;d466   ; el giro que esta dando: 1
	jp empieza_a_girar		;d46a   ; los pasos dependen de como estaba y de como quiere ponerse
abajo_a_la_izquierda:		; En diagonal, sin girarse si ya mira a uno de los dos lados
	ld a,(ix+004h)		;d46d   ; hacia donde mira: izquierda, derecha, arriba o abajo
	and a			;d470   ; es cero? (hacia donde mira)
	jr nz,abajo_a_la_izquierda_3		;d471   ; no: adelante, a 0xD484: cinco filas de dos
	call cabe_abajo_a_la_izquierda		;d473   ; tumbado
	jr z,abajo_a_la_izquierda_2		;d476   ; si: adelante, a 0xD481: uno de cuatro pasos, segun hacia donde mire
abajo_a_la_izquierda_1:
	dec (ix+001h)		;d478   ; la columna del buzo, uno menos
	inc (ix+002h)		;d47b   ; la fila del buzo, uno mas
	call la_vista_le_sigue		;d47e   ; cuando el buzo se acerca a un canto de la ventana
abajo_a_la_izquierda_2:
	jp pinta_al_buzo_nadando		;d481   ; uno de cuatro pasos, segun hacia donde mire
abajo_a_la_izquierda_3:
	cp 003h		;d484   ; 3?
	jr nz,abajo_a_la_izquierda_4		;d486   ; no: adelante, a 0xD48F: el giro que esta dando: 1
	call cabe_abajo_a_la_izquierda_de_pie		;d488   ; cinco filas de dos
	jr z,abajo_a_la_izquierda_2		;d48b   ; si: atras, a 0xD481: uno de cuatro pasos, segun hacia donde mire
	jr abajo_a_la_izquierda_1		;d48d   ; atras, a 0xD478: la columna del buzo, uno menos
abajo_a_la_izquierda_4:
	ld (ix+007h),001h		;d48f   ; el giro que esta dando: 1
	jp empieza_a_girar		;d493   ; los pasos dependen de como estaba y de como quiere ponerse
dispara_el_arpon:		; Si no hay otro en el agua y queda alguno
	push ix		;d496   ; guarda IX: hace falta para otra cosa (si lo hay, donde esta y hacia donde va)
	ld ix,0d90eh		;d498   ; si lo hay, donde esta y hacia donde va
	ld a,(ix+000h)		;d49c   ; el arpon
	pop ix		;d49f   ; IX otra vez: uno en el agua cada vez
	and a			;d4a1   ; es cero? (el arpon)
	ret nz			;d4a2   ; uno en el agua cada vez
	ld a,(0cf90h)		;d4a3   ; los arpones que quedan, mas dos
	dec a			;d4a6   ; los arpones que quedan, mas dos - 1
	dec a			;d4a7   ; el que queda se cuenta con dos de mas
	ret z			;d4a8   ; no quedan
	inc a			;d4a9   ; los arpones que quedan, mas dos + 1
	ld (0cf90h),a		;d4aa   ; guarda los arpones que quedan, mas dos
	ld a,002h		;d4ad   ; el sonido del disparo
	ld (0f2c6h),a		;d4af   ; guarda el sonido que se pide
	ld a,(ix+004h)		;d4b2   ; hacia donde mira: izquierda, derecha, arriba o abajo
	and a			;d4b5   ; es cero? (hacia donde mira)
	jr z,dispara_el_arpon_1		;d4b6   ; si: adelante, a 0xD4CA: la columna del buzo
	dec a			;d4b8   ; a la derecha?
	jr z,dispara_el_arpon_2		;d4b9   ; si: adelante, a 0xD4D4: la columna del buzo
	dec a			;d4bb   ; hacia arriba?
	jr z,dispara_el_arpon_3		;d4bc   ; si: adelante, a 0xD4E0: la columna del buzo
	ld c,(ix+001h)		;d4be   ; la columna del buzo
	ld a,(ix+002h)		;d4c1   ; la fila del buzo
	add a,003h		;d4c4   ; hacia abajo: sale por la cabeza, tres filas mas alla
	ld b,a			;d4c6   ; la fila del buzo, a B
	inc c			;d4c7   ; la columna del buzo + 1
	jr dispara_el_arpon_4		;d4c8   ; adelante, a 0xD4E8: va hacia donde mira el buzo
dispara_el_arpon_1:
	ld c,(ix+001h)		;d4ca   ; la columna del buzo
	inc c			;d4cd   ; la columna del buzo + 1
	ld b,(ix+002h)		;d4ce   ; la fila del buzo
	inc b			;d4d1   ; la fila del buzo + 1
	jr dispara_el_arpon_4		;d4d2   ; adelante, a 0xD4E8: va hacia donde mira el buzo
dispara_el_arpon_2:
	ld a,(ix+001h)		;d4d4   ; la columna del buzo
	add a,003h		;d4d7   ; hacia la derecha: sale por la punta
	ld c,a			;d4d9   ; la columna del buzo, a C
	ld b,(ix+002h)		;d4da   ; la fila del buzo
	inc b			;d4dd   ; la fila del buzo + 1
	jr dispara_el_arpon_4		;d4de   ; adelante, a 0xD4E8: va hacia donde mira el buzo
dispara_el_arpon_3:
	ld c,(ix+001h)		;d4e0   ; la columna del buzo
	ld b,(ix+002h)		;d4e3   ; la fila del buzo
	inc b			;d4e6   ; la fila del buzo + 1
	inc c			;d4e7   ; la columna del buzo + 1
dispara_el_arpon_4:
	ld a,(ix+004h)		;d4e8   ; va hacia donde mira el buzo
suelta_el_arpon:		; En la casilla C, B y hacia donde mira el buzo
	push ix		;d4eb   ; guarda IX: hace falta para otra cosa (si lo hay, donde esta y hacia donde va)
	ld ix,0d90eh		;d4ed   ; si lo hay, donde esta y hacia donde va
	ld (ix+000h),002h		;d4f1   ; dos: hay arpon
	ld (ix+001h),c		;d4f5   ; guarda la columna del buzo
	ld (ix+002h),b		;d4f8   ; guarda la fila del buzo
	ld (ix+004h),a		;d4fb   ; guarda hacia donde mira: izquierda, derecha, arriba o abajo
	pop ix		;d4fe   ; IX otra vez, como en 0xD4EB
	ret			;d500   ; fin de suelta_el_arpon
la_vista_le_sigue:		; Cuando el buzo se acerca a un canto de la ventana
	ld a,(0cf86h)		;d501   ; la fila de arriba
	add a,004h		;d504   ; cuatro casillas de margen por arriba
	ld b,a			;d506   ; la fila del mapa que se ve arriba, a B
	add a,002h		;d507   ; y dos mas: por ahi se mueve sin arrastrar la vista
	ld c,a			;d509   ; la fila del mapa que se ve arriba, a C
	ld a,(0cf85h)		;d50a   ; la columna de la izquierda
	add a,008h		;d50d   ; ocho casillas de margen
	ld d,a			;d50f   ; la columna del mapa que se ve a la izquierda, a D
	add a,007h		;d510   ; y siete mas
	ld e,a			;d512   ; la columna del mapa que se ve a la izquierda, a E
	ld a,(ix+001h)		;d513   ; la columna del buzo
	cp 0feh		;d516   ; si se ha salido por la izquierda, no se mira
	jr nc,la_vista_le_sigue_1		;d518   ; no: adelante, a 0xD520: la fila del buzo
	cp d			;d51a   ; se acerca al canto izquierdo
	jr c,la_vista_le_sigue_2		;d51b   ; si: adelante, a 0xD52A: una casilla a la izquierda
	cp e			;d51d   ; se acerca al canto derecho
	jr nc,la_vista_le_sigue_3		;d51e   ; no: adelante, a 0xD531: una a la derecha
la_vista_le_sigue_1:
	ld a,(ix+002h)		;d520   ; la fila del buzo
	cp b			;d523   ; se acerca al canto de arriba
	jr z,la_vista_le_sigue_4		;d524   ; si: adelante, a 0xD538: una hacia arriba
	cp c			;d526   ; se acerca al de abajo
	jr z,la_vista_le_sigue_5		;d527   ; si: adelante, a 0xD53E: una hacia abajo
	ret			;d529   ; fin de la_vista_le_sigue
la_vista_le_sigue_2:
	ld a,0ffh		;d52a   ; una casilla a la izquierda, a la vuelta que viene
	ld (0cf83h),a		;d52c   ; guarda lo que falta por mover la vista a lo ancho
	jr la_vista_le_sigue_1		;d52f   ; atras, a 0xD520: la fila del buzo
la_vista_le_sigue_3:
	ld a,001h		;d531   ; una a la derecha
	ld (0cf83h),a		;d533   ; guarda lo que falta por mover la vista a lo ancho
	jr la_vista_le_sigue_1		;d536   ; atras, a 0xD520: la fila del buzo
la_vista_le_sigue_4:
	ld a,0ffh		;d538   ; una hacia arriba
	ld (0cf84h),a		;d53a   ; guarda lo que falta por mover la vista a lo alto
	ret			;d53d   ; fin de la_vista_le_sigue
la_vista_le_sigue_5:
	ld a,001h		;d53e   ; una hacia abajo
	ld (0cf84h),a		;d540   ; guarda lo que falta por mover la vista a lo alto
	ret			;d543   ; fin de la_vista_le_sigue
pinta_una_figura:		; La A, en la casilla C, B; con el bit 7, del reves
	push af			;d544   ; guarda A y banderas: hace falta para otra cosa (de la figura, para luego)
	ex af,af'			;d545   ; guarda A en el otro juego: de la figura, para luego
	pop af			;d546   ; el numero de la figura, para luego
	call ficha_de_la_figura		;d547   ; DE, sus puntos
	ld a,d			;d54a
	ld (0cf8eh),a		;d54b   ; guarda el alto de la figura
	ld a,e			;d54e
	ld (0cf8fh),a		;d54f   ; guarda el ancho de la figura
	ld (0cf8bh),hl		;d552   ; donde van sus puntos
	call mira_si_se_ve		;d555   ; si no se ve, de aqui ya no se pasa
	call sitio_en_el_bufer		;d558   ; su sitio en el bufer
	ex af,af'			;d55b   ; recupera el A guardado: el bit 7: del reves
	bit 7,a		;d55c   ; el bit 7: del reves
	jp nz,pinta_la_figura_del_reves		;d55e   ; no: empieza por su ultima linea
	ld a,(0cf8eh)		;d561   ; el alto de la figura
	ld b,a			;d564   ; el alto de la figura, a B
	ld a,(0cf8fh)		;d565   ; el ancho de la figura
	ld c,a			;d568   ; el ancho de la figura, a C
	ld de,(0cf8bh)		;d569   ; donde estan los puntos de la figura
una_linea_de_la_figura:		; Primero las mascaras y luego los puntos
	push bc			;d56d   ; guarda BC: hace falta para otra cosa (la linea de la ventana)
	push hl			;d56e   ; guarda HL: hace falta para otra cosa (la linea de la ventana)
	ld a,(0cf96h)		;d56f   ; la linea de la ventana
	cp 0a0h		;d572   ; 160 lineas: por debajo no se pinta
	jr nc,una_linea_de_la_figura_4		;d574   ; no: adelante, a 0xD59E: el ancho de la figura
	push hl			;d576   ; guarda HL: hace falta para otra cosa (la mascara deja lo que hay fuera)
	ld a,c			;d577
	ex af,af'			;d578   ; guarda A en el otro juego: la mascara deja lo que hay fuera de la figura
una_linea_de_la_figura_1:
	ld a,(de)			;d579   ; la mascara deja lo que hay fuera de la figura
	and (hl)			;d57a
	ld (hl),a			;d57b   ; lo guarda donde apunta HL: la mascara deja lo que hay fuera
	inc hl			;d57c   ; HL al byte siguiente, para la proxima
	inc de			;d57d   ; DE al byte siguiente de donde estan los puntos de la figura
	dec c			;d57e
	jp nz,una_linea_de_la_figura_1		;d57f   ; no: atras, a 0xD579: la mascara deja lo que hay fuera
	ex af,af'			;d582   ; recupera el A guardado: y encima, los puntos
	ld c,a			;d583
	pop hl			;d584   ; HL otra vez: y encima, los puntos
una_linea_de_la_figura_2:
	ld a,(de)			;d585   ; y encima, los puntos
	or (hl)			;d586
	ld (hl),a			;d587   ; lo guarda donde apunta HL: y encima, los puntos
	inc hl			;d588   ; HL al byte siguiente, para la proxima
	inc de			;d589   ; DE al byte siguiente de donde estan los puntos de la figura
	dec c			;d58a
	jp nz,una_linea_de_la_figura_2		;d58b   ; no: atras, a 0xD585: y encima, los puntos
	pop hl			;d58e   ; HL otra vez: la linea de abajo, en el bufer
	ld bc,00020h		;d58f   ; 32: para sumarlo
	add hl,bc			;d592   ; la linea de abajo, en el bufer
una_linea_de_la_figura_3:
	ld a,(0cf96h)		;d593   ; la linea de la ventana en la que se pinta
	inc a			;d596   ; la linea de la ventana en la que se pinta + 1
	ld (0cf96h),a		;d597   ; guarda la linea de la ventana en la que se pinta
	pop bc			;d59a   ; BC otra vez, como en 0xD56D
	djnz una_linea_de_la_figura		;d59b   ; repite desde 0xD56D, B vueltas: la linea de la ventana
	ret			;d59d   ; fin de una_linea_de_la_figura
una_linea_de_la_figura_4:
	ld a,(0cf8fh)		;d59e   ; el ancho de la figura
	add a,a			;d5a1   ; dos veces el ancho: se salta la mascara y los puntos
	ld l,a			;d5a2   ; el ancho de la figura + el ancho de la figura, a L
	ld h,000h		;d5a3
	add hl,de			;d5a5   ; HL + DE
	ex de,hl			;d5a6   ; HL pasa a DE, y al reves
	pop hl			;d5a7   ; saca HL, que se guardo antes de llegar aqui
	jr una_linea_de_la_figura_3		;d5a8   ; atras, a 0xD593: la linea de la ventana en la que se pinta
pinta_la_figura_del_reves:		; Empieza por su ultima linea
	ld a,(0cf8fh)		;d5aa   ; el ancho de la figura
	add a,a			;d5ad   ; lo que ocupa cada linea
	push hl			;d5ae   ; guarda HL: hace falta para otra cosa (donde estan los puntos de la figura)
	ld hl,(0cf8bh)		;d5af   ; donde estan los puntos de la figura
	ld e,a			;d5b2   ; el ancho de la figura + el ancho de la figura, a E
	ld d,000h		;d5b3   ; D a cero: solo cuenta E
	ld a,(0cf8eh)		;d5b5   ; el alto de la figura
	dec a			;d5b8   ; desde la ultima
pinta_la_figura_del_reves_1:
	add hl,de			;d5b9   ; suma una linea entera cada vez
	dec a			;d5ba   ; el alto de la figura - 1
	jr nz,pinta_la_figura_del_reves_1		;d5bb   ; no: atras, a 0xD5B9: suma una linea entera cada vez
	ld (0cf8bh),hl		;d5bd   ; guarda donde estan los puntos de la figura
	pop hl			;d5c0   ; HL otra vez: el alto de la figura
	ld a,(0cf8eh)		;d5c1   ; el alto de la figura
	ld b,a			;d5c4   ; el alto de la figura, a B
	ld a,(0cf8fh)		;d5c5   ; el ancho de la figura
	ld c,a			;d5c8   ; el ancho de la figura, a C
	ld de,(0cf8bh)		;d5c9   ; donde estan los puntos de la figura
una_linea_del_reves:		; Primero las mascaras y luego los puntos
	push bc			;d5cd   ; guarda BC: hace falta para otra cosa (la linea de la ventana)
	push hl			;d5ce   ; guarda HL: hace falta para otra cosa (la linea de la ventana)
	ld a,(0cf96h)		;d5cf   ; la linea de la ventana en la que se pinta
	cp 0a0h		;d5d2   ; la linea de la ventana en la que se pinta: 0xA0?
	jr nc,una_linea_del_reves_4		;d5d4   ; no: adelante, a 0xD60A: el ancho de la figura
	push hl			;d5d6   ; guarda HL: hace falta para otra cosa
	ld a,c			;d5d7
	ex af,af'			;d5d8   ; guarda A en el otro juego
una_linea_del_reves_1:
	ld a,(de)			;d5d9   ; lee donde estan los puntos de la figura
	and (hl)			;d5da
	ld (hl),a			;d5db   ; lo guarda donde apunta HL
	inc hl			;d5dc   ; HL al byte siguiente, para la proxima
	inc de			;d5dd   ; DE al byte siguiente de donde estan los puntos de la figura
	dec c			;d5de
	jp nz,una_linea_del_reves_1		;d5df   ; no: atras, a 0xD5D9
	ex af,af'			;d5e2   ; recupera el A guardado
	ld c,a			;d5e3
	pop hl			;d5e4   ; HL otra vez, como en 0xD5D6
una_linea_del_reves_2:
	ld a,(de)			;d5e5   ; lee donde estan los puntos de la figura
	or (hl)			;d5e6
	ld (hl),a			;d5e7   ; lo guarda donde apunta HL
	inc hl			;d5e8   ; HL al byte siguiente, para la proxima
	inc de			;d5e9   ; DE al byte siguiente de donde estan los puntos de la figura
	dec c			;d5ea
	jp nz,una_linea_del_reves_2		;d5eb   ; no: atras, a 0xD5E5
	pop hl			;d5ee   ; HL otra vez: el ancho de la figura
	ld bc,00020h		;d5ef   ; 32: para sumarlo
	add hl,bc			;d5f2   ; HL + 32: para sumarlo
	ld a,(0cf8fh)		;d5f3   ; el ancho de la figura
	add a,a			;d5f6   ; dos lineas hacia atras: la que se acaba de leer y la anterior
una_linea_del_reves_3:
	add a,a			;d5f7   ; por cuatro el ancho
	ld c,a			;d5f8   ; el ancho de la figura + el + el ancho de la, a C
	ld b,000h		;d5f9
	ex de,hl			;d5fb   ; HL pasa a DE, y al reves
	sbc hl,bc		;d5fc   ; HL - BC
	ex de,hl			;d5fe   ; HL pasa a DE, y al reves
	ld a,(0cf96h)		;d5ff   ; la linea de la ventana en la que se pinta
	inc a			;d602   ; la linea de la ventana en la que se pinta + 1
	ld (0cf96h),a		;d603   ; guarda la linea de la ventana en la que se pinta
	pop bc			;d606   ; BC otra vez, como en 0xD5CD
	djnz una_linea_del_reves		;d607   ; repite desde 0xD5CD, B vueltas: la linea de la ventana
	ret			;d609   ; fin de una_linea_del_reves
una_linea_del_reves_4:
	ld a,(0cf8fh)		;d60a   ; el ancho de la figura
	pop hl			;d60d   ; saca HL, que se guardo antes de llegar aqui
	jr una_linea_del_reves_3		;d60e   ; atras, a 0xD5F7: por cuatro el ancho
mira_si_se_ve:		; Si no toca la ventana, no vuelve a quien la llama: vuelve al de antes
	ld a,(0cf86h)		;d610   ; la fila del mapa que se ve arriba
	and 0fch		;d613   ; la fila de arriba, de cuatro en cuatro
	ld e,a			;d615   ; la fila del mapa que se ve arriba, a E
	ld a,b			;d616
	sub e			;d617   ; en que fila de la ventana cae
	sla a		;d618   ; A: x 2
	sla a		;d61a   ; A: x 2
	sla a		;d61c   ; por ocho: en lineas
	ld (0cf96h),a		;d61e   ; guarda la linea de la ventana en la que se pinta
	jr nc,mira_si_se_ve_1		;d621   ; empieza por encima de la ventana?
	ld e,a			;d623
	ld a,(0cf8eh)		;d624   ; el alto de la figura
	add a,e			;d627   ; el alto de la figura + E
	jr nc,mira_si_se_ve_4		;d628   ; si acaba tambien por encima, no se ve
	ld b,000h		;d62a   ; se ve a medias, desde la fila 0
	jr mira_si_se_ve_2		;d62c   ; adelante, a 0xD639: de momento, no se sale
mira_si_se_ve_1:
	cp 0a0h		;d62e   ; por debajo no se ve
	jr nc,mira_si_se_ve_4		;d630   ; no: adelante, a 0xD658: quita de la pila la vuelta
	srl a		;d632   ; A: entre 2
	srl a		;d634   ; A: entre 2
	srl a		;d636   ; A: entre 2
	ld b,a			;d638
mira_si_se_ve_2:
	xor a			;d639   ; de momento, no se sale
	ld (0cf97h),a		;d63a   ; guarda las columnas que la figura se sale por la izquierda
	ld a,(0cf85h)		;d63d   ; la columna del mapa que se ve a la izquierda
	ld e,a			;d640   ; la columna del mapa que se ve a la izquierda, a E
	ld a,c			;d641
	sub e			;d642   ; en que columna de la ventana cae
	jr nc,mira_si_se_ve_3		;d643   ; si es negativa, se sale por la izquierda
	ld (0cf97h),a		;d645   ; guarda las columnas que la figura se sale por la izquierda
	ld e,a			;d648
	ld a,(0cf8fh)		;d649   ; el ancho de la figura
	add a,e			;d64c   ; si acaba tambien por la izquierda, no se ve
	jr nc,mira_si_se_ve_4		;d64d   ; no: adelante, a 0xD658: quita de la pila la vuelta
	ld c,000h		;d64f   ; se ve a medias, desde la columna 0
	ret			;d651   ; fin de mira_si_se_ve
mira_si_se_ve_3:
	cp 01ch		;d652   ; 28 columnas: mas alla no se ve
	jr nc,mira_si_se_ve_4		;d654   ; no: adelante, a 0xD658: quita de la pila la vuelta
	ld c,a			;d656
	ret			;d657   ; fin de mira_si_se_ve
mira_si_se_ve_4:
	pop af			;d658   ; quita de la pila la vuelta a pinta_una_figura: vuelve a quien la llamo
	ret			;d659   ; fin de mira_si_se_ve
ficha_de_la_figura:		; DE, sus puntos; D, su alto; E, su ancho
	ld hl,0d196h		;d65a   ; sesenta y una
	and 07fh		;d65d   ; el bit 7 no cuenta
	jr z,ficha_de_la_figura_1		;d65f   ; si: adelante, a 0xD667
	add a,a			;d661   ; x 4: el bit 7 no cuenta
	add a,a			;d662   ; x 4: el bit 7 no cuenta
	ld e,a			;d663   ; cuatro bytes por figura
	ld d,000h		;d664   ; D a cero: solo cuenta E
	add hl,de			;d666   ; sesenta y una + DE
ficha_de_la_figura_1:
	ld e,(hl)			;d667   ; E, byte bajo de sesenta
	inc hl			;d668   ; HL al byte siguiente de sesenta
	ld d,(hl)			;d669   ; D, byte alto de sesenta
	inc hl			;d66a   ; HL al byte siguiente de sesenta
	ld a,(hl)			;d66b   ; lee sesenta
	inc hl			;d66c   ; HL al byte siguiente de sesenta
	ld l,(hl)			;d66d   ; L, de sesenta y una
	ld h,a			;d66e   ; el alto
	ex de,hl			;d66f   ; DE, los puntos
	ret			;d670   ; fin de ficha_de_la_figura
sitio_en_el_bufer:		; HL, para la linea B y la columna C
	sla b		;d671   ; B: x 2
	sla b		;d673   ; B: x 2
	sla b		;d675   ; por ocho: a lineas
	ld l,b			;d677
	ld h,000h		;d678   ; H a cero, para multiplicar solo L
	add hl,hl			;d67a   ; x 32: por ocho: a lineas
	add hl,hl			;d67b   ; x 32: por ocho: a lineas
	add hl,hl			;d67c   ; x 32: por ocho: a lineas
	add hl,hl			;d67d   ; x 32: por ocho: a lineas
	add hl,hl			;d67e   ; 32 bytes por linea
	ld b,000h		;d67f   ; B a cero: solo cuenta C
	add hl,bc			;d681   ; HL + BC
	ld bc,08f80h		;d682   ; 28800 menos, al sumarlo
	add hl,bc			;d685   ; el bufer de los puntos
	ld a,(0cf85h)		;d686   ; la columna del mapa que se ve a la izquierda
	and 003h		;d689   ; lo que la vista tiene de mas sobre la pieza
	ld c,a			;d68b   ; la columna del mapa que se ve a la izquierda, a C
	ld b,000h		;d68c   ; B a cero: solo cuenta C
	add hl,bc			;d68e   ; 28800 menos, al sumarlo + BC
	push af			;d68f   ; guarda A y banderas: hace falta para otra cosa (las columnas que la figura se sale)
	ld a,(0cf97h)		;d690   ; las columnas que la figura se sale por la izquierda
	neg		;d693   ; las columnas que la figura se sale por la, con el signo cambiado
	ld c,a			;d695   ; las columnas que la figura se sale por la, a C
	xor a			;d696   ; A a cero, y sin acarreo
	ld b,a			;d697
	sbc hl,bc		;d698   ; lo que se sale por la izquierda, para restarlo
	pop af			;d69a   ; A y banderas otra vez, como en 0xD68F
	ret			;d69b   ; fin de sitio_en_el_bufer

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El color del MSX para cada uno, sin brillo y con
;   brillo
;   0xd69c..0xd6ac  (16 bytes)
DATA_colores_del_spectrum:
	defb 001h,004h,006h,00dh,00ch,005h,00ah,00eh,001h,004h,006h,008h,002h,007h,00bh,00fh	; d69c  ................

; ======================================================================
; CODIGO 0xd6ac..0xd904  (600 bytes)
; ======================================================================


cabe_a_la_derecha:		; La casilla que tiene delante
	ld b,(ix+002h)		;d6ac   ; la fila del buzo
	ld c,(ix+001h)		;d6af   ; la columna del buzo
	ld a,005h		;d6b2   ; lo que ocupa tumbado: cinco columnas
	ld (0cf8fh),a		;d6b4   ; guarda el ancho de la figura
	ld a,010h		;d6b7   ; y dieciseis lineas
	ld (0cf8eh),a		;d6b9   ; guarda el alto de la figura
	call mira_si_se_ve		;d6bc   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d6bf   ; la fila de en medio
	ld a,005h		;d6c0   ; cinco columnas mas alla
	add a,c			;d6c2   ; cinco columnas mas alla + C
	ld c,a			;d6c3
	ld h,001h		;d6c4   ; una fila y una columna
	ld l,001h		;d6c6
	jp mira_ese_hueco		;d6c8   ; H filas de L casillas
cabe_a_la_izquierda:		; La casilla que tiene delante
	ld b,(ix+002h)		;d6cb   ; la fila del buzo
	ld c,(ix+001h)		;d6ce   ; la columna del buzo
	ld a,005h		;d6d1   ; 5, para el ancho de la figura
	ld (0cf8fh),a		;d6d3   ; guarda el ancho de la figura
	ld a,010h		;d6d6   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;d6d8   ; guarda el alto de la figura
	call mira_si_se_ve		;d6db   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d6de
	dec c			;d6df
	ld h,001h		;d6e0
	ld l,001h		;d6e2
	jp mira_ese_hueco		;d6e4   ; H filas de L casillas
cabe_hacia_abajo:		; Las dos casillas de debajo
	ld b,(ix+002h)		;d6e7   ; la fila del buzo
	ld c,(ix+001h)		;d6ea   ; la columna del buzo
	ld a,002h		;d6ed   ; lo que ocupa de pie: dos columnas
	ld (0cf8fh),a		;d6ef   ; guarda el ancho de la figura
	ld a,028h		;d6f2   ; y cuarenta lineas
	ld (0cf8eh),a		;d6f4   ; guarda el alto de la figura
	call mira_si_se_ve		;d6f7   ; si no toca la ventana, no vuelve a quien la llama
	ld a,005h		;d6fa   ; cinco filas mas abajo
	add a,b			;d6fc   ; cinco filas mas abajo + B
	ld b,a			;d6fd
	ld h,001h		;d6fe   ; una fila y dos columnas
	ld l,002h		;d700
	jp mira_ese_hueco		;d702   ; H filas de L casillas
cabe_hacia_arriba:		; Las dos casillas de encima
	ld b,(ix+002h)		;d705   ; la fila del buzo
	ld c,(ix+001h)		;d708   ; la columna del buzo
	ld a,002h		;d70b   ; 2, para el ancho de la figura
	ld (0cf8fh),a		;d70d   ; guarda el ancho de la figura
	ld a,028h		;d710   ; 0x28, para el alto de la figura
	ld (0cf8eh),a		;d712   ; guarda el alto de la figura
	call mira_si_se_ve		;d715   ; si no toca la ventana, no vuelve a quien la llama
	dec b			;d718
	ld h,001h		;d719   ; una fila y dos columnas
	ld l,002h		;d71b
	jp mira_ese_hueco		;d71d   ; H filas de L casillas
cabe_arriba_a_la_derecha:		; Tumbado: dos filas de cinco
	ld b,(ix+002h)		;d720   ; la fila del buzo
	ld c,(ix+001h)		;d723   ; la columna del buzo
	ld a,005h		;d726   ; 5, para el ancho de la figura
	ld (0cf8fh),a		;d728   ; guarda el ancho de la figura
	ld a,010h		;d72b   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;d72d   ; guarda el alto de la figura
	call mira_si_se_ve		;d730   ; si no toca la ventana, no vuelve a quien la llama
	inc c			;d733
	dec b			;d734
	ld h,002h		;d735   ; dos filas y cinco columnas
	ld l,005h		;d737
	jp mira_ese_hueco		;d739   ; H filas de L casillas
cabe_abajo_a_la_derecha:		; Tumbado: una fila de cinco
	ld b,(ix+002h)		;d73c   ; la fila del buzo
	ld c,(ix+001h)		;d73f   ; la columna del buzo
	ld a,005h		;d742   ; 5, para el ancho de la figura
	ld (0cf8fh),a		;d744   ; guarda el ancho de la figura
	ld a,010h		;d747   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;d749   ; guarda el alto de la figura
	call mira_si_se_ve		;d74c   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d74f
	inc b			;d750
	inc c			;d751
	ld h,001h		;d752
	ld l,005h		;d754
	jp mira_ese_hueco		;d756   ; H filas de L casillas
cabe_arriba_a_la_izquierda:		; Tumbado: dos filas de cinco
	ld b,(ix+002h)		;d759   ; la fila del buzo
	ld c,(ix+001h)		;d75c   ; la columna del buzo
	ld a,005h		;d75f   ; 5, para el ancho de la figura
	ld (0cf8fh),a		;d761   ; guarda el ancho de la figura
	ld a,010h		;d764   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;d766   ; guarda el alto de la figura
	call mira_si_se_ve		;d769   ; si no toca la ventana, no vuelve a quien la llama
	dec c			;d76c
	dec b			;d76d
	ld h,002h		;d76e
	ld l,005h		;d770
	jp mira_ese_hueco		;d772   ; H filas de L casillas
cabe_abajo_a_la_izquierda:		; Tumbado: una fila de cinco
	ld b,(ix+002h)		;d775   ; la fila del buzo
	ld c,(ix+001h)		;d778   ; la columna del buzo
	ld a,005h		;d77b   ; 5, para el ancho de la figura
	ld (0cf8fh),a		;d77d   ; guarda el ancho de la figura
	ld a,010h		;d780   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;d782   ; guarda el alto de la figura
	call mira_si_se_ve		;d785   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d788
	inc b			;d789
	dec c			;d78a
	ld h,001h		;d78b
	ld l,005h		;d78d
	jp mira_ese_hueco		;d78f   ; H filas de L casillas
cabe_arriba_a_la_derecha_de_pie:		; Cinco filas de dos
	ld b,(ix+002h)		;d792   ; la fila del buzo
	ld c,(ix+001h)		;d795   ; la columna del buzo
	ld a,002h		;d798   ; 2, para el ancho de la figura
	ld (0cf8fh),a		;d79a   ; guarda el ancho de la figura
	ld a,028h		;d79d   ; 0x28, para el alto de la figura
	ld (0cf8eh),a		;d79f   ; guarda el alto de la figura
	call mira_si_se_ve		;d7a2   ; si no toca la ventana, no vuelve a quien la llama
	dec b			;d7a5
	inc c			;d7a6
	ld h,005h		;d7a7
	ld l,002h		;d7a9
	jp mira_ese_hueco		;d7ab   ; H filas de L casillas
cabe_arriba_a_la_izquierda_de_pie:		; Cinco filas de dos
	ld b,(ix+002h)		;d7ae   ; la fila del buzo
	ld c,(ix+001h)		;d7b1   ; la columna del buzo
	ld a,002h		;d7b4   ; 2, para el ancho de la figura
	ld (0cf8fh),a		;d7b6   ; guarda el ancho de la figura
	ld a,028h		;d7b9   ; 0x28, para el alto de la figura
	ld (0cf8eh),a		;d7bb   ; guarda el alto de la figura
	call mira_si_se_ve		;d7be   ; si no toca la ventana, no vuelve a quien la llama
	dec b			;d7c1
	dec c			;d7c2
	ld h,005h		;d7c3
	ld l,002h		;d7c5
	jp mira_ese_hueco		;d7c7   ; H filas de L casillas
cabe_abajo_a_la_derecha_de_pie:		; Cinco filas de dos
	ld b,(ix+002h)		;d7ca   ; la fila del buzo
	ld c,(ix+001h)		;d7cd   ; la columna del buzo
	ld a,002h		;d7d0   ; 2, para el ancho de la figura
	ld (0cf8fh),a		;d7d2   ; guarda el ancho de la figura
	ld a,028h		;d7d5   ; 0x28, para el alto de la figura
	ld (0cf8eh),a		;d7d7   ; guarda el alto de la figura
	call mira_si_se_ve		;d7da   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d7dd
	inc c			;d7de
	ld h,005h		;d7df
	ld l,002h		;d7e1
	jp mira_ese_hueco		;d7e3   ; H filas de L casillas
cabe_abajo_a_la_izquierda_de_pie:		; Cinco filas de dos
	ld b,(ix+002h)		;d7e6   ; la fila del buzo
	ld c,(ix+001h)		;d7e9   ; la columna del buzo
	ld a,002h		;d7ec   ; 2, para el ancho de la figura
	ld (0cf8fh),a		;d7ee   ; guarda el ancho de la figura
	ld a,028h		;d7f1   ; 0x28, para el alto de la figura
	ld (0cf8eh),a		;d7f3   ; guarda el alto de la figura
	call mira_si_se_ve		;d7f6   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;d7f9
	dec c			;d7fa
	ld h,005h		;d7fb
	ld l,002h		;d7fd
	jp mira_ese_hueco		;d7ff   ; H filas de L casillas
cabe_de_pie:		; Si hay sitio para girarse
	ld b,(ix+002h)		;d802   ; la fila del buzo
	ld c,(ix+001h)		;d805   ; la columna del buzo
	inc c			;d808   ; la columna del buzo + 1
	inc c			;d809   ; la columna del buzo + 1
	ld a,005h		;d80a   ; 5, para el ancho de la figura
	ld (0cf8fh),a		;d80c   ; guarda el ancho de la figura
	ld a,010h		;d80f   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;d811   ; guarda el alto de la figura
	call mira_si_se_ve		;d814   ; si no toca la ventana, no vuelve a quien la llama
	ld h,005h		;d817
	ld l,002h		;d819
	jp mira_ese_hueco		;d81b   ; H filas de L casillas
mira_ese_hueco:		; H filas de L casillas; con Z, hay pared
	call color_de_esa_casilla		;d81e   ; HL, su sitio en el bufer de los colores
	ex de,hl			;d821   ; HL pasa a DE: HL, su sitio en el bufer de los colores
mira_ese_hueco_1:
	push de			;d822   ; guarda DE: hace falta para otra cosa (el color de la casilla)
	push hl			;d823   ; guarda HL: hace falta para otra cosa (el color de la casilla)
mira_ese_hueco_2:
	ld a,(hl)			;d824   ; el color de la casilla
	bit 6,a		;d825   ; las paredes son lo unico que no lleva brillo
	jr z,mira_ese_hueco_3		;d827   ; si: adelante, a 0xD838: con Z: hay pared
	inc hl			;d829   ; la casilla de al lado
	dec e			;d82a   ; una columna menos
	jr nz,mira_ese_hueco_2		;d82b   ; no: atras, a 0xD824: el color de la casilla
	pop hl			;d82d   ; HL otra vez: 32 casillas por fila
	ld bc,00020h		;d82e   ; 32 casillas por fila
	add hl,bc			;d831   ; HL + 32 casillas por fila
	pop de			;d832   ; DE otra vez: una fila menos
	dec d			;d833   ; una fila menos
	jr nz,mira_ese_hueco_1		;d834   ; no: atras, a 0xD822: el color de la casilla
	inc d			;d836   ; con NZ: hay sitio
	ret			;d837   ; fin de mira_ese_hueco
mira_ese_hueco_3:
	pop hl			;d838   ; con Z: hay pared
	pop de			;d839   ; saca DE, que se guardo antes de llegar aqui
	xor a			;d83a   ; A a cero y Z
	ret			;d83b   ; sale con A a cero y Z de mira_ese_hueco
color_de_esa_casilla:		; HL, su sitio en el bufer de los colores
	push hl			;d83c   ; guarda HL: hace falta para otra cosa (32 casillas por fila)
	ld l,b			;d83d
	ld h,000h		;d83e   ; H a cero, para multiplicar solo L
	add hl,hl			;d840   ; HL x 2, y quedan 4
	add hl,hl			;d841   ; HL x 2, y quedan 3
	add hl,hl			;d842   ; 32 casillas por fila
	add hl,hl			;d843   ; x 32: 32 casillas por fila
	add hl,hl			;d844   ; x 32: 32 casillas por fila
	ld b,000h		;d845   ; B a cero: solo cuenta C
	add hl,bc			;d847   ; HL + BC
	ld bc,0a380h		;d848   ; el bufer de los colores
	add hl,bc			;d84b   ; HL + el bufer de los colores
	ld a,(0cf85h)		;d84c   ; la columna del mapa que se ve a la izquierda
	and 003h		;d84f   ; lo que la vista tiene de mas sobre la pieza
	ld c,a			;d851   ; la columna del mapa que se ve a la izquierda, a C
	ld b,000h		;d852   ; B a cero: solo cuenta C
	add hl,bc			;d854   ; el bufer de los colores + BC
	ld a,(0cf97h)		;d855   ; las columnas que la figura se sale por la izquierda
	neg		;d858   ; las columnas que la figura se sale por la, con el signo cambiado
	ld c,a			;d85a   ; las columnas que la figura se sale por la, a C
	xor a			;d85b   ; A a cero, y sin acarreo
	ld b,a			;d85c
	sbc hl,bc		;d85d   ; lo que se sale por la izquierda, para restarlo
	ex de,hl			;d85f   ; HL pasa a DE: lo que se sale por la izquierda, para restarlo
	pop hl			;d860   ; HL otra vez, como en 0xD83C
	ret			;d861   ; fin de color_de_esa_casilla
mueve_el_arpon:		; Dos casillas por vuelta, hasta la pared o el canto de la ventana
	ld ix,0d90eh		;d862   ; si lo hay, donde esta y hacia donde va
	ld a,(ix+000h)		;d866   ; si hay un arpon en el agua
	and a			;d869   ; es cero? (si hay un arpon en el agua)
	ret z			;d86a   ; sale de mueve_el_arpon si es cero: si hay un arpon en el agua
	ld b,(ix+002h)		;d86b   ; la fila del arpon
	ld c,(ix+001h)		;d86e   ; la columna del arpon
	ld a,001h		;d871   ; ocupa una casilla
	ld (0cf8fh),a		;d873   ; guarda el ancho de la figura
	ld a,008h		;d876   ; y ocho lineas
	ld (0cf8eh),a		;d878   ; guarda el alto de la figura
	call mira_si_se_ve		;d87b   ; si no toca la ventana, no vuelve a quien la llama
	ld h,001h		;d87e
	ld l,001h		;d880
	call mira_ese_hueco		;d882   ; H filas de L casillas
	jr z,quita_el_arpon		;d885   ; si topa con la pared, se acabo
	ld a,(0cf85h)		;d887   ; la columna del mapa que se ve a la izquierda
	ld c,a			;d88a   ; la columna del mapa que se ve a la izquierda, a C
	ld a,(0cf86h)		;d88b   ; la fila del mapa que se ve arriba
	ld b,a			;d88e   ; la fila del mapa que se ve arriba, a B
	ld a,(ix+004h)		;d88f   ; hacia donde va
	and a			;d892   ; a la izquierda?
	jr z,mueve_el_arpon_1		;d893   ; si: adelante, a 0xD8B6: dos casillas a la izquierda
	dec a			;d895   ; a la derecha?
	jr z,mueve_el_arpon_2		;d896   ; si: adelante, a 0xD8CD: dos casillas a la derecha
	dec a			;d898   ; hacia arriba?
	jr z,mueve_el_arpon_3		;d899   ; si: adelante, a 0xD8E8: dos casillas hacia arriba
	inc (ix+002h)		;d89b   ; dos casillas hacia abajo
	inc (ix+002h)		;d89e   ; la fila del arpon, uno mas
	ld a,b			;d8a1   ; la fila del mapa que se ve arriba, a A
	add a,010h		;d8a2   ; dieciseis filas mas abajo acaba la ventana
	ld b,a			;d8a4   ; la fila del mapa que se ve arriba, a B
	ld a,(ix+002h)		;d8a5   ; la fila del arpon
	cp b			;d8a8   ; la fila del arpon, contra la fila del mapa que se ve arriba
	jr nc,quita_el_arpon		;d8a9   ; no: ya se puede tirar otro
	ld a,013h		;d8ab   ; la punta hacia abajo
	ld b,(ix+002h)		;d8ad   ; la fila del arpon
	ld c,(ix+001h)		;d8b0   ; la columna del arpon
	jp pinta_una_figura		;d8b3   ; la A, en la casilla C, B
mueve_el_arpon_1:
	dec (ix+001h)		;d8b6   ; dos casillas a la izquierda
	dec (ix+001h)		;d8b9   ; la columna del arpon, uno menos
	ld a,(ix+001h)		;d8bc   ; la columna del arpon
	cp c			;d8bf   ; la columna del arpon, contra la columna del mapa que se ve a la
	jr c,quita_el_arpon		;d8c0   ; si: ya se puede tirar otro
	ld a,010h		;d8c2   ; la punta a la izquierda
	ld b,(ix+002h)		;d8c4   ; la fila del arpon
	ld c,(ix+001h)		;d8c7   ; la columna del arpon
	jp pinta_una_figura		;d8ca   ; la A, en la casilla C, B
mueve_el_arpon_2:
	inc (ix+001h)		;d8cd   ; dos casillas a la derecha
	inc (ix+001h)		;d8d0   ; la columna del arpon, uno mas
	ld a,c			;d8d3   ; la columna del mapa que se ve a la izquierda, a A
	add a,01ch		;d8d4   ; 28 columnas mas alla acaba la ventana
	ld c,a			;d8d6   ; la columna del mapa que se ve a la izquierda, a C
	ld a,(ix+001h)		;d8d7   ; la columna del arpon
	cp c			;d8da   ; la columna del arpon, contra la columna del mapa que se ve a la
	jr nc,quita_el_arpon		;d8db   ; no: ya se puede tirar otro
	ld a,011h		;d8dd   ; la punta a la derecha
	ld b,(ix+002h)		;d8df   ; la fila del arpon
	ld c,(ix+001h)		;d8e2   ; la columna del arpon
	jp pinta_una_figura		;d8e5   ; la A, en la casilla C, B
mueve_el_arpon_3:
	dec (ix+002h)		;d8e8   ; dos casillas hacia arriba
	dec (ix+002h)		;d8eb   ; la fila del arpon, uno menos
	ld a,(ix+002h)		;d8ee   ; la fila del arpon
	cp b			;d8f1   ; la fila del arpon, contra la fila del mapa que se ve arriba
	jr c,quita_el_arpon		;d8f2   ; si: ya se puede tirar otro
	ld a,012h		;d8f4   ; la punta hacia arriba
	ld b,(ix+002h)		;d8f6   ; la fila del arpon
	ld c,(ix+001h)		;d8f9   ; la columna del arpon
	jp pinta_una_figura		;d8fc   ; la A, en la casilla C, B
quita_el_arpon:		; Ya se puede tirar otro
	ld (ix+000h),000h		;d8ff   ; si hay un arpon en el agua, a cero
	ret			;d903   ; fin de quita_el_arpon

; ----------------------------------------------------------------------
; DATOS el_buzo: Donde esta, su paso, hacia donde mira y el giro que esta
;   dando
;   0xd904..0xd90e  (10 bytes)
DATA_el_buzo:
	defb 001h,07dh,002h,000h,003h,000h,000h,000h,000h,000h	; d904  .}........

; ----------------------------------------------------------------------
; DATOS el_arpon: Si lo hay, donde esta y hacia donde va
;   0xd90e..0xd913  (5 bytes)
DATA_el_arpon:
	defb 000h,000h,000h,000h,000h	; d90e

; ----------------------------------------------------------------------
; DATOS los_objetos: Nueve peces espada, nueve pulpos, 25 calamares, 25
;   estrellas, 25 algas, 25 anemonas, cinco botellas, diez cajas, el
;   interruptor, el explosivo y la caja fuerte
;   0xd913..0xdc64  (849 bytes)
DATA_los_objetos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d913  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d923  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d933  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d943  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d953  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d963  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d973  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d983  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d993  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d9a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d9b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d9c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d9d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d9e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d9f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; daa3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dab3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dac3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dad3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dae3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; daf3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dba3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbc3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbe3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbf3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc53  ................
	defb 000h	; dc63

; ----------------------------------------------------------------------
; DATOS estado_del_principio: Lo que se copia a 0xD904 en cada vida
;   0xdc64..0xdfc4  (864 bytes)
DATA_estado_del_principio:
	defb 001h,07dh,002h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; dc64  .}..............
	defb 074h,01ch,000h,001h,000h,000h,000h,003h,094h,018h,000h,001h,000h,000h,000h,003h	; dc74  t...............
	defb 070h,02ch,000h,001h,000h,000h,000h,003h,040h,048h,000h,001h,000h,000h,000h,003h	; dc84  p,......@H......
	defb 074h,048h,000h,001h,000h,000h,000h,003h,098h,048h,000h,001h,000h,000h,000h,003h	; dc94  tH.......H......
	defb 0f0h,048h,000h,001h,000h,000h,000h,003h,048h,058h,000h,001h,000h,000h,000h,003h	; dca4  .H......HX......
	defb 0b0h,054h,000h,001h,000h,000h,000h,004h,060h,008h,000h,001h,000h,000h,000h,004h	; dcb4  .T......`.......
	defb 0dch,008h,000h,001h,000h,000h,000h,004h,040h,018h,000h,001h,000h,000h,000h,004h	; dcc4  ........@.......
	defb 03ch,028h,000h,001h,000h,000h,000h,004h,058h,028h,000h,001h,000h,000h,000h,004h	; dcd4  <(......X(......
	defb 0ach,028h,000h,001h,000h,000h,000h,004h,078h,038h,000h,001h,000h,000h,000h,004h	; dce4  .(......x8......
	defb 01ch,044h,000h,001h,000h,000h,000h,004h,004h,054h,000h,001h,000h,000h,000h,005h	; dcf4  .D.......T......
	defb 01ch,009h,000h,001h,000h,000h,000h,005h,04eh,00ch,000h,000h,000h,000h,000h,005h	; dd04  ........N.......
	defb 08ch,008h,000h,001h,000h,000h,000h,005h,0c4h,008h,000h,001h,000h,000h,000h,005h	; dd14  ................
	defb 008h,014h,000h,001h,000h,000h,000h,005h,038h,01ch,000h,001h,000h,000h,000h,005h	; dd24  ........8.......
	defb 070h,014h,000h,001h,000h,000h,000h,005h,0d8h,014h,000h,001h,000h,000h,000h,005h	; dd34  p...............
	defb 00ch,024h,000h,001h,000h,000h,000h,005h,054h,02ch,000h,001h,000h,000h,000h,005h	; dd44  .$......T,......
	defb 070h,028h,000h,001h,000h,000h,000h,005h,08ch,028h,000h,001h,000h,000h,000h,005h	; dd54  p(.......(......
	defb 0d8h,02ch,000h,001h,000h,000h,000h,005h,0c8h,024h,000h,001h,000h,000h,000h,005h	; dd64  .,.......$......
	defb 01ch,038h,000h,001h,000h,000h,000h,005h,038h,038h,000h,001h,000h,000h,000h,005h	; dd74  .8......88......
	defb 070h,03ch,000h,001h,000h,000h,000h,005h,0a8h,038h,000h,001h,000h,000h,000h,005h	; dd84  p<.......8......
	defb 0d4h,03ch,000h,001h,000h,000h,000h,005h,01ch,048h,000h,001h,000h,000h,000h,005h	; dd94  .<.......H......
	defb 0c4h,048h,000h,001h,000h,000h,000h,005h,038h,058h,000h,001h,000h,000h,000h,005h	; dda4  .H......8X......
	defb 054h,054h,000h,001h,000h,000h,000h,005h,08ch,054h,000h,001h,000h,000h,000h,005h	; ddb4  TT.......T......
	defb 0c4h,054h,000h,001h,000h,000h,000h,006h,038h,008h,000h,001h,000h,000h,000h,006h	; ddc4  .T......8.......
	defb 054h,008h,000h,001h,000h,000h,000h,006h,070h,008h,000h,001h,000h,000h,000h,006h	; ddd4  T.......p.......
	defb 0a8h,008h,000h,001h,000h,000h,000h,006h,0e0h,004h,000h,001h,000h,000h,000h,006h	; dde4  ................
	defb 01ch,018h,000h,001h,000h,000h,000h,006h,054h,018h,000h,001h,000h,000h,000h,006h	; ddf4  ........T.......
	defb 0a8h,018h,000h,001h,000h,000h,000h,006h,0c4h,018h,000h,001h,000h,000h,000h,006h	; de04  ................
	defb 01ch,028h,000h,001h,000h,000h,000h,006h,0a8h,02ch,000h,001h,000h,000h,000h,006h	; de14  .(.......,......
	defb 0cch,028h,000h,001h,000h,000h,000h,006h,018h,034h,000h,001h,000h,000h,000h,006h	; de24  .(.......4......
	defb 054h,038h,000h,001h,000h,000h,000h,006h,08ch,038h,000h,001h,000h,000h,000h,006h	; de34  T8.......8......
	defb 0c4h,038h,000h,001h,000h,000h,000h,006h,054h,04ch,000h,001h,000h,000h,000h,006h	; de44  .8......TL......
	defb 070h,048h,000h,001h,000h,000h,000h,006h,08ch,048h,000h,001h,000h,000h,000h,006h	; de54  pH.......H......
	defb 0d0h,044h,000h,001h,000h,000h,000h,006h,018h,058h,000h,001h,000h,000h,000h,006h	; de64  .D.......X......
	defb 054h,058h,000h,001h,000h,000h,000h,006h,070h,05ah,000h,001h,000h,000h,000h,006h	; de74  TX......pZ......
	defb 0a8h,05ah,000h,001h,000h,000h,000h,006h,0cch,058h,000h,001h,000h,000h,000h,007h	; de84  .Z.......X......
	defb 03ch,002h,000h,000h,007h,094h,002h,000h,000h,007h,017h,012h,000h,000h,007h,060h	; de94  <..............`
	defb 012h,000h,000h,007h,083h,012h,000h,000h,007h,0a1h,01ch,000h,001h,007h,0d4h,012h	; dea4  ................
	defb 000h,000h,007h,0efh,012h,000h,000h,007h,010h,022h,000h,000h,007h,028h,022h,000h	; deb4  ........."...(".
	defb 000h,007h,048h,023h,000h,000h,007h,091h,022h,000h,000h,007h,0e8h,022h,000h,000h	; dec4  ..H#...."...."..
	defb 007h,028h,033h,000h,000h,007h,068h,033h,000h,000h,007h,09ch,032h,000h,000h,007h	; ded4  .(3...h3....2...
	defb 0b0h,032h,000h,000h,007h,0dch,032h,000h,000h,007h,048h,043h,000h,000h,007h,0d4h	; dee4  .2....2...HC....
	defb 042h,000h,000h,007h,04ah,05ch,000h,001h,007h,078h,052h,000h,000h,007h,090h,052h	; def4  B...J\...xR....R
	defb 000h,000h,007h,0cah,05ch,000h,001h,007h,0dch,052h,000h,000h,008h,030h,00ch,000h	; df04  ....\....R...0..
	defb 000h,008h,054h,00ch,000h,000h,008h,080h,00ch,000h,000h,008h,09ch,00ch,000h,000h	; df14  ..T.............
	defb 008h,0b0h,00ch,000h,000h,008h,0cch,002h,000h,001h,008h,0ech,00ch,000h,000h,008h	; df24  ................
	defb 020h,01ch,000h,000h,008h,048h,01ch,000h,000h,008h,0bch,01ch,000h,000h,008h,0e4h	; df34   ....H..........
	defb 01ch,000h,000h,008h,01dh,02ch,000h,000h,008h,098h,02ch,000h,000h,008h,030h,03ch	; df44  .....,....,...0<
	defb 000h,000h,008h,048h,03ch,000h,000h,008h,084h,03ch,000h,000h,008h,0c4h,03ch,000h	; df54  ...H<....<....<.
	defb 000h,008h,0e2h,03ch,000h,000h,008h,030h,04ch,000h,000h,008h,0c8h,04ch,000h,000h	; df64  ...<...0L....L..
	defb 008h,02fh,05ch,000h,000h,008h,067h,05ch,000h,000h,008h,09bh,05ch,000h,000h,008h	; df74  ./\...g\....\...
	defb 0bbh,05ch,000h,000h,008h,0dfh,05ch,000h,000h,00ah,06ah,01ch,00ah,0beh,02eh,00ah	; df84  .\....\...j.....
	defb 048h,04eh,00ah,01ah,05eh,00ah,094h,05eh,009h,005h,00eh,009h,0f5h,00eh,009h,08dh	; df94  HN..^..^........
	defb 01eh,009h,03dh,02eh,009h,085h,02eh,009h,03ch,03eh,009h,0a9h,03eh,009h,068h,04eh	; dfa4  ..=.....<>..>.hN
	defb 009h,024h,05eh,009h,0b8h,05eh,00ch,041h,059h,000h,00dh,0b3h,05eh,00eh,01ch,04dh	; dfb4  .$^..^.AY...^..M

; ======================================================================
; CODIGO 0xdfc4..0xe11f  (347 bytes)
; ======================================================================


mueve_a_los_bichos:		; Las dos clases que persiguen y las dos que dan vueltas; solo los que se ven
	ld ix,0d913h		;dfc4   ; nueve peces espada, nueve pulpos, 25 calamares, 25 estrellas, 25 algas, 25 anemonas, cinco botellas, diez cajas, el interruptor, el explosivo y la caja fuerte
	ld b,009h		;dfc8   ; nueve peces espada
mueve_a_los_bichos_1:
	push bc			;dfca   ; guarda BC mientras llama a esta_en_la_ventana y pez_espada
	ld a,(ix+000h)		;dfcb   ; su clase; 11, reventado
	and a			;dfce   ; es cero? (su clase; 11, reventado)
	jr z,mueve_a_los_bichos_3		;dfcf   ; si: adelante, a 0xDFE0: ocho bytes por bicho
	cp 00bh		;dfd1   ; el 11 es que esta reventado
	jr z,mueve_a_los_bichos_2		;dfd3   ; si: adelante, a 0xDFDD: nueve pasos y desaparece
	call esta_en_la_ventana		;dfd5   ; con NZ si se ve
	call nz,pez_espada		;dfd8   ; va a por el buzo
	jr mueve_a_los_bichos_3		;dfdb   ; adelante, a 0xDFE0: ocho bytes por bicho
mueve_a_los_bichos_2:
	call burbujas_del_reventado		;dfdd   ; nueve pasos y desaparece
mueve_a_los_bichos_3:
	ld bc,00008h		;dfe0   ; ocho bytes por bicho
	add ix,bc		;dfe3   ; IX, 8 mas: a lo que sigue
	pop bc			;dfe5   ; BC otra vez: nueve pulpos
	djnz mueve_a_los_bichos_1		;dfe6   ; repite desde 0xDFCA, 9 vueltas: su clase; 11, reventado
	ld b,009h		;dfe8   ; nueve pulpos
mueve_a_los_bichos_4:
	push bc			;dfea   ; guarda BC mientras llama a esta_en_la_ventana y pulpo
	ld a,(ix+000h)		;dfeb   ; su clase; 11, reventado
	and a			;dfee   ; es cero? (su clase; 11, reventado)
	jr z,mueve_a_los_bichos_6		;dfef   ; si: adelante, a 0xE000: 25 vueltas
	cp 00bh		;dff1   ; 0x0B?
	jr z,mueve_a_los_bichos_5		;dff3   ; si: adelante, a 0xDFFD: nueve pasos y desaparece
	call esta_en_la_ventana		;dff5   ; con NZ si se ve
	call nz,pulpo		;dff8   ; va a por el buzo
	jr mueve_a_los_bichos_6		;dffb   ; adelante, a 0xE000: 25 vueltas
mueve_a_los_bichos_5:
	call burbujas_del_reventado		;dffd   ; nueve pasos y desaparece
mueve_a_los_bichos_6:
	ld bc,00008h		;e000   ; 8: para sumarlo
	add ix,bc		;e003   ; IX, 8 mas: a lo que sigue
	pop bc			;e005   ; BC otra vez: 25 vueltas
	djnz mueve_a_los_bichos_4		;e006   ; repite desde 0xDFEA, 9 vueltas: su clase; 11, reventado
	ld b,019h		;e008   ; 25 vueltas
mueve_a_los_bichos_7:
	push bc			;e00a   ; guarda BC mientras llama a esta_en_la_ventana y calamar
	ld a,(ix+000h)		;e00b   ; su clase; 11, reventado
	and a			;e00e   ; es cero? (su clase; 11, reventado)
	jr z,mueve_a_los_bichos_9		;e00f   ; si: adelante, a 0xE020: 25 vueltas
	cp 00bh		;e011   ; 0x0B?
	jr z,mueve_a_los_bichos_8		;e013   ; si: adelante, a 0xE01D: nueve pasos y desaparece
	call esta_en_la_ventana		;e015   ; con NZ si se ve
	call nz,calamar		;e018   ; da vueltas sin mirar al buzo ni a las paredes
	jr mueve_a_los_bichos_9		;e01b   ; adelante, a 0xE020: 25 vueltas
mueve_a_los_bichos_8:
	call burbujas_del_reventado		;e01d   ; nueve pasos y desaparece
mueve_a_los_bichos_9:
	ld bc,00008h		;e020   ; 8: para sumarlo
	add ix,bc		;e023   ; IX, 8 mas: a lo que sigue
	pop bc			;e025   ; BC otra vez: 25 vueltas
	djnz mueve_a_los_bichos_7		;e026   ; repite desde 0xE00A, 25 vueltas: su clase; 11, reventado
	ld b,019h		;e028   ; 25 vueltas
mueve_a_los_bichos_10:
	push bc			;e02a   ; guarda BC mientras llama a esta_en_la_ventana y estrella_de_mar
	ld a,(ix+000h)		;e02b   ; su clase; 11, reventado
	and a			;e02e   ; es cero? (su clase; 11, reventado)
	jr z,mueve_a_los_bichos_12		;e02f   ; si: adelante, a 0xE040
	cp 00bh		;e031   ; 0x0B?
	jr z,mueve_a_los_bichos_11		;e033   ; si: adelante, a 0xE03D: nueve pasos y desaparece
	call esta_en_la_ventana		;e035   ; con NZ si se ve
	call nz,estrella_de_mar		;e038   ; da vueltas sin mirar al buzo ni a las paredes
	jr mueve_a_los_bichos_12		;e03b   ; adelante, a 0xE040
mueve_a_los_bichos_11:
	call burbujas_del_reventado		;e03d   ; nueve pasos y desaparece
mueve_a_los_bichos_12:
	ld bc,00008h		;e040   ; 8: para sumarlo
	add ix,bc		;e043   ; IX, 8 mas: a lo que sigue
	pop bc			;e045   ; BC otra vez, como en 0xE02A
	djnz mueve_a_los_bichos_10		;e046   ; repite desde 0xE02A, 25 vueltas: su clase; 11, reventado
	ret			;e048   ; fin de mueve_a_los_bichos
mueve_las_plantas:		; Dos clases que no se mueven del sitio
	ld ix,0db33h		;e049
	ld b,019h		;e04d   ; 25 vueltas
mueve_las_plantas_1:
	push bc			;e04f   ; guarda BC mientras llama a esta_en_la_ventana y algas_colgantes
	ld a,(ix+000h)		;e050   ; su clase; 11, reventado
	and a			;e053   ; es cero? (su clase; 11, reventado)
	jr z,mueve_las_plantas_2		;e054   ; si: adelante, a 0xE05C: cinco bytes por planta
	call esta_en_la_ventana		;e056   ; con NZ si se ve
	call nz,algas_colgantes		;e059   ; cuatro pasos
mueve_las_plantas_2:
	ld bc,00005h		;e05c   ; cinco bytes por planta
	add ix,bc		;e05f   ; IX, 5 mas: a lo que sigue
	pop bc			;e061   ; BC otra vez: 25 vueltas
	djnz mueve_las_plantas_1		;e062   ; repite desde 0xE04F, 25 vueltas: su clase; 11, reventado
	ld b,019h		;e064   ; 25 vueltas
mueve_las_plantas_3:
	push bc			;e066   ; guarda BC mientras llama a esta_en_la_ventana y anemona
	ld a,(ix+000h)		;e067   ; su clase; 11, reventado
	and a			;e06a   ; es cero? (su clase; 11, reventado)
	jr z,mueve_las_plantas_4		;e06b   ; si: adelante, a 0xE073
	call esta_en_la_ventana		;e06d   ; con NZ si se ve
	call nz,anemona		;e070   ; cuatro pasos
mueve_las_plantas_4:
	ld bc,00005h		;e073   ; 5: para sumarlo
	add ix,bc		;e076   ; IX, 5 mas: a lo que sigue
	pop bc			;e078   ; BC otra vez, como en 0xE066
	djnz mueve_las_plantas_3		;e079   ; repite desde 0xE066, 25 vueltas: su clase; 11, reventado
	ret			;e07b   ; fin de mueve_las_plantas
pinta_lo_que_se_recoge:		; Botellas, cajas de arpones, el interruptor, el explosivo y la caja fuerte
	ld ix,0dc2dh		;e07c
	ld b,005h		;e080   ; cinco botellas
pinta_lo_que_se_recoge_1:
	push bc			;e082   ; guarda BC mientras llama a esta_en_la_ventana y botella_de_oxigeno
	ld a,(ix+000h)		;e083   ; su clase; 11, reventado
	and a			;e086   ; es cero? (su clase; 11, reventado)
	jr z,pinta_lo_que_se_recoge_2		;e087   ; si: adelante, a 0xE08F: tres bytes cada
	call esta_en_la_ventana		;e089   ; con NZ si se ve
	call nz,botella_de_oxigeno		;e08c   ; parpadea
pinta_lo_que_se_recoge_2:
	ld bc,00003h		;e08f   ; tres bytes cada una
	add ix,bc		;e092   ; IX, 3 mas: a lo que sigue
	pop bc			;e094   ; BC otra vez: diez cajas de arpones
	djnz pinta_lo_que_se_recoge_1		;e095   ; repite desde 0xE082, 5 vueltas: su clase; 11, reventado
	ld b,00ah		;e097   ; diez cajas de arpones
pinta_lo_que_se_recoge_3:
	push bc			;e099   ; guarda BC mientras llama a esta_en_la_ventana y caja_de_arpones
	ld a,(ix+000h)		;e09a   ; su clase; 11, reventado
	and a			;e09d   ; es cero? (su clase; 11, reventado)
	jr z,pinta_lo_que_se_recoge_4		;e09e   ; si: adelante, a 0xE0A6: el interruptor va detras de las cajas
	call esta_en_la_ventana		;e0a0   ; con NZ si se ve
	call nz,caja_de_arpones		;e0a3   ; parpadea
pinta_lo_que_se_recoge_4:
	ld bc,00003h		;e0a6   ; 3: para sumarlo
	add ix,bc		;e0a9   ; IX, 3 mas: a lo que sigue
	pop bc			;e0ab   ; BC otra vez: el interruptor va detras de las cajas
	djnz pinta_lo_que_se_recoge_3		;e0ac   ; repite desde 0xE099, 10 vueltas: su clase; 11, reventado
	call esta_en_la_ventana		;e0ae   ; el interruptor va detras de las cajas
	call nz,interruptor		;e0b1   ; parpadea mientras este en OFF
	ld bc,00004h		;e0b4   ; 4: para sumarlo
	add ix,bc		;e0b7   ; cuatro bytes
	ld a,(ix+000h)		;e0b9   ; su clase; 11, reventado
	and a			;e0bc   ; es cero? (su clase; 11, reventado)
	jr z,pinta_lo_que_se_recoge_5		;e0bd   ; si: adelante, a 0xE0C5: y la caja fuerte, detras del explosivo
	call esta_en_la_ventana		;e0bf   ; con NZ si se ve
	call nz,explosivo		;e0c2   ; parpadea
pinta_lo_que_se_recoge_5:
	ld bc,00003h		;e0c5   ; 3: para sumarlo
	add ix,bc		;e0c8   ; y la caja fuerte, detras del explosivo
	call esta_en_la_ventana		;e0ca   ; con NZ si se ve
	call nz,caja_fuerte		;e0cd   ; solo se pinta
	ret			;e0d0   ; fin de pinta_lo_que_se_recoge
esta_en_la_ventana:		; Con NZ si se ve
	ld a,(0cf86h)		;e0d1   ; la fila del mapa que se ve arriba
	ld e,a			;e0d4   ; la fila del mapa que se ve arriba, a E
	ld a,(0cf85h)		;e0d5   ; la columna del mapa que se ve a la izquierda
	ld d,a			;e0d8   ; la columna del mapa que se ve a la izquierda, a D
	ld a,(ix+001h)		;e0d9   ; su columna
	sub d			;e0dc   ; la distancia a la columna de la izquierda
	jr nc,esta_en_la_ventana_1		;e0dd   ; no: adelante, a 0xE0E5: 28 columnas,
	add a,004h		;e0df   ; a la izquierda de la ventana, aun puede asomar cuatro casillas
	jr nc,esta_en_la_ventana_5		;e0e1   ; no: adelante, a 0xE0FC: con Z: no se ve
	jr esta_en_la_ventana_2		;e0e3   ; adelante, a 0xE0E9: su fila
esta_en_la_ventana_1:
	cp 01dh		;e0e5   ; 28 columnas, y una
	jr nc,esta_en_la_ventana_5		;e0e7   ; no: adelante, a 0xE0FC: con Z: no se ve
esta_en_la_ventana_2:
	ld a,(ix+002h)		;e0e9   ; su fila
	sub e			;e0ec   ; la distancia a la fila de arriba
	jr nc,esta_en_la_ventana_3		;e0ed   ; no: adelante, a 0xE0F5: 24 filas
	add a,004h		;e0ef   ; por encima, aun puede asomar cuatro casillas
	jr nc,esta_en_la_ventana_5		;e0f1   ; no: adelante, a 0xE0FC: con Z: no se ve
	jr esta_en_la_ventana_4		;e0f3   ; adelante, a 0xE0F9: con NZ: se ve
esta_en_la_ventana_3:
	cp 018h		;e0f5   ; 24 filas
	jr nc,esta_en_la_ventana_5		;e0f7   ; no: adelante, a 0xE0FC: con Z: no se ve
esta_en_la_ventana_4:
	xor a			;e0f9   ; A a cero, y sin acarreo
	inc a			;e0fa   ; con NZ: se ve
	ret			;e0fb   ; fin de esta_en_la_ventana
esta_en_la_ventana_5:
	xor a			;e0fc   ; con Z: no se ve
	ret			;e0fd   ; sale con A a cero y Z de esta_en_la_ventana
burbujas_del_reventado:		; Nueve pasos y desaparece
	ld a,(ix+003h)		;e0fe   ; su paso
	inc a			;e101   ; su paso + 1
	ld (ix+003h),a		;e102   ; guarda su paso
	ld hl,0e11fh		;e105   ; nueve y 0xFF
	ld e,a			;e108   ; su paso, a E
	ld d,000h		;e109   ; D a cero: solo cuenta E
	add hl,de			;e10b   ; que burbujas tocan
	ld a,(hl)			;e10c   ; 0xFF: ya no queda nada
	cp 0ffh		;e10d   ; es 0xFF? (0xFF: ya no queda nada)
	jr z,burbujas_del_reventado_1		;e10f   ; si: adelante, a 0xE11A: desaparece
	ld b,(ix+002h)		;e111   ; su fila
	ld c,(ix+001h)		;e114   ; su columna
	jp pinta_una_figura		;e117   ; la A, en la casilla C, B
burbujas_del_reventado_1:
	ld (ix+000h),000h		;e11a   ; desaparece
	ret			;e11e   ; fin de burbujas_del_reventado

; ----------------------------------------------------------------------
; DATOS pasos_de_las_burbujas: Nueve y 0xFF
;   0xe11f..0xe129  (10 bytes)
DATA_pasos_de_las_burbujas:
	defb 036h,037h,038h,036h,037h,038h,036h,037h,038h,0ffh	; e11f  678678678.

; ======================================================================
; CODIGO 0xe129..0xe16b  (66 bytes)
; ======================================================================


botella_de_oxigeno:		; Parpadea: una vuelta si y otra no
	ld a,(0cf99h)		;e129   ; una vuelta si y otra no, para los parpadeos
	and a			;e12c   ; es cero? (una vuelta si y otra no, para los parpadeos)
	ret z			;e12d   ; en las vueltas pares no se pinta
	ld a,014h		;e12e   ; el dibujo de la botella
	ld b,(ix+002h)		;e130   ; su fila
	ld c,(ix+001h)		;e133   ; su columna
	jp pinta_una_figura		;e136   ; la A, en la casilla C, B
caja_de_arpones:		; Parpadea: una vuelta si y otra no
	ld a,(0cf99h)		;e139   ; una vuelta si y otra no, para los parpadeos
	and a			;e13c   ; es cero? (una vuelta si y otra no, para los parpadeos)
	ret z			;e13d   ; en las vueltas pares no se pinta
	ld a,015h		;e13e   ; el dibujo de la caja
	ld b,(ix+002h)		;e140   ; su fila
	ld c,(ix+001h)		;e143   ; su columna
	jp pinta_una_figura		;e146   ; la A, en la casilla C, B
algas_colgantes:		; Cuatro pasos; las hay del reves
	ld a,(ix+003h)		;e149   ; su paso
	inc a			;e14c   ; su paso + 1
	and 003h		;e14d   ; de 0 a 3
	ld (ix+003h),a		;e14f   ; guarda su paso
	ld hl,0e16bh		;e152   ; cuatro
	ld e,a			;e155   ; su paso, a E
	ld d,000h		;e156   ; D a cero: solo cuenta E
	add hl,de			;e158   ; cuatro + DE
	ld a,(hl)			;e159   ; lee cuatro
	ld b,(ix+002h)		;e15a   ; su fila
	ld c,(ix+001h)		;e15d   ; su columna
	bit 0,(ix+004h)		;e160   ; colgadas del techo
	jr z,algas_colgantes_1		;e164   ; si: adelante, a 0xE168: la A, en la casilla C, B
	set 7,a		;e166   ; del reves
algas_colgantes_1:
	jp pinta_una_figura		;e168   ; la A, en la casilla C, B

; ----------------------------------------------------------------------
; DATOS pasos_de_las_algas: Cuatro
;   0xe16b..0xe16f  (4 bytes)
DATA_pasos_de_las_algas:
	defb 030h,031h,032h,031h	; e16b

; ======================================================================
; CODIGO 0xe16f..0xe191  (34 bytes)
; ======================================================================


anemona:		; Cuatro pasos; las hay del reves
	ld a,(ix+003h)		;e16f   ; su paso
	inc a			;e172   ; su paso + 1
	and 003h		;e173   ; su paso: solo los bits de 3
	ld (ix+003h),a		;e175   ; guarda su paso
	ld hl,0e191h		;e178   ; cuatro
	ld e,a			;e17b   ; su paso, a E
	ld d,000h		;e17c   ; D a cero: solo cuenta E
	add hl,de			;e17e   ; cuatro + DE
	ld a,(hl)			;e17f   ; lee cuatro
	ld b,(ix+002h)		;e180   ; su fila
	ld c,(ix+001h)		;e183   ; su columna
	bit 0,(ix+004h)		;e186   ; mira el bit 0: si va del reves
	jr z,anemona_1		;e18a   ; si: adelante, a 0xE18E: la A, en la casilla C, B
	set 7,a		;e18c   ; pone el bit 7 de cuatro
anemona_1:
	jp pinta_una_figura		;e18e   ; la A, en la casilla C, B

; ----------------------------------------------------------------------
; DATOS pasos_de_la_anemona: Cuatro
;   0xe191..0xe195  (4 bytes)
DATA_pasos_de_la_anemona:
	defb 033h,034h,035h,034h	; e191

; ======================================================================
; CODIGO 0xe195..0xe311  (380 bytes)
; ======================================================================


interruptor:		; Parpadea mientras este en OFF
	ld a,(ix+003h)		;e195   ; su paso
	and a			;e198   ; ya esta en ON?
	jr nz,interruptor_1		;e199   ; no: adelante, a 0xE1A4: en ON: ya no parpadea
	ld a,(0cf99h)		;e19b   ; una vuelta si y otra no, para los parpadeos
	and a			;e19e   ; en las vueltas pares no se pinta
	ret z			;e19f   ; sale de interruptor si es cero: en las vueltas pares no se pinta
	ld a,039h		;e1a0   ; en OFF
	jr interruptor_2		;e1a2   ; adelante, a 0xE1A6: su fila
interruptor_1:
	ld a,03ah		;e1a4   ; en ON: ya no parpadea
interruptor_2:
	ld b,(ix+002h)		;e1a6   ; su fila
	ld c,(ix+001h)		;e1a9   ; su columna
	jp pinta_una_figura		;e1ac   ; la A, en la casilla C, B
explosivo:		; Parpadea: una vuelta si y otra no
	ld a,(0cf99h)		;e1af   ; una vuelta si y otra no, para los parpadeos
	and a			;e1b2   ; es cero? (una vuelta si y otra no, para los parpadeos)
	ret z			;e1b3   ; en las vueltas pares no se pinta
	ld a,03ch		;e1b4
	ld b,(ix+002h)		;e1b6   ; su fila
	ld c,(ix+001h)		;e1b9   ; su columna
	jp pinta_una_figura		;e1bc   ; la A, en la casilla C, B
caja_fuerte:		; Solo se pinta
	ld a,03bh		;e1bf
	ld b,(ix+002h)		;e1c1   ; su fila
	ld c,(ix+001h)		;e1c4   ; su columna
	jp pinta_una_figura		;e1c7   ; la A, en la casilla C, B
pon_todo_en_su_sitio:		; Copia el estado del principio, 864 bytes, y la vista sobre la escalera
	ld hl,0dc64h		;e1ca   ; lo que se copia a 0xD904 en cada vida
	ld de,0d904h		;e1cd   ; al sitio de siempre
	ld bc,00360h		;e1d0   ; el buzo, el arpon y todos los objetos
	ldir		;e1d3   ; lo reventado y lo recogido vuelve a estar
	xor a			;e1d5   ; A a cero, para la fila del mapa que se ve arriba
	ld (0cf86h),a		;e1d6   ; guarda la fila del mapa que se ve arriba
	ld a,070h		;e1d9   ; 112: la escalera de la cubierta de arriba
	ld (0cf85h),a		;e1db   ; guarda la columna del mapa que se ve a la izquierda
	ret			;e1de   ; fin de pon_todo_en_su_sitio
pez_espada:		; Va a por el buzo
	ld hl,0e311h		;e1df   ; cuatro a la izquierda y cuatro a la derecha
	ld (0cf9ah),hl		;e1e2   ; guarda los pasos de ese bicho
	jr persigue_al_buzo		;e1e5   ; una casilla cada dos vueltas, primero a lo alto y luego a lo ancho
pulpo:		; Va a por el buzo
	ld hl,0e319h		;e1e7   ; cuatro a la izquierda y cuatro a la derecha
	ld (0cf9ah),hl		;e1ea   ; guarda los pasos de ese bicho
persigue_al_buzo:		; Una casilla cada dos vueltas, primero a lo alto y luego a lo ancho
	push ix		;e1ed   ; guarda IX: hace falta para otra cosa (el buzo)
	ld ix,0d904h		;e1ef   ; el buzo
	ld b,(ix+002h)		;e1f3   ; la fila del buzo
	ld c,(ix+001h)		;e1f6   ; la columna del buzo
	pop ix		;e1f9   ; IX otra vez: una vuelta si y otra no
	ld a,(ix+005h)		;e1fb   ; una vuelta si y otra no
	xor 001h		;e1fe   ; una vuelta si y otra no, con los bits de 1 del reves
	ld (ix+005h),a		;e200   ; guarda una vuelta si y otra no
	jp z,pinta_al_que_persigue		;e203   ; solo se mueve una vuelta de cada dos
	ld a,(ix+003h)		;e206   ; su paso
	inc a			;e209   ; su paso + 1
	and 003h		;e20a   ; su paso: solo los bits de 3
	ld (ix+003h),a		;e20c   ; guarda su paso
	ld a,(ix+001h)		;e20f   ; su columna
	cp c			;e212   ; a su derecha o a su izquierda?
	jr nc,persigue_al_buzo_1		;e213   ; no: adelante, a 0xE21B: mira hacia la izquierda
	ld (ix+004h),001h		;e215   ; hacia donde va: 1
	jr persigue_al_buzo_2		;e219   ; adelante, a 0xE21F: su fila
persigue_al_buzo_1:
	ld (ix+004h),000h		;e21b   ; mira hacia la izquierda
persigue_al_buzo_2:
	ld a,(ix+002h)		;e21f   ; su fila
	cp b			;e222   ; la suya, contra la del buzo
	jr z,persigue_al_buzo_4		;e223   ; esta a la misma altura?
	jr nc,persigue_al_buzo_3		;e225   ; no: adelante, a 0xE231: las cuatro casillas de encima
	call cabe_el_bicho_hacia_abajo		;e227   ; las cuatro casillas de debajo
	jr z,persigue_al_buzo_4		;e22a   ; si: adelante, a 0xE23B: donde esta
	inc (ix+002h)		;e22c   ; su fila, uno mas
	jr pinta_al_que_persigue		;e22f   ; si no tiene una pared encima
persigue_al_buzo_3:
	call cabe_el_bicho_hacia_arriba		;e231   ; las cuatro casillas de encima
	jr z,persigue_al_buzo_4		;e234   ; si: adelante, a 0xE23B: donde esta
	dec (ix+002h)		;e236   ; su fila, uno menos
	jr pinta_al_que_persigue		;e239   ; si no tiene una pared encima
persigue_al_buzo_4:
	push ix		;e23b   ; guarda IX: hace falta para otra cosa (donde esta)
	ld ix,0d904h		;e23d   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	ld b,(ix+002h)		;e241   ; la fila del buzo
	ld c,(ix+001h)		;e244   ; la columna del buzo
	pop ix		;e247   ; IX otra vez: mira al centro del buzo
	inc c			;e249   ; mira al centro del buzo
	ld a,(ix+001h)		;e24a   ; su columna
	cp c			;e24d   ; la suya, contra la del buzo
	jr nc,persigue_al_buzo_5		;e24e   ; no: adelante, a 0xE25A: las dos casillas de delante
	call cabe_el_bicho_a_la_derecha		;e250   ; las dos casillas de delante
	jr z,pinta_al_que_persigue		;e253   ; si: si no tiene una pared encima
	inc (ix+001h)		;e255   ; su columna, uno mas
	jr pinta_al_que_persigue		;e258   ; si no tiene una pared encima
persigue_al_buzo_5:
	call cabe_el_bicho_a_la_izquierda		;e25a   ; las dos casillas de delante
	jr z,pinta_al_que_persigue		;e25d   ; si: si no tiene una pared encima
	dec (ix+001h)		;e25f   ; su columna, uno menos
pinta_al_que_persigue:		; Si no tiene una pared encima
	call cabe_el_bicho		;e262   ; dos filas de cuatro casillas
	ret z			;e265   ; hay una pared delante: ni se mueve ni se pinta
	ld a,(ix+004h)		;e266   ; hacia donde va
	and a			;e269   ; es cero? (hacia donde va)
	jr z,pinta_al_que_persigue_1		;e26a   ; si: adelante, a 0xE273: su paso
	ld a,(ix+003h)		;e26c   ; mira hacia la derecha: los cuatro de despues
	add a,004h		;e26f   ; mira hacia la derecha: los cuatro de despues + 4
	jr pinta_al_que_persigue_2		;e271   ; adelante, a 0xE276: los pasos de ese bicho
pinta_al_que_persigue_1:
	ld a,(ix+003h)		;e273   ; su paso
pinta_al_que_persigue_2:
	ld e,a			;e276   ; su paso, a E
	ld d,000h		;e277   ; D a cero: solo cuenta E
	ld hl,(0cf9ah)		;e279   ; los pasos de ese bicho
	add hl,de			;e27c   ; los pasos de ese bicho + DE
	ld a,(hl)			;e27d   ; lee los pasos de ese bicho
	ld b,(ix+002h)		;e27e   ; su fila
	ld c,(ix+001h)		;e281   ; su columna
	jp pinta_una_figura		;e284   ; la A, en la casilla C, B
cabe_el_bicho:		; Dos filas de cuatro casillas
	ld b,(ix+002h)		;e287   ; su fila
	ld c,(ix+001h)		;e28a   ; su columna
	ld a,010h		;e28d   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;e28f   ; guarda el alto de la figura
	ld a,004h		;e292   ; 4, para el ancho de la figura
	ld (0cf8fh),a		;e294   ; guarda el ancho de la figura
	call mira_si_se_ve		;e297   ; si no toca la ventana, no vuelve a quien la llama
	ld h,002h		;e29a
	ld l,004h		;e29c
	jp mira_ese_hueco		;e29e   ; H filas de L casillas
cabe_el_bicho_a_la_derecha:		; Las dos casillas de delante
	ld b,(ix+002h)		;e2a1   ; su fila
	ld c,(ix+001h)		;e2a4   ; su columna
	ld a,010h		;e2a7   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;e2a9   ; guarda el alto de la figura
	ld a,004h		;e2ac   ; 4, para el ancho de la figura
	ld (0cf8fh),a		;e2ae   ; guarda el ancho de la figura
	call mira_si_se_ve		;e2b1   ; si no toca la ventana, no vuelve a quien la llama
	ld a,004h		;e2b4
	add a,c			;e2b6
	ld c,a			;e2b7
	ld h,002h		;e2b8
	ld l,001h		;e2ba
	jp mira_ese_hueco		;e2bc   ; H filas de L casillas
cabe_el_bicho_a_la_izquierda:		; Las dos casillas de delante
	ld b,(ix+002h)		;e2bf   ; su fila
	ld c,(ix+001h)		;e2c2   ; su columna
	ld a,010h		;e2c5   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;e2c7   ; guarda el alto de la figura
	ld a,004h		;e2ca   ; 4, para el ancho de la figura
	ld (0cf8fh),a		;e2cc   ; guarda el ancho de la figura
	call mira_si_se_ve		;e2cf   ; si no toca la ventana, no vuelve a quien la llama
	dec c			;e2d2
	ld h,002h		;e2d3
	ld l,001h		;e2d5
	jp mira_ese_hueco		;e2d7   ; H filas de L casillas
cabe_el_bicho_hacia_abajo:		; Las cuatro casillas de debajo
	ld b,(ix+002h)		;e2da   ; su fila
	ld c,(ix+001h)		;e2dd   ; su columna
	ld a,010h		;e2e0   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;e2e2   ; guarda el alto de la figura
	ld a,004h		;e2e5   ; 4, para el ancho de la figura
	ld (0cf8fh),a		;e2e7   ; guarda el ancho de la figura
	call mira_si_se_ve		;e2ea   ; si no toca la ventana, no vuelve a quien la llama
	inc b			;e2ed
	inc b			;e2ee
	ld h,001h		;e2ef
	ld l,004h		;e2f1
	jp mira_ese_hueco		;e2f3   ; H filas de L casillas
cabe_el_bicho_hacia_arriba:		; Las cuatro casillas de encima
	ld b,(ix+002h)		;e2f6   ; su fila
	ld c,(ix+001h)		;e2f9   ; su columna
	ld a,010h		;e2fc   ; 0x10, para el alto de la figura
	ld (0cf8eh),a		;e2fe   ; guarda el alto de la figura
	ld a,004h		;e301   ; 4, para el ancho de la figura
	ld (0cf8fh),a		;e303   ; guarda el ancho de la figura
	call mira_si_se_ve		;e306   ; si no toca la ventana, no vuelve a quien la llama
	dec b			;e309
	ld h,001h		;e30a
	ld l,004h		;e30c
	jp mira_ese_hueco		;e30e   ; H filas de L casillas

; ----------------------------------------------------------------------
; DATOS pasos_del_pez_espada: Cuatro a la izquierda y cuatro a la derecha
;   0xe311..0xe319  (8 bytes)
DATA_pasos_del_pez_espada:
	defb 01bh,01ch,01dh,01ch,01eh,01fh,020h,01fh	; e311  ...... .

; ----------------------------------------------------------------------
; DATOS pasos_del_pulpo: Cuatro a la izquierda y cuatro a la derecha
;   0xe319..0xe321  (8 bytes)
DATA_pasos_del_pulpo:
	defb 021h,022h,023h,022h,024h,025h,026h,025h	; e319  !"#"$%&%

; ----------------------------------------------------------------------
; DATOS pasos_del_calamar: Cuatro y cuatro
;   0xe321..0xe329  (8 bytes)
DATA_pasos_del_calamar:
	defb 027h,028h,029h,028h,02ah,02bh,02ch,02bh	; e321  '()(*+,+

; ----------------------------------------------------------------------
; DATOS pasos_de_la_estrella: Cuatro y los mismos cuatro
;   0xe329..0xe331  (8 bytes)
DATA_pasos_de_la_estrella:
	defb 02dh,02eh,02fh,02eh,02dh,02eh,02fh,02eh	; e329  -./.-./.

; ======================================================================
; CODIGO 0xe331..0xe743  (1042 bytes)
; ======================================================================


calamar:		; Da vueltas sin mirar al buzo ni a las paredes
	ld hl,0e321h		;e331   ; cuatro y cuatro
	ld (0cf9ah),hl		;e334   ; guarda los pasos de ese bicho
	jr da_la_vuelta		;e337   ; un rectangulo de 24 casillas por 3
estrella_de_mar:		; Da vueltas sin mirar al buzo ni a las paredes
	ld hl,0e329h		;e339   ; cuatro y los mismos cuatro
	ld (0cf9ah),hl		;e33c   ; guarda los pasos de ese bicho
da_la_vuelta:		; Un rectangulo de 24 casillas por 3
	jp z,pinta_al_que_da_vueltas		;e33f   ; nunca salta: con Z no se llega aqui
	ld a,(ix+003h)		;e342   ; su paso
	inc a			;e345   ; su paso + 1
	and 003h		;e346   ; de 0 a 3
	ld (ix+003h),a		;e348   ; guarda su paso
	ld a,(ix+004h)		;e34b   ; hacia donde iba
	and a			;e34e   ; 0, a la izquierda
	jr z,vuelta_a_la_izquierda		;e34f   ; si: hasta la esquina
	dec a			;e351   ; 1, a la derecha
	jr z,vuelta_a_la_derecha		;e352   ; si: hasta la esquina
	dec a			;e354   ; 2, hacia arriba
	jr z,vuelta_hacia_arriba		;e355   ; si: hasta la esquina
vuelta_hacia_abajo:		; Hasta la esquina
	ld a,(ix+007h)		;e357   ; lo que lleva andado en ese lado
	inc a			;e35a   ; lo que lleva andado en ese lado + 1
	cp 003h		;e35b   ; lo que lleva andado en ese lado: 3?
	jr nz,vuelta_hacia_abajo_1		;e35d   ; no: adelante, a 0xE369: lo que lleva andado en ese lado
	ld (ix+007h),000h		;e35f   ; lo que lleva andado en ese lado, a cero
	ld (ix+004h),000h		;e363   ; hacia donde va, a cero
	jr vuelta_a_la_izquierda		;e367   ; hasta la esquina
vuelta_hacia_abajo_1:
	ld (ix+007h),a		;e369   ; guarda lo que lleva andado en ese lado
	inc (ix+002h)		;e36c   ; baja una
	jr pinta_al_que_da_vueltas		;e36f   ; con el dibujo de su paso
vuelta_a_la_izquierda:		; Hasta la esquina
	ld a,(ix+007h)		;e371   ; lo que lleva andado en ese lado
	inc a			;e374   ; lo que lleva andado en ese lado + 1
	cp 018h		;e375   ; lo que lleva andado en ese lado: 0x18?
	jr nz,vuelta_a_la_izquierda_1		;e377   ; no: adelante, a 0xE383: lo que lleva andado en ese lado
	ld (ix+007h),000h		;e379   ; lo que lleva andado en ese lado, a cero
	ld (ix+004h),002h		;e37d   ; hacia donde va: 2
	jr vuelta_hacia_arriba		;e381   ; hasta la esquina
vuelta_a_la_izquierda_1:
	ld (ix+007h),a		;e383   ; guarda lo que lleva andado en ese lado
	dec (ix+001h)		;e386   ; una a la izquierda
	jr pinta_al_que_da_vueltas		;e389   ; con el dibujo de su paso
vuelta_hacia_arriba:		; Hasta la esquina
	ld a,(ix+007h)		;e38b   ; lo que lleva andado en ese lado
	inc a			;e38e   ; lo que lleva andado en ese lado + 1
	cp 003h		;e38f   ; lo que lleva andado en ese lado: 3?
	jr nz,vuelta_hacia_arriba_1		;e391   ; no: adelante, a 0xE39D: lo que lleva andado en ese lado
	ld (ix+007h),000h		;e393   ; lo que lleva andado en ese lado, a cero
	ld (ix+004h),001h		;e397   ; hacia donde va: 1
	jr vuelta_a_la_derecha		;e39b   ; hasta la esquina
vuelta_hacia_arriba_1:
	ld (ix+007h),a		;e39d   ; guarda lo que lleva andado en ese lado
	dec (ix+002h)		;e3a0   ; sube una
	ld a,(ix+003h)		;e3a3   ; su paso
	add a,004h		;e3a6   ; su paso + 4
	ld (ix+003h),a		;e3a8   ; guarda su paso
	jr pinta_al_que_da_vueltas		;e3ab   ; con el dibujo de su paso
vuelta_a_la_derecha:		; Hasta la esquina
	ld a,(ix+007h)		;e3ad   ; lo que lleva andado en ese lado
	inc a			;e3b0   ; lo que lleva andado en ese lado + 1
	cp 018h		;e3b1   ; lo que lleva andado en ese lado: 0x18?
	jr nz,vuelta_a_la_derecha_1		;e3b3   ; no: adelante, a 0xE3BF: lo que lleva andado en ese lado
	ld (ix+007h),000h		;e3b5   ; lo que lleva andado en ese lado, a cero
	ld (ix+004h),003h		;e3b9   ; hacia donde va: 3
	jr vuelta_hacia_abajo		;e3bd   ; hasta la esquina
vuelta_a_la_derecha_1:
	ld (ix+007h),a		;e3bf   ; guarda lo que lleva andado en ese lado
	inc (ix+001h)		;e3c2   ; una a la derecha
	ld a,(ix+003h)		;e3c5   ; su paso
	add a,004h		;e3c8   ; su paso + 4
	ld (ix+003h),a		;e3ca   ; guarda su paso
pinta_al_que_da_vueltas:		; Con el dibujo de su paso
	ld a,(ix+003h)		;e3cd   ; su paso
	ld e,a			;e3d0   ; su paso, a E
	ld d,000h		;e3d1   ; D a cero: solo cuenta E
	ld hl,(0cf9ah)		;e3d3   ; los pasos de ese bicho
	add hl,de			;e3d6   ; los pasos de ese bicho + DE
	ld a,(hl)			;e3d7   ; lee los pasos de ese bicho
	ld b,(ix+002h)		;e3d8   ; su fila
	ld c,(ix+001h)		;e3db   ; su columna
	jp pinta_una_figura		;e3de   ; la A, en la casilla C, B
el_arpon_contra_los_bichos:		; Si le da a alguno, lo revienta
	ld ix,0d90eh		;e3e1   ; si lo hay, donde esta y hacia donde va
	ld a,(ix+000h)		;e3e5   ; si hay un arpon en el agua
	and a			;e3e8   ; es cero? (si hay un arpon en el agua)
	ret z			;e3e9   ; sale de el_arpon_contra_los_bichos si es cero: si hay un arpon en el agua
	ld b,(ix+002h)		;e3ea   ; la fila del arpon
	ld c,(ix+001h)		;e3ed   ; la columna del arpon
	ld ix,0d913h		;e3f0   ; nueve peces espada, nueve pulpos, 25 calamares, 25 estrellas, 25 algas, 25 anemonas, cinco botellas, diez cajas, el interruptor, el explosivo y la caja fuerte
	ld de,00008h		;e3f4   ; ocho bytes por bicho
	ld l,009h		;e3f7   ; nueve peces espada
arpon_contra_pez_espada:		; Tres filas por cinco columnas
	ld a,(ix+000h)		;e3f9   ; su clase; 11, reventado
	and a			;e3fc   ; es cero? (su clase; 11, reventado)
	jr z,arpon_contra_pez_espada_1		;e3fd   ; si: adelante, a 0xE41B: el bicho siguiente
	cp 00bh		;e3ff   ; 0x0B?
	jr z,arpon_contra_pez_espada_1		;e401   ; si: adelante, a 0xE41B: el bicho siguiente
	ld h,(ix+002h)		;e403   ; su fila
	ld a,b			;e406   ; lo que hay entre el arpon y el bicho, a lo alto
	sub h			;e407   ; A - su fila
	jr c,arpon_contra_pez_espada_1		;e408   ; si: adelante, a 0xE41B: el bicho siguiente
	cp 003h		;e40a   ; tres filas
	jr nc,arpon_contra_pez_espada_1		;e40c   ; no: adelante, a 0xE41B: el bicho siguiente
	ld h,(ix+001h)		;e40e   ; su columna
	ld a,c			;e411   ; a lo ancho
	sub h			;e412   ; A - su columna
	jr c,arpon_contra_pez_espada_1		;e413   ; si: adelante, a 0xE41B: el bicho siguiente
	cp 005h		;e415   ; cinco columnas
	jr nc,arpon_contra_pez_espada_1		;e417   ; no: adelante, a 0xE41B: el bicho siguiente
	jr revienta_al_bicho		;e419   ; pasa a ser burbujas y el arpon se pierde
arpon_contra_pez_espada_1:
	add ix,de		;e41b   ; el bicho siguiente
	dec l			;e41d
	jr nz,arpon_contra_pez_espada		;e41e   ; no: tres filas por cinco columnas
	ld l,009h		;e420   ; nueve pulpos
arpon_contra_pulpo:		; Tres filas por cuatro columnas
	ld a,(ix+000h)		;e422   ; su clase; 11, reventado
	and a			;e425   ; es cero? (su clase; 11, reventado)
	jr z,arpon_contra_pulpo_1		;e426   ; si: adelante, a 0xE444: su clase; 11, reventado
	cp 00bh		;e428   ; 0x0B?
	jr z,arpon_contra_pulpo_1		;e42a   ; si: adelante, a 0xE444: su clase; 11, reventado
	ld h,(ix+002h)		;e42c   ; su fila
	ld a,b			;e42f
	sub h			;e430   ; A - su fila
	jr c,arpon_contra_pulpo_1		;e431   ; si: adelante, a 0xE444: su clase; 11, reventado
	cp 003h		;e433   ; 3?
	jr nc,arpon_contra_pulpo_1		;e435   ; no: adelante, a 0xE444: su clase; 11, reventado
	ld h,(ix+001h)		;e437   ; su columna
	ld a,c			;e43a
	sub h			;e43b   ; A - su columna
	jr c,arpon_contra_pulpo_1		;e43c   ; si: adelante, a 0xE444: su clase; 11, reventado
	cp 004h		;e43e   ; 4?
	jr nc,arpon_contra_pulpo_1		;e440   ; no: adelante, a 0xE444: su clase; 11, reventado
	jr revienta_al_bicho		;e442   ; pasa a ser burbujas y el arpon se pierde
arpon_contra_pulpo_1:
	add ix,de		;e444   ; IX + DE
	dec l			;e446
	jr nz,arpon_contra_pulpo		;e447   ; no: tres filas por cuatro columnas
	ld l,032h		;e449
arpon_contra_los_que_dan_vueltas:		; Dos filas por tres columnas
	ld a,(ix+000h)		;e44b   ; su clase; 11, reventado
	and a			;e44e   ; es cero? (su clase; 11, reventado)
	jr z,arpon_contra_los_que_dan_vueltas_1		;e44f   ; si: adelante, a 0xE46D
	cp 00bh		;e451   ; 0x0B?
	jr z,arpon_contra_los_que_dan_vueltas_1		;e453   ; si: adelante, a 0xE46D
	ld h,(ix+002h)		;e455   ; su fila
	ld a,b			;e458
	sub h			;e459   ; A - su fila
	jr c,arpon_contra_los_que_dan_vueltas_1		;e45a   ; si: adelante, a 0xE46D
	cp 003h		;e45c   ; 3?
	jr nc,arpon_contra_los_que_dan_vueltas_1		;e45e   ; no: adelante, a 0xE46D
	ld h,(ix+001h)		;e460   ; su columna
	ld a,c			;e463
	sub h			;e464   ; A - su columna
	jr c,arpon_contra_los_que_dan_vueltas_1		;e465   ; si: adelante, a 0xE46D
	cp 003h		;e467   ; 3?
	jr nc,arpon_contra_los_que_dan_vueltas_1		;e469   ; no: adelante, a 0xE46D
	jr revienta_al_bicho		;e46b   ; pasa a ser burbujas y el arpon se pierde
arpon_contra_los_que_dan_vueltas_1:
	add ix,de		;e46d   ; IX + DE
	dec l			;e46f
	jr nz,arpon_contra_los_que_dan_vueltas		;e470   ; no: dos filas por tres columnas
	ret			;e472   ; fin de arpon_contra_los_que_dan_vueltas
revienta_al_bicho:		; Pasa a ser burbujas y el arpon se pierde
	ld a,001h		;e473   ; el sonido de darle a uno
	ld (0f2c6h),a		;e475   ; guarda el sonido que se pide
	ld (ix+000h),00bh		;e478   ; once: a partir de ahora, burbujas
	ld ix,0d90eh		;e47c   ; si lo hay, donde esta y hacia donde va
	ld (ix+000h),000h		;e480   ; sin uso, a cero
	ret			;e484   ; fin de revienta_al_bicho
mira_lo_que_toca_el_buzo:		; La caja fuerte, la camara frigorifica, lo que se recoge y los bichos
	ld ix,0d904h		;e485   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	ld a,(ix+002h)		;e489   ; la fila del buzo
	cp 04dh		;e48c   ; delante de la caja fuerte
	jr c,toca_la_camara_frigorifica		;e48e   ; si: entrar es morir
	cp 050h		;e490   ; la fila del buzo: 0x50?
	jr nc,toca_la_camara_frigorifica		;e492   ; no: entrar es morir
	ld a,(ix+001h)		;e494   ; la columna del buzo
	cp 01dh		;e497   ; la columna 29
	jr nz,toca_la_camara_frigorifica		;e499   ; no: entrar es morir
	ld a,(0cf98h)		;e49b   ; con el explosivo
	and a			;e49e   ; es cero? (con el explosivo)
	jr z,toca_la_camara_frigorifica		;e49f   ; si: entrar es morir
	jp revienta_la_caja_fuerte		;e4a1   ; el final del juego
toca_la_camara_frigorifica:		; Entrar es morir
	ld a,(ix+002h)		;e4a4   ; la fila del buzo
	cp 042h		;e4a7   ; entre la fila 66 y la 78
	jr c,toca_la_camara_frigorifica_1		;e4a9   ; si: adelante, a 0xE4BD: el sitio del buzo
	cp 04eh		;e4ab   ; la fila del buzo: 0x4E?
	jr nc,toca_la_camara_frigorifica_1		;e4ad   ; no: adelante, a 0xE4BD: el sitio del buzo
	ld a,(ix+001h)		;e4af   ; la columna del buzo
	cp 0a8h		;e4b2   ; y entre la columna 168 y la 184
	jr c,toca_la_camara_frigorifica_1		;e4b4   ; si: adelante, a 0xE4BD: el sitio del buzo
	cp 0b8h		;e4b6   ; la columna del buzo: 0xB8?
	jr nc,toca_la_camara_frigorifica_1		;e4b8   ; no: adelante, a 0xE4BD: el sitio del buzo
	jp se_congela		;e4ba   ; al entrar en la camara frigorifica, entre fogonazos
toca_la_camara_frigorifica_1:
	ld b,(ix+002h)		;e4bd   ; el sitio del buzo
	ld c,(ix+001h)		;e4c0   ; la columna del buzo
	ld ix,0dc2dh		;e4c3
	ld de,00003h		;e4c7   ; tres bytes por cosa
	ld l,005h		;e4ca   ; cinco botellas
toca_una_botella:		; El oxigeno, lleno otra vez
	ld a,(ix+000h)		;e4cc   ; si esta
	and a			;e4cf   ; es cero? (si esta)
	jr z,toca_una_botella_1		;e4d0   ; si: adelante, a 0xE4F2: diez cajas de arpones
	ld a,(ix+002h)		;e4d2   ; su fila
	sub b			;e4d5   ; su fila - B
	jr c,toca_una_botella_1		;e4d6   ; si: adelante, a 0xE4F2: diez cajas de arpones
	cp 004h		;e4d8   ; 4?
	jr nc,toca_una_botella_1		;e4da   ; no: adelante, a 0xE4F2: diez cajas de arpones
	ld a,(ix+001h)		;e4dc   ; su columna
	sub c			;e4df   ; su columna - C
	jr c,toca_una_botella_1		;e4e0   ; si: adelante, a 0xE4F2: diez cajas de arpones
	cp 004h		;e4e2   ; 4?
	jr nc,toca_una_botella_1		;e4e4   ; no: adelante, a 0xE4F2: diez cajas de arpones
	ld (ix+000h),000h		;e4e6   ; ya no esta
	ld a,004h		;e4ea   ; el sonido de coger algo
	ld (0f2c6h),a		;e4ec   ; guarda el sonido que se pide
	jp llena_el_oxigeno		;e4ef   ; el reloj, al principio
toca_una_botella_1:
	add ix,de		;e4f2   ; IX + DE
	dec l			;e4f4
	jr nz,toca_una_botella		;e4f5   ; no: el oxigeno, lleno otra vez
	ld l,00ah		;e4f7   ; diez cajas de arpones
toca_una_caja:		; Los arpones, otra vez once
	ld a,(ix+000h)		;e4f9   ; si esta
	and a			;e4fc   ; es cero? (si esta)
	jr z,toca_una_caja_1		;e4fd   ; si: adelante, a 0xE51F: su fila
	ld a,(ix+002h)		;e4ff   ; su fila
	sub b			;e502   ; su fila - B
	jr c,toca_una_caja_1		;e503   ; si: adelante, a 0xE51F: su fila
	cp 004h		;e505   ; 4?
	jr nc,toca_una_caja_1		;e507   ; no: adelante, a 0xE51F: su fila
	ld a,(ix+001h)		;e509   ; su columna
	sub c			;e50c   ; su columna - C
	jr c,toca_una_caja_1		;e50d   ; si: adelante, a 0xE51F: su fila
	cp 004h		;e50f   ; 4?
	jr nc,toca_una_caja_1		;e511   ; no: adelante, a 0xE51F: su fila
	ld (ix+000h),000h		;e513   ; si esta, a cero
	ld a,004h		;e517   ; 4, para el sonido que se pide
	ld (0f2c6h),a		;e519   ; guarda el sonido que se pide
	jp llena_los_arpones		;e51c   ; los once
toca_una_caja_1:
	add ix,de		;e51f   ; IX + DE
	dec l			;e521
	jr nz,toca_una_caja		;e522   ; no: los arpones, otra vez once
toca_el_interruptor:		; Abre dos puertas
	ld a,(ix+002h)		;e524   ; su fila
	sub b			;e527   ; su fila - B
	jr c,toca_el_explosivo		;e528   ; si: lo coge y abre otra puerta
	cp 004h		;e52a   ; 4?
	jr nc,toca_el_explosivo		;e52c   ; no: lo coge y abre otra puerta
	ld a,(ix+001h)		;e52e   ; su columna
	sub c			;e531   ; su columna - C
	jr c,toca_el_explosivo		;e532   ; si: lo coge y abre otra puerta
	cp 004h		;e534   ; 4?
	jr nc,toca_el_explosivo		;e536   ; no: lo coge y abre otra puerta
	ld a,(ix+003h)		;e538   ; su paso
	and a			;e53b   ; es cero? (su paso)
	jr nz,toca_el_explosivo		;e53c   ; en ON ya no se toca
	ld (ix+003h),001h		;e53e   ; a ON
	ld a,004h		;e542   ; 4, para el sonido que se pide
	ld (0f2c6h),a		;e544   ; guarda el sonido que se pide
	jp enciende_el_interruptor		;e547   ; abre las dos puertas de la cubierta cuarta
toca_el_explosivo:		; Lo coge y abre otra puerta
	ld de,00004h		;e54a   ; 4: para sumarlo
	add ix,de		;e54d   ; IX, 4 mas: a lo que sigue
	ld a,(ix+000h)		;e54f   ; si esta
	and a			;e552   ; es cero? (si esta)
	jr z,toca_el_explosivo_1		;e553   ; si: adelante, a 0xE575: donde esta
	ld a,(ix+002h)		;e555   ; su fila
	sub b			;e558   ; su fila - B
	jr c,toca_el_explosivo_1		;e559   ; si: adelante, a 0xE575: donde esta
	cp 004h		;e55b   ; 4?
	jr nc,toca_el_explosivo_1		;e55d   ; no: adelante, a 0xE575: donde esta
	ld a,(ix+001h)		;e55f   ; su columna
	sub c			;e562   ; su columna - C
	jr c,toca_el_explosivo_1		;e563   ; lo que lleva no se puede volver a coger
	cp 004h		;e565   ; 4?
	jr nc,toca_el_explosivo_1		;e567   ; no: adelante, a 0xE575: donde esta
	ld (ix+000h),000h		;e569   ; si esta, a cero
	ld a,004h		;e56d   ; 4, para el sonido que se pide
	ld (0f2c6h),a		;e56f   ; guarda el sonido que se pide
	jp coge_el_explosivo		;e572   ; Y abre la puerta del cuarto de la caja fuerte
toca_el_explosivo_1:
	ld ix,0d904h		;e575   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	ld a,(ix+004h)		;e579   ; tumbado o de pie?
	cp 002h		;e57c   ; el buzo de pie se mira en otro sitio
tumbado_contra_los_bichos:		; El buzo nada a lo ancho
	jp nc,de_pie_contra_los_bichos		;e57e   ; no: el buzo nada a lo alto
	inc b			;e581   ; el centro del cuerpo
	inc c			;e582
	ld ix,0d913h		;e583   ; nueve peces espada, nueve pulpos, 25 calamares, 25 estrellas, 25 algas, 25 anemonas, cinco botellas, diez cajas, el interruptor, el explosivo y la caja fuerte
	ld de,00008h		;e587
	ld l,009h		;e58a   ; nueve peces espada
	inc c			;e58c
	inc c			;e58d
tumbado_contra_pez_espada:		; Lo mata
	ld a,(ix+000h)		;e58e   ; su clase; 11, reventado
	and a			;e591   ; es cero? (su clase; 11, reventado)
	jr z,tumbado_contra_pez_espada_1		;e592   ; si: adelante, a 0xE5B1: nueve pulpos
	cp 00bh		;e594   ; 0x0B?
	jr z,tumbado_contra_pez_espada_1		;e596   ; si: adelante, a 0xE5B1: nueve pulpos
	ld h,(ix+002h)		;e598   ; su fila
	ld a,b			;e59b
	sub h			;e59c   ; A - su fila
	jr c,tumbado_contra_pez_espada_1		;e59d   ; si: adelante, a 0xE5B1: nueve pulpos
	cp 002h		;e59f   ; dos filas
	jr nc,tumbado_contra_pez_espada_1		;e5a1   ; no: adelante, a 0xE5B1: nueve pulpos
	ld h,(ix+001h)		;e5a3   ; su columna
	ld a,c			;e5a6
	sub h			;e5a7   ; A - su columna
	jr c,tumbado_contra_pez_espada_1		;e5a8   ; si: adelante, a 0xE5B1: nueve pulpos
	cp 007h		;e5aa   ; y siete columnas
	jr nc,tumbado_contra_pez_espada_1		;e5ac   ; no: adelante, a 0xE5B1: nueve pulpos
	jp se_lo_comen		;e5ae   ; quedan los trozos del traje
tumbado_contra_pez_espada_1:
	add ix,de		;e5b1   ; IX + DE
	dec l			;e5b3
	jr nz,tumbado_contra_pez_espada		;e5b4   ; no: lo mata
	ld l,009h		;e5b6   ; nueve pulpos
tumbado_contra_pulpo:		; Lo mata
	ld a,(ix+000h)		;e5b8   ; su clase; 11, reventado
	and a			;e5bb   ; es cero? (su clase; 11, reventado)
	jr z,tumbado_contra_pulpo_1		;e5bc   ; si: adelante, a 0xE5DB: su clase; 11, reventado
	cp 00bh		;e5be   ; 0x0B?
	jr z,tumbado_contra_pulpo_1		;e5c0   ; si: adelante, a 0xE5DB: su clase; 11, reventado
	ld h,(ix+002h)		;e5c2   ; su fila
	ld a,b			;e5c5
	sub h			;e5c6   ; A - su fila
	jr c,tumbado_contra_pulpo_1		;e5c7   ; si: adelante, a 0xE5DB: su clase; 11, reventado
	cp 004h		;e5c9   ; 4?
	jr nc,tumbado_contra_pulpo_1		;e5cb   ; no: adelante, a 0xE5DB: su clase; 11, reventado
	ld h,(ix+001h)		;e5cd   ; su columna
	ld a,c			;e5d0
	sub h			;e5d1   ; A - su columna
	jr c,tumbado_contra_pulpo_1		;e5d2   ; si: adelante, a 0xE5DB: su clase; 11, reventado
	cp 006h		;e5d4   ; 6?
	jr nc,tumbado_contra_pulpo_1		;e5d6   ; no: adelante, a 0xE5DB: su clase; 11, reventado
	jp se_lo_comen		;e5d8   ; quedan los trozos del traje
tumbado_contra_pulpo_1:
	add ix,de		;e5db   ; IX + DE
	dec l			;e5dd
	jr nz,tumbado_contra_pulpo		;e5de   ; no: lo mata
	ld l,032h		;e5e0
tumbado_contra_los_que_dan_vueltas:		; Le quita oxigeno
	ld a,(ix+000h)		;e5e2   ; su clase; 11, reventado
	and a			;e5e5   ; es cero? (su clase; 11, reventado)
	jr z,tumbado_contra_los_que_dan_vueltas_1		;e5e6   ; si: adelante, a 0xE605: cinco bytes por planta
	cp 00bh		;e5e8   ; 0x0B?
	jr z,tumbado_contra_los_que_dan_vueltas_1		;e5ea   ; si: adelante, a 0xE605: cinco bytes por planta
	ld h,(ix+002h)		;e5ec   ; su fila
	ld a,b			;e5ef
	sub h			;e5f0   ; A - su fila
	jr c,tumbado_contra_los_que_dan_vueltas_1		;e5f1   ; si: adelante, a 0xE605: cinco bytes por planta
	cp 002h		;e5f3   ; 2?
	jr nc,tumbado_contra_los_que_dan_vueltas_1		;e5f5   ; no: adelante, a 0xE605: cinco bytes por planta
	ld h,(ix+001h)		;e5f7   ; su columna
	ld a,c			;e5fa
	sub h			;e5fb   ; A - su columna
	jr c,tumbado_contra_los_que_dan_vueltas_1		;e5fc   ; si: adelante, a 0xE605: cinco bytes por planta
	cp 004h		;e5fe   ; 4?
	jr nc,tumbado_contra_los_que_dan_vueltas_1		;e600   ; no: adelante, a 0xE605: cinco bytes por planta
	jp adelanta_el_reloj		;e602   ; la raya siguiente cae en la vuelta que viene
tumbado_contra_los_que_dan_vueltas_1:
	add ix,de		;e605   ; IX + DE
	dec l			;e607
	jr nz,tumbado_contra_los_que_dan_vueltas		;e608   ; no: le quita oxigeno
	ld de,00005h		;e60a   ; cinco bytes por planta
	ld l,032h		;e60d
	dec c			;e60f
	dec c			;e610
tumbado_contra_las_plantas:		; Le quita oxigeno
	ld a,(ix+000h)		;e611   ; si esta
	and a			;e614   ; es cero? (si esta)
	jr z,tumbado_contra_las_plantas_1		;e615   ; si: adelante, a 0xE632
	ld h,(ix+002h)		;e617   ; su fila
	ld a,b			;e61a
	sub h			;e61b   ; A - su fila
	jr c,tumbado_contra_las_plantas_1		;e61c   ; si: adelante, a 0xE632
	cp 004h		;e61e   ; 4?
	jr nc,tumbado_contra_las_plantas_1		;e620   ; no: adelante, a 0xE632
	ld h,(ix+001h)		;e622   ; su columna
	ld a,c			;e625
	add a,002h		;e626   ; A + 2
	sub h			;e628   ; A - su columna
	jr c,tumbado_contra_las_plantas_1		;e629   ; si: adelante, a 0xE632
	cp 006h		;e62b   ; 6?
	jr nc,tumbado_contra_las_plantas_1		;e62d   ; no: adelante, a 0xE632
	jp adelanta_el_reloj		;e62f   ; la raya siguiente cae en la vuelta que viene
tumbado_contra_las_plantas_1:
	add ix,de		;e632   ; IX + DE
	dec l			;e634
	jr nz,tumbado_contra_las_plantas		;e635   ; no: le quita oxigeno
	ret			;e637   ; fin de tumbado_contra_las_plantas
de_pie_contra_los_bichos:		; El buzo nada a lo alto
	inc b			;e638   ; a la altura del pecho
	inc b			;e639
	inc b			;e63a
	ld ix,0d913h		;e63b   ; nueve peces espada, nueve pulpos, 25 calamares, 25 estrellas, 25 algas, 25 anemonas, cinco botellas, diez cajas, el interruptor, el explosivo y la caja fuerte
	ld de,00008h		;e63f
	ld l,009h		;e642   ; nueve peces espada
de_pie_contra_pez_espada:		; Lo mata
	ld a,(ix+000h)		;e644   ; su clase; 11, reventado
	and a			;e647   ; es cero? (su clase; 11, reventado)
	jr z,de_pie_contra_pez_espada_1		;e648   ; si: adelante, a 0xE667: nueve pulpos
	cp 00bh		;e64a   ; 0x0B?
	jr z,de_pie_contra_pez_espada_1		;e64c   ; si: adelante, a 0xE667: nueve pulpos
	ld h,(ix+002h)		;e64e   ; su fila
	ld a,b			;e651
	sub h			;e652   ; A - su fila
	jr c,de_pie_contra_pez_espada_1		;e653   ; si: adelante, a 0xE667: nueve pulpos
	cp 004h		;e655   ; 4?
	jr nc,de_pie_contra_pez_espada_1		;e657   ; no: adelante, a 0xE667: nueve pulpos
	ld h,(ix+001h)		;e659   ; su columna
	ld a,c			;e65c
	sub h			;e65d   ; A - su columna
	jr c,de_pie_contra_pez_espada_1		;e65e   ; si: adelante, a 0xE667: nueve pulpos
	cp 004h		;e660   ; 4?
	jr nc,de_pie_contra_pez_espada_1		;e662   ; no: adelante, a 0xE667: nueve pulpos
	jp se_lo_comen		;e664   ; quedan los trozos del traje
de_pie_contra_pez_espada_1:
	add ix,de		;e667   ; IX + DE
	dec l			;e669
	jr nz,de_pie_contra_pez_espada		;e66a   ; no: lo mata
	ld l,009h		;e66c   ; nueve pulpos
de_pie_contra_pulpo:		; Lo mata
	ld a,(ix+000h)		;e66e   ; su clase; 11, reventado
	and a			;e671   ; es cero? (su clase; 11, reventado)
	jr z,de_pie_contra_pulpo_1		;e672   ; si: adelante, a 0xE691
	cp 00bh		;e674   ; 0x0B?
	jr z,de_pie_contra_pulpo_1		;e676   ; si: adelante, a 0xE691
	ld h,(ix+002h)		;e678   ; su fila
	ld a,b			;e67b
	sub h			;e67c   ; A - su fila
	jr c,de_pie_contra_pulpo_1		;e67d   ; si: adelante, a 0xE691
	cp 006h		;e67f   ; 6?
	jr nc,de_pie_contra_pulpo_1		;e681   ; no: adelante, a 0xE691
	ld h,(ix+001h)		;e683   ; su columna
	ld a,c			;e686
	sub h			;e687   ; A - su columna
	jr c,de_pie_contra_pulpo_1		;e688   ; si: adelante, a 0xE691
	cp 004h		;e68a   ; 4?
	jr nc,de_pie_contra_pulpo_1		;e68c   ; no: adelante, a 0xE691
	jp se_lo_comen		;e68e   ; quedan los trozos del traje
de_pie_contra_pulpo_1:
	add ix,de		;e691   ; IX + DE
	dec l			;e693
	jr nz,de_pie_contra_pulpo		;e694   ; no: lo mata
	ld l,032h		;e696
	inc c			;e698
	inc c			;e699
de_pie_contra_los_que_dan_vueltas:		; Le quita oxigeno
	ld a,(ix+000h)		;e69a   ; su clase; 11, reventado
	and a			;e69d   ; es cero? (su clase; 11, reventado)
	jr z,de_pie_contra_los_que_dan_vueltas_1		;e69e   ; si: adelante, a 0xE6BD
	cp 00bh		;e6a0   ; 0x0B?
	jr z,de_pie_contra_los_que_dan_vueltas_1		;e6a2   ; si: adelante, a 0xE6BD
	ld h,(ix+002h)		;e6a4   ; su fila
	ld a,b			;e6a7
	sub h			;e6a8   ; A - su fila
	jr c,de_pie_contra_los_que_dan_vueltas_1		;e6a9   ; si: adelante, a 0xE6BD
	cp 004h		;e6ab   ; 4?
	jr nc,de_pie_contra_los_que_dan_vueltas_1		;e6ad   ; no: adelante, a 0xE6BD
	ld h,(ix+001h)		;e6af   ; su columna
	ld a,c			;e6b2
	sub h			;e6b3   ; A - su columna
	jr c,de_pie_contra_los_que_dan_vueltas_1		;e6b4   ; si: adelante, a 0xE6BD
	cp 004h		;e6b6   ; 4?
	jr nc,de_pie_contra_los_que_dan_vueltas_1		;e6b8   ; no: adelante, a 0xE6BD
	jp adelanta_el_reloj		;e6ba   ; la raya siguiente cae en la vuelta que viene
de_pie_contra_los_que_dan_vueltas_1:
	add ix,de		;e6bd   ; IX + DE
	dec l			;e6bf
	jr nz,de_pie_contra_los_que_dan_vueltas		;e6c0   ; no: le quita oxigeno
	ld de,00005h		;e6c2
	ld l,032h		;e6c5
	dec c			;e6c7
	dec c			;e6c8
de_pie_contra_las_plantas:		; Le quita oxigeno
	ld a,(ix+000h)		;e6c9   ; si esta
	and a			;e6cc   ; es cero? (si esta)
	jr z,de_pie_contra_las_plantas_1		;e6cd   ; si: adelante, a 0xE6E8
	ld h,(ix+002h)		;e6cf   ; su fila
	ld a,b			;e6d2
	sub h			;e6d3   ; A - su fila
	jr c,de_pie_contra_las_plantas_1		;e6d4   ; si: adelante, a 0xE6E8
	cp 006h		;e6d6   ; 6?
	jr nc,de_pie_contra_las_plantas_1		;e6d8   ; no: adelante, a 0xE6E8
	ld h,(ix+001h)		;e6da   ; su columna
	ld a,c			;e6dd
	sub h			;e6de   ; A - su columna
	jr c,de_pie_contra_las_plantas_1		;e6df   ; si: adelante, a 0xE6E8
	cp 004h		;e6e1   ; 4?
	jr nc,de_pie_contra_las_plantas_1		;e6e3   ; no: adelante, a 0xE6E8
	jp adelanta_el_reloj		;e6e5   ; la raya siguiente cae en la vuelta que viene
de_pie_contra_las_plantas_1:
	add ix,de		;e6e8   ; IX + DE
	dec l			;e6ea
	jr nz,de_pie_contra_las_plantas		;e6eb   ; no: le quita oxigeno
	ret			;e6ed   ; fin de de_pie_contra_las_plantas
pon_al_dia_el_marcador:		; Vidas, arpones, el explosivo y oxigeno
	di			;e6ee   ; sin interrupciones mientras: solo si han cambiado
	call pinta_las_vidas		;e6ef   ; solo si han cambiado
	di			;e6f2   ; sin interrupciones mientras: solo si han cambiado
	call pinta_los_arpones		;e6f3   ; solo si han cambiado
	di			;e6f6   ; sin interrupciones mientras: si lo lleva
	call pinta_el_explosivo_del_marcador		;e6f7   ; si lo lleva
	ei			;e6fa   ; vuelven las interrupciones, y con ellas la musica
	jp gasta_oxigeno		;e6fb   ; una raya del reloj cada 150 vueltas
gasta_oxigeno:		; Una raya del reloj cada 150 vueltas; a las diez, se ahoga
	ld a,(0cf94h)		;e6fe   ; lo que falta para la raya siguiente del reloj
	dec a			;e701   ; lo que falta para la raya siguiente del reloj - 1
	ld (0cf94h),a		;e702   ; guarda lo que falta para la raya siguiente del reloj
	ret nz			;e705   ; todavia no toca
	xor a			;e706   ; A a cero, para el sonido del reloj: cero, el primero
	ld (0f2c6h),a		;e707   ; el sonido del reloj: cero, el primero
	ld a,096h		;e70a   ; 150 vueltas hasta la raya siguiente
	ld (0cf94h),a		;e70c   ; guarda lo que falta para la raya siguiente del reloj
	ld a,(0cf95h)		;e70f   ; las rayas del reloj de oxigeno, de 0 a 10
	inc a			;e712   ; las rayas del reloj de oxigeno, de 0 a 10 + 1
	ld (0cf95h),a		;e713   ; guarda las rayas del reloj de oxigeno, de 0 a 10
	cp 00ah		;e716   ; las rayas del reloj de oxigeno, de 0 a 10: 0x0A?
	jp z,se_ahoga		;e718   ; diez rayas y se ahoga
	ld de,0c854h		;e71b   ; la esfera, para borrar la aguja de antes
	ld hl,01338h		;e71e   ; su sitio en la VRAM
	ld b,004h		;e721   ; de cuatro por cuatro casillas
	ld c,004h		;e723
	call pinta_un_dibujo		;e725   ; B por C casillas de DE, en la pantalla
	ld a,(0cf95h)		;e728   ; las rayas del reloj de oxigeno, de 0 a 10
	add a,a			;e72b   ; x 4: las rayas del reloj de oxigeno, de 0 a 10
	add a,a			;e72c   ; x 4: las rayas del reloj de oxigeno, de 0 a 10
	ld e,a			;e72d   ; cuatro bytes por raya
	ld d,000h		;e72e   ; D a cero: solo cuenta E
	ld hl,0e743h		;e730   ; diez
	add hl,de			;e733   ; diez + DE
	ld e,(hl)			;e734   ; E, byte bajo de diez
	inc hl			;e735   ; HL al byte siguiente de diez
	ld d,(hl)			;e736   ; D, byte alto de diez
	inc hl			;e737   ; HL al byte siguiente de diez
	ld a,(hl)			;e738   ; lee diez
	inc hl			;e739   ; HL al byte siguiente de diez
	ld h,(hl)			;e73a   ; H, de diez
	ld l,a			;e73b   ; su sitio en la pantalla, byte alto
	ld b,002h		;e73c   ; de dos por dos casillas
	ld c,002h		;e73e
	jp pinta_un_dibujo		;e740   ; B por C casillas de DE, en la pantalla

; ----------------------------------------------------------------------
; DATOS rayas_del_reloj: Diez: el dibujo de la aguja y su sitio en la pantalla
;   0xe743..0xe76b  (40 bytes)
DATA_rayas_del_reloj:
	defb 014h,0c7h,038h,015h,034h,0c7h,038h,015h,054h,0c7h,038h,013h,074h,0c7h,038h,013h	; e743  ..8.4.8.T.8.t.8.
	defb 094h,0c7h,040h,013h,0b4h,0c7h,048h,013h,0d4h,0c7h,048h,013h,0f4h,0c7h,048h,013h	; e753  ..@...H...H...H.
	defb 014h,0c8h,048h,015h,034h,0c8h,048h,015h	; e763  ..H.4.H.

; ======================================================================
; CODIGO 0xe76b..0xeaea  (895 bytes)
; ======================================================================


pinta_las_vidas:		; Solo si han cambiado: apaga la que se acaba de perder
	ld a,(0cf92h)		;e76b   ; las vidas que quedan, mas dos
	ld b,a			;e76e   ; las vidas que quedan, mas dos, a B
	ld a,(0cf93h)		;e76f   ; las vidas que hay pintadas
	cp b			;e772   ; las vidas que hay pintadas, contra las vidas que quedan, mas dos
	ret z			;e773   ; sale de pinta_las_vidas si es igual (las vidas que hay pintadas)
	ld a,(0cf92h)		;e774   ; las vidas que quedan, mas dos
	ld (0cf93h),a		;e777   ; guarda las vidas que hay pintadas
	sub 002h		;e77a   ; las dos de mas
	add a,a			;e77c   ; x 16: las dos de mas
	add a,a			;e77d   ; x 16: las dos de mas
	add a,a			;e77e   ; x 16: las dos de mas
	add a,a			;e77f   ; dieciseis bytes por vida
	ld e,a			;e780   ; las vidas que quedan + las + + las vidas que, a E
	ld d,000h		;e781   ; D a cero: solo cuenta E
	ld hl,03588h		;e783   ; el sitio de la primera, en los colores
	add hl,de			;e786   ; el sitio de la primera, en los colores + DE
	ld a,0aah		;e787   ; amarillo sobre amarillo: el dibujo no se ve
	ld bc,00010h		;e789   ; dos casillas
	push hl			;e78c   ; guarda HL mientras llama a llena_la_vram
	push bc			;e78d   ; guarda BC mientras llama a llena_la_vram
	push af			;e78e   ; guarda A y banderas mientras llama a llena_la_vram
	call llena_la_vram		;e78f   ; BC bytes con A desde HL
	pop af			;e792   ; A y banderas otra vez: la fila de abajo
	pop bc			;e793   ; BC otra vez: la fila de abajo
	pop hl			;e794   ; HL otra vez: la fila de abajo
	inc h			;e795   ; la fila de abajo
	jp llena_la_vram		;e796   ; BC bytes con A desde HL
adelanta_el_reloj:		; La raya siguiente cae en la vuelta que viene
	ld a,001h		;e799   ; en la vuelta que viene le toca
	ld (0cf94h),a		;e79b   ; guarda lo que falta para la raya siguiente del reloj
	ret			;e79e   ; fin de adelanta_el_reloj
pierde_una_vida:		; O se acaba la partida
	ld a,(0cf92h)		;e79f   ; las vidas que quedan, mas dos
	dec a			;e7a2   ; las vidas que quedan, mas dos - 1
	dec a			;e7a3   ; si no quedaban mas, se acabo
	jp z,se_acabo_la_partida		;e7a4   ; si: YOUR MISSION HAS FAILED y al menu
	inc a			;e7a7   ; una menos
	ld (0cf92h),a		;e7a8   ; guarda las vidas que quedan, mas dos
	ld sp,061a7h		;e7ab   ; se llega desde dentro de muchas llamadas: la pila, limpia
	call pinta_las_vidas		;e7ae   ; solo si han cambiado
	jp empieza_una_vida		;e7b1   ; oxigeno y arpones llenos, y todos los objetos en su sitio
pinta_los_arpones:		; Solo si han cambiado: apaga el que se acaba de tirar
	ld a,(0cf90h)		;e7b4   ; los arpones que quedan, mas dos
	ld b,a			;e7b7   ; los arpones que quedan, mas dos, a B
	ld a,(0cf91h)		;e7b8   ; los arpones que hay pintados
	cp b			;e7bb   ; los arpones que hay pintados, contra los arpones que quedan, mas dos
	ret z			;e7bc   ; sale de pinta_los_arpones si es igual (los arpones que hay pintados)
	ld a,(0cf90h)		;e7bd   ; los arpones que quedan, mas dos
	ld (0cf91h),a		;e7c0   ; guarda los arpones que hay pintados
	sub 002h		;e7c3   ; las dos de mas
	add a,a			;e7c5   ; x 8: las dos de mas
	add a,a			;e7c6   ; x 8: las dos de mas
	add a,a			;e7c7   ; ocho bytes por arpon
	ld e,a			;e7c8   ; los arpones que quedan + los + los arpones que, a E
	ld d,000h		;e7c9   ; D a cero: solo cuenta E
	ld hl,03370h		;e7cb   ; el sitio del primero, en los colores
	add hl,de			;e7ce   ; el sitio del primero, en los colores + DE
	ld a,088h		;e7cf   ; rojo sobre rojo: el dibujo no se ve
	ld bc,00008h		;e7d1   ; una casilla
	jp llena_la_vram		;e7d4   ; BC bytes con A desde HL
llena_el_oxigeno:		; El reloj, al principio
	ld a,096h		;e7d7   ; 150 vueltas por raya
	ld (0cf94h),a		;e7d9   ; guarda lo que falta para la raya siguiente del reloj
	xor a			;e7dc   ; A a cero, para las rayas del reloj de oxigeno, de 0 a 10
	ld (0cf95h),a		;e7dd   ; guarda las rayas del reloj de oxigeno, de 0 a 10
	ld de,0c854h		;e7e0   ; la esfera
	ld hl,01338h		;e7e3   ; su sitio en la VRAM
	ld b,004h		;e7e6   ; de cuatro por cuatro casillas
	ld c,004h		;e7e8
	call pinta_un_dibujo		;e7ea   ; B por C casillas de DE, en la pantalla
	ld hl,0e743h		;e7ed   ; la primera raya
	ld e,(hl)			;e7f0   ; E, byte bajo de diez
	inc hl			;e7f1   ; HL al byte siguiente de diez
	ld d,(hl)			;e7f2   ; D, byte alto de diez
	inc hl			;e7f3   ; HL al byte siguiente de diez
	ld a,(hl)			;e7f4   ; lee diez
	inc hl			;e7f5   ; HL al byte siguiente de diez
	ld h,(hl)			;e7f6   ; H, de diez
	ld l,a			;e7f7   ; diez, a L
	ld b,002h		;e7f8   ; de dos por dos casillas
	ld c,002h		;e7fa
	jp pinta_un_dibujo		;e7fc   ; B por C casillas de DE, en la pantalla
llena_los_arpones:		; Los once
	ld a,00dh		;e7ff   ; once y las dos de mas
	ld (0cf90h),a		;e801   ; guarda los arpones que quedan, mas dos
	ld (0cf91h),a		;e804   ; guarda los arpones que hay pintados
	ld hl,03370h		;e807   ; su sitio en los colores
	ld a,0f8h		;e80a   ; blanco sobre rojo
	ld bc,00058h		;e80c   ; once casillas
	jp llena_la_vram		;e80f   ; BC bytes con A desde HL
pon_las_vidas:		; Tres en reserva
	di			;e812   ; sin interrupciones mientras: tres en reserva y las dos de mas
	ld a,005h		;e813   ; tres en reserva y las dos de mas
	ld (0cf92h),a		;e815   ; guarda las vidas que quedan, mas dos
	ld (0cf93h),a		;e818   ; guarda las vidas que hay pintadas
	ld hl,03588h		;e81b   ; su sitio en los colores
	ld a,01ah		;e81e   ; negro sobre amarillo
	ld bc,00030h		;e820   ; seis casillas
	push hl			;e823   ; guarda HL mientras llama a llena_la_vram
	push bc			;e824   ; guarda BC mientras llama a llena_la_vram
	push af			;e825   ; guarda A y banderas mientras llama a llena_la_vram
	call llena_la_vram		;e826   ; BC bytes con A desde HL
	pop af			;e829   ; A y banderas otra vez, como en 0xE825
	pop bc			;e82a   ; BC otra vez, como en 0xE824
	pop hl			;e82b   ; HL otra vez, como en 0xE823
	inc h			;e82c
	jp llena_la_vram		;e82d   ; BC bytes con A desde HL
quita_el_explosivo_del_marcador:		; Lo pinta de negro sobre negro
	ld hl,03570h		;e830   ; el hueco del marcador, en los colores
	ld a,011h		;e833   ; negro sobre negro
	ld bc,00010h		;e835
	push hl			;e838   ; guarda HL mientras llama a llena_la_vram
	push bc			;e839   ; guarda BC mientras llama a llena_la_vram
	push af			;e83a   ; guarda A y banderas mientras llama a llena_la_vram
	call llena_la_vram		;e83b   ; BC bytes con A desde HL
	pop af			;e83e   ; A y banderas otra vez: BC bytes con A desde HL
	pop bc			;e83f   ; BC otra vez: BC bytes con A desde HL
	pop hl			;e840   ; HL otra vez: BC bytes con A desde HL
	inc h			;e841
	call llena_la_vram		;e842   ; BC bytes con A desde HL
	xor a			;e845   ; A a cero, para si lleva el explosivo
	ld (0cf98h),a		;e846   ; guarda si lleva el explosivo
	ret			;e849   ; fin de quita_el_explosivo_del_marcador
pinta_el_explosivo_del_marcador:		; Si lo lleva
	ld a,(0cf98h)		;e84a   ; si lleva el explosivo
	and a			;e84d   ; es cero? (si lleva el explosivo)
	ret z			;e84e   ; sale de pinta_el_explosivo_del_marcador si es cero: si lleva el explosivo
	ld hl,03570h		;e84f
	ld a,016h		;e852   ; negro sobre rojo oscuro
	ld bc,00010h		;e854
	push hl			;e857   ; guarda HL mientras llama a llena_la_vram
	push af			;e858   ; guarda A y banderas mientras llama a llena_la_vram
	push bc			;e859   ; guarda BC mientras llama a llena_la_vram
	call llena_la_vram		;e85a   ; BC bytes con A desde HL
	pop bc			;e85d   ; BC otra vez, como en 0xE859
	pop af			;e85e   ; A y banderas otra vez, como en 0xE858
	pop hl			;e85f   ; HL otra vez, como en 0xE857
	inc h			;e860
	jp llena_la_vram		;e861   ; BC bytes con A desde HL
pinta_un_dibujo:		; B por C casillas de DE, en la pantalla
	ld a,c			;e864   ; las columnas: lo que hay entre una linea y otra
pinta_un_dibujo_1:
	push bc			;e865   ; guarda BC mientras llama a sitio_en_la_vram
	push hl			;e866   ; guarda HL mientras llama a sitio_en_la_vram
	push de			;e867   ; guarda DE mientras llama a sitio_en_la_vram
	push af			;e868   ; guarda A y banderas mientras llama a sitio_en_la_vram
	call sitio_en_la_vram		;e869   ; para escribir en HL
	pop af			;e86c   ; A y banderas otra vez: la primera linea
una_casilla_del_dibujo:		; Ocho lineas
	push bc			;e86d   ; guarda BC: hace falta para otra cosa (la primera linea)
	push de			;e86e   ; guarda DE: hace falta para otra cosa (la primera linea)
	ex de,hl			;e86f   ; HL pasa a DE, y al reves
	ld b,(hl)			;e870   ; la primera linea
	ld c,098h		;e871   ; el puerto de los datos de la VRAM
	out (c),b		;e873   ; un byte
	ld e,a			;e875
	ld d,000h		;e876   ; D a cero: solo cuenta E
	add hl,de			;e878   ; la linea de abajo
	ld b,(hl)			;e879
	ld c,098h		;e87a
	out (c),b		;e87c
	ld e,a			;e87e
	ld d,000h		;e87f   ; D a cero: solo cuenta E
	add hl,de			;e881   ; HL + DE
	ld b,(hl)			;e882
	ld c,098h		;e883
	out (c),b		;e885
	ld e,a			;e887
	ld d,000h		;e888   ; D a cero: solo cuenta E
	add hl,de			;e88a   ; HL + DE
	ld b,(hl)			;e88b
	ld c,098h		;e88c
	out (c),b		;e88e
	ld e,a			;e890
	ld d,000h		;e891   ; D a cero: solo cuenta E
	add hl,de			;e893   ; HL + DE
	ld b,(hl)			;e894
	ld c,098h		;e895
	out (c),b		;e897
	ld e,a			;e899
	ld d,000h		;e89a   ; D a cero: solo cuenta E
	add hl,de			;e89c   ; HL + DE
	ld b,(hl)			;e89d
	ld c,098h		;e89e
	out (c),b		;e8a0
	ld e,a			;e8a2
	ld d,000h		;e8a3   ; D a cero: solo cuenta E
	add hl,de			;e8a5   ; HL + DE
	ld b,(hl)			;e8a6
	ld c,098h		;e8a7
	out (c),b		;e8a9
	ld e,a			;e8ab
	ld d,000h		;e8ac   ; D a cero: solo cuenta E
	add hl,de			;e8ae   ; HL + DE
	ld b,(hl)			;e8af
	ld c,098h		;e8b0
	out (c),b		;e8b2
	ex de,hl			;e8b4   ; HL pasa a DE, y al reves
	pop de			;e8b5   ; DE otra vez: la casilla de al lado
	inc de			;e8b6   ; la casilla de al lado
	pop bc			;e8b7   ; BC otra vez: una columna menos
	dec c			;e8b8   ; una columna menos
	jr nz,una_casilla_del_dibujo		;e8b9   ; no: ocho lineas
	pop de			;e8bb   ; DE otra vez: ocho bytes por casilla
	push af			;e8bc   ; guarda A y banderas: hace falta para otra cosa (ocho bytes por casilla)
	add a,a			;e8bd   ; ocho bytes por casilla
	add a,a			;e8be   ; una fila entera de casillas del dibujo
	add a,a			;e8bf   ; ocho lineas mas abajo en el dibujo
	ld l,a			;e8c0
	ld h,000h		;e8c1
	add hl,de			;e8c3   ; HL + DE
	ex de,hl			;e8c4   ; HL pasa a DE, y al reves
	pop af			;e8c5   ; A y banderas otra vez: la fila de casillas siguiente
	pop hl			;e8c6   ; HL otra vez: la fila de casillas siguiente
	inc h			;e8c7   ; la fila de casillas siguiente
	pop bc			;e8c8   ; BC otra vez, como en 0xE865
	djnz pinta_un_dibujo_1		;e8c9   ; repite desde 0xE865, B vueltas: para escribir en HL
	ret			;e8cb   ; fin de una_casilla_del_dibujo
se_ahoga:		; Boca arriba, hacia abajo
	ld a,003h		;e8cc   ; el sonido de la muerte
	ld (0f2c6h),a		;e8ce   ; guarda el sonido que se pide
	ld ix,0d904h		;e8d1   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	call prepara_la_muerte		;e8d5   ; las cuentas a cero y ocho casillas a la izquierda, para el dibujo grande
	ld b,01bh		;e8d8   ; 27 vueltas
paso_del_ahogado:		; 27 vueltas, bajando cada tres
	push bc			;e8da   ; guarda BC mientras llama a pinta_el_fondo y mueve_a_los_bichos
	push ix		;e8db   ; guarda IX mientras llama a pinta_el_fondo y mueve_a_los_bichos
	call pinta_el_fondo		;e8dd   ; cinco filas de ocho piezas del mapa, los puntos y los colores
	call mueve_a_los_bichos		;e8e0   ; las dos clases que persiguen y las dos que dan vueltas
	call mueve_las_plantas		;e8e3   ; dos clases que no se mueven del sitio
	call pinta_lo_que_se_recoge		;e8e6   ; botellas, cajas de arpones, el interruptor, el explosivo y la caja fuerte
	call pausa		;e8e9   ; la tecla HOLD para el juego hasta que se toque otra
	call mueve_el_arpon		;e8ec   ; dos casillas por vuelta, hasta la pared o el canto de la ventana
	pop ix		;e8ef   ; IX otra vez: su paso
	ld a,(ix+003h)		;e8f1   ; su paso
	ld hl,0d15ah		;e8f4   ; cuatro por postura
	ld e,a			;e8f7   ; su paso, a E
	ld d,000h		;e8f8   ; D a cero: solo cuenta E
	add hl,de			;e8fa   ; cuatro por postura + DE
	ld b,(ix+002h)		;e8fb   ; la fila del buzo
	ld a,(ix+001h)		;e8fe   ; la columna del buzo
	add a,008h		;e901   ; las ocho que le quito prepara_la_muerte
	ld c,a			;e903   ; la columna del buzo, a C
	ld a,(hl)			;e904   ; lee cuatro por postura
	set 7,a		;e905   ; del reves: boca arriba
	call pinta_una_figura		;e907   ; la A, en la casilla C, B
	ld a,(ix+005h)		;e90a   ; la cuenta de la muerte
	inc a			;e90d   ; la cuenta de la muerte + 1
	ld (ix+005h),a		;e90e   ; guarda la cuenta de la muerte
	cp 003h		;e911   ; la cuenta de la muerte: 3?
	jr nz,paso_del_ahogado_1		;e913   ; baja una casilla cada tres vueltas
	ld (ix+005h),000h		;e915   ; la cuenta de la muerte, a cero
	inc (ix+002h)		;e919   ; la fila del buzo, uno mas
	ld a,(ix+003h)		;e91c   ; su paso
	inc a			;e91f   ; su paso + 1
	and 003h		;e920   ; su paso: solo los bits de 3
	ld (ix+003h),a		;e922   ; guarda su paso
paso_del_ahogado_1:
	di			;e925   ; sin interrupciones mientras: el bufer a la pantalla, 28 por 16 casillas
	call vuelca_la_ventana		;e926   ; el bufer a la pantalla, 28 por 16 casillas
	ei			;e929   ; vuelven las interrupciones, y con ellas la musica
	ld ix,0d904h		;e92a   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	pop bc			;e92e   ; BC otra vez, como en 0xE8DA
	djnz paso_del_ahogado		;e92f   ; repite desde 0xE8DA, 27 vueltas: cinco filas de ocho piezas del mapa
	jp pierde_una_vida		;e931   ; O se acaba la partida
se_lo_comen:		; Quedan los trozos del traje
	ld a,003h		;e934   ; el sonido de la muerte
	ld (0f2c6h),a		;e936   ; guarda el sonido que se pide
	ld ix,0d904h		;e939   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	call prepara_la_muerte		;e93d   ; las cuentas a cero y ocho casillas a la izquierda, para el dibujo grande
	ld b,01bh		;e940   ; 27 vueltas
paso_del_comido:		; 27 vueltas, bajando cada tres
	push bc			;e942   ; guarda BC mientras llama a pinta_el_fondo y mueve_a_los_bichos
	push ix		;e943   ; guarda IX mientras llama a pinta_el_fondo y mueve_a_los_bichos
	call pinta_el_fondo		;e945   ; cinco filas de ocho piezas del mapa, los puntos y los colores
	call mueve_a_los_bichos		;e948   ; las dos clases que persiguen y las dos que dan vueltas
	call mueve_las_plantas		;e94b   ; dos clases que no se mueven del sitio
	call pinta_lo_que_se_recoge		;e94e   ; botellas, cajas de arpones, el interruptor, el explosivo y la caja fuerte
	call pausa		;e951   ; la tecla HOLD para el juego hasta que se toque otra
	call mueve_el_arpon		;e954   ; dos casillas por vuelta, hasta la pared o el canto de la ventana
	pop ix		;e957   ; IX otra vez: su paso
	ld a,(ix+003h)		;e959   ; su paso
	ld hl,0d16ah		;e95c   ; los dos dibujos del comido
	ld e,a			;e95f   ; su paso, a E
	ld d,000h		;e960   ; D a cero: solo cuenta E
	add hl,de			;e962   ; los dos dibujos del comido + DE
	ld b,(ix+002h)		;e963   ; la fila del buzo
	ld a,(ix+001h)		;e966   ; la columna del buzo
	add a,008h		;e969   ; la columna del buzo + 8
	ld c,a			;e96b   ; la columna del buzo, a C
	ld a,(hl)			;e96c   ; lee los dos dibujos del comido
	call pinta_una_figura		;e96d   ; la A, en la casilla C, B
	ld a,(ix+005h)		;e970   ; la cuenta de la muerte
	inc a			;e973   ; la cuenta de la muerte + 1
	ld (ix+005h),a		;e974   ; guarda la cuenta de la muerte
	cp 003h		;e977   ; la cuenta de la muerte: 3?
	jr nz,paso_del_comido_1		;e979   ; baja una casilla cada tres vueltas
	ld (ix+005h),000h		;e97b   ; la cuenta de la muerte, a cero
	inc (ix+002h)		;e97f   ; la fila del buzo, uno mas
	ld a,(ix+003h)		;e982   ; su paso
	inc a			;e985   ; su paso + 1
	and 001h		;e986   ; de 0 a 1
	ld (ix+003h),a		;e988   ; guarda su paso
paso_del_comido_1:
	di			;e98b   ; sin interrupciones mientras: el bufer a la pantalla, 28 por 16 casillas
	call vuelca_la_ventana		;e98c   ; el bufer a la pantalla, 28 por 16 casillas
	ei			;e98f   ; vuelven las interrupciones, y con ellas la musica
	ld ix,0d904h		;e990   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	pop bc			;e994   ; BC otra vez, como en 0xE942
	djnz paso_del_comido		;e995   ; repite desde 0xE942, 27 vueltas: cinco filas de ocho piezas del mapa
	jp pierde_una_vida		;e997   ; O se acaba la partida
se_congela:		; Al entrar en la camara frigorifica, entre fogonazos
	xor a			;e99a   ; A a cero, para el negro pasa a ser transparente
	ld (0d69ch),a		;e99b   ; el negro pasa a ser transparente: se ve el color del borde, y con el los fogonazos
	ld (0d6a4h),a		;e99e   ; guarda el color del MSX para el negro con brillo
	ld a,003h		;e9a1   ; 3, para el sonido que se pide
	ld (0f2c6h),a		;e9a3   ; guarda el sonido que se pide
	ld ix,0d904h		;e9a6   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	call prepara_la_muerte		;e9aa   ; las cuentas a cero y ocho casillas a la izquierda, para el dibujo grande
	ld b,01eh		;e9ad   ; 30 vueltas
paso_del_congelado:		; 30 vueltas, bajando cada cinco
	push bc			;e9af   ; guarda BC mientras llama a pinta_el_fondo y mueve_a_los_bichos
	push ix		;e9b0   ; guarda IX mientras llama a pinta_el_fondo y mueve_a_los_bichos
	call pinta_el_fondo		;e9b2   ; cinco filas de ocho piezas del mapa, los puntos y los colores
	call mueve_a_los_bichos		;e9b5   ; las dos clases que persiguen y las dos que dan vueltas
	call mueve_las_plantas		;e9b8   ; dos clases que no se mueven del sitio
	call pinta_lo_que_se_recoge		;e9bb   ; botellas, cajas de arpones, el interruptor, el explosivo y la caja fuerte
	call pausa		;e9be   ; la tecla HOLD para el juego hasta que se toque otra
	call mueve_el_arpon		;e9c1   ; dos casillas por vuelta, hasta la pared o el canto de la ventana
	pop ix		;e9c4   ; IX otra vez: su paso
	ld a,(ix+003h)		;e9c6   ; su paso
	ld hl,0d16ch		;e9c9   ; seis
	ld e,a			;e9cc   ; su paso, a E
	ld d,000h		;e9cd   ; D a cero: solo cuenta E
	add hl,de			;e9cf   ; seis + DE
	ld b,(ix+002h)		;e9d0   ; la fila del buzo
	ld a,(ix+001h)		;e9d3   ; la columna del buzo
	add a,008h		;e9d6   ; la columna del buzo + 8
	ld c,a			;e9d8   ; la columna del buzo, a C
	ld a,(hl)			;e9d9   ; lee seis
	call pinta_una_figura		;e9da   ; la A, en la casilla C, B
	ld a,(ix+005h)		;e9dd   ; la cuenta de la muerte
	inc a			;e9e0   ; la cuenta de la muerte + 1
	ld (ix+005h),a		;e9e1   ; guarda la cuenta de la muerte
	cp 005h		;e9e4   ; baja una casilla cada cinco vueltas
	jr nz,paso_del_congelado_1		;e9e6   ; no: adelante, a 0xE9F9: el bufer a la pantalla, 28 por 16 casillas
	ld (ix+005h),000h		;e9e8   ; la cuenta de la muerte, a cero
	inc (ix+002h)		;e9ec   ; la fila del buzo, uno mas
	dec (ix+001h)		;e9ef   ; la columna del buzo, uno menos
	ld a,(ix+003h)		;e9f2   ; su paso
	inc a			;e9f5   ; su paso + 1
	ld (ix+003h),a		;e9f6   ; guarda su paso
paso_del_congelado_1:
	di			;e9f9   ; sin interrupciones mientras: el bufer a la pantalla, 28 por 16 casillas
	call vuelca_la_ventana		;e9fa   ; el bufer a la pantalla, 28 por 16 casillas
	ei			;e9fd   ; vuelven las interrupciones, y con ellas la musica
	call fogonazos		;e9fe   ; dieciseis colores de borde seguidos
	ld ix,0d904h		;ea01   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	pop bc			;ea05   ; BC otra vez: el negro, otra vez negro
	djnz paso_del_congelado		;ea06   ; repite desde 0xE9AF, 30 vueltas: cinco filas de ocho piezas del mapa
	ld a,001h		;ea08   ; el negro, otra vez negro
	ld (0d69ch),a		;ea0a   ; el color del MSX para cada uno, sin brillo y con brillo
	ld (0d6a4h),a		;ea0d   ; guarda el color del MSX para el negro con brillo
	jp pierde_una_vida		;ea10   ; O se acaba la partida
fogonazos:		; Dieciseis colores de borde seguidos
	ld d,001h		;ea13   ; el primer color
	ld e,010h		;ea15   ; dieciseis cambios
fogonazos_1:
	ld bc,005dch		;ea17   ; un rato con cada uno
fogonazos_2:
	dec bc			;ea1a   ; BC, una vuelta menos
	ld a,b			;ea1b   ; queda algo en BC?
	or c			;ea1c   ; cero si los dos bytes de BC lo son
	jr nz,fogonazos_2		;ea1d   ; no: atras, a 0xEA1A: el color
	ld a,d			;ea1f   ; el color
	and 00fh		;ea20   ; de 0 a 15
	inc d			;ea22   ; el primer color + 1
	out (099h),a		;ea23   ; al registro 7, el del borde
	ld a,087h		;ea25   ; el registro 7
	out (099h),a		;ea27   ; al VDP
	dec e			;ea29   ; un cambio menos
	jr nz,fogonazos_1		;ea2a   ; no: atras, a 0xEA17: un rato con cada uno
	ret			;ea2c   ; fin de fogonazos
prepara_la_muerte:		; Las cuentas a cero y ocho casillas a la izquierda, para el dibujo grande
	ld (ix+005h),000h		;ea2d   ; la cuenta de la muerte, a cero
	ld (ix+003h),000h		;ea31   ; su paso, a cero
	ld a,(ix+001h)		;ea35   ; la columna del buzo
	sub 008h		;ea38   ; pinta_una_figura mira la columna del dibujo, y este se sale por la izquierda
	ld (ix+001h),a		;ea3a   ; guarda la columna del buzo
	ret			;ea3d   ; fin de prepara_la_muerte
enciende_el_interruptor:		; Abre las dos puertas de la cubierta cuarta
	ld a,028h		;ea3e   ; la pieza de una puerta abierta, la mitad de arriba
	ld (08d16h),a		;ea40   ; guarda la puerta de la cubierta cuarta, columna 20 del mapa
	ld (08d2bh),a		;ea43   ; guarda la puerta de la cubierta cuarta, columna 41 del mapa
	ld a,027h		;ea46   ; la mitad de abajo
	ld (08d55h),a		;ea48   ; guarda la misma puerta, la pieza de debajo
	ld (08d6ah),a		;ea4b   ; guarda la misma puerta, la pieza de debajo
	ret			;ea4e   ; fin de enciende_el_interruptor
coge_el_explosivo:		; Y abre la puerta del cuarto de la caja fuerte
	ld a,028h		;ea4f   ; la puerta del cuarto de la caja fuerte
	ld (08e0bh),a		;ea51   ; guarda la puerta del cuarto de la caja fuerte
	ld a,027h		;ea54   ; 0x27, para la misma puerta, la pieza de debajo
	ld (08e4ah),a		;ea56   ; guarda la misma puerta, la pieza de debajo
	ld a,001h		;ea59   ; 1, para si lleva el explosivo
	ld (0cf98h),a		;ea5b   ; guarda si lleva el explosivo
	ret			;ea5e   ; fin de coge_el_explosivo
cierra_las_puertas:		; Vuelve a poner las tres como al principio
	ld a,02ah		;ea5f   ; las puertas cerradas, la mitad de arriba
	ld (08d16h),a		;ea61   ; guarda la puerta de la cubierta cuarta, columna 20 del mapa
	ld (08d2bh),a		;ea64   ; guarda la puerta de la cubierta cuarta, columna 41 del mapa
	ld (08e0bh),a		;ea67   ; guarda la puerta del cuarto de la caja fuerte
	ld a,029h		;ea6a   ; la mitad de abajo
	ld (08d55h),a		;ea6c   ; guarda la misma puerta, la pieza de debajo
	ld (08d6ah),a		;ea6f   ; guarda la misma puerta, la pieza de debajo
	ld (08e4ah),a		;ea72   ; guarda la misma puerta, la pieza de debajo
	xor a			;ea75   ; A a cero, para si lleva el explosivo
	ld (0cf98h),a		;ea76   ; guarda si lleva el explosivo
	ret			;ea79   ; fin de cierra_las_puertas
ensenia_los_creditos:		; Si nadie toca nada en el menu
	call escribe_los_creditos		;ea7a   ; trece trozos
	ld b,032h		;ea7d   ; cincuenta veces
espera_un_rato:		; Copia la memoria sobre si misma cincuenta veces
	push bc			;ea7f   ; guarda BC: el bucle lo gasta
	ld bc,03ffch		;ea80   ; 16.380 bytes
	ld hl,0c000h		;ea83   ; de un sitio
	ld de,0c000h		;ea86   ; al mismo sitio: solo gasta tiempo
	ldir		;ea89   ; copia de un sitio en: al mismo sitio: solo gasta tiempo
	pop bc			;ea8b   ; BC otra vez: 28 por 16 casillas en negro
	djnz espera_un_rato		;ea8c   ; repite desde 0xEA7F, 50 vueltas: 16.380 bytes
menu:		; Teclado, palanca, redefinir o jugar
	call borra_la_ventana		;ea8e   ; 28 por 16 casillas en negro
menu_1:
	ld bc,0012ch		;ea91   ; 300 vueltas sin tocar nada
una_vuelta_del_menu:		; Hasta que se cansa y ensenia los creditos
	ld (0f114h),bc		;ea94   ; guarda lo que falta para los creditos
	call escribe_el_menu		;ea98   ; cuatro lineas
	call lee_las_opciones		;ea9b   ; un bit de E por tecla, de mas alto a mas bajo
	ld a,e			;ea9e
	and 00fh		;ea9f   ; las cuatro opciones
	push af			;eaa1   ; guarda A y banderas: hace falta para otra cosa (el 0: a jugar)
	bit 0,a		;eaa2   ; el 0: a jugar
	jr nz,una_vuelta_del_menu_2		;eaa4   ; no: adelante, a 0xEAC4
	bit 1,a		;eaa6   ; el 3: redefinir
	jp nz,redefine_y_elige		;eaa8   ; no: pregunta las teclas y deja puesto el teclado
	bit 2,a		;eaab   ; el 2: la palanca
	jp nz,elige_la_palanca		;eaad   ; no: cambia de donde se lee
	bit 3,a		;eab0   ; el 1: el teclado
	jp nz,elige_el_teclado		;eab2   ; no: cambia de donde se lee
una_vuelta_del_menu_1:
	pop af			;eab5   ; A y banderas otra vez: si se ha tocado algo
	and a			;eab6   ; si se ha tocado algo, la cuenta vuelve a empezar
	jr nz,menu_1		;eab7   ; no: atras, a 0xEA91: 300 vueltas sin tocar nada
	ld bc,(0f114h)		;eab9   ; lo que falta para los creditos
	dec bc			;eabd   ; BC, una vuelta menos
	ld a,b			;eabe   ; queda algo en BC?
	or c			;eabf   ; cero si los dos bytes de BC lo son
	jr z,ensenia_los_creditos		;eac0   ; si: si nadie toca nada en el menu
	jr una_vuelta_del_menu		;eac2   ; hasta que se cansa y ensenia los creditos
una_vuelta_del_menu_2:
	pop af			;eac4   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;eac5   ; fin de una_vuelta_del_menu
escribe_el_menu:		; Cuatro lineas
	ld hl,00550h		;eac6
	ld de,0eaeah		;eac9   ; cuantas letras, el color y las letras
	call escribe		;eacc   ; el texto de DE en HL
	ld hl,00850h		;eacf
	ld de,0eaf7h		;ead2
	call escribe		;ead5   ; el texto de DE en HL
	ld hl,00b50h		;ead8
	ld de,0eb05h		;eadb
	call escribe		;eade   ; el texto de DE en HL
	ld hl,00e50h		;eae1
	ld de,0eb18h		;eae4
	jp escribe		;eae7   ; el texto de DE en HL

; ----------------------------------------------------------------------
; DATOS textos_del_menu: Cuantas letras, el color y las letras
;   0xeaea..0xeb23  (57 bytes)
DATA_textos_del_menu:
	defb 00bh,061h,031h,02eh,02dh,020h,04bh,045h,059h,053h,020h,020h,020h,00ch,0a1h,032h	; eaea  .a1.- KEYS   ..2
	defb 02eh,02dh,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,011h,0a1h,033h,02eh,02dh	; eafa  .- JOYSTICK..3.-
	defb 020h,044h,045h,046h,049h,04eh,045h,020h,04bh,045h,059h,053h,020h,020h,009h,0c1h	; eb0a   DEFINE KEYS  ..
	defb 030h,02eh,02dh,020h,050h,04ch,041h,059h,020h	; eb1a  0.- PLAY 

; ======================================================================
; CODIGO 0xeb23..0xeb83  (96 bytes)
; ======================================================================


redefine_y_elige:		; Pregunta las teclas y deja puesto el teclado
	call redefine_las_teclas		;eb23   ; fuego, arriba, abajo, izquierda, derecha y pausa
	ld a,061h		;eb26   ; rojo oscuro: es lo que esta puesto
	ld (0eaebh),a		;eb28   ; guarda el color de la linea del teclado
	ld a,0a1h		;eb2b   ; amarillo
	ld (0eaf8h),a		;eb2d   ; guarda el color de la linea de la palanca
	ld hl,0cf1dh		;eb30   ; la rutina que se escribe dentro de la llamada
	ld (0d0c0h),hl		;eb33   ; guarda la rutina que lee los mandos
	call borra_la_ventana		;eb36   ; 28 por 16 casillas en negro
	jp una_vuelta_del_menu_1		;eb39   ; atras, a 0xEAB5: si se ha tocado algo
elige_la_palanca:		; Cambia de donde se lee
	ld hl,0cf52h		;eb3c   ; la rutina: los mismos bits que el teclado, del puerto que dejo elegido la BIOS, el 2
	ld (0d0c0h),hl		;eb3f   ; guarda la rutina que lee los mandos
	ld a,061h		;eb42   ; 0x61, para el color de la linea de la palanca
	ld (0eaf8h),a		;eb44   ; guarda el color de la linea de la palanca
	ld a,0a1h		;eb47   ; 0xA1, para el color de la linea del teclado
	ld (0eaebh),a		;eb49   ; guarda el color de la linea del teclado
	jp una_vuelta_del_menu_1		;eb4c   ; atras, a 0xEAB5: si se ha tocado algo
elige_el_teclado:		; Cambia de donde se lee
	ld hl,0cf1dh		;eb4f   ; la rutina: un bit de E por tecla, de mas alto a mas bajo
	ld (0d0c0h),hl		;eb52   ; guarda la rutina que lee los mandos
	ld a,061h		;eb55   ; 0x61, para el color de la linea del teclado
	ld (0eaebh),a		;eb57   ; guarda el color de la linea del teclado
	ld a,0a1h		;eb5a   ; 0xA1, para el color de la linea de la palanca
	ld (0eaf8h),a		;eb5c   ; guarda el color de la linea de la palanca
	jp una_vuelta_del_menu_1		;eb5f   ; atras, a 0xEAB5: si se ha tocado algo
lee_las_opciones:		; Un bit de E por tecla, de mas alto a mas bajo; 1, 2, 3 y 0
	ld ix,0eb83h		;eb62   ; 1, 2, 3 y 0
	ld e,000h		;eb66   ; ninguna pulsada
	ld b,004h		;eb68   ; cuatro teclas
	jp lee_esas_teclas		;eb6a   ; B teclas de la lista IX, en los bits de E
mira_el_truco:		; Con 2, 3, 5 y 8 a la vez, las vidas dejan de gastarse
	ld ix,0eb8bh		;eb6d   ; 2, 3, 5 y 8
	ld e,000h		;eb71   ; ninguna pulsada
	ld b,004h		;eb73   ; cuatro teclas
	call lee_esas_teclas		;eb75   ; B teclas de la lista IX, en los bits de E
	ld a,e			;eb78
	and 00fh		;eb79   ; solo cuentan esos cuatro bits
	cp 00fh		;eb7b   ; las cuatro a la vez?
	ret nz			;eb7d   ; no: sale de mira_el_truco
	xor a			;eb7e   ; un nop
	ld (0e7a2h),a		;eb7f   ; en lugar de una de las dos restas de pierde_una_vida: perder una vida ya no la quita
	ret			;eb82   ; fin de mira_el_truco

; ----------------------------------------------------------------------
; DATOS teclas_del_menu: 1, 2, 3 y 0
;   0xeb83..0xeb8b  (8 bytes)
DATA_teclas_del_menu:
	defb 0f0h,002h,0f0h,004h,0f0h,008h,0f0h,001h	; eb83  ........

; ----------------------------------------------------------------------
; DATOS teclas_del_truco: 2, 3, 5 y 8
;   0xeb8b..0xeb93  (8 bytes)
DATA_teclas_del_truco:
	defb 0f0h,004h,0f0h,008h,0f0h,020h,0f1h,001h	; eb8b  ..... ..

; ======================================================================
; CODIGO 0xeb93..0xed29  (406 bytes)
; ======================================================================


borra_la_ventana:		; 28 por 16 casillas en negro
	di			;eb93   ; sin interrupciones mientras: los colores de la segunda fila
	ld hl,02210h		;eb94   ; los colores de la segunda fila, tercera columna
	ld b,010h		;eb97   ; dieciseis filas
borra_la_ventana_1:
	push bc			;eb99   ; guarda BC mientras llama a llena_la_vram
	push hl			;eb9a   ; guarda HL mientras llama a llena_la_vram
	ld a,001h		;eb9b   ; negro sobre negro
	ld bc,000e0h		;eb9d   ; 28 casillas
	call llena_la_vram		;eba0   ; BC bytes con A desde HL
	pop hl			;eba3   ; HL otra vez: la fila de abajo
	inc h			;eba4   ; la fila de abajo
	pop bc			;eba5   ; BC otra vez, como en 0xEB99
	djnz borra_la_ventana_1		;eba6   ; repite desde 0xEB99, 16 vueltas: negro sobre negro
	ei			;eba8   ; vuelven las interrupciones, y con ellas la musica
	ret			;eba9   ; fin de borra_la_ventana
pinta_una_letra:		; La A en HL, con el color de la otra A
	di			;ebaa   ; sin interrupciones mientras: ocho bytes por letra
	push bc			;ebab   ; guarda BC mientras llama a copia_a_la_vram y llena_la_vram
	push hl			;ebac   ; guarda HL, que saldra en DE
	ld l,a			;ebad
	ld h,000h		;ebae   ; H a cero, para multiplicar solo L
	add hl,hl			;ebb0   ; x 8: sin interrupciones mientras
	add hl,hl			;ebb1   ; ocho bytes por letra
	add hl,hl			;ebb2   ; x 8: ocho bytes por letra
	ld de,0629ch		;ebb3   ; contando desde el codigo 0
	add hl,de			;ebb6   ; HL + contando desde el codigo 0
	pop de			;ebb7   ; DE, con lo que habia en HL
	ld bc,00008h		;ebb8   ; ocho lineas
	call copia_a_la_vram		;ebbb   ; BC bytes de HL a DE
	ex de,hl			;ebbe   ; HL pasa a DE: BC bytes de HL a DE
	set 5,h		;ebbf   ; de los puntos a sus colores: 0x2000 mas alla
	ex af,af'			;ebc1   ; el color
	push af			;ebc2   ; guarda A y banderas mientras llama a llena_la_vram
	ld bc,00008h		;ebc3
	call llena_la_vram		;ebc6   ; BC bytes con A desde HL
	pop af			;ebc9   ; A y banderas otra vez, como en 0xEBC2
	ex af,af'			;ebca   ; recupera el A guardado
	pop bc			;ebcb   ; BC otra vez, como en 0xEBAB
	ei			;ebcc   ; vuelven las interrupciones, y con ellas la musica
	ret			;ebcd   ; fin de pinta_una_letra
escribe:		; El texto de DE en HL; lleva cuantas letras, su color y las letras
	ld a,(de)			;ebce   ; lee el byte que toca: cuantas letras
	ld c,a			;ebcf   ; cuantas letras
	inc de			;ebd0   ; DE al byte siguiente: el color
	ex af,af'			;ebd1   ; guarda A en el otro juego: el color
	ld a,(de)			;ebd2   ; el color
	ex af,af'			;ebd3   ; recupera el A guardado: por debajo de 0x20 son huecos
	inc de			;ebd4   ; DE al byte siguiente, que es el que toca
escribe_1:
	ld a,(de)			;ebd5   ; lee el byte que toca: por debajo de 0x20 son huecos
	cp 020h		;ebd6   ; por debajo de 0x20 son huecos
	jr c,deja_huecos		;ebd8   ; es un hueco
	push hl			;ebda   ; guarda HL mientras llama a pinta_una_letra
	push de			;ebdb   ; guarda DE mientras llama a pinta_una_letra
	call pinta_una_letra		;ebdc   ; la A en HL, con el color de la otra A
	pop de			;ebdf   ; DE otra vez: una casilla a la derecha
	pop hl			;ebe0   ; HL otra vez: una casilla a la derecha
	ld a,008h		;ebe1   ; una casilla a la derecha
	add a,l			;ebe3   ; una casilla a la derecha + L
	ld l,a			;ebe4
	ld a,h			;ebe5   ; y con el acarreo
	adc a,000h		;ebe6   ; A + 0, con el acarreo
	ld h,a			;ebe8
escribe_2:
	inc de			;ebe9   ; la siguiente
	dec c			;ebea   ; una menos
	jr nz,escribe_1		;ebeb   ; no: atras, a 0xEBD5: por debajo de 0x20 son huecos
	ret			;ebed   ; fin de escribe
deja_huecos:		; Los codigos por debajo de 0x20: tantas casillas
	push af			;ebee   ; guarda A y banderas: hace falta para otra cosa (una casilla a la derecha)
	ld a,008h		;ebef   ; una casilla a la derecha
	add a,l			;ebf1   ; una casilla a la derecha + L
	ld l,a			;ebf2
	pop af			;ebf3   ; A y banderas otra vez: un hueco menos
	dec a			;ebf4
	jr nz,deja_huecos		;ebf5   ; un hueco menos
	jr escribe_2		;ebf7   ; atras, a 0xEBE9: la siguiente
espera_una_tecla:		; Hasta que haya alguna
	call hay_alguna_tecla		;ebf9   ; con NZ si la hay
	jr z,espera_una_tecla		;ebfc   ; si: hasta que haya alguna
	ret			;ebfe   ; fin de espera_una_tecla
espera_que_suelten:		; Hasta que no haya ninguna
	call hay_alguna_tecla		;ebff   ; con NZ si la hay
	jr nz,espera_que_suelten		;ec02   ; no: hasta que no haya ninguna
	ret			;ec04   ; fin de espera_que_suelten
hay_alguna_tecla:		; Con NZ si la hay; mira las nueve primeras filas
	ld c,000h		;ec05   ; desde la fila 0
hay_alguna_tecla_1:
	in a,(0aah)		;ec07   ; el puerto que elige la fila
	and 0f0h		;ec09   ; los demas bits, como estaban
	add a,c			;ec0b   ; con esta fila
	out (0aah),a		;ec0c
	in a,(0a9h)		;ec0e
	cp 0ffh		;ec10   ; 0xFF: ninguna de esa fila
	ret nz			;ec12   ; sale de hay_alguna_tecla si no es igual (0xFF: ninguna de esa fila)
	inc c			;ec13   ; la siguiente
	ld a,009h		;ec14   ; nueve filas
	cp c			;ec16   ; nueve filas, contra desde la fila 0
	ret z			;ec17   ; sale de hay_alguna_tecla si es igual (nueve filas)
	jr hay_alguna_tecla_1		;ec18   ; atras, a 0xEC07: el puerto que elige la fila
pausa:		; La tecla HOLD para el juego hasta que se toque otra
	ld ix,0cf50h		;ec1a   ; ESC, mientras no se cambie
	ld e,000h		;ec1e   ; solo la de la pausa
	ld b,001h		;ec20   ; una tecla
	call lee_esas_teclas		;ec22   ; B teclas de la lista IX, en los bits de E
	ld a,e			;ec25
	and 001h		;ec26   ; A: solo los bits de 1
	ret z			;ec28   ; sale de pausa si es cero
	call espera_que_suelten		;ec29   ; hasta que no haya ninguna
	jr espera_una_tecla		;ec2c   ; hasta que haya alguna
se_acabo_la_partida:		; YOUR MISSION HAS FAILED y al menu
	di			;ec2e   ; sin interrupciones mientras: 28 por 16 casillas en negro
	call borra_la_ventana		;ec2f   ; 28 por 16 casillas en negro
	ld hl,00648h		;ec32
	ld de,0ed29h		;ec35   ; THE SECRET OF TITANIC IS STILL HIDDEN IN THE SEA
	call escribe		;ec38   ; el texto de DE en HL
	ld hl,00950h		;ec3b
	ld de,0ed3ah		;ec3e
	call escribe		;ec41   ; el texto de DE en HL
	ld hl,00c18h		;ec44
	ld de,0ed49h		;ec47
	call escribe		;ec4a   ; el texto de DE en HL
	ld hl,00f18h		;ec4d
	ld de,0ed65h		;ec50
	call escribe		;ec53   ; el texto de DE en HL
	call espera_que_suelten		;ec56   ; espera a que se suelte, y a la siguiente
	call espera_una_tecla		;ec59   ; hasta que haya alguna
	jp vuelve_al_menu		;ec5c   ; tras acertar la clave, perder la partida o acabarla
revienta_la_caja_fuerte:		; Burbujas, fogonazos y lo que habia dentro
	xor a			;ec5f   ; el negro pasa a ser transparente: se ven los fogonazos
	ld (0d69ch),a		;ec60   ; el color del MSX para cada uno, sin brillo y con brillo
	ld (0d6a4h),a		;ec63   ; guarda el color del MSX para el negro con brillo
	ld a,00fh		;ec66   ; la vista, sobre la caja fuerte
	ld (0cf85h),a		;ec68   ; guarda la columna del mapa que se ve a la izquierda
	ld a,046h		;ec6b   ; 0x46, para la fila del mapa que se ve arriba
	ld (0cf86h),a		;ec6d   ; guarda la fila del mapa que se ve arriba
	ld ix,0dc3ch		;ec70   ; donde estaban las cajas de arpones
	ld de,00004h		;ec74
	ld hl,0edc7h		;ec77   ; columna y fila de cada una de las nueve
	ld b,00bh		;ec7a   ; once: un bicho reventado, burbujas
	ld c,000h		;ec7c   ; por el primer paso
	ld a,009h		;ec7e   ; nueve burbujas
pon_una_burbuja:		; Nueve, en su sitio de la tabla
	push af			;ec80   ; guarda A y banderas: hace falta para otra cosa (su clase; 11, reventado)
	ld (ix+000h),b		;ec81   ; guarda su clase; 11, reventado
	ld a,(hl)			;ec84   ; lee columna y fila de cada una de las nueve
	inc hl			;ec85   ; HL al byte siguiente de columna y fila de cada una de las nueve
	ld (ix+001h),a		;ec86   ; guarda su columna
	ld a,(hl)			;ec89   ; lee columna y fila de cada una de las nueve
	inc hl			;ec8a   ; HL al byte siguiente de columna y fila de cada una de las nueve
	ld (ix+002h),a		;ec8b   ; guarda su fila
	ld (ix+003h),c		;ec8e   ; guarda su paso
	add ix,de		;ec91   ; IX + DE
	pop af			;ec93   ; A y banderas otra vez: quince vueltas
	dec a			;ec94
	jr nz,pon_una_burbuja		;ec95   ; no: nueve, en su sitio de la tabla
	ld b,00fh		;ec97   ; quince vueltas
paso_de_la_explosion:		; Quince vueltas
	xor a			;ec99   ; A a cero, para cero: el sonido del reloj
	ld (0f2c6h),a		;ec9a   ; cero: el sonido del reloj
	push bc			;ec9d   ; guarda BC mientras llama a pinta_el_fondo y caja_fuerte
	call pinta_el_fondo		;ec9e   ; cinco filas de ocho piezas del mapa, los puntos y los colores
	ld ix,0dc61h		;eca1
	call caja_fuerte		;eca5   ; solo se pinta
	ld b,009h		;eca8   ; 9 vueltas
	ld ix,0dc3ch		;ecaa
paso_de_la_explosion_1:
	push bc			;ecae   ; guarda BC mientras llama a burbujas_del_reventado
	ld a,(ix+000h)		;ecaf   ; sin uso
	and a			;ecb2   ; es cero? (sin uso)
	jr z,paso_de_la_explosion_2		;ecb3   ; si: adelante, a 0xECB8: donde esta
	call burbujas_del_reventado		;ecb5   ; nueve pasos y desaparece
paso_de_la_explosion_2:
	ld bc,00004h		;ecb8   ; 4: para sumarlo
	add ix,bc		;ecbb   ; IX, 4 mas: a lo que sigue
	pop bc			;ecbd   ; BC otra vez: donde esta
	djnz paso_de_la_explosion_1		;ecbe   ; repite desde 0xECAE, 9 vueltas: sin uso
	ld ix,0d904h		;ecc0   ; donde esta, su paso, hacia donde mira y el giro que esta dando
	xor a			;ecc4   ; A a cero, para la A, en la casilla C, B
	ld b,(ix+002h)		;ecc5   ; la fila del buzo
	ld c,(ix+001h)		;ecc8   ; la columna del buzo
	call pinta_una_figura		;eccb   ; la A, en la casilla C, B
	di			;ecce   ; sin interrupciones mientras: el bufer a la pantalla, 28 por 16 casillas
	call vuelca_la_ventana		;eccf   ; el bufer a la pantalla, 28 por 16 casillas
	ei			;ecd2   ; vuelven las interrupciones, y con ellas la musica
	call fogonazos		;ecd3   ; dieciseis colores de borde seguidos
	pop bc			;ecd6   ; BC otra vez: el color del MSX para cada uno
	djnz paso_de_la_explosion		;ecd7   ; repite desde 0xEC99, 15 vueltas: cero: el sonido del reloj
	ld a,001h		;ecd9   ; 1, para el color del MSX para cada uno
	ld (0d69ch),a		;ecdb   ; el color del MSX para cada uno, sin brillo y con brillo
	ld (0d6a4h),a		;ecde   ; guarda el color del MSX para el negro con brillo
ensenia_lo_que_habia:		; Los textos del final y el papel que guardaba la caja fuerte
	di			;ece1   ; sin interrupciones mientras: 28 por 16 casillas en negro
	call borra_la_ventana		;ece2   ; 28 por 16 casillas en negro
	ld hl,00418h		;ece5
	ld de,0ed81h		;ece8   ; NOW THE MISTERY OF THE TITANIC IS HERE
	call escribe		;eceb   ; el texto de DE en HL
	ld hl,00648h		;ecee
	ld de,0ed9ch		;ecf1
	call escribe		;ecf4   ; el texto de DE en HL
	ld hl,00818h		;ecf7
	ld de,0edabh		;ecfa
	call escribe		;ecfd   ; el texto de DE en HL
	ld de,0c8d4h		;ed00   ; la invitacion
	ld hl,00a40h		;ed03
	ld b,007h		;ed06   ; siete filas de dieciseis casillas
	ld c,010h		;ed08
	call pinta_un_dibujo		;ed0a   ; B por C casillas de DE, en la pantalla
	ld e,007h		;ed0d
	ld hl,02a40h		;ed0f
colores_del_premio:		; Siete filas de dieciseis casillas
	ld a,01ah		;ed12   ; negro sobre amarillo
	ld bc,00080h		;ed14
	push hl			;ed17   ; guarda HL mientras llama a llena_la_vram
	call llena_la_vram		;ed18   ; BC bytes con A desde HL
	pop hl			;ed1b   ; HL otra vez: hasta que no haya ninguna
	inc h			;ed1c
	dec e			;ed1d
	jr nz,colores_del_premio		;ed1e   ; no: siete filas de dieciseis casillas
	call espera_que_suelten		;ed20   ; hasta que no haya ninguna
	call espera_una_tecla		;ed23   ; hasta que haya alguna
	jp vuelve_al_menu		;ed26   ; tras acertar la clave, perder la partida o acabarla

; ----------------------------------------------------------------------
; DATOS textos_del_fracaso: THE SECRET OF TITANIC IS STILL HIDDEN IN THE SEA
;   0xed29..0xed81  (88 bytes)
DATA_textos_del_fracaso:
	defb 00fh,061h,020h,054h,048h,045h,020h,053h,045h,043h,052h,045h,054h,020h,04fh,046h	; ed29  .a THE SECRET OF
	defb 020h,00dh,0e1h,054h,020h,049h,020h,054h,020h,041h,020h,04eh,020h,049h,020h,043h	; ed39   ..T I T A N I C
	defb 01ah,061h,049h,053h,020h,053h,054h,049h,04ch,04ch,020h,048h,049h,044h,044h,045h	; ed49  .aIS STILL HIDDE
	defb 04eh,020h,049h,04eh,020h,054h,048h,045h,020h,053h,045h,041h,01ah,061h,020h,059h	; ed59  N IN THE SEA.a Y
	defb 04fh,055h,052h,020h,04dh,049h,053h,053h,049h,04fh,04eh,020h,048h,041h,053h,020h	; ed69  OUR MISSION HAS 
	defb 046h,041h,049h,04ch,045h,044h,020h,03eh	; ed79  FAILED >

; ----------------------------------------------------------------------
; DATOS textos_del_final: NOW THE MISTERY OF THE TITANIC IS HERE
;   0xed81..0xedc7  (70 bytes)
DATA_textos_del_final:
	defb 019h,061h,020h,020h,04eh,04fh,057h,020h,054h,048h,045h,020h,04dh,049h,053h,054h	; ed81  .a  NOW THE MIST
	defb 045h,052h,059h,020h,04fh,046h,020h,054h,048h,045h,020h,00dh,0e1h,054h,020h,049h	; ed91  ERY OF THE ..T I
	defb 020h,054h,020h,041h,020h,04eh,020h,049h,020h,043h,01ah,061h,020h,020h,020h,020h	; eda1   T A N I C.a    
	defb 020h,049h,053h,020h,048h,045h,052h,045h,020h,03eh,020h,03eh,020h,03eh,020h,03eh	; edb1   IS HERE > > > >
	defb 020h,020h,020h,020h,020h,020h	; edc1

; ----------------------------------------------------------------------
; DATOS sitios_de_las_burbujas: Columna y fila de cada una de las nueve
;   0xedc7..0xedd9  (18 bytes)
DATA_sitios_de_las_burbujas:
	defb 016h,04dh,019h,04ah,019h,050h,01ch,047h,01ch,04dh,01ch,053h,01fh,04ah,01fh,050h	; edc7  .M.J.P.G.M.S.J.P
	defb 022h,04dh	; edd7

; ======================================================================
; CODIGO 0xedd9..0xeebd  (228 bytes)
; ======================================================================


redefine_las_teclas:		; Fuego, arriba, abajo, izquierda, derecha y pausa
	call borra_la_ventana		;edd9   ; 28 por 16 casillas en negro
	call olvida_las_teclas		;eddc   ; ninguna usada
	ld hl,00448h		;eddf
	ld de,0eec4h		;ede2   ; donde va el nombre de la tecla, en la pantalla
	call escribe		;ede5   ; el texto de DE en HL
	call pide_una_tecla		;ede8   ; que no este usada
	ld a,0e1h		;edeb
	ex af,af'			;eded   ; guarda A en el otro juego: el codigo de la tecla
	ld a,(0f02dh)		;edee   ; el codigo de la tecla
	ld hl,004a8h		;edf1
	cp 024h		;edf4   ; el codigo de la tecla: 0x24?
	push af			;edf6   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;edf7   ; si no es una letra ni una cifra
	pop af			;edfa   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_1		;edfb   ; si: adelante, a 0xEE00: el texto de DE en HL
	call pinta_una_letra		;edfd   ; la A en HL, con el color de la otra A
redefine_las_teclas_1:
	ld hl,00648h		;ee00
	ld de,0eecbh		;ee03
	call escribe		;ee06   ; el texto de DE en HL
	call pide_una_tecla		;ee09   ; que no este usada
	ld a,0e1h		;ee0c
	ex af,af'			;ee0e   ; recupera el A guardado: el codigo de la tecla
	ld a,(0f02dh)		;ee0f   ; el codigo de la tecla
	ld hl,006a8h		;ee12
	cp 024h		;ee15   ; el codigo de la tecla: 0x24?
	push af			;ee17   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;ee18   ; si no es una letra ni una cifra
	pop af			;ee1b   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_2		;ee1c   ; si: adelante, a 0xEE21: el texto de DE en HL
	call pinta_una_letra		;ee1e   ; la A en HL, con el color de la otra A
redefine_las_teclas_2:
	ld hl,00848h		;ee21
	ld de,0eed3h		;ee24
	call escribe		;ee27   ; el texto de DE en HL
	call pide_una_tecla		;ee2a   ; que no este usada
	ld a,0e1h		;ee2d
	ex af,af'			;ee2f   ; guarda A en el otro juego: el codigo de la tecla
	ld a,(0f02dh)		;ee30   ; el codigo de la tecla
	ld hl,008a8h		;ee33
	cp 024h		;ee36   ; el codigo de la tecla: 0x24?
	push af			;ee38   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;ee39   ; si no es una letra ni una cifra
	pop af			;ee3c   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_3		;ee3d   ; si: adelante, a 0xEE42: el texto de DE en HL
	call pinta_una_letra		;ee3f   ; la A en HL, con el color de la otra A
redefine_las_teclas_3:
	ld hl,00a48h		;ee42
	ld de,0eedah		;ee45
	call escribe		;ee48   ; el texto de DE en HL
	call pide_una_tecla		;ee4b   ; que no este usada
	ld a,0e1h		;ee4e
	ex af,af'			;ee50   ; recupera el A guardado: el codigo de la tecla
	ld a,(0f02dh)		;ee51   ; el codigo de la tecla
	ld hl,00aa8h		;ee54
	cp 024h		;ee57   ; el codigo de la tecla: 0x24?
	push af			;ee59   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;ee5a   ; si no es una letra ni una cifra
	pop af			;ee5d   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_4		;ee5e   ; si: adelante, a 0xEE63: el texto de DE en HL
	call pinta_una_letra		;ee60   ; la A en HL, con el color de la otra A
redefine_las_teclas_4:
	ld hl,00c48h		;ee63
	ld de,0eee5h		;ee66
	call escribe		;ee69   ; el texto de DE en HL
	call pide_una_tecla		;ee6c   ; que no este usada
	ld a,0e1h		;ee6f
	ex af,af'			;ee71   ; guarda A en el otro juego: el codigo de la tecla
	ld a,(0f02dh)		;ee72   ; el codigo de la tecla
	ld hl,00ca8h		;ee75
	cp 024h		;ee78   ; el codigo de la tecla: 0x24?
	push af			;ee7a   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;ee7b   ; si no es una letra ni una cifra
	pop af			;ee7e   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_5		;ee7f   ; si: adelante, a 0xEE84: HOLD, FIRE, UP, DOWN, LEFT y RIGHT
	call pinta_una_letra		;ee81   ; la A en HL, con el color de la otra A
redefine_las_teclas_5:
	ld hl,00e48h		;ee84
	ld de,0eebdh		;ee87   ; HOLD, FIRE, UP, DOWN, LEFT y RIGHT
	call escribe		;ee8a   ; el texto de DE en HL
	call pide_una_tecla		;ee8d   ; que no este usada
	ld a,0e1h		;ee90
	ex af,af'			;ee92   ; recupera el A guardado: el codigo de la tecla
	ld a,(0f02dh)		;ee93   ; el codigo de la tecla
	ld hl,00ea8h		;ee96
	cp 024h		;ee99   ; el codigo de la tecla: 0x24?
	push af			;ee9b   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;ee9c   ; si no es una letra ni una cifra
	pop af			;ee9f   ; A y banderas otra vez: la A en HL, con el color de la otra A
	jr c,redefine_las_teclas_6		;eea0   ; si: adelante, a 0xEEA5: hasta que no haya ninguna
	call pinta_una_letra		;eea2   ; la A en HL, con el color de la otra A
redefine_las_teclas_6:
	call espera_que_suelten		;eea5   ; hasta que no haya ninguna
	jp espera_una_tecla		;eea8   ; hasta que haya alguna
nombre_de_la_tecla:		; Si no es una letra ni una cifra
	ld d,000h		;eeab   ; el nombre es una tira: longitud, color y letras
	push hl			;eead   ; guarda HL: el bucle lo gasta
	ld b,a			;eeae
	ld hl,0ef10h		;eeaf   ; las que no son letra ni cifra
nombre_de_la_tecla_1:
	ld e,(hl)			;eeb2   ; E, de las que no son letra ni cifra
	inc e			;eeb3   ; la longitud no cuenta los dos primeros bytes
	inc e			;eeb4   ; las que no son letra ni cifra + 1
	add hl,de			;eeb5   ; al nombre siguiente
	djnz nombre_de_la_tecla_1		;eeb6   ; repite desde 0xEEB2, B vueltas: la longitud no cuenta los dos primeros
	ex de,hl			;eeb8   ; HL pasa a DE: las que no son letra ni cifra
	pop hl			;eeb9   ; HL otra vez, como en 0xEEAD
	jp escribe		;eeba   ; el texto de DE en HL

; ----------------------------------------------------------------------
; DATOS textos_de_las_teclas: HOLD, FIRE, UP, DOWN, LEFT y RIGHT
;   0xeebd..0xeeef  (50 bytes)
DATA_textos_de_las_teclas:
	defb 005h,061h,048h,04fh,04ch,044h,020h,005h,061h,046h,049h,052h,045h,020h,006h,061h	; eebd  .aHOLD .aFIRE .a
	defb 055h,050h,020h,020h,020h,020h,005h,061h,044h,04fh,057h,04eh,020h,009h,061h,04ch	; eecd  UP    .aDOWN .aL
	defb 045h,046h,054h,020h,020h,020h,020h,020h,007h,061h,052h,049h,047h,048h,054h,020h	; eedd  EFT     .aRIGHT 
	defb 020h,007h	; eeed

; ----------------------------------------------------------------------
; DATOS nombres_del_spectrum: SPACE, S.SHIFT, C.SHIFT y ENTER: las teclas del
;   Spectrum; aqui nadie los lee
;   0xeeef..0xef10  (33 bytes)
DATA_nombres_del_spectrum:
	defb 0e1h,053h,050h,041h,043h,045h,020h,020h,007h,0e1h,053h,02eh,053h,048h,049h,046h	; eeef  .SPACE  ..S.SHIF
	defb 054h,007h,0e1h,043h,02eh,053h,048h,049h,046h,054h,005h,0e1h,045h,04eh,054h,045h	; eeff  T..C.SHIFT..ENTE
	defb 052h	; ef0f

; ----------------------------------------------------------------------
; DATOS nombres_de_las_teclas: Las que no son letra ni cifra
;   0xef10..0xef91  (129 bytes)
DATA_nombres_de_las_teclas:
	defb 001h,001h,001h,005h,0e1h,053h,048h,049h,046h,054h,004h,0e1h,043h,054h,052h,04ch	; ef10  .....SHIFT..CTRL
	defb 005h,0e1h,047h,052h,041h,050h,048h,004h,0e1h,043h,041h,050h,053h,001h,0e1h,020h	; ef20  ..GRAPH..CAPS.. 
	defb 003h,0e1h,046h,020h,031h,003h,0e1h,046h,020h,032h,003h,0e1h,046h,020h,033h,003h	; ef30  ..F 1..F 2..F 3.
	defb 0e1h,046h,020h,034h,003h,0e1h,046h,020h,035h,003h,0e1h,045h,053h,043h,003h,0e1h	; ef40  .F 4..F 5..ESC..
	defb 054h,041h,042h,004h,0e1h,053h,054h,04fh,050h,002h,0e1h,042h,053h,006h,0e1h,053h	; ef50  TAB..STOP..BS..S
	defb 045h,04ch,045h,043h,054h,005h,0e1h,045h,04eh,054h,045h,052h,007h,0e1h,053h,050h	; ef60  ELECT..ENTER..SP
	defb 041h,043h,045h,020h,020h,004h,0e1h,048h,04fh,04dh,045h,003h,0e1h,049h,04eh,053h	; ef70  ACE  ..HOME..INS
	defb 003h,0e1h,044h,045h,04ch,001h,0e1h,021h,001h,0e1h,022h,001h,0e1h,023h,001h,0e1h	; ef80  ..DEL..!.."..#..
	defb 024h	; ef90

; ======================================================================
; CODIGO 0xef91..0xefe3  (82 bytes)
; ======================================================================


olvida_las_teclas:		; Ninguna usada
	ld hl,0cf46h		;ef91   ; la primera de las teclas del mando
	ld (0f02bh),hl		;ef94   ; guarda donde se apunta la tecla siguiente
	ld hl,0efe3h		;ef97   ; las 72 teclas
	ld b,048h		;ef9a   ; 72 teclas
olvida_las_teclas_1:
	res 7,(hl)		;ef9c   ; quita la marca de usada
	inc hl			;ef9e   ; HL al byte siguiente de las 72 teclas
	djnz olvida_las_teclas_1		;ef9f   ; repite desde 0xEF9C, 72 vueltas: quita la marca de usada
	ret			;efa1   ; fin de olvida_las_teclas
pide_una_tecla:		; Que no este usada
	ld hl,(0f02bh)		;efa2   ; donde se apunta la tecla siguiente
	call espera_que_suelten		;efa5   ; hasta que no haya ninguna
pide_una_tecla_1:
	ld de,0f000h		;efa8   ; D, la fila; E, el numero de la tecla
pide_una_tecla_2:
	ld a,d			;efab   ; D, la fila; E, el numero de la tecla, byte alto, a A
	out (0aah),a		;efac
	in a,(0a9h)		;efae
	ld b,008h		;efb0   ; ocho por fila
pide_una_tecla_3:
	rrca			;efb2   ; A: gira a la derecha
	jr nc,apunta_la_tecla		;efb3   ; un 0 es una tecla pulsada
	inc e			;efb5   ; la siguiente
	djnz pide_una_tecla_3		;efb6   ; repite desde 0xEFB2, 8 vueltas: un 0 es una tecla pulsada
	inc d			;efb8   ; la fila de abajo
	ld a,d			;efb9   ; D, la fila; E, el numero de la tecla, byte alto, a A
	cp 0f9h		;efba   ; nueve filas
	jr nz,pide_una_tecla_2		;efbc   ; no: atras, a 0xEFAB: ocho por fila
	jr pide_una_tecla_1		;efbe   ; y vuelta a empezar
apunta_la_tecla:		; Su fila y su bit
	ld a,000h		;efc0   ; el bit de esa tecla
	scf			;efc2   ; acarreo: apunta_la_tecla dice que no
apunta_la_tecla_1:
	rra			;efc3   ; lo lleva a su sitio
	djnz apunta_la_tecla_1		;efc4   ; repite desde 0xEFC3, B vueltas: lo lleva a su sitio
	ld (hl),d			;efc6   ; la fila, tal como va al puerto
	inc hl			;efc7   ; HL al byte siguiente: y el bit
	ld (hl),a			;efc8   ; y el bit
	inc hl			;efc9   ; HL al byte siguiente, para la proxima
	push hl			;efca   ; guarda HL: hace falta para otra cosa (las 72 teclas)
	ld d,000h		;efcb   ; D a cero: solo cuenta E
	ld hl,0efe3h		;efcd   ; las 72 teclas
	add hl,de			;efd0   ; las 72 teclas + DE
	ld a,(hl)			;efd1   ; si esta usada, pide otra
	bit 7,a		;efd2   ; bit 7 de las 72 teclas?
	jr z,apunta_la_tecla_2		;efd4   ; no: adelante, a 0xEFD9: el codigo de la tecla
	pop hl			;efd6   ; HL otra vez, como en 0xEFCA
	jr pide_una_tecla		;efd7   ; que no este usada
apunta_la_tecla_2:
	ld (0f02dh),a		;efd9   ; guarda el codigo de la tecla
	set 7,(hl)		;efdc   ; ya esta usada
	pop hl			;efde   ; saca HL, que se guardo antes de llegar aqui
	ld (0f02bh),hl		;efdf   ; guarda donde se apunta la tecla siguiente
	ret			;efe2   ; fin de apunta_la_tecla

; ----------------------------------------------------------------------
; DATOS teclado: Las 72 teclas; con el bit 7, ya usada
;   0xefe3..0xf02b  (72 bytes)
DATA_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,05ch,07bh,07dh,03bh	; efe3  0123456789-=\{};
	defb 03ah,020h,02ch,02eh,02fh,05eh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; eff3  : ,./^ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; f003  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; f013  ................
	defb 011h,012h,013h,014h,015h,016h,017h,018h	; f023  ........

; ----------------------------------------------------------------------
; DATOS tecla_en_curso: Donde se apunta y su codigo
;   0xf02b..0xf02e  (3 bytes)
DATA_tecla_en_curso:
	defb 000h,000h,000h	; f02b

; ======================================================================
; CODIGO 0xf02e..0xf09d  (111 bytes)
; ======================================================================


escribe_los_creditos:		; Trece trozos
	call borra_la_ventana		;f02e   ; 28 por 16 casillas en negro
	ld de,0f09dh		;f031   ; trece trozos
	ld hl,00318h		;f034
	call escribe		;f037   ; el texto de DE en HL
	ld de,0f0aeh		;f03a
	ld hl,00570h		;f03d
	call escribe		;f040   ; el texto de DE en HL
	ld de,0f0bfh		;f043
	ld hl,00718h		;f046
	call escribe		;f049   ; el texto de DE en HL
	ld de,0f0ceh		;f04c
	ld hl,00970h		;f04f
	call escribe		;f052   ; el texto de DE en HL
	ld de,0f0deh		;f055
	ld hl,00b18h		;f058
	call escribe		;f05b   ; el texto de DE en HL
	ld de,0f0ebh		;f05e
	ld hl,00d70h		;f061
	call escribe		;f064   ; el texto de DE en HL
	ld de,0f0f6h		;f067
	ld hl,00f50h		;f06a
	call escribe		;f06d   ; el texto de DE en HL
	ld de,0f0fch		;f070
	ld hl,01050h		;f073
	call escribe		;f076   ; el texto de DE en HL
	ld de,0f10eh		;f079
	ld hl,01070h		;f07c
	call escribe		;f07f   ; el texto de DE en HL
	ld de,0f102h		;f082
	ld hl,01160h		;f085
	call escribe		;f088   ; el texto de DE en HL
	ld de,0f111h		;f08b
	ld hl,01170h		;f08e
	call escribe		;f091   ; el texto de DE en HL
	ld de,0f106h		;f094
	ld hl,01080h		;f097
	jp escribe		;f09a   ; el texto de DE en HL

; ----------------------------------------------------------------------
; DATOS textos_de_los_creditos: Trece trozos
;   0xf09d..0xf114  (119 bytes)
DATA_textos_de_los_creditos:
	defb 00fh,061h,050h,052h,04fh,047h,052h,041h,04dh,020h,042h,059h,03ah,020h,020h,020h	; f09d  .aPROGRAM BY:   
	defb 020h,00fh,0e1h,045h,04dh,049h,04ch,049h,04fh,020h,04dh,041h,052h,054h,049h,04eh	; f0ad   ..EMILIO MARTIN
	defb 045h,05ah,00dh,061h,047h,052h,041h,050h,048h,049h,043h,053h,020h,042h,059h,03ah	; f0bd  EZ.aGRAPHICS BY:
	defb 020h,00eh,0e1h,052h,049h,043h,041h,052h,044h,04fh,020h,043h,041h,04eh,043h,048h	; f0cd   ..RICARDO CANCH
	defb 04fh,00bh,061h,04dh,055h,053h,049h,043h,020h,042h,059h,03ah,020h,020h,009h,0e1h	; f0dd  O.aMUSIC BY:  ..
	defb 047h,04fh,04dh,049h,04eh,04fh,04ch,041h,053h,004h,051h,021h,022h,023h,024h,004h	; f0ed  GOMINOLAS.Q!"#$.
	defb 0c1h,025h,026h,027h,028h,002h,061h,02ah,02bh,006h,0e1h,02fh,020h,031h,039h,038h	; f0fd  .%&'(.a*+../ 198
	defb 038h,001h,0e1h,029h,001h,0e1h,02ch	; f10d

; ----------------------------------------------------------------------
; DATOS cuenta_del_menu: Lo que falta para los creditos
;   0xf114..0xf116  (2 bytes)
DATA_cuenta_del_menu:
	defb 000h,000h	; f114

; ======================================================================
; CODIGO 0xf116..0xf1f4  (222 bytes)
; ======================================================================


pide_la_clave:		; Tres intentos
	call borra_la_ventana		;f116   ; 28 por 16 casillas en negro
	ld hl,00851h		;f119
	ld de,0f1f6h		;f11c   ; KEY y el aviso de error
	call escribe		;f11f   ; el texto de DE en HL
	ld b,003h		;f122   ; tres intentos
un_intento:		; Compara las cinco letras
	push bc			;f124   ; guarda BC mientras llama a escribe y lee_la_clave
	ld hl,00889h		;f125
	ld de,0f219h		;f128
	call escribe		;f12b   ; el texto de DE en HL
	ld hl,01018h		;f12e
	ld de,0f220h		;f131   ; veinticinco espacios
	call escribe		;f134   ; el texto de DE en HL
	call lee_la_clave		;f137   ; cinco letras y ENTER
	ld hl,0f23bh		;f13a   ; la clave que se escribe
	ld de,0f240h		;f13d   ; SUSIE
	ld b,005h		;f140   ; cinco letras
un_intento_1:
	ld a,(de)			;f142   ; lee SUSIE
	cp (hl)			;f143   ; A, contra la clave que se escribe
	jr nz,clave_equivocada		;f144   ; una distinta
	inc hl			;f146   ; HL al byte siguiente de la clave que se escribe
	inc de			;f147   ; DE al byte siguiente de SUSIE
	djnz un_intento_1		;f148   ; una letra menos
	pop bc			;f14a   ; BC otra vez, como en 0xF124
	jp vuelve_al_menu		;f14b   ; bien: al menu
clave_equivocada:		; A la tercera borra toda la memoria, el programa incluido
	ld hl,01018h		;f14e
	ld de,0f1feh		;f151
	call escribe		;f154   ; el texto de DE en HL
	call espera_que_suelten		;f157   ; hasta que no haya ninguna
	call espera_una_tecla		;f15a   ; hasta que haya alguna
	pop bc			;f15d   ; saca BC, que se guardo antes de llegar aqui
	djnz un_intento		;f15e   ; repite desde 0xF124, 3 vueltas: el texto de DE en HL
	di			;f160   ; sin interrupciones mientras: a la tercera
	ld hl,02000h		;f161   ; a la tercera, los colores de toda la pantalla, en negro
	ld bc,01800h		;f164
	ld a,001h		;f167
	call llena_la_vram		;f169   ; BC bytes con A desde HL
	ld hl,061a8h		;f16c
	ld de,061a9h		;f16f
	ld bc,00000h		;f172   ; borra los 64 KB, y con ellos este codigo
	ld (hl),c			;f175   ; guarda borra los 64 KB
	ldir		;f176   ; copia BC bytes de HL a DE
lee_la_clave:		; Cinco letras y ENTER; BS y DEL borran
	ld de,0f23bh		;f178   ; la clave que se escribe
	ld hl,00889h		;f17b
	ld a,0e1h		;f17e   ; el color de la letra
	ex af,af'			;f180   ; guarda A en el otro juego: cinco letras
	ld b,005h		;f181   ; cinco letras
una_letra_de_la_clave:		; Las cifras no valen
	push bc			;f183   ; guarda BC mientras llama a lee_una_tecla y pinta_una_letra
	push de			;f184   ; guarda DE mientras llama a lee_una_tecla
	push hl			;f185   ; guarda HL mientras llama a lee_una_tecla
una_letra_de_la_clave_1:
	call lee_una_tecla		;f186   ; su codigo, sin mirar si ya se ha usado
	ld a,(0f02dh)		;f189   ; el codigo de la tecla
	cp 00eh		;f18c   ; BS
	jr z,borra_una_letra		;f18e   ; si: un espacio en su sitio
	cp 014h		;f190   ; DEL
	jr z,borra_una_letra		;f192   ; si: un espacio en su sitio
	cp 03ah		;f194   ; las cifras y lo que hay antes no valen
	jr c,una_letra_de_la_clave_1		;f196   ; si: atras, a 0xF186: su codigo, sin mirar si ya se ha usado
	pop hl			;f198   ; HL otra vez, como en 0xF185
	pop de			;f199   ; DE otra vez: la A en HL, con el color de la otra A
	ld (de),a			;f19a   ; lo guarda donde apunta DE
	push de			;f19b   ; guarda DE mientras llama a pinta_una_letra y espera_que_suelten
	push hl			;f19c   ; guarda HL mientras llama a pinta_una_letra y espera_que_suelten
	call pinta_una_letra		;f19d   ; la A en HL, con el color de la otra A
	call espera_que_suelten		;f1a0   ; hasta que no haya ninguna
	pop hl			;f1a3   ; HL otra vez, como en 0xF19C
	pop de			;f1a4   ; DE otra vez, como en 0xF19B
	inc de			;f1a5   ; DE al byte siguiente, para la proxima
	ld bc,00008h		;f1a6   ; 8: para sumarlo
	add hl,bc			;f1a9   ; HL + 8: para sumarlo
	pop bc			;f1aa   ; BC otra vez, como en 0xF183
	djnz una_letra_de_la_clave		;f1ab   ; repite desde 0xF183, 5 vueltas: su codigo, sin mirar si ya se ha usado
espera_el_enter:		; O que se quiera borrar la ultima
	push hl			;f1ad   ; guarda HL mientras llama a lee_una_tecla
	push de			;f1ae   ; guarda DE mientras llama a lee_una_tecla
	push bc			;f1af   ; guarda BC mientras llama a lee_una_tecla
	call lee_una_tecla		;f1b0   ; su codigo, sin mirar si ya se ha usado
	pop bc			;f1b3   ; BC otra vez: el codigo de la tecla
	pop de			;f1b4   ; DE otra vez: el codigo de la tecla
	pop hl			;f1b5   ; HL otra vez: el codigo de la tecla
	ld a,(0f02dh)		;f1b6   ; el codigo de la tecla
	cp 00eh		;f1b9   ; BS
	jr z,borra_una_letra_1		;f1bb   ; si: adelante, a 0xF1C9: si aun no hay ninguna, no borra
	cp 014h		;f1bd   ; DEL
	jr z,borra_una_letra_1		;f1bf   ; si: adelante, a 0xF1C9: si aun no hay ninguna, no borra
	cp 010h		;f1c1   ; ENTER
	ret z			;f1c3   ; sale de espera_el_enter si es igual (ENTER)
	jr espera_el_enter		;f1c4   ; O que se quiera borrar la ultima
borra_una_letra:		; Un espacio en su sitio
	pop hl			;f1c6   ; saca HL, que se guardo antes de llegar aqui
	pop de			;f1c7   ; saca DE, que se guardo antes de llegar aqui
	pop bc			;f1c8   ; saca BC, que se guardo antes de llegar aqui
borra_una_letra_1:
	ld a,b			;f1c9
	cp 005h		;f1ca   ; si aun no hay ninguna, no borra
	jr nc,una_letra_de_la_clave		;f1cc   ; no: las cifras no valen
	inc b			;f1ce   ; una mas por escribir
	dec hl			;f1cf   ; una casilla hacia atras
	dec hl			;f1d0   ; HL, al byte de antes
	dec hl			;f1d1   ; HL, al byte de antes
	dec hl			;f1d2   ; HL, al byte de antes
	dec hl			;f1d3   ; HL, al byte de antes
	dec hl			;f1d4   ; HL, al byte de antes
	dec hl			;f1d5   ; HL, al byte de antes
	dec hl			;f1d6   ; HL, al byte de antes
	dec de			;f1d7   ; DE, al byte de antes
	push bc			;f1d8   ; guarda BC mientras llama a pinta_una_letra y espera_que_suelten
	push de			;f1d9   ; guarda DE mientras llama a pinta_una_letra y espera_que_suelten
	push hl			;f1da   ; guarda HL mientras llama a pinta_una_letra y espera_que_suelten
	ld a,020h		;f1db
	call pinta_una_letra		;f1dd   ; un espacio
	call espera_que_suelten		;f1e0   ; hasta que no haya ninguna
	pop hl			;f1e3   ; HL otra vez, como en 0xF1DA
	pop de			;f1e4   ; DE otra vez, como en 0xF1D9
	pop bc			;f1e5   ; BC otra vez, como en 0xF1D8
	jr una_letra_de_la_clave		;f1e6   ; las cifras no valen
lee_una_tecla:		; Su codigo, sin mirar si ya se ha usado
	call olvida_las_teclas		;f1e8   ; ninguna usada
	ld hl,0f1f4h		;f1eb   ; las teclas del mando no se tocan: se apunta en otro sitio
	ld (0f02bh),hl		;f1ee   ; guarda donde se apunta la tecla siguiente
	jp pide_una_tecla		;f1f1   ; que no este usada

; ----------------------------------------------------------------------
; DATOS tecla_sin_usar: Donde se apunta la tecla de la clave: no hace falta
;   0xf1f4..0xf1f6  (2 bytes)
DATA_tecla_sin_usar:
	defb 000h,000h	; f1f4

; ----------------------------------------------------------------------
; DATOS textos_de_la_clave: KEY y el aviso de error
;   0xf1f6..0xf220  (42 bytes)
DATA_textos_de_la_clave:
	defb 006h,051h,020h,04bh,045h,059h,03ah,020h,019h,061h,020h,020h,020h,020h,045h,052h	; f1f6  .Q KEY: .a    ER
	defb 052h,04fh,052h,020h,03eh,020h,054h,052h,059h,020h,041h,047h,041h,049h,04eh,020h	; f206  ROR > TRY AGAIN 
	defb 020h,020h,020h,005h,011h,020h,020h,020h,020h,020h	; f216     ..     

; ----------------------------------------------------------------------
; DATOS texto_que_borra_el_aviso: Veinticinco espacios
;   0xf220..0xf23b  (27 bytes)
DATA_texto_que_borra_el_aviso:
	defb 019h,011h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; f220  ..              
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; f230             

; ----------------------------------------------------------------------
; DATOS clave_escrita: Las cinco letras
;   0xf23b..0xf240  (5 bytes)
DATA_clave_escrita:
	defb 000h,000h,000h,000h,000h	; f23b

; ----------------------------------------------------------------------
; DATOS clave: SUSIE
;   0xf240..0xf245  (5 bytes)
DATA_clave:
	defb 053h,055h,053h,049h,045h	; f240

; ======================================================================
; CODIGO 0xf245..0xf2c6  (129 bytes)
; ======================================================================


interrupcion_de_la_partida:		; Un sonido si lo hay, y la ventana si esta lista
	di			;f245   ; sin interrupciones: va a usar la pila o el VDP
	push af			;f246   ; guarda A y banderas mientras llama a manda_un_sonido y vuelca_la_ventana
	push ix		;f247   ; guarda IX mientras llama a manda_un_sonido y vuelca_la_ventana
	push iy		;f249   ; guarda IY mientras llama a manda_un_sonido y vuelca_la_ventana
	push hl			;f24b   ; guarda HL mientras llama a manda_un_sonido y vuelca_la_ventana
	push de			;f24c   ; guarda DE mientras llama a manda_un_sonido y vuelca_la_ventana
	push bc			;f24d   ; guarda BC mientras llama a manda_un_sonido y vuelca_la_ventana
	exx			;f24e   ; cambia al otro juego de registros
	ex af,af'			;f24f   ; guarda A en el otro juego
	push af			;f250   ; guarda A y banderas mientras llama a manda_un_sonido y vuelca_la_ventana
	push hl			;f251   ; guarda HL mientras llama a manda_un_sonido y vuelca_la_ventana
	push de			;f252   ; guarda DE mientras llama a manda_un_sonido y vuelca_la_ventana
	push bc			;f253   ; guarda BC mientras llama a manda_un_sonido y vuelca_la_ventana
	ld a,(0f2c6h)		;f254   ; un sonido pedido?
	cp 0ffh		;f257   ; es 0xFF? (un sonido pedido)
	jr z,interrupcion_de_la_partida_1		;f259   ; si: adelante, a 0xF26F: la ventana esta lista para la pantalla
	add a,a			;f25b   ; dos bytes por sonido
	ld e,a			;f25c   ; el sonido que se pide + el sonido que se pide, a E
	ld d,000h		;f25d   ; D a cero: solo cuenta E
	ld hl,0f2c8h		;f25f   ; donde esta cada uno de los cinco
	add hl,de			;f262   ; donde esta cada uno de los cinco + DE
	ld e,(hl)			;f263   ; E, byte bajo de donde esta cada uno de los cinco
	inc hl			;f264   ; HL al byte siguiente de donde esta cada uno de los cinco
	ld d,(hl)			;f265   ; D, byte alto de donde esta cada uno de los cinco
	ex de,hl			;f266   ; HL pasa a DE: donde esta cada uno de los cinco
	ld a,0ffh		;f267   ; 0xFF: atendido
	ld (0f2c6h),a		;f269   ; guarda el sonido que se pide
	call manda_un_sonido		;f26c   ; parejas de registro y valor para el PSG
interrupcion_de_la_partida_1:
	ld a,(0f2c7h)		;f26f   ; la ventana esta lista para la pantalla
	and a			;f272   ; si el programa ha acabado de pintar
	jr z,interrupcion_de_la_partida_2		;f273   ; si: adelante, a 0xF27C
	call vuelca_la_ventana		;f275   ; el bufer a la pantalla, 28 por 16 casillas
	xor a			;f278   ; A a cero, para la ventana esta lista para la pantalla
	ld (0f2c7h),a		;f279   ; guarda la ventana esta lista para la pantalla
interrupcion_de_la_partida_2:
	pop bc			;f27c   ; BC otra vez, como en 0xF253
	pop de			;f27d   ; DE otra vez, como en 0xF252
	pop hl			;f27e   ; HL otra vez, como en 0xF251
	pop af			;f27f   ; A y banderas otra vez, como en 0xF250
	ex af,af'			;f280   ; recupera el A guardado
	exx			;f281   ; vuelve a los de antes
	pop bc			;f282   ; BC otra vez, como en 0xF24D
	pop de			;f283   ; DE otra vez: acepta la interrupcion
	pop hl			;f284   ; HL otra vez: acepta la interrupcion
	pop iy		;f285   ; IY otra vez: acepta la interrupcion
	pop ix		;f287   ; IX otra vez: acepta la interrupcion
	in a,(099h)		;f289   ; acepta la interrupcion
	ld a,0e2h		;f28b   ; el registro 1: pantalla encendida, con interrupciones
	out (099h),a		;f28d   ; al VDP
	ld a,081h		;f28f
	out (099h),a		;f291   ; al VDP
	pop af			;f293   ; A y banderas otra vez, como en 0xF246
	ei			;f294   ; vuelven las interrupciones, y con ellas la musica
	ret			;f295   ; fin de interrupcion_de_la_partida
manda_un_sonido:		; Parejas de registro y valor para el PSG
	ld b,(hl)			;f296   ; cuantas parejas
	inc hl			;f297   ; HL al byte siguiente, que es el que toca
manda_un_sonido_1:
	push bc			;f298   ; guarda BC: hace falta para otra cosa (elige el registro)
	ld a,(hl)			;f299   ; lee el byte que toca
	inc hl			;f29a   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;f29b
	inc hl			;f29c   ; HL al byte siguiente, para la proxima
	out (0a0h),a		;f29d   ; elige el registro
	ld a,c			;f29f
	out (0a1h),a		;f2a0   ; y su valor
	pop bc			;f2a2   ; BC otra vez, como en 0xF298
	djnz manda_un_sonido_1		;f2a3   ; repite desde 0xF298, B vueltas
	ret			;f2a5   ; fin de manda_un_sonido
pon_la_interrupcion_del_menu:		; Y arranca la musica
	di			;f2a6   ; sin interrupciones mientras: el codigo de jp
	ld a,0c3h		;f2a7   ; el codigo de jp
	ld (00038h),a		;f2a9   ; en 0x0038, donde salta la interrupcion
	ld hl,0f349h		;f2ac   ; la rutina: la musica
	ld (00039h),hl		;f2af
	call arranca_la_musica		;f2b2   ; las tres voces
	ei			;f2b5   ; vuelven las interrupciones, y con ellas la musica
	halt			;f2b6   ; hasta que suene la primera nota
	ret			;f2b7   ; fin de pon_la_interrupcion_del_menu
pon_la_interrupcion_de_la_partida:		; Un jp en 0x0038
	di			;f2b8   ; sin interrupciones mientras: el codigo de jp
	ld a,0c3h		;f2b9   ; el codigo de jp
	ld (00038h),a		;f2bb
	ld hl,interrupcion_de_la_partida		;f2be   ; la rutina: un sonido si lo hay, y la ventana si esta lista
	ld (00039h),hl		;f2c1
	ei			;f2c4   ; vuelven las interrupciones, y con ellas la musica
	ret			;f2c5   ; fin de pon_la_interrupcion_de_la_partida

; ----------------------------------------------------------------------
; DATOS avisos_para_la_interrupcion: El sonido que se pide y si la ventana
;   esta lista
;   0xf2c6..0xf2c8  (2 bytes)
DATA_avisos_para_la_interrupcion:
	defb 0ffh,000h	; f2c6

; ----------------------------------------------------------------------
; DATOS sonidos: Donde esta cada uno de los cinco
;   0xf2c8..0xf2d2  (10 bytes)
DATA_sonidos:
	defb 0fdh,0f2h,0e1h,0f2h,0eeh,0f2h,0d2h,0f2h,00ch,0f3h	; f2c8  ..........

; ----------------------------------------------------------------------
; DATOS datos_de_los_sonidos: Cuantas parejas y, en cada una, el registro del
;   PSG y su valor
;   0xf2d2..0xf31b  (73 bytes)
DATA_datos_de_los_sonidos:
	defb 007h,004h,000h,005h,00ah,00ah,010h,00bh,000h,00ch,032h,00dh,001h,007h,03bh,006h	; f2d2  ..........2...;.
	defb 006h,014h,009h,010h,00bh,0ffh,00ch,00fh,00dh,001h,007h,02fh,007h,004h,032h,005h	; f2e2  .........../..2.
	defb 002h,00ah,010h,00bh,032h,00ch,006h,00dh,001h,007h,03bh,007h,000h,000h,001h,001h	; f2f2  ....2.....;.....
	defb 008h,010h,00bh,000h,00ch,008h,00dh,001h,007h,03eh,007h,002h,032h,003h,000h,009h	; f302  .........>..2...
	defb 010h,00bh,000h,00ch,007h,00dh,001h,007h,03dh	; f312  ........=

; ======================================================================
; CODIGO 0xf31b..0xf783  (1128 bytes)
; ======================================================================


arranca_la_musica:		; Las tres voces
	di			;f31b   ; sin interrupciones mientras: la partitura, primera voz
	xor a			;f31c   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,0fbcah		;f31d   ; la partitura, primera voz
	call prepara_la_voz		;f320   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;f323
	ld de,0fbddh		;f324   ; la partitura, segunda voz
	call prepara_la_voz		;f327   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;f32a
	ld de,0fbf6h		;f32b   ; la partitura, tercera voz
	call prepara_la_voz		;f32e   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;f331   ; fin de arranca_la_musica
calla_la_musica:		; Las tres voces
	di			;f332   ; sin interrupciones mientras: cero: no hay partitura
	xor a			;f333   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;f334   ; cero: no hay partitura
	push de			;f337   ; guarda DE mientras llama a prepara_la_voz
	call prepara_la_voz		;f338   ; borra la ficha de la voz A y le apunta la partitura DE
	pop de			;f33b   ; DE otra vez: borra la ficha de la voz A y le apunta
	inc a			;f33c
	push de			;f33d   ; guarda DE mientras llama a prepara_la_voz
	call prepara_la_voz		;f33e   ; borra la ficha de la voz A y le apunta la partitura DE
	pop de			;f341   ; DE otra vez: borra la ficha de la voz A y le apunta
	inc a			;f342
	call prepara_la_voz		;f343   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;f346   ; vuelven las interrupciones, y con ellas la musica
	halt			;f347
	ret			;f348   ; fin de calla_la_musica
interrupcion_del_menu:		; La musica
	di			;f349   ; sin interrupciones mientras: acepta la interrupcion
	push af			;f34a   ; guarda A y banderas mientras llama a toca_la_musica
	in a,(099h)		;f34b   ; acepta la interrupcion
	and a			;f34d   ; el bit 7: es la del cuadro
	jp p,interrupcion_del_menu_1		;f34e   ; no es la del cuadro: se va sin tocar nada
	push bc			;f351   ; guarda BC mientras llama a toca_la_musica
	push de			;f352   ; guarda DE mientras llama a toca_la_musica
	push hl			;f353   ; guarda HL mientras llama a toca_la_musica
	exx			;f354   ; cambia al otro juego de registros
	ex af,af'			;f355   ; guarda A en el otro juego
	push af			;f356   ; guarda A y banderas mientras llama a toca_la_musica
	push bc			;f357   ; guarda BC mientras llama a toca_la_musica
	push de			;f358   ; guarda DE mientras llama a toca_la_musica
	push hl			;f359   ; guarda HL mientras llama a toca_la_musica
	push ix		;f35a   ; guarda IX mientras llama a toca_la_musica
	push iy		;f35c   ; guarda IY mientras llama a toca_la_musica
	call toca_la_musica		;f35e   ; las tres voces, la envolvente del ruido y al PSG
	pop iy		;f361   ; IY otra vez, como en 0xF35C
	pop ix		;f363   ; IX otra vez, como en 0xF35A
	pop hl			;f365   ; HL otra vez, como en 0xF359
	pop de			;f366   ; DE otra vez, como en 0xF358
	pop bc			;f367   ; BC otra vez, como en 0xF357
	pop af			;f368   ; A y banderas otra vez, como en 0xF356
	exx			;f369   ; vuelve a los de antes
	ex af,af'			;f36a   ; recupera el A guardado
	pop hl			;f36b   ; HL otra vez, como en 0xF353
	pop de			;f36c   ; DE otra vez, como en 0xF352
	pop bc			;f36d   ; BC otra vez, como en 0xF351
interrupcion_del_menu_1:
	pop af			;f36e   ; A y banderas otra vez, como en 0xF34A
	ei			;f36f   ; vuelven las interrupciones, y con ellas la musica
	ret			;f370   ; fin de interrupcion_del_menu
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;f371   ; guarda A y banderas mientras llama a multiplica
	push de			;f372   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;f373
	call multiplica		;f376   ; HL = A por DE
	ld de,0f86eh		;f379   ; las fichas de las voces
	add hl,de			;f37c   ; HL + las fichas de las voces
	push hl			;f37d   ; guarda HL: el bucle lo gasta
	xor a			;f37e   ; A a cero, y sin acarreo
	ld b,02eh		;f37f   ; 46 vueltas
prepara_la_voz_1:
	ld (hl),a			;f381   ; lo guarda donde apunta HL
	inc hl			;f382   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_1		;f383   ; repite desde 0xF381, 46 vueltas
	pop hl			;f385   ; HL otra vez, como en 0xF37D
	pop de			;f386   ; DE otra vez, como en 0xF372
	ld (hl),e			;f387
	inc hl			;f388   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;f389
	inc hl			;f38a   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;f38b
	inc hl			;f38c   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;f38d
	pop af			;f38e   ; A y banderas otra vez, como en 0xF371
	ret			;f38f   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;f390   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;f391
	xor a			;f393   ; A a cero, y sin acarreo
	ld ix,0f86eh		;f394   ; las fichas de las voces
	ld de,0f863h		;f398   ; la copia de los registros del PSG
	ld hl,0f86bh		;f39b   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;f39e   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;f39f   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;f3a0   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;f3a1   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (0f861h),a		;f3a2   ; guarda que voz es
	ld a,(ix+004h)		;f3a5   ; lo que queda de la nota
	or (ix+005h)		;f3a8   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;f3ab   ; no: un cuadro menos de esta nota
	xor a			;f3ae   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;f3af   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;f3b2   ; por donde va la partitura
	ld b,(ix+003h)		;f3b5   ; por donde va, byte alto
	ld a,b			;f3b8   ; BC es cero? (por donde va, byte alto)
	or c			;f3b9   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;f3ba   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;f3bd
	cp 080h		;f3be   ; 0x80?
	jp c,es_una_nota		;f3c0   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;f3c3   ; A - 0x80
	ld hl,0f843h		;f3c5   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;f3c8   ; HL, la palabra A de la tabla HL
	jp (hl)			;f3cb   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;f3cc   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;f3cd   ; HL, donde se guarda
	pop af			;f3d0   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;f3d1
	ld hl,0f783h		;f3d2   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;f3d5   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;f3d8   ; guarda el periodo
	ld (ix+00bh),h		;f3db   ; guarda el periodo, byte alto
	inc bc			;f3de   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;f3df   ; si hay tono o ruido
	call mezcla_del_canal		;f3e2   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;f3e5   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;f3e8   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;f3ec   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;f3ef   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;f3f3   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;f3f7   ; guarda por donde va la partitura
	ld (ix+003h),b		;f3fa   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;f3fd   ; la duracion de las notas
	ld h,(ix+007h)		;f400   ; la duracion, byte alto
	ld (ix+004h),l		;f403   ; guarda lo que queda de la nota
	ld (ix+005h),h		;f406   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;f409   ; lo que queda de la nota
	ld h,(ix+005h)		;f40c   ; lo que queda, byte alto
	dec hl			;f40f   ; HL, al byte de antes
	ld (ix+004h),l		;f410   ; guarda lo que queda de la nota
	ld (ix+005h),h		;f413   ; guarda lo que queda, byte alto
	push ix		;f416   ; IX pasa a IY
	pop iy		;f418   ; y ya esta en IY
	ld d,002h		;f41a
	ld c,000h		;f41c
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;f41e   ; espera del volumen
	or a			;f421   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;f422   ; si: adelante, a 0xF42B: escalones de volumen que quedan
	dec a			;f424   ; espera del volumen - 1
	ld (iy+00ch),a		;f425   ; guarda espera del volumen
	inc c			;f428
	jr paso_de_volumen_3		;f429   ; adelante, a 0xF44C: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;f42b   ; escalones de volumen que quedan
	or a			;f42e   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;f42f   ; si: adelante, a 0xF447
	dec a			;f431   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;f432   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;f435   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;f438   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;f43b   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;f43e   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;f441   ; guarda espera del volumen
	inc c			;f444
	jr paso_de_volumen_3		;f445   ; adelante, a 0xF44C: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;f447   ; IY al byte siguiente
	dec d			;f449
	jr nz,paso_de_volumen		;f44a   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;f44c
	or a			;f44d   ; A es cero?
	jr nz,paso_de_volumen_4		;f44e   ; no: adelante, a 0xF457: espera del tono
	bit 0,(ix+02dh)		;f450   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;f454   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;f457   ; IX pasa a IY
	pop iy		;f459   ; y ya esta en IY
	ld d,003h		;f45b
	ld c,000h		;f45d
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;f45f   ; espera del tono
	or a			;f462   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;f463   ; si: adelante, a 0xF46C: escalones de tono que quedan
	dec a			;f465   ; espera del tono - 1
	ld (iy+010h),a		;f466   ; guarda espera del tono
	inc c			;f469
	jr paso_de_tono_5		;f46a   ; adelante, a 0xF4B7: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;f46c   ; escalones de tono que quedan
	or a			;f46f   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;f470   ; si: adelante, a 0xF4B2
	dec a			;f472   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;f473   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;f476   ; lo que suma cada escalon de tono
	or a			;f479   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;f47a   ; si el escalon es positivo, lo suma tal cual
	ld a,(iy+01dh)		;f47d   ; lo que suma cada escalon de tono
	cpl			;f480
	inc a			;f481   ; lo que suma cada escalon de tono + 1
	ld e,a			;f482   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;f483   ; lo que suma la envolvente al periodo
	sub e			;f486   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;f487   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;f48a   ; lo que suma al periodo, byte alto
	sbc a,000h		;f48d   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;f48f   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;f491   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;f494   ; adelante, a 0xF4A9: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;f496   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;f499   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;f49c   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;f49f   ; lo que suma al periodo, byte alto
	adc a,000h		;f4a2   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;f4a4   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;f4a6   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;f4a9   ; cuadros por escalon de tono
	ld (iy+010h),a		;f4ac   ; guarda espera del tono
	inc c			;f4af
	jr paso_de_tono_5		;f4b0   ; adelante, a 0xF4B7: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;f4b2   ; IY al byte siguiente
	dec d			;f4b4
	jr nz,paso_de_tono		;f4b5   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;f4b7
	or a			;f4b8   ; A es cero?
	jr nz,saca_la_voz		;f4b9   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;f4bb   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;f4bf   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;f4c2   ; BC otra vez: el volumen
	pop de			;f4c3   ; DE otra vez: el volumen
	pop hl			;f4c4   ; HL otra vez: el volumen
	ld a,(ix+009h)		;f4c5   ; el volumen
	add a,(ix+02ah)		;f4c8   ; lo que suma la envolvente al volumen
	and 00fh		;f4cb   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;f4cd   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;f4ce   ; el periodo
	add a,(ix+02bh)		;f4d1   ; lo que suma la envolvente al periodo
	ld (de),a			;f4d4   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;f4d5   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;f4d6   ; el periodo, byte alto
	adc a,(ix+02ch)		;f4d9   ; lo que suma al periodo, byte alto
	ld (de),a			;f4dc   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;f4dd   ; DE al byte siguiente, para la proxima
	push de			;f4de   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;f4df   ; 46: para sumarlo
	add ix,de		;f4e2   ; IX, 46 mas: a lo que sigue
	pop de			;f4e4   ; DE otra vez, como en 0xF4DE
	pop af			;f4e5   ; A y banderas otra vez, como en 0xF39E
	inc a			;f4e6
	inc hl			;f4e7   ; HL al byte siguiente, para la proxima
	dec b			;f4e8
	jp nz,una_voz		;f4e9   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,0f8f8h		;f4ec   ; las cuentas del ruido
	ld d,002h		;f4f0
	ld c,000h		;f4f2
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;f4f4   ; espera del ruido
	or a			;f4f7   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;f4f8   ; si: adelante, a 0xF501: escalones del ruido que quedan
	dec a			;f4fa   ; espera del ruido - 1
	ld (iy+000h),a		;f4fb   ; guarda espera del ruido
	inc c			;f4fe
	jr envolvente_del_ruido_3		;f4ff   ; adelante, a 0xF522: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;f501   ; escalones del ruido que quedan
	or a			;f504   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;f505   ; si: adelante, a 0xF51D
	dec a			;f507   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;f508   ; guarda escalones del ruido que quedan
	ld a,(0f904h)		;f50b   ; lo que suma su envolvente
	add a,(iy+006h)		;f50e   ; lo que suma cada escalon de ruido
	ld (0f904h),a		;f511   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;f514   ; cuadros por escalon de ruido
	ld (iy+000h),a		;f517   ; guarda espera del ruido
	inc c			;f51a
	jr envolvente_del_ruido_3		;f51b   ; adelante, a 0xF522: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;f51d   ; IY al byte siguiente
	dec d			;f51f
	jr nz,envolvente_del_ruido		;f520   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;f522
	or a			;f523   ; A es cero?
	jr nz,envolvente_del_ruido_4		;f524   ; no: adelante, a 0xF52E: el ruido de base
	ld a,(0f902h)		;f526   ; que envolventes se repiten
	bit 2,a		;f529   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;f52b   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(0f903h)		;f52e   ; el ruido de base
	ld e,a			;f531   ; el ruido de base, a E
	ld a,(0f904h)		;f532   ; lo que suma su envolvente
	add a,e			;f535   ; lo que suma su envolvente + el ruido de base
	ld (0f869h),a		;f536   ; guarda el periodo del ruido
	call manda_al_psg		;f539   ; los once primeros registros, de la copia al PSG
	pop af			;f53c   ; A y banderas otra vez, como en 0xF390
	ret			;f53d   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;f53e   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;f540
arranca_el_volumen_1:
	ld a,(ix+020h)		;f542   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;f545   ; guarda espera del volumen
	ld a,(ix+016h)		;f548   ; cuantos escalones de volumen
	ld (ix+00eh),a		;f54b   ; guarda escalones de volumen que quedan
	inc ix		;f54e   ; IX al byte siguiente
	dec d			;f550
	jr nz,arranca_el_volumen_1		;f551   ; no: atras, a 0xF542: cuadros por escalon de volumen
	pop ix		;f553   ; IX otra vez, como en 0xF53E
	ret			;f555   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;f556
	push ix		;f558   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;f55a   ; cuadros por escalon de tono
	ld (ix+010h),a		;f55d   ; guarda espera del tono
	ld a,(ix+018h)		;f560   ; cuantos escalones de tono
	ld (ix+013h),a		;f563   ; guarda escalones de tono que quedan
	inc ix		;f566   ; IX al byte siguiente
	dec d			;f568
	jr nz,arranca_el_tono_1		;f569   ; no: atras, a 0xF55A: cuadros por escalon de tono
	pop ix		;f56b   ; IX otra vez, como en 0xF558
	ret			;f56d   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;f56e
	push iy		;f570   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,0f8f8h		;f572   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;f576   ; cuadros por escalon de ruido
	ld (iy+000h),a		;f579   ; guarda espera del ruido
	ld a,(iy+004h)		;f57c   ; cuantos escalones de ruido
	ld (iy+002h),a		;f57f   ; guarda escalones del ruido que quedan
	inc iy		;f582   ; IY al byte siguiente
	dec d			;f584
	jr nz,arranca_el_ruido_1		;f585   ; no: atras, a 0xF576: cuadros por escalon de ruido
	pop iy		;f587   ; IY otra vez, como en 0xF570
	ret			;f589   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;f58a   ; BC, uno mas
	ld a,(bc)			;f58b
	ld (ix+009h),a		;f58c   ; guarda el volumen
	inc bc			;f58f   ; BC, uno mas
	jp lee_la_partitura		;f590   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;f593   ; BC, uno mas
	ld a,(bc)			;f594
	ld de,(0f862h)		;f595   ; el tempo
	ld d,000h		;f599
	call multiplica		;f59b   ; HL = A por DE
	ld (ix+006h),l		;f59e   ; guarda la duracion de las notas
	ld (ix+007h),h		;f5a1   ; guarda la duracion, byte alto
	inc bc			;f5a4   ; BC, uno mas
	jp lee_la_partitura		;f5a5   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;f5a8   ; BC, uno mas
	ld a,(bc)			;f5a9
	and 009h		;f5aa   ; A: solo los bits de 9
	ld (ix+008h),a		;f5ac   ; guarda si hay tono o ruido
	inc bc			;f5af   ; BC, uno mas
	jp lee_la_partitura		;f5b0   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;f5b3   ; IX pasa a HL
	pop hl			;f5b5   ; y ya esta en HL
	xor a			;f5b6   ; A a cero, y sin acarreo
	ld b,02eh		;f5b7   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;f5b9   ; lo guarda donde apunta HL
	inc hl			;f5ba   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;f5bb   ; repite desde 0xF5B9, 46 vueltas: que voz es
	ld a,(0f861h)		;f5bd   ; que voz es
	ld hl,0f905h		;f5c0   ; que voz lleva el ruido
	xor (hl)			;f5c3   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;f5c4   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,0f8f8h		;f5c7   ; las cuentas del ruido
	ld de,0f8f9h		;f5ca
	ld bc,0000ah		;f5cd   ; 10 bytes
	ld (hl),a			;f5d0   ; lo guarda en las cuentas del ruido
	ldir		;f5d1   ; copia las cuentas del ruido
	inc de			;f5d3   ; DE al byte siguiente, que es el que toca
	ld (de),a			;f5d4   ; lo guarda donde apunta DE
	jp saca_la_voz		;f5d5   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;f5d8   ; BC, uno mas
	ld a,(bc)			;f5d9
	push bc			;f5da   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;f5db
	call multiplica		;f5de   ; HL = A por DE
	ld bc,00bb8h		;f5e1
	push hl			;f5e4   ; HL pasa a DE
	pop de			;f5e5   ; y ya esta en DE
	call divide		;f5e6   ; BC entre DE
	ld a,c			;f5e9
	ld (0f862h),a		;f5ea   ; guarda el tempo
	pop bc			;f5ed   ; BC otra vez, como en 0xF5DA
	inc bc			;f5ee   ; BC, uno mas
	jp lee_la_partitura		;f5ef   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;f5f2   ; BC, uno mas
	ld a,(bc)			;f5f3
	push af			;f5f4   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;f5f5   ; A: solo los bits de 0x1F
	ld (0f903h),a		;f5f7   ; guarda el ruido de base
	call arranca_el_ruido		;f5fa   ; carga las dos partes de la envolvente del ruido
	pop af			;f5fd   ; A y banderas otra vez: salta
	inc bc			;f5fe   ; BC, uno mas
	or a			;f5ff   ; sin acarreo
	jp m,lee_la_partitura		;f600   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;f603   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;f606   ; BC, uno mas
	jp deja_la_partitura		;f607   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;f60a   ; el principio de la partitura
	ld b,(ix+001h)		;f60d   ; el principio, byte alto
	ld (ix+002h),c		;f610   ; guarda por donde va la partitura
	ld (ix+003h),b		;f613   ; guarda por donde va, byte alto
	jp lee_la_partitura		;f616   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;f619   ; BC, uno mas
	ld a,(bc)			;f61a
	inc bc			;f61b   ; BC, uno mas
	ld de,00000h		;f61c
orden_ligadura_1:
	push af			;f61f   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;f620
	push de			;f621   ; guarda DE mientras llama a multiplica
	ld de,(0f862h)		;f622   ; el tempo
	ld d,000h		;f626
	call multiplica		;f628   ; HL = A por DE
	pop de			;f62b   ; DE otra vez, como en 0xF621
	add hl,de			;f62c   ; HL + DE
	ex de,hl			;f62d   ; HL pasa a DE, y al reves
	inc bc			;f62e   ; BC, uno mas
	pop af			;f62f   ; A y banderas otra vez: la duracion de las notas
	dec a			;f630
	jr nz,orden_ligadura_1		;f631   ; no: atras, a 0xF61F: el tempo
	ld (ix+006h),l		;f633   ; guarda la duracion de las notas
	ld (ix+007h),h		;f636   ; guarda la duracion, byte alto
	jp lee_la_partitura		;f639   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;f63c   ; BC, uno mas
	ld a,(bc)			;f63d
	ld e,a			;f63e
	or (ix+02dh)		;f63f   ; que envolventes dan vueltas
	ld (ix+02dh),a		;f642   ; guarda que envolventes dan vueltas
	ld a,(0f902h)		;f645   ; que envolventes se repiten
	or e			;f648   ; que envolventes se repiten, junto con E
	ld (0f902h),a		;f649   ; guarda que envolventes se repiten
	inc bc			;f64c   ; BC, uno mas
	jp lee_la_partitura		;f64d   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;f650   ; BC, uno mas
	res 0,(ix+02dh)		;f651   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;f655   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;f659
	ld de,0000fh		;f65a
	call multiplica		;f65d   ; HL = A por DE
	ld de,0f90fh		;f660   ; diez, de quince bytes
	add hl,de			;f663   ; HL + diez, de quince bytes
	push ix		;f664   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;f666
orden_instrumento_1:
	ld a,(hl)			;f668   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;f669   ; guarda cuantos escalones de volumen
	inc hl			;f66c   ; HL al byte siguiente, para la proxima
	inc ix		;f66d   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;f66f
	jp nz,orden_instrumento_1		;f670   ; no: atras, a 0xF668: cuantos escalones de volumen
	pop ix		;f673   ; IX otra vez: espera del volumen, a cero
	inc bc			;f675   ; BC, uno mas
	ld (ix+00ch),000h		;f676   ; espera del volumen, a cero
	ld (ix+00dh),000h		;f67a   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;f67e   ; espera del tono, a cero
	ld (ix+011h),000h		;f682   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;f686   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;f68a   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;f68e   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;f692   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;f696   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;f699   ; BC, uno mas
	ld a,(0f902h)		;f69a   ; que envolventes se repiten
	res 2,a		;f69d   ; quita el bit 2 de que envolventes se repiten
	ld (0f902h),a		;f69f   ; guarda que envolventes se repiten
	ld a,(bc)			;f6a2
	ld de,00006h		;f6a3
	call multiplica		;f6a6   ; HL = A por DE
	ld de,0f9a5h		;f6a9   ; dos, de seis bytes
	add hl,de			;f6ac   ; HL + dos, de seis bytes
	ld iy,0f8f8h		;f6ad   ; las cuentas del ruido
	ld (iy+000h),000h		;f6b1   ; espera del ruido, a cero
	ld (iy+001h),000h		;f6b5   ; espera del ruido, parte 2, a cero
	ld d,006h		;f6b9
orden_instrumento_de_ruido_1:
	ld a,(hl)			;f6bb   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;f6bc   ; guarda cuantos escalones de ruido
	inc hl			;f6bf   ; HL al byte siguiente, para la proxima
	inc iy		;f6c0   ; IY al byte siguiente
	dec d			;f6c2
	jr nz,orden_instrumento_de_ruido_1		;f6c3   ; no: atras, a 0xF6BB: cuantos escalones de ruido
	xor a			;f6c5   ; A a cero, para lo que suma su envolvente
	ld (0f904h),a		;f6c6   ; guarda lo que suma su envolvente
	inc bc			;f6c9   ; BC, uno mas
	ld a,(0f861h)		;f6ca   ; que voz es
	ld (0f905h),a		;f6cd   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;f6d0   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;f6d3   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;f6d4
	ld e,a			;f6d5
	ld d,009h		;f6d6
	ld a,(0f861h)		;f6d8   ; que voz es
mezcla_del_canal_1:
	dec a			;f6db   ; que voz es - 1
	jp m,mezcla_del_canal_2		;f6dc   ; ya esta en el bit de esta voz
	scf			;f6df   ; acarreo: mezcla_del_canal dice que no
	rl e		;f6e0   ; E: a la izquierda, con el acarreo
	sla d		;f6e2   ; D: x 2
	jr mezcla_del_canal_1		;f6e4   ; atras, a 0xF6DB: ya esta en el bit de esta voz
mezcla_del_canal_2:
	ld a,(0f86ah)		;f6e6   ; la mezcla de los canales
	or d			;f6e9   ; la mezcla de los canales, junto con D
	and e			;f6ea   ; la mezcla de los canales, solo lo comun con E
	ld (0f86ah),a		;f6eb   ; guarda la mezcla de los canales
	pop de			;f6ee   ; DE otra vez, como en 0xF6D3
	ret			;f6ef   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(0f861h)		;f6f0   ; que voz es
	inc bc			;f6f3   ; BC, uno mas
	add a,a			;f6f4   ; x 2: que voz es
	ld l,a			;f6f5   ; que voz es + que voz es, a L
	ld h,000h		;f6f6
	ld a,(bc)			;f6f8
	inc bc			;f6f9   ; BC, uno mas
	ld de,0f906h		;f6fa   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;f6fd   ; HL + por donde seguir tras cada frase
	ld (hl),c			;f6fe   ; guarda C en por donde seguir tras cada frase
	inc hl			;f6ff   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;f700   ; guarda B en por donde seguir tras cada frase
	ld hl,0f9b1h		;f701   ; donde empieza cada una
	call elemento_de_la_tabla		;f704   ; HL, la palabra A de la tabla HL
	ld b,h			;f707
	ld c,l			;f708
	jp lee_la_partitura		;f709   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(0f861h)		;f70c   ; que voz es
	add a,a			;f70f   ; x 2: que voz es
	ld l,a			;f710   ; que voz es + que voz es, a L
	ld h,000h		;f711
	ld de,0f906h		;f713   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;f716   ; HL + por donde seguir tras cada frase
	ld c,(hl)			;f717   ; C, byte bajo de la direccion leida
	inc hl			;f718   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;f719   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;f71a   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;f71d   ; BC, uno mas
	call transporte_de_la_voz		;f71e   ; HL, donde se guarda
	ld a,(bc)			;f721
	inc bc			;f722   ; BC, uno mas
	ld (hl),a			;f723   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;f724   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(0f861h)		;f727   ; que voz es
	ld l,a			;f72a   ; que voz es, a L
	ld h,000h		;f72b
	ld de,0f90ch		;f72d   ; 1780 menos, al sumarlo
	add hl,de			;f730   ; HL + 1780 menos, al sumarlo
	ret			;f731   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;f732
	and a			;f735   ; mira si A es cero
	ret z			;f736   ; sale de multiplica si es cero
	push bc			;f737   ; guarda BC: el bucle lo gasta
	ld b,008h		;f738   ; 8 vueltas
multiplica_1:
	srl a		;f73a   ; A: entre 2
	jr nc,multiplica_2		;f73c   ; no: adelante, a 0xF73F
	add hl,de			;f73e   ; HL + DE
multiplica_2:
	sla e		;f73f   ; E: x 2
	rl d		;f741   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;f743   ; repite desde 0xF73A, 8 vueltas
	pop bc			;f745   ; BC otra vez, como en 0xF737
	ret			;f746   ; fin de multiplica
divide:		; BC entre DE
	push af			;f747   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;f748
	ld a,b			;f74b
	ld b,010h		;f74c   ; 16 vueltas
divide_1:
	rl c		;f74e   ; C: a la izquierda, con el acarreo
	rla			;f750   ; A: a la izquierda, con el acarreo
	adc hl,hl		;f751   ; HL + HL
	sbc hl,de		;f753   ; HL - DE
	jr nc,divide_2		;f755   ; no: adelante, a 0xF758
	add hl,de			;f757   ; HL + DE
divide_2:
	ccf			;f758   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;f759   ; repite desde 0xF74E, 16 vueltas
	rl c		;f75b   ; C: a la izquierda, con el acarreo
	rla			;f75d   ; A: a la izquierda, con el acarreo
	ld b,a			;f75e
	pop af			;f75f   ; A y banderas otra vez, como en 0xF747
	ret			;f760   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;f761   ; guarda A y banderas: hace falta para otra cosa (dos bytes por elemento)
	add a,a			;f762   ; dos bytes por elemento
	add a,l			;f763
	ld l,a			;f764
	jr nc,elemento_de_la_tabla_1		;f765   ; no: adelante, a 0xF768
	inc h			;f767
elemento_de_la_tabla_1:
	ld a,(hl)			;f768   ; lee el byte que toca
	inc hl			;f769   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;f76a
	ld l,a			;f76b
	pop af			;f76c   ; A y banderas otra vez, como en 0xF761
	ret			;f76d   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,0f863h		;f76e   ; la copia de los registros del PSG
	ld a,000h		;f771
	ld d,00bh		;f773
manda_al_psg_1:
	push af			;f775   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;f776   ; C, de la copia de los registros del PSG
	out (0a0h),a		;f777   ; elige el registro del PSG
	ld a,c			;f779   ; la copia de los registros del PSG, a A
	out (0a1h),a		;f77a   ; su valor
	pop af			;f77c   ; A y banderas otra vez, como en 0xF775
	inc a			;f77d
	inc hl			;f77e   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;f77f
	jr nz,manda_al_psg_1		;f780   ; no: atras, a 0xF775: elige el registro del PSG
	ret			;f782   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0xf783..0xf843  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; f783  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; f793  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; f7a3  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; f7b3  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; f7c3  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; f7d3  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; f7e3  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; f7f3  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; f803  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; f813  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; f823  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; f833  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0xf843..0xf861  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 08ah,0f5h,0a8h,0f5h,00ah,0f6h,093h,0f5h,006h,0f6h,0d8h,0f5h,019h,0f6h,050h,0f6h	; f843  ..............P.
	defb 0f2h,0f5h,099h,0f6h,03ch,0f6h,0b3h,0f5h,0f0h,0f6h,00ch,0f7h,01dh,0f7h	; f853  ....<.........

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG, las tres fichas de 46 bytes y las cuentas del ruido
;   0xf861..0xf906  (165 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f861  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f871  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f881  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f891  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8a1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8f1  ................
	defb 000h,000h,000h,000h,000h	; f901

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_musica: Por donde seguir tras cada frase, y el
;   transporte de cada voz
;   0xf906..0xf90f  (9 bytes)
DATA_vueltas_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; f906  .........

; ----------------------------------------------------------------------
; DATOS instrumentos: Diez, de quince bytes
;   0xf90f..0xf9a5  (150 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; f90f  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,002h,000h,000h,000h,000h,006h,000h	; f91f  ................
	defb 01eh,000h,000h,0feh,000h,0e2h,000h,000h,001h,000h,001h,000h,000h,001h,001h,000h	; f92f  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; f93f  ................
	defb 000h,004h,0fch,002h,0feh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; f94f  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,007h,000h,001h,001h,000h,0ffh	; f95f  ................
	defb 000h,001h,0ffh,000h,002h,000h,001h,001h,000h,001h,001h,001h,001h,000h,002h,0fch	; f96f  ................
	defb 002h,0feh,000h,001h,001h,001h,001h,000h,008h,008h,001h,001h,000h,001h,0ffh,0fch	; f97f  ................
	defb 004h,000h,002h,002h,001h,001h,000h,001h,001h,000h,000h,000h,0feh,002h,000h,000h	; f98f  ................
	defb 000h,001h,001h,000h,000h,000h	; f99f

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Dos, de seis bytes
;   0xf9a5..0xf9b1  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,003h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; f9a5  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Donde empieza cada una; de la 6 a la 20, la misma
;   que la 0
;   0xf9b1..0xf9db  (42 bytes)
DATA_frases_de_la_musica:
	defb 0dbh,0f9h,044h,0fah,07ch,0fah,099h,0fah,0eah,0fah,044h,0fbh,0dbh,0f9h,0dbh,0f9h	; f9b1  ..D.|.....D.....
	defb 0dbh,0f9h,0dbh,0f9h,0dbh,0f9h,0dbh,0f9h,0dbh,0f9h,0dbh,0f9h,0dbh,0f9h,0dbh,0f9h	; f9c1  ................
	defb 0dbh,0f9h,0dbh,0f9h,0dbh,0f9h,0dbh,0f9h,0dbh,0f9h	; f9d1  ..........

; ----------------------------------------------------------------------
; DATOS notas_de_las_frases: Seis frases
;   0xf9db..0xfbca  (495 bytes)
DATA_notas_de_las_frases:
	defb 087h,007h,081h,001h,08ah,003h,080h,00ch,083h,020h,024h,081h,009h,021h,081h,001h	; f9db  ......... $..!..
	defb 023h,081h,009h,01fh,081h,001h,021h,081h,009h,01dh,081h,001h,01fh,081h,009h,01ch	; f9eb  #.....!.........
	defb 081h,001h,01dh,081h,009h,01ah,081h,001h,01ch,081h,009h,018h,081h,001h,01eh,081h	; f9fb  ................
	defb 009h,01ah,081h,001h,020h,081h,009h,01ah,081h,001h,024h,081h,009h,021h,081h,001h	; fa0b  .... .....$..!..
	defb 023h,081h,009h,01fh,081h,001h,021h,081h,009h,01dh,081h,001h,01fh,081h,009h,01ch	; fa1b  #.....!.........
	defb 081h,001h,01dh,081h,009h,01ah,081h,001h,01ch,081h,009h,018h,081h,001h,01ah,081h	; fa2b  ................
	defb 009h,01ch,081h,001h,021h,081h,001h,015h,08dh,087h,007h,081h,001h,08ah,003h,080h	; fa3b  ....!...........
	defb 00ch,083h,010h,084h,083h,020h,01ch,024h,01ch,023h,018h,021h,081h,009h,01ah,081h	; fa4b  ..... .$.#.!....
	defb 001h,01fh,015h,01dh,015h,01ch,015h,01eh,017h,020h,01ch,024h,01ch,023h,018h,021h	; fa5b  ......... .$.#.!
	defb 081h,009h,01ah,081h,001h,01fh,015h,01dh,015h,01ch,01eh,020h,01ch,083h,010h,009h	; fa6b  ........... ....
	defb 08dh,087h,008h,08ah,002h,080h,007h,081h,001h,083h,040h,08eh,00ch,021h,01fh,01dh	; fa7b  ..........@..!..
	defb 018h,01ah,015h,01ah,01ch,021h,01fh,01dh,018h,01ah,015h,01ch,015h,08dh,087h,006h	; fa8b  .....!..........
	defb 08ah,000h,080h,00eh,081h,001h,083h,010h,089h,000h,015h,015h,081h,009h,021h,081h	; fa9b  ..............!.
	defb 001h,015h,013h,013h,01fh,013h,011h,011h,01dh,011h,00ch,00ch,018h,00ch,00eh,00eh	; faab  ................
	defb 01ah,00eh,015h,015h,021h,015h,01ah,01ah,026h,01ah,01ch,01ch,028h,01ch,015h,015h	; fabb  ....!...&...(...
	defb 021h,015h,013h,013h,01fh,013h,011h,011h,01dh,011h,00ch,00ch,018h,00ch,00eh,00eh	; facb  !...............
	defb 01ah,00eh,015h,015h,021h,015h,01ah,026h,01ch,028h,021h,01ch,015h,01ch,08dh,087h	; fadb  ....!..&.(!.....
	defb 003h,080h,00bh,08ah,000h,081h,001h,083h,010h,021h,023h,024h,021h,023h,01fh,083h	; faeb  .........!#$!#..
	defb 020h,01ch,083h,010h,01dh,01fh,021h,024h,01fh,01ch,083h,020h,018h,083h,010h,01dh	; fafb   .....!$... ....
	defb 01ch,01ah,01dh,01ch,01ah,018h,015h,01ah,01ch,01dh,021h,020h,021h,023h,01ch,083h	; fb0b  ..........! !#..
	defb 010h,021h,023h,024h,021h,023h,01fh,083h,020h,01ch,083h,010h,01dh,01fh,021h,024h	; fb1b  .!#$!#.. .....!$
	defb 01fh,01ch,083h,020h,018h,083h,010h,01dh,01fh,021h,01ch,021h,024h,023h,021h,026h	; fb2b  ... .....!.!$#!&
	defb 029h,028h,026h,024h,023h,083h,020h,021h,08dh,087h,004h,08ah,002h,081h,001h,083h	; fb3b  )(&$#. !........
	defb 008h,024h,023h,083h,030h,021h,083h,008h,023h,021h,083h,030h,01fh,083h,008h,021h	; fb4b  .$#.0!..#!.0...!
	defb 01fh,083h,030h,01dh,083h,008h,01fh,01ch,083h,030h,018h,083h,008h,01dh,01ch,083h	; fb5b  ..0......0......
	defb 030h,01ah,083h,008h,01ch,018h,083h,030h,015h,083h,008h,01dh,01ch,083h,030h,01ah	; fb6b  0......0......0.
	defb 087h,003h,08ah,000h,081h,001h,083h,010h,01ch,020h,023h,026h,083h,010h,024h,083h	; fb7b  ......... #&..$.
	defb 008h,021h,023h,024h,023h,083h,010h,021h,083h,008h,023h,021h,01fh,021h,023h,01ch	; fb8b  .!#$#..!..#!.!#.
	defb 01dh,01fh,083h,010h,021h,083h,008h,01dh,01fh,021h,024h,023h,021h,01fh,018h,01ch	; fb9b  ....!....!$#!...
	defb 01fh,024h,028h,026h,024h,083h,010h,01dh,083h,008h,01ah,01ch,01dh,021h,020h,023h	; fbab  .$(&$........! #
	defb 083h,010h,021h,01ch,024h,021h,026h,029h,028h,026h,024h,023h,021h,015h,08dh	; fbbb  ..!.$!&)(&$#!..

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0xfbca..0xfbdd  (19 bytes)
DATA_musica_voz_1:
	defb 085h,064h,08eh,018h,08ch,000h,08ch,000h,08ch,000h,08ch,000h,08ch,000h,08eh,00ch	; fbca  .d..............
	defb 08ch,002h,082h	; fbda

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0xfbdd..0xfbf6  (25 bytes)
DATA_musica_voz_2:
	defb 085h,064h,08eh,000h,083h,080h,084h,084h,084h,084h,084h,084h,084h,084h,08ch,002h	; fbdd  .d..............
	defb 08ch,003h,08ch,003h,08ch,003h,08ch,003h,082h	; fbed  .........

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La partitura, tercera voz
;   0xfbf6..0xfc0b  (21 bytes)
DATA_musica_voz_3:
	defb 085h,064h,08eh,018h,083h,010h,08ch,001h,08ch,001h,08ch,001h,08ch,004h,08ch,005h	; fbf6  .d..............
	defb 08eh,024h,08ch,005h,082h	; fc06

; ----------------------------------------------------------------------
; DATOS suelto_FC0B: Un byte que nadie usa
;   0xfc0b..0xfc0c  (1 bytes)
DATA_suelto_FC0B:
	defb 035h	; fc0b
