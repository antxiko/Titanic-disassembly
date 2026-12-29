# Titanic - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Titanic** (Topo Soft, 1988) for the MSX, a tape with one program on each side.

- **100 %** of the binary explained: 16,272 bytes of code and 64,844 of named data; not one byte unassigned.
- **85.7 %** of the instructions commented, 946 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- Both whole maps, screen by screen, with the way through: [THE CAVE](docs/THE-CAVE.md) and [THE SHIP](docs/THE-SHIP.md).
- The key, the lives cheat and what the safe really holds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.
- Side B goes in its own file, `titanic_b.tsx` (sha1 `6fb4ed63...`).

The site: <https://antxiko.github.io/Titanic-disassembly/>
(in Spanish: <https://antxiko.github.io/Titanic-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `titanic_a.tsx` (sha1 `1c4877bd...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
