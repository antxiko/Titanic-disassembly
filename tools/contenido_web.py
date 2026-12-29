#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Titanic'
EDITOR = 'Topo Soft'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/Titanic-disassembly'
SHA1 = '1c4877bdd569034c3968cca97b4bfd5d3fa86683'
TAM = 81116
CODIGO = 16272
DATOS = 64844
RUTINAS = 946
INSTRUCCIONES = 8087
COMENTARIOS = 6928


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Titanic</em> es un juego de Topo Soft de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Titanic</em> is a 1988 Topo Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Titanic - desensamblado comentado',
        'claim': 'Un buzo, una cueva llena de tiburones y <b>el Titanic por dentro</b>. Con <b>los dos mapas enteros</b>, el '
                 'camino, la clave de la cara B y <b>vidas infinitas</b> pulsando <b>2, 3, 5 y 8</b> a la vez.',
        'ficha': ['Topo Soft - <b>1988</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b>, dos caras',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>1c4877bd...</b> y <b>6fb4ed63...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Titanic - commented disassembly',
        'claim': 'A diver, a cave full of sharks and <b>the inside of the Titanic</b>. With <b>both whole maps</b>, the way '
                 'through, the key to side B and <b>infinite lives</b> by holding <b>2, 3, 5 and 8</b> together.',
        'ficha': ['Topo Soft - <b>1988</b>',
                  '<b>one</b> player',
                  '<b>tape</b>, two sides',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>1c4877bd...</b> and <b>6fb4ed63...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'keys, oxygen, harpoons and lives',
   'teclas, ox&iacute;geno, arpones y vidas'),
  ('THE-CAVE.html',
   'LA-CUEVA.html',
   'The cave',
   'La cueva',
   'side A: the whole map, and the way',
   'cara A: el mapa entero y el camino'),
  ('THE-SHIP.html', 'EL-BARCO.html', 'The ship', 'El barco', 'side B: the whole map, solved', 'cara B: el mapa entero, resuelto'),
  ('THE-CREATURES.html',
   'LOS-BICHOS.html',
   'The creatures',
   'Los bichos',
   'who chases you and who only swims by',
   'qui&eacute;n te persigue y qui&eacute;n solo pasa'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'one tune and five effects',
   'una m&uacute;sica y cinco efectos'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'in English and Spanish, translated',
   'en ingl&eacute;s y en espa&ntilde;ol, traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'SUSIE, 2-3-5-8 and a dinner menu',
   'SUSIE, 2-3-5-8 y un men&uacute; de cena'),
  ('THE-COPIES.html',
   'LAS-COPIAS.html',
   'The copies',
   'Las copias',
   'what each edition changes',
   'qu&eacute; cambia en cada edici&oacute;n')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
