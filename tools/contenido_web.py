#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Corsarios'
EDITOR = 'Opera Soft'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/Corsarios-disassembly'
SHA1 = 'f710f42a0ec0c109c87c5bc76bd5f17468a3617e'
TAM = 90625
CODIGO = 24815
DATOS = 65810
RUTINAS = 1341
INSTRUCCIONES = 11747
COMENTARIOS = 10830


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Corsarios</em> es un juego de Opera Soft de 1989 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Corsarios</em> is a 1989 Opera Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Corsarios - desensamblado comentado',
        'claim': 'Una fortaleza, una selva y un gale&oacute;n. Aqu&iacute; est&aacute;n <b>los dos niveles enteros</b>, desde el '
                 'patio hasta el mascar&oacute;n de proa. Y sus secretos: <b>dos trucos de teclado</b>, uno con un nombre '
                 'propio, <b>dos finales</b> y trozos de MSX-DOS olvidados en el cargador.',
        'ficha': ['Opera Soft - <b>1989</b>',
                  '<b>2</b> partes',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>f710f42a...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. A muchas escenas se llega escribiendo en la memoria el sitio del '
                 'h&eacute;roe.'},
 'en': {'titulo': 'Corsarios - commented disassembly',
        'claim': 'A fortress, a jungle and a galleon. Here are <b>both whole levels</b>, from the courtyard to the figurehead. '
                 "And its secrets: <b>two keyboard cheats</b>, one of them spelling a person's name, <b>two endings</b> and "
                 'scraps of MSX-DOS forgotten in the loader.',
        'ficha': ['Opera Soft - <b>1989</b>', '<b>2</b> parts', '<b>tape</b>', '<b>MSX</b>, 64 KB', 'Dump <b>f710f42a...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 "data</b> or from <b>running it</b> on an emulator of ours. Many scenes are reached by writing the hero's "
                 'position into memory.'}}

PAGINAS = [[('PART-ONE.html',
   'PRIMERA-PARTE.html',
   'Part one',
   'Primera parte',
   'out of the fortress and on to the boat: keys, blows and weapons',
   'de la fortaleza a la barca: teclas, golpes y armas'),
  ('PART-TWO.html',
   'SEGUNDA-PARTE.html',
   'Part two',
   'Segunda parte',
   'the galleon: four flags, four giants and the lady',
   'el gale&oacute;n: cuatro banderas, cuatro gigantes y la dama'),
  ('THE-MAPS.html',
   'LOS-MAPAS.html',
   'The maps',
   'Los mapas',
   'both levels, whole, with everybody in place',
   'los dos niveles enteros, con cada uno en su sitio'),
  ('THE-CHARACTERS.html',
   'LOS-PERSONAJES.html',
   'The characters',
   'Los personajes',
   'who hits, how hard and how much they can take',
   'qui&eacute;n pega, cu&aacute;nto y cu&aacute;nto aguanta'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'two tunes and seventeen effects',
   'dos m&uacute;sicas y diecisiete efectos'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated',
   'todo lo que escribe, traducido')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'two cheats, two endings and what was left in the loader',
   'dos trucos, dos finales y lo que qued&oacute; en el cargador')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the two sides of the tape and how it is built',
   'las dos caras de la cinta y c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'titulo_parte_1.png'
