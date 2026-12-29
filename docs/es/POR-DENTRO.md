# Por dentro

## Las cifras

| | |
|---|---|
| Volcado, cara A | sha1 `1c4877bdd569034c3968cca97b4bfd5d3fa86683` |
| Volcado, cara B | sha1 `6fb4ed63b58183c2074e6b6f7d6ef9f13c29ee3e` |
| Bytes en los listados | 81.116 |
| Código | 16.272 bytes |
| Datos, todos con nombre | 64.844 bytes |
| Instrucciones | 8.087, comentadas 6.928: el 85,7 % |

Reensamblados, los once listados dan **las dos caras enteras, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos, y unos **seiscientos comentarios**. Los de una cara se copian solos en la otra donde el código es el mismo. El resto, más de cuatro de cada cinco, los escribe un programa nuestro a partir de esos nombres.

## Los listados

| | |
|---|---|
| `topo.asm` | la presentación de Topo Soft |
| `cargador_1.asm`, `lector_1.asm` y los de la cara B | leen la cinta |
| `paginas.asm`, `ranuras.asm` | buscan la RAM |
| `datos_1.asm`, `datos_2.asm` | letras, piezas, mapas y figuras |
| `juego_1.asm` | la cueva |
| `juego_2.asm` | el barco |

![la presentación](../imagenes/presentacion.gif)

De cada diez instrucciones del barco, nueve son las de la cueva.

## Los mapas

Cada mapa son 63 por 24 **piezas** de 32 por 32 puntos: 1.512 bytes. Hay 64 piezas por cara, y en la cueva muchas se usan también del revés, de arriba abajo.

![las piezas de la cueva](../imagenes/piezas_cueva.png)

![las piezas del barco](../imagenes/piezas_barco.png)

Las piezas llevan los colores como en un Spectrum, uno por casilla de 8 por 8, y se traducen al mandarlos a la pantalla.

## El marco

La escafandra y los mandos se pintan una vez, al arrancar. Luego esa memoria se reaprovecha para montar ahí la ventana.

![el marco de la cueva](../imagenes/marco_cueva.png)

![el marco del barco, con el hueco del explosivo](../imagenes/marco_barco.png)

## Los fogonazos

Para el esqueleto, la congelación y la caja fuerte, el juego hace **transparente el color negro** y cambia muy deprisa el color del borde. El borde se ve entonces por todos los huecos negros.

| Qué hace | `juego_1.asm` | `juego_2.asm` |
|---|---|---|
| un paso de la partida | `vuelta_principal` (0xCD64) | `vuelta_principal` (0xCD70) |
| las piezas del mapa que se ven | `pinta_el_fondo` (0xCDEA) | `pinta_el_fondo` (0xCE00) |
| la ventana, a la pantalla | `vuelca_la_ventana` (0xD0B5) | `vuelca_la_ventana` (0xCF9C) |
| los mandos y los giros | `mueve_al_buzo` (0xD1CA) | `mueve_al_buzo` (0xD0B1) |
| tirar un arpón | `dispara_el_arpon` (0xD58C) | `dispara_el_arpon` (0xD496) |
| cualquier figura, también del revés | `pinta_una_figura` (0xD63A) | `pinta_una_figura` (0xD544) |
| si hay pared | `mira_ese_hueco` (0xD914) | `mira_ese_hueco` (0xD81E) |
| los que van a por ti | `persigue_al_buzo` (0xE22F) | `persigue_al_buzo` (0xE1ED) |
| los que nadan en rectángulo | `da_la_vuelta` (0xE381) | `da_la_vuelta` (0xE33F) |
| todo lo que puedes tocar | `mira_lo_que_toca_el_buzo` (0xE4BB) | `mira_lo_que_toca_el_buzo` (0xE485) |
| el reloj | `gasta_oxigeno` (0xE6CD) | `gasta_oxigeno` (0xE6FE) |
| y donde escribe el truco | `pierde_una_vida` (0xE76E) | `pierde_una_vida` (0xE79F) |
| 2, 3, 5 y 8 | `mira_el_truco` (0xEAC9) | `mira_el_truco` (0xEB6D) |
| el borde cambia de color y se ve por los huecos negros | `fogonazos` (0xE9AB) | `fogonazos` (0xEA13) |
| el esqueleto | `se_acerca_a_los_barriles` (0xE935) |  |
| la cámara frigorífica |  | `se_congela` (0xE99A) |
| abre dos puertas |  | `enciende_el_interruptor` (0xEA3E) |
| abre la tercera |  | `coge_el_explosivo` (0xEA4F) |
| el final |  | `revienta_la_caja_fuerte` (0xEC5F) |
| SUSIE |  | `pide_la_clave` (0xF116) |
| la música | `toca_la_musica` (0xF0AC) | `toca_la_musica` (0xF390) |


## Comprobado

- Los dos caminos, casilla a casilla, con las teclas y sin bichos, hasta SUSIE y hasta la invitación.
- Que en el barco no se puede saltar ningún paso.
- El oxígeno, los once arpones, las cuatro vidas, el truco, la clave y el joystick en el puerto 2.
- Los mapas dibujados, punto a punto contra lo que pinta el juego en diez sitios de cada uno, y los dos marcos.

**Sin comprobar:** no lo hemos probado en un MSX de verdad. No hemos jugado una partida entera con los bichos. Las copias se han comparado, no jugado. Y nadie ha oído estos sonidos al lado de los originales.

## Rehacerlo

Pon tu cinta en la raíz como `titanic_a.tsx` y `titanic_b.tsx`, y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás. Las imágenes piden además la cinta española de ERBE 88, `titanic_es.tsx`, para la pantalla de carga.
