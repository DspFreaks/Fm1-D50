# Fm1-D50

Fm1-D50 es la edición de DspFreaks del Roland D-50 para el M-VAVE FM-1. Reproduce el sonido del D-50 con su propio motor
(PicoFaceD5) a los 32 kHz del D-50, en estéreo, con su chorus, su EQ y su reverb, todos los modos de teclado y Chase Play.
Muestra el LCD del propio D-50, o su propia vista del patch con medidores LED.

![La vista del patch en el FM-1: I-11 en una etiqueta azul hielo, DUAL, el nombre Fantasia en grande y medidores LED de voces y CPU](img/screen-playing.png "Fm1-D50 en la pantalla del FM-1")

Esta es la versión {{VERSION}}. La instalas bajo tu propia responsabilidad, y el instalador puede volver a poner el firmware original de M-VAVE.

- [Instálalo](install/) desde Chrome o Edge, con el FM-1 conectado por USB.
- **Carga tus sonidos del D-50** con el editor de Fm1-D50: hasta entonces el FM-1 muestra «No sounds yet».
- [Haz una copia](backup/) de lo que el FM-1 tiene guardado antes de instalar.
- [Descarga {{PKG}}](firmware/{{PKG}}) para usar el instalador de línea de comandos: `python3 tools/fm1_install.py {{PKG}}`.

**Ábrelos:** [Editor Lite](https://fm1-d50-lite.pages.dev) (gratis) · [Editor Pro](https://fm1-d50-pro.pages.dev)

## Tus datos del D-50

Las muestras y los patches del D-50 son de Roland, por eso no están en esta página. Cárgalos con el editor de
Fm1-D50 (basta con Lite, que es gratuito): elige los volcados de las ROMs de tu propio D-50 y un banco `.syx`, y escríbelos
en el FM-1 desde su pestaña FM-1. Todo se queda en tu ordenador; no se sube nada a internet. Actualizar el firmware no los
borra. Si ya tienes un archivo `.fdat`, la [página de instalación](install/) también puede escribirlo. La versión {{VERSION}} solo lee archivos de datos con la marca FDAT: los hechos para fm1-d50 0.95 (FMD5)
hay que volver a crearlos con el editor.

## Novedades de la {{VERSION}}

- La vista del FM-1 con un estilo nuevo: el número del patch en una etiqueta, el modo de teclado, el nombre en grande y
  medidores LED de voces y CPU. Las vistas con el LCD del D-50 lo conservan y llevan los mismos medidores.
- Los mensajes, en una franja en la parte superior, con el color del LCD o una barra de nivel.
- El color del LCD se puede cambiar desde el editor de Fm1-D50.
- Un LCD plegado más alto, más fácil de leer.
- Una conversión de 32 a 44,1 kHz más limpia: plana hasta 12 kHz, con las imágenes por encima de 17 kHz a -47 dB o menos.
- Su propio nombre en la pantalla y por USB: Fm1-D50, de DspFreaks.

![La vista del patch](img/screen-patch.png "La vista del patch")
![El LCD del D-50, con los medidores LED debajo](img/screen-lcd.png "La vista con el LCD del D-50")
![Un mensaje: LCD AMBER, con el color](img/screen-message.png "Un mensaje")

## Créditos

Gracias a [mwedmark](https://github.com/mwedmark/fm1-d50) por sus avances para llevar el D-50 al FM-1, de los que parte Fm1-D50. El
sonido es del motor PicoFaceD5. El [código fuente](https://github.com/DspFreaks/Fm1-D50) está bajo la licencia GPL-3.0-only. Funciona sobre [fm1-base](https://github.com/tidelands/fm1-base), de Charles Vestal (MPL-2.0),
y felucca-bsp, que vienen de Felucca, de Leo Kuroshita, Hügelton Instruments. La tipografía es Barlow Semi Condensed
(SIL Open Font License 1.1).

Roland y D-50 son marcas de Roland Corporation. M-VAVE y FM-1 son marcas de sus dueños. Fm1-D50 no está afiliado a Roland
ni a M-VAVE.
