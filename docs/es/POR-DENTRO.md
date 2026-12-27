# Por dentro

## Las cifras

| | |
|---|---|
| Volcado de la cara A | sha1 `f710f42a0ec0c109c87c5bc76bd5f17468a3617e` |
| Volcado de la cara B | sha1 `ae32cfffa0f1d858d8859f0dc614476c2bf88ff6` |
| Bytes en los listados | 90.625 |
| Código | 24.815 bytes |
| Datos, todos con nombre | 65.810 bytes |
| Instrucciones | 11.747, comentadas 10.830: el 92,2 % |

Reensamblados, los tres listados dan **las dos caras de la cinta, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos, y unos doscientos comentarios. El resto lo escribe un programa nuestro a partir de esos nombres.

## Las dos caras

- `cargador.asm`: lo que se carga con `BLOAD"CAS:",R`. Busca en qué ranura hay memoria y lee tres trozos: la pantalla, 16 KB y 28 KB. Es el mismo en las dos caras.
- `parte_a.asm` y `parte_b.asm`: cada parte, de 0x0100 a 0xB000. Son **dos programas distintos** con el mismo motor debajo: dos de cada tres instrucciones de la segunda son también de la primera.

Cada parte ocupa casi toda la memoria, y por eso la BIOS queda fuera y el juego trae sus propias rutinas para la pantalla.

## Cómo está hecho

**No usa sprites.** Todo se monta en una zona de memoria y se vuelca a la pantalla de golpe: 160 líneas en la primera parte y 128 en la segunda. Una figura es una lista de partes, y así el cuerpo y las piernas se combinan.

El precio es la velocidad. Medido con enemigos en pantalla, cada paso cuesta entre **10 y 13 barridos**: de cuatro a cinco imágenes por segundo.

Los niveles son piezas repetidas. Las 38 pantallas de la primera parte ocupan 4 KB.

En la primera parte, los enemigos **se reparten los flancos**: hay cuatro sitios alrededor de ti, y cada uno espera a que quede uno libre (0x18A4).

| En `parte_a.asm` | |
|---|---|
| `un_cuadro` (0x11D3) | la vuelta principal |
| `h_anda` (0x12D2) | el héroe, andando |
| `h_salto` (0x146F) | el salto |
| `h_entra` (0x163F) | cruzar la puerta |
| `limites` (0x16B6) | hasta dónde se puede ir |
| `elige_flanco` (0x18A4) | repartirse los flancos |
| `golpe_entra` (0x1AEC) | si un golpe entra |
| `e_piensa` (0x1D8B) | lo que piensa un enemigo |
| `chica_se_va` (0x232D) | la chica, libre |
| `pon_piezas` (0x5CCC) | montar una pantalla con piezas |
| `ordena_por_y` (0x7915) | quién va delante de quién |
| `pinta_parte` (0x7A9E) | pintar una figura |
| `truco` (0x8C31) | el truco |

| En `parte_b.asm` | |
|---|---|
| `un_cuadro` (0x0DA4) | la vuelta principal |
| `truco` (0x0E79) | el truco |
| `h_anda` (0x0F5C) | andar y subir escalones |
| `h_en_la_cuerda` (0x1012) | en la cuerda |
| `quita_vida` (0x116A) | perder una vida |
| `tonel_rueda` (0x16E9) | los toneles |
| `gigante` (0x1A11) | el gigante |
| `dama` (0x1AF7) | la dama |
| `tiburon` (0x1B8A) | el tiburón |
| `bandera` (0x1C16) | las banderas |
| `recorre_obstaculos` (0x62FB) | contra qué topas |


## Comprobado

- Los dos niveles, dibujados con los datos, contra el mapa que monta el juego: **0 losetas distintas**.
- La dirección de cada dibujo de los 61 tipos de personaje, igual a la que calcula el juego.
- Los dos trucos, la puerta, el cofre, los tres tiros, la barca, las cuatro banderas con sus gigantes y los dos finales, ejecutados.

**Sin comprobar:** no lo hemos jugado de principio a fin ni en un MSX de verdad.

## Rehacerlo

Pon tus dos caras en la raíz como `corsarios_a.tsx` y `corsarios_b.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
