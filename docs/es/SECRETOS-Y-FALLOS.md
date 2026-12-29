# Secretos y fallos

## La clave: SUSIE

La cara B la pide al arrancar. Hay **tres intentos**. A la tercera equivocación, el programa **borra toda la memoria**, incluido él mismo, y el ordenador se queda colgado: toca volver a cargar.

![tres claves malas](../imagenes/clave_equivocada.gif)

*Tecleado en el emulador.*

La clave va escrita tal cual en las dos caras. Las cifras no valen: solo letras.

## Vidas infinitas: 2, 3, 5 y 8

**Nadando**, pulsa a la vez **2, 3, 5 y 8**. No sale ningún aviso, pero desde ahí las vidas ya no se gastan. Vale en las dos caras y dura hasta que apagues.

![el truco](../imagenes/truco.gif)

*Se pulsan las cuatro teclas y luego se gasta el oxígeno. El buzo se ahoga y las tres vidas siguen ahí.*

Lo que hace es escribir un cero encima de una de las dos restas de la rutina que quita vidas, `pierde_una_vida` (0xE76E en la cara A). La mira `mira_el_truco` (0xEAC9) en cada paso del juego.

## El tesoro es un menú

Después de los tiburones, los pulpos y los peces espada, en la caja fuerte solo hay **una invitación del capitán**. En la cinta española, la cena es *pulpo y filete de pez espada*: lo que llevas toda la cara B arponeando. En la inglesa lo cambiaron por **FISH & CHIPS**, pescado con patatas fritas, y el chiste se perdió.

![la invitación española](../imagenes/invitacion.png)

## Las paredes las decide el color

El juego no guarda dónde hay pared: lo mira en los **colores** del dibujo. En la cueva es pared todo lo que sea **rojo brillante**; en el barco, todo lo que sea **oscuro**. Por eso los adornos se atraviesan, y por eso en el barco se puede salir por los agujeros del casco y nadar por fuera.

## Si la cinta se lee mal, no avisa

El cargador comprueba la suma de cada bloque, pero **nadie mira el resultado**: con un error de lectura el juego arranca igual y falla después.

## Restos en la cinta

- **El programa de desarrollo.** En la cara A, detrás del dibujo del marco, se quedó un trozo de la memoria del ordenador con el que se hizo: el menú de un ensamblador, *Assemble, Bye, Current State, Delete, Edit, Find, Get text...* (0xA5D0). El juego lo pisa sin leerlo.
- **Teclas del Spectrum.** Entre los nombres de las teclas están *S.SHIFT* y *C.SHIFT*, dos teclas que el MSX no tiene. Nadie los lee.
- **Las letras, dos veces.** La cara A lleva al principio otra copia de sus letras (0x61A8), que tampoco se usa.

## La imagen se parte

Al deslizarse, a veces la ventana se ve cortada en escalón. No es cosa de nuestros GIF: el juego tarda en copiar la ventana más de lo que tarda la pantalla en pintarse. Da unos **cinco pasos por segundo**.
