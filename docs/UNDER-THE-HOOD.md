# Under the hood

## The figures

| | |
|---|---|
| Dump, side A | sha1 `1c4877bdd569034c3968cca97b4bfd5d3fa86683` |
| Dump, side B | sha1 `6fb4ed63b58183c2074e6b6f7d6ef9f13c29ee3e` |
| Bytes in the listings | 81,116 |
| Code | 16,272 bytes |
| Data, all of it named | 64,844 bytes |
| Instructions | 8,087, 6,928 commented: 85.7% |

Reassembled, the eleven listings give **both whole sides, byte for byte**.

The names of routines, variables and data are written by hand, plus some **six hundred comments**. Those of one side are copied by themselves to the other where the code is the same. The rest, more than four out of five, are written by a program of ours from those names.

## The listings

| | |
|---|---|
| `topo.asm` | the Topo Soft intro |
| `cargador_1.asm`, `lector_1.asm` and those of side B | read the tape |
| `paginas.asm`, `ranuras.asm` | find the RAM |
| `datos_1.asm`, `datos_2.asm` | letters, pieces, maps and figures |
| `juego_1.asm` | the cave |
| `juego_2.asm` | the ship |

![the intro](imagenes/presentacion.gif)

Nine out of ten instructions in the ship are those of the cave.

## The maps

Each map is 63 by 24 **pieces** of 32 by 32 dots: 1,512 bytes. There are 64 pieces per side, and in the cave many are also used upside down.

![the pieces of the cave](imagenes/piezas_cueva.png)

![the pieces of the ship](imagenes/piezas_barco.png)

The pieces carry their colours as on a Spectrum, one per 8 by 8 square, and they are translated when sent to the screen.

## The frame

The diving helmet and the controls are painted once, at the start. Then that memory is reused to put the window together.

![the frame of the cave](imagenes/marco_cueva.png)

![the frame of the ship, with the gap for the explosive](imagenes/marco_barco.png)

## The flashes

For the skeleton, the freezing and the safe, the game makes **the colour black transparent** and changes the colour of the border very fast. The border then shows through every black gap.

| What it does | `juego_1.asm` | `juego_2.asm` |
|---|---|---|
| one step of the game | `vuelta_principal` (0xCD64) | `vuelta_principal` (0xCD70) |
| the map pieces in view | `pinta_el_fondo` (0xCDEA) | `pinta_el_fondo` (0xCE00) |
| the window, to the screen | `vuelca_la_ventana` (0xD0B5) | `vuelca_la_ventana` (0xCF9C) |
| the controls and the turns | `mueve_al_buzo` (0xD1CA) | `mueve_al_buzo` (0xD0B1) |
| shooting a harpoon | `dispara_el_arpon` (0xD58C) | `dispara_el_arpon` (0xD496) |
| any figure, upside down too | `pinta_una_figura` (0xD63A) | `pinta_una_figura` (0xD544) |
| whether there is a wall | `mira_ese_hueco` (0xD914) | `mira_ese_hueco` (0xD81E) |
| the ones that come for you | `persigue_al_buzo` (0xE22F) | `persigue_al_buzo` (0xE1ED) |
| the ones that swim in a rectangle | `da_la_vuelta` (0xE381) | `da_la_vuelta` (0xE33F) |
| everything you can touch | `mira_lo_que_toca_el_buzo` (0xE4BB) | `mira_lo_que_toca_el_buzo` (0xE485) |
| the gauge | `gasta_oxigeno` (0xE6CD) | `gasta_oxigeno` (0xE6FE) |
| and where the cheat writes | `pierde_una_vida` (0xE76E) | `pierde_una_vida` (0xE79F) |
| 2, 3, 5 and 8 | `mira_el_truco` (0xEAC9) | `mira_el_truco` (0xEB6D) |
| the border changes colour and shows through the black gaps | `fogonazos` (0xE9AB) | `fogonazos` (0xEA13) |
| the skeleton | `se_acerca_a_los_barriles` (0xE935) |  |
| the cold store |  | `se_congela` (0xE99A) |
| opens two doors |  | `enciende_el_interruptor` (0xEA3E) |
| opens the third |  | `coge_el_explosivo` (0xEA4F) |
| the ending |  | `revienta_la_caja_fuerte` (0xEC5F) |
| SUSIE |  | `pide_la_clave` (0xF116) |
| the music | `toca_la_musica` (0xF0AC) | `toca_la_musica` (0xF390) |


## Checked

- Both ways through, square by square, with the keys and without creatures, up to SUSIE and up to the invitation.
- That no step can be skipped in the ship.
- The oxygen, the eleven harpoons, the four lives, the cheat, the key and the joystick in port 2.
- The maps as drawn, dot by dot against what the game paints in ten places of each, and both frames.

**Not checked:** we have not tried it on a real MSX. We have not played a whole game with the creatures. The copies were compared, not played. And nobody has listened to these sounds next to the originals.

## Rebuilding it

Put your tape in the root as `titanic_a.tsx` and `titanic_b.tsx` and run `make`. With the BIOS of an MSX1 in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest. The pictures also need the Spanish ERBE 88 tape, `titanic_es.tsx`, for the loading screen.
