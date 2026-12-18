# Beatstar · Proyectos FPGA en VHDL y Vitis HLS

Trabajo de laboratorio sobre FPGA con la placa **Digilent Nexys 4 DDR** (Artix-7), desde un controlador de display de siete segmentos hasta **Beatstar**, un juego de ritmo con salida **VGA**, pasando por sistemas con **MicroBlaze** y aceleradores generados con **Vitis HLS**.

Prácticas de laboratorio · Grado en Ingeniería en Tecnologías de la Telecomunicación · EITE, ULPGC.

## Beatstar

Juego de ritmo en el que las notas caen por las pistas de la pantalla. Todo el vídeo se genera en hardware:

- **Controlador VGA** de 1024×576 a 64 Hz (reloj de píxel de ~50 MHz, sincronismo horizontal negativo y vertical positivo).
- **Módulo `graphics`**: compone fondo, pistas y hasta cuatro notas con sprites almacenados en ROM (12 bits de color, 4 bits por canal).
- **Paquete `p_beat`** con los parámetros de temporización VGA y de geometría de las notas.

## Contenido

| Carpeta | Contenido |
|---|---|
| `pr1/` | Display de siete segmentos: conversión binario → BCD (`bin2bcd`), BCD → siete segmentos (`bcd2sseg`) y multiplexado (`sseg2disp`). Versión con IP HLS en `hls/` |
| `pr2/` | Generador de pulsos (`pulsegen`) y diseño superior `pr2hp` |
| `pr3/` | Controlador VGA (`vgacontroller`), módulo gráfico (`graphics`) y paquete de parámetros (`p_beat`), con banco de pruebas |
| `pr4/` | Proyectos de Vivado con integración AXI (`pr3hpAXI`, `beatstar_axi`) y restricciones de la Nexys 4 DDR |
| `pr5/` | Aplicaciones de Vitis |
| `pr6/` | Proyecto de Vivado |
| `pr7/` | Control del sistema con IPs de Vitis HLS (`pr7hp_enable`, `pr7hpAXI_control`) y aplicación `pr7_sw` |
| `ip_repo/` | IPs personalizadas empaquetadas para Vivado |
| `vitis/` | Espacio de trabajo de Vitis: aplicaciones `beatstar`, `beatstar_axi`, `beatstar_hls` y de prueba |

## Herramientas

VHDL · Vivado · Vitis (IDE) · Vitis HLS · MicroBlaze · AXI · Nexys 4 DDR

## Cómo abrirlo

1. Clona el repositorio.
2. En **Vivado**, crea un proyecto para la **Nexys 4 DDR** (Artix-7 `xc7a100tcsg324-1`) y añade las fuentes de la práctica que quieras (`src/`, `tb/`) y el archivo de restricciones `Nexys-4-DDR-Master.xdc`.
3. Para los sistemas con MicroBlaze, añade `ip_repo/` como repositorio de IP, genera el diseño de bloques y exporta el hardware (`.xsa`).
4. En **Vitis**, crea la plataforma a partir del `.xsa` e importa las aplicaciones de `vitis/` o `pr7/vitis/`.

> Los proyectos de Vivado y Vitis generados (`.runs`, `.cache`, `.sim`, `.gen`, `Debug/`, plataformas exportadas, bitstreams) no se incluyen: se regeneran con las herramientas. Tampoco se incluye la documentación de terceros (manual de referencia de la Nexys 4 DDR).

## Créditos

- Paquete `p_beat` y material de partida: asignatura de laboratorio de la EITE.
- Constraints: plantilla `Nexys-4-DDR-Master.xdc` de Digilent.

## Autor

Alejandro Bermúdez de León · [@0xaleberleon](https://github.com/0xaleberleon)
