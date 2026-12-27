# Secretos y fallos

## E y V: la energía al máximo

En la primera parte, jugando, aprieta **E y V a la vez**. La energía se pone en 99. Vale todas las veces que quieras. El número de la pantalla no cambia hasta el golpe siguiente.

## CARLES: vidas infinitas

En la segunda, aprieta a la vez **C, A, R, L, E y S**. Ya no se pierden vidas en toda la partida. No sale ningún aviso.

Los dos trucos están comprobados ejecutándolos. No sabemos quién es Carles ni qué son E y V: no lo pone en la cinta.

## Los dos finales

![la dama, y el final bueno](../imagenes/dama.gif)

![el malo](../imagenes/fin.gif)

El final malo no es solo un letrero. Cuando se acaban las vidas, el juego **pone la cuenta de banderas a cuatro** para que no haya gigantes, lleva la vista a la proa y crea un pirata al lado de la dama.

Los dos acaban con el mismo GAME OVER.

## MSX-DOS en el cargador

El cargador ocupa 605 bytes, pero en la cinta se grabaron 1.025. Los que sobran son lo que había en la memoria: **mensajes del intérprete de órdenes de MSX-DOS**.

> Content of destination lost before copy · File creation error · Write error · Insufficient disk space · Current date is · Enter new date: · SunMonTueWedThuFriSat · COMBAT · basic master

En español: «El destino se ha perdido antes de copiarlo», «Error al crear el fichero», «Error al escribir», «No queda sitio en el disco», «La fecha es», «Escribe la fecha nueva:» y los días de la semana. `COMBAT` son dos extensiones pegadas: COM y BAT.

Está en las dos caras.

## Lo que nadie usa

- El cargador trae el principio de **otra carga, sin pantalla** y con un trozo de 16 KB en vez de 28.
- En la segunda parte hay una rutina para que algo **te persiga volando a tu altura** (0x5EA7 de `parte_b.asm`). Ningún personaje la usa.
- Las dos partes traen rutinas de texto, de música y de dibujo que no llama nadie.

## Lo que no se ve

El último cero de la energía y el de los puntos están pintados en el marcador. Un golpe vale 1 punto, y en pantalla son 10.

## Las ediciones

Las dos cintas TSX que hemos usado, sus copias en `.cas`, dos disquetes y dos ROM hechos después llevan el mismo juego, byte a byte.
