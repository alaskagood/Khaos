<div align="center">

<img src="Orbe-alien.png" width="96" alt="Alien de Khaos">

# Khaos

**Un navegador para Windows creado con el nuevo lenguaje [Blood](https://github.com/anomalyco/blood)**

[Descargar instalador · 6,50 MB](https://github.com/alaskagood/Khaos/releases/latest/download/Khaos-Setup-x64.exe)　·　[ZIP portátil · 7,98 MB](https://github.com/alaskagood/Khaos/releases/latest/download/Khaos-portatil.zip)　·　[Ver demo · 22 s](https://github.com/alaskagood/Khaos/releases/latest/download/Khaos-demo.mp4)

Windows x64　/　Gratis　/　Versión experimental 0.11

[![Khaos en Windows, captura de la portada](Portada.png)](https://github.com/alaskagood/Khaos/releases/latest/download/Khaos-demo.mp4)

</div>

Khaos combina un filtro local de anuncios y rastreadores con una ventana opcional que enruta la navegación por Tor. La interfaz se dibuja en Windows con código escrito en **Blood 0.0.26**. El navegador usa WebView2 para mostrar sitios interactivos y video e incluye el cliente Tor.

## Primeros pasos

1. Descarga el instalador o extrae todo el ZIP y abre `Khaos.exe`. Necesitas [Microsoft WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/). El programa y el instalador carecen de firma de editor. Consulta las [sumas SHA-256](https://github.com/alaskagood/Khaos/releases/latest/download/SHA256SUMS.txt) para comprobar la descarga.
2. Escribe en el buscador central o pulsa **Ctrl + L** para pegar una dirección. El escudo muestra solicitudes de red bloqueadas por pestaña. Las reglas pueden afectar algunos sitios y no eliminan todos los anuncios.
3. Para usar Tor, pulsa **Ventana Tor**. Espera a que indique **Tor verificado**. Las extensiones locales solo se pueden activar en el perfil opcional de la ventana principal, que conserva datos entre sesiones.

[Guía de uso](GUIA.md) · [Pantalla Tor](Tor.png) · [Panel de privacidad](Escudo.png) · [Compilar e instalar](docs/Compilar.md)

## Por qué Blood

La ventana, el dibujo, las pestañas, la coordinación con el motor web y el índice de dominios se implementan en Blood y se compilan a código nativo para Windows x64. Estas decisiones reducen memoria y tamaño en esta versión.

| Componente | Cambio aplicado |
| --- | --- |
| [Filtro](orbe/motor.blood) | Un índice de 2 MiB guarda desplazamientos y longitudes sobre una única lista de 241 909 dominios. Al colisionar se compara el nombre completo. |
| [Portada](orbe/inicio.blood) | Los dos fondos de 2560 × 1440 se empaquetan comprimidos. Solo se decodifica el del modo activo. |
| [Ventana](orbe/main.blood) | Al pasar a una página web se libera la superficie del fondo. El dibujo de la portada animada se pausa al minimizar o perder el foco. |
| [Actividad](orbe/movimiento.blood) | Las animaciones de carga actualizan la barra y el área del indicador sin mover el motor en cada cuadro. |
| [Ruta Tor](orbe/tor.blood) | Se admiten hasta dos reintentos por errores transitorios del verificador en la misma ruta. Una respuesta negativa mantiene la navegación bloqueada. |

## Qué cambió frente a Khaos 0.10

![Gráfica de rendimiento con las medianas por versión](docs/Rendimiento.svg)

El ejecutable se redujo de **26,85 a 5,15 MB**. La distribución completa ocupa **21,33 MB** antes de instalar, sin contar el runtime compartido de WebView2 ni los datos locales. El ZIP pasó de 16,20 a 7,98 MB.

Se alternaron ambas compilaciones en el mismo equipo, con siete aperturas por versión después del calentamiento. Se midió la ventana de inicio sin abrir webs. El tiempo de CPU varía entre pasadas. Ambas versiones usan Blood, por lo que los resultados miden cambios en Khaos y no permiten atribuirlos al lenguaje ni extrapolarlos a Brave o Tor Browser.

[Metodología](docs/Mediciones.md) · [Datos de las 14 ejecuciones](docs/mediciones.csv) · [Script de medición](docs/Medir.ps1)

## Dos referencias, un proyecto independiente

![Brave inspira el bloqueo de anuncios y el cliente Tor aporta la ruta opcional de Khaos](docs/Referencias.png)

La experiencia de bloqueo de [Brave](https://brave.com/) inspiró el filtro de Khaos. El modo violeta utiliza el [cliente del Proyecto Tor](https://www.torproject.org/). Khaos desarrolla su propia interfaz y reglas. No incorpora el motor de Brave ni todas las protecciones de Tor Browser. Las marcas pertenecen a sus titulares y no implican patrocinio.

**Privacidad.** En la ventana principal la conexión es directa. Una verificación positiva comprueba la ruta al inicio de la sesión Tor. La huella del dispositivo, tus cuentas y otras vías de identificación siguen siendo riesgos. Para actividades que exigen anonimato, sigue las [recomendaciones del Proyecto Tor](https://support.torproject.org/tor-browser/security/using-tor-with-other-browsers/).

## Pruebas de la versión 0.11

- 40 pruebas de Blood aprobadas sin caché, comprobación de tipos y análisis estático sin avisos.
- Cinco inicios independientes del cliente Tor con cinco verificaciones positivas. La muestra no garantiza disponibilidad futura.
- Carga, cancelación y reintento de una página. En YouTube se comprobó la pantalla completa a 2560 × 1600 y la salida con Esc.
- Instalación por usuario, apertura, desinstalación y comparación de los 20 archivos del paquete portátil.

## Componentes y condiciones de uso

Khaos se ofrece gratuitamente para uso personal y profesional. Los avisos de terceros están en [licencias](licencias/) y los recursos gráficos se documentan en [Identidad](licencias/Identidad.md). La interfaz y la lógica de control usan Blood. WebView2 ejecuta también las reglas de JavaScript y CSS incluidas en el [filtro](orbe/filtro.blood). El instalador se prepara con NSIS.

- [WebView2Loader.dll x64](https://www.nuget.org/packages/Microsoft.Web.WebView2/1.0.4402.50) de Microsoft 1.0.4402.50. SHA-256 `AAB9CEDC175F7C4173A864E4D8B5708CCDE7A2BD5FD07EA7365E85944E6AAFF3`.
- [Tor Expert Bundle 16.0.4 x64](https://dist.torproject.org/torbrowser/16.0.4/tor-expert-bundle-windows-x86_64-16.0.4.tar.gz). Se verificó la firma separada del archivo con la [clave del proyecto](https://support.torproject.org/tor-browser/getting-started/verifying-tor-browser/). El SHA-256 de red/tor.exe, Tor 0.4.9.18, es `67A4E82AF0FF88E04D0CDA06D185CE9F140001F182D485295F6E0442925ABF43`.
- [HaGeZi Multi PRO](https://raw.githubusercontent.com/hagezi/dns-blocklists/main/wildcard/pro-onlydomains.txt) con 241 909 entradas, versión 2026.1229.1503.17. Lista sin cambios, GPLv3. Para renovar el filtro sustituye dominios.txt por la lista del mismo formato y reinicia Khaos.

Las actualizaciones de Khaos, de la lista y del cliente Tor son manuales. Consulta [Releases](https://github.com/alaskagood/Khaos/releases) para obtener cada entrega.
