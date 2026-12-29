# Secrets and bugs

## The key: SUSIE

Side B asks for it when it starts. You get **three tries**. On the third mistake the program **wipes the whole memory**, itself included, and the computer hangs: you have to load it again.

![three wrong keys](imagenes/clave_equivocada.gif)

*Typed on the emulator.*

The key is written in plain sight on both sides. Digits are not accepted: only letters.

## Infinite lives: 2, 3, 5 and 8

**While swimming**, press **2, 3, 5 and 8** together. There is no message, but from then on lives are never used up. It works on both sides and lasts until you switch off.

![the cheat](imagenes/truco.gif)

*The four keys are pressed and then the oxygen is used up. The diver drowns and the three lives are still there.*

What it does is write a zero over one of the two subtractions in the routine that takes lives away, `pierde_una_vida` (0xE76E on side A). `mira_el_truco` (0xEAC9) looks for it at every step of the game.

## The treasure is a menu

After the sharks, the octopuses and the swordfish, all there is in the safe is **an invitation from the captain**. On the Spanish tape, dinner is *octopus and swordfish steak*: just what you have been harpooning all through side B. On the English one they changed it to **FISH & CHIPS**, and the joke was lost.

![the Spanish invitation](imagenes/invitacion.png)

## Walls are decided by colour

The game does not store where the walls are: it looks at the **colours** of the drawing. In the cave, anything **bright red** is a wall; in the ship, anything **dark** is. That is why you can go through the ornaments, and why in the ship you can leave through the holes in the hull and swim outside.

## If the tape is misread, it does not say so

The loader checks the sum of each block, but **nobody looks at the result**: with a reading error the game starts anyway and fails later.

## Remains on the tape

- **The development program.** On side A, behind the drawing of the frame, a piece of the memory of the computer it was made on was left behind: the menu of an assembler, *Assemble, Bye, Current State, Delete, Edit, Find, Get text...* (0xA5D0). The game overwrites it without reading it.
- **Spectrum keys.** Among the names of the keys are *S.SHIFT* and *C.SHIFT*, two keys the MSX does not have. Nobody reads them.
- **The letters, twice.** Side A carries another copy of its letters at the start (0x61A8), which is not used either.

## The picture tears

While sliding, the window sometimes looks cut in a step. It is not our GIFs: the game takes longer to copy the window than the screen takes to be drawn. It manages about **five steps per second**.
