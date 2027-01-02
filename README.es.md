# Fm1-D50, por DspFreaks

[English](README.md) · **Español**

**Convierte el M-VAVE FM-1 en un Roland D-50**, el sintetizador LA de 1987. Toca los sonidos del propio D-50, con sus parciales, ondas PCM y
efectos, desde las teclas del FM-1 o por MIDI.

**[Instálalo](https://dspfreaks.github.io/Fm1-D50/)** · [Editor Lite](https://fm1-d50-lite.pages.dev) (gratis) · [Editor Pro](https://fm1-d50-pro.pages.dev) · [Manual](docs/MANUAL.md) (en inglés) · [Versiones](https://github.com/DspFreaks/Fm1-D50/releases) · [Avisar de un fallo](https://github.com/DspFreaks/Fm1-D50/issues)

<img src="docs/img/screen.png" width="240" height="240" alt="Fantasia en el FM-1: el número, el nombre y los medidores LED"> <img src="docs/img/card.webp" width="240" height="240" alt="Fm1-D50, sintetizador lineal: las teclas del D-50 hasta el horizonte">

## Qué hace

- **El sonido:** 16 voces a los 32 kHz del D-50, en estéreo, con su chorus, EQ y reverb.
- **Todos los modos de teclado:** Whole, Dual, Split, Separate y sus variantes Solo, y Chase Play.
- **Hasta seis bancos,** 384 sonidos. El banco 1 se puede cambiar por SysEx y se queda en el FM-1.
- **Al tocar:** velocidad y aftertouch con las teclas del FM-1; bender, modulación, portamento y pedal por MIDI.
- **El LCD del D-50,** en dos tamaños y tres colores, o una vista del sonido con medidores LED.
- **SysEx:** los editores y librerías del D-50 pueden leer y enviar sonidos.

![El LCD del D-50 en el FM-1](docs/img/lcd_true_green.png)

Las pantallas, los mandos y las tablas de MIDI y SysEx están en el [manual](docs/MANUAL.md) (en inglés).

## Para empezar

Necesitas un M-VAVE FM-1, un cable USB directo al ordenador, y Chrome o Edge.

1. **Instala el firmware** desde la [página de instalación](https://dspfreaks.github.io/Fm1-D50/install/). El FM-1 dirá `No sounds yet` (todavía no hay sonidos).
2. **Carga tus sonidos del D-50,** hechos con los volcados de las ROM de tu propio D-50 y un banco `.syx`. Los escribe en el FM-1 cualquiera de
   [los dos editores](#los-dos-editores-lite-y-pro). El FM-1 empieza con el primer banco que cargues. Desde entonces su banco 1 es tuyo: lo que
   guardes ahí se queda al apagarlo, al actualizar el firmware y al escribir datos nuevos.

[INSTALL.md](INSTALL.md) (en inglés) tiene los pasos, cómo hacer a mano el archivo de datos y qué hacer si algo falla.

Lo instalas por tu cuenta y riesgo. La página de instalación puede devolver el firmware de M-VAVE.

## Los dos editores: Lite y Pro

<!-- editor addresses: editor-d50/set_urls.py -->
**Ábrelos:** [Editor Lite](https://fm1-d50-lite.pages.dev) (gratis) · [Editor Pro](https://fm1-d50-pro.pages.dev)
<!-- /editor addresses -->

Los dos funcionan en Chrome o Edge, se conectan al FM-1 por USB y empiezan en inglés, con el español como opción. **Lite es gratis**: pone tus
sonidos en el FM-1 y los toca. **Pro es el editor completo**: además cambia los sonidos, los organiza y los lleva al escenario.

El firmware y Editor Lite son gratis y siempre lo serán. También lo es tocar tus propios sonidos
`.syx`. Solo son de pago Editor Pro y los packs de sonidos, y ambos son opcionales: cómpralos solo si crees que te valen la pena.

| | **Lite** | **Pro** |
| --- | :---: | :---: |
| **Precio** | Gratis | Con licencia |
| Empezar sin las ROM, si el FM-1 ya suena como un D-50 | ✅ | ✅ |
| Instalarlo en el ordenador y usarlo sin internet | ✅ | ✅ |
| Copia de seguridad en un archivo, para formatear o cambiar de equipo | ✅ | ✅ |
| **Tus sonidos** | | |
| Cargar las ROM de tu propio D-50 y bancos `.syx` | ✅ | ✅ |
| Librerías abiertas a la vez | Hasta 3 | Las que quieras |
| Archivos con varios bancos | Hasta 3 librerías | ✅ |
| Carpetas enteras | – | ✅ |
| Buscar por nombre | ✅ | ✅ |
| Filtrar por categoría, favoritos, usados hace poco | – | ✅ |
| Selecciones propias, para una canción o un concierto | – | ✅ |
| Encontrar duplicados, aunque tengan otro nombre | – | ✅ |
| Packs de sonidos (`.synthbundle`) | – | ✅ |
| **Tocar** | | |
| Pulsar un sonido y oírlo en el FM-1 | ✅ | ✅ |
| Teclado en pantalla y con el del ordenador | ✅ | ✅ |
| Sigue los mandos SELECT y PRESETS del FM-1 | ✅ | ✅ |
| Teclado MIDI conectado al ordenador | ✅ | ✅ |
| Bender, modulación, aftertouch y joystick en pantalla | ✅ | ✅ |
| Vista en vivo, a pantalla completa y con botones grandes | – | ✅ |
| **Editar** | | |
| Todos los parámetros del D-50, y se oyen al moverlos | – | ✅ |
| Deshacer y rehacer, y A/B con el original | – | ✅ |
| Copiar e intercambiar tonos y parciales | – | ✅ |
| Guardar en tus librerías y exportar `.syx` | – | ✅ |
| **La memoria del FM-1** | | |
| Escribir los datos del D-50 en el FM-1 | 1 banco | Hasta 6 bancos |
| Reemplazar un banco 1 antiguo, comprobando que llegan todos los sonidos | ✅ | ✅ |
| Leer los bancos del FM-1 y guardarlos como librerías | – | ✅ |
| Guardar sonidos sueltos, una selección o una librería en el banco 1 del FM-1 | – | ✅ |
| Guardar una copia de los sonidos que se reemplazan en el banco 1 | – | ✅ |
| Descargar los datos en un archivo `.fdat` | – | ✅ |

**Pro sin licencia** hace lo mismo que Lite, y además abre y toca packs de sonidos.

### Lite: cargar y tocar

Hasta tres librerías de 64 sonidos, el LCD del D-50 arriba y un teclado abajo. Pulsas un nombre y suena en el FM-1.

![Editor Lite: una librería de 64 sonidos, el LCD y el teclado](docs/img/editors/lite-library.png)

Escribe en el FM-1 el sonido de tus ROM y un banco: es todo lo que necesita para tocar por su cuenta. Si el FM-1 aún tiene otros sonidos
guardados en su banco 1, Lite avisa y ofrece reemplazarlos.

![Editor Lite, pestaña FM-1: un banco para escribir](docs/img/editors/lite-fm1.png)

### Pro: lo que añade

**Todas tus librerías juntas.** Categorías, favoritos, selecciones y duplicados, y a la derecha los datos y las acciones del sonido elegido.

![Editor Pro: varias librerías, categorías, favoritos y las acciones del sonido elegido](docs/img/editors/pro-library.png)

**El editor de sonidos.** Todos los parámetros del patch, de sus dos tonos y de sus parciales. Cada cambio suena al momento en el FM-1, y A/B lo
compara con el original. Abajo, el teclado con bender, aftertouch y joystick.

![Editor Pro: el tono Upper con su envolvente y sus LFO, y los mandos para tocar](docs/img/editors/pro-editor.png)

**Los bancos del FM-1.** Lee lo que hay en el FM-1, guarda sonidos sueltos en el banco 1, y elige y ordena hasta seis bancos.

![Editor Pro, pestaña FM-1: los 64 sonidos del banco 1 y los bancos de datos](docs/img/editors/pro-fm1.png)

**De tus sonidos al escenario.** Marca con la estrella los que vas a tocar, pulsa **Crear la lista del concierto**, ordénalos y pulsa **Enviar al
banco 1…**. Pro guarda antes una copia de los sonidos que reemplaza, comprueba que llegan todos y reenvía los que se pierdan. La lista se guarda
sola, y bajo su nombre dice si el FM-1 la tiene tal cual o si la has cambiado desde entonces.

![Editor Pro: la lista de un concierto, con 8 sonidos, que el FM-1 tiene tal cual](docs/img/editors/pro-show.png)

**Vista en vivo.** Los sonidos del banco del FM-1, en botones hechos para el dedo. El FM-1 cambia al tocar, y el sonido que suena se pone verde.
Se quedan en el FM-1 al apagarlo, así que también se puede tocar sin el ordenador.

![Editor Pro, vista en vivo: 64 botones grandes, con Fantasia elegida](docs/img/editors/pro-live.png)

Los editores son programas aparte y su código no está en este repositorio.

## Aquí no hay datos de Roland

Las ondas y los sonidos del D-50 son de Roland. No están en este repositorio, ni en el firmware, ni en la página de instalación: pones los tuyos.
Un paquete hecho con los datos dentro es solo para tu uso.

## Compilarlo

En Linux o WSL, `tools/dspfreaks/build.sh` deja el firmware y la página de instalación en `dist/`. Las [versiones publicadas](https://github.com/DspFreaks/Fm1-D50/releases)
las compila GitHub igual, desde este código, con [release.yml](.github/workflows/release.yml). Cómo está hecho por dentro lo cuenta
[FM1-BASE.md](FM1-BASE.md) (en inglés). ¿Has encontrado un fallo? Abre un [issue](https://github.com/DspFreaks/Fm1-D50/issues).

## Licencia

El firmware en conjunto es **GPL-3.0-only** ([LICENSE](LICENSE)). El motor, [PicoFaceD5](https://github.com/Michi71/PicoVintageSynthCollection), es
GPL-3.0 y se usa con el [acuerdo](https://github.com/Michi71/PicoVintageSynthCollection/issues/194) de su autor. La plataforma,
[fm1-base](https://github.com/tidelands/fm1-base) con felucca-bsp, es MPL-2.0. El detalle está en el [README en inglés](README.md#licence), y el origen y los cambios, en [NOTICE](NOTICE).

Roland y D-50 son marcas de Roland Corporation. M-VAVE y FM-1 son marcas de sus dueños. Fm1-D50 no tiene relación con ellos.

## Gracias

A [mwedmark](https://github.com/mwedmark) por los avances al llevar el D-50 al FM-1: este firmware es una versión modificada del proyecto, [fm1-d50](https://github.com/mwedmark/fm1-d50).

A Michi71 por el motor PicoFaceD5, y a Charles Vestal y Leo Kuroshita por la plataforma.

También Agradezco a Mauricio Diaz por ser la leyenda e inspiración en el D50 https://www.youtube.com/watch?v=80Mkj6xEb_k
