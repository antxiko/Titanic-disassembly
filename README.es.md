# Titanic - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Titanic** (Topo Soft, 1988) para MSX, una cinta con un programa en cada cara.

- **100 %** del binario explicado: 16.272 bytes de código y 64.844 de datos con nombre; ni un byte sin asignar.
- **85,7 %** de las instrucciones comentadas, 946 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los dos mapas enteros, pantalla a pantalla, con el camino: [LA CUEVA](docs/es/LA-CUEVA.md) y [EL BARCO](docs/es/EL-BARCO.md).
- La clave, el truco de las vidas y lo que hay de verdad en la caja fuerte: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.
- La cara B va aparte, como `titanic_b.tsx` (sha1 `6fb4ed63...`).

La web: <https://antxiko.github.io/Titanic-disassembly/es/>
(en inglés: <https://antxiko.github.io/Titanic-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `titanic_a.tsx` (sha1 `1c4877bd...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
