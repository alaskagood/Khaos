# Khaos 0.11 para Windows x64

Puedes usar el instalador de Khaos para tu cuenta de Windows. Para la versión portátil, extrae todo el ZIP a una carpeta y abre **Khaos.exe**. Conserva WebView2Loader.dll, dominios.txt, red y licencias junto al programa. Para abrir directamente el modo Tor, ejecuta `"Khaos.exe" --tor`. Khaos es un proyecto experimental e independiente.

Se requiere [WebView2 Runtime de Microsoft](https://learn.microsoft.com/es-es/microsoft-edge/webview2/concepts/distribution), presente en el equipo de desarrollo. Se usa el motor web de Windows para sitios interactivos y video. El paquete incluye el cliente de red Tor. No requiere instalar otra aplicación de navegación ni extensiones. El ejecutable de Khaos no está firmado.

## Portada

Elige **Accesos** para abrir los sitios, **Favoritos** para consultar las páginas guardadas en esta sesión y **Pestañas** para saltar a otra página de la ventana. En ventanas pequeñas se muestran los accesos y se conservan los controles de la barra superior. El reloj usa la hora local. El escudo de la portada suma las solicitudes bloqueadas en las páginas abiertas. Pulsa el escudo de la barra de herramientas para consultar la pestaña actual.

Las marcas de inicio y las tipografías se cargan desde el propio ejecutable. Las pestañas consultan el icono que proporciona WebView2. Los [créditos](licencias/Identidad.md) identifican las fuentes y los sitios de origen.

## Cómo usarlo

- **Direcciones y búsqueda**. Haz clic en la barra superior o en el buscador central para escribir o pegar. Ctrl + L selecciona la dirección completa. La barra en reposo muestra el dominio y la primera parte de la ruta. Los puntos suspensivos indican que hay más texto. El botón de copiar usa la dirección de la página con sus parámetros.
- **Ventana**. Minimizar, maximizar, restaurar y cerrar están a la derecha de las pestañas. Arrastra la zona libre de la fila para mover la ventana o haz doble clic para maximizarla y restaurarla. Usa los bordes para ajustar el tamaño.
- **Zoom**. Abre el menú de tres líneas o pulsa F1. Usa − y + para ajustar el zoom y pulsa el porcentaje para restablecerlo. La franja inferior dejó de ocupar espacio. Las solicitudes bloqueadas se consultan en el escudo.
- **Apariencia**. En modo normal verás ondas rojas en movimiento. En modo Tor aparecen el rótulo TOR bajo Khaos, tonos violeta y partículas que recorren órbitas. El botón de la paleta alterna con un fondo liso. El movimiento del fondo respeta el ajuste de animaciones de Windows y se pausa cuando se abre una página, la ventana se minimiza o pierde el primer plano. El fondo indica el modo elegido. La verificación de la ruta se muestra por separado.
- **Escudo**. Cada pestaña empieza con el filtro activo. Pulsa el escudo para ver las solicitudes bloqueadas o pausar el filtro en esa pestaña y recargar la página. El contador indica solicitudes de red rechazadas, incluidas las de rastreo. Los elementos ocultos mediante CSS se contabilizan por separado en las pruebas y no se suman al contador.
- **Ventana Tor**. Se abre otra ventana del mismo Khaos sin enviar la URL actual. Khaos consulta automáticamente https://check.torproject.org/api/ip desde una vista privada de control. Solo habilita tus páginas cuando el verificador confirma la ruta. Si el verificador no responde, la ventana queda bloqueada. Puedes comprobar la ruta con **Verificar Tor**. Admite sitios .onion v3 y páginas HTTPS. Si escribes una dirección antes de terminar la conexión, la página espera. Ante una caída del proceso Tor se cierran las vistas web de esa ventana. Cierra la ventana Tor para salir del modo. El cliente termina cuando detecta el cierre.
- **Favoritos e historial**. Ctrl + D agrega un favorito temporal, Ctrl + B muestra la lista y Ctrl + H el historial de la pestaña. Ctrl + T crea una pestaña y Ctrl + W la cierra. El límite actual es de ocho. Ctrl + Tab cambia de pestaña. F1 abre los atajos.
- **Lectura**. En una página HTTPS de la ventana normal, el libro alterna entre el motor web y una lectura básica por WinHTTP sin scripts. El lector usa conexión directa y se desactiva en Tor. Ctrl + F busca texto en la página con el foco en el contenido web o en la vista de lectura.

## Extensiones solo en el navegador principal

1. Abre el menú y elige **Extensiones**. También puedes usar el botón de rompecabezas de la barra.
2. Pulsa **Usar perfil con extensiones**. El perfil que se activa conserva datos y cookies entre sesiones. El navegador vuelve a iniciar en modo InPrivate la siguiente vez.
3. Elige **Agregar desde carpeta**, selecciona la carpeta descomprimida que contiene `manifest.json` y confirma si confías en ella. La instalación puede permitir que la extensión lea o cambie el contenido de los sitios. Mantén la carpeta en su lugar.
4. Abre una pestaña nueva. Las páginas que ya estaban abiertas mantienen su perfil. Puedes desactivar, activar o quitar cada complemento desde este panel. Volver al perfil privado cambia el destino de las nuevas navegaciones, sin borrar el perfil persistente ni cerrar las pestañas que lo usaban.

El perfil de extensiones se guarda en `%LOCALAPPDATA%\Orbe\Extensiones`. La ventana Tor no muestra el panel y se crea sin las opciones de extensiones. No hay instalación directa desde tiendas ni desde archivos CRX o ZIP. WebView2 tiene limitaciones para extensiones que requieren botones propios o ventanas emergentes. Consulta la [documentación de Microsoft](https://learn.microsoft.com/en-us/microsoft-edge/webview2/reference/win32/icorewebview2profile7).

## Alcance de la protección

En modo normal, el sitio puede ver la IP de salida de la red. De forma predeterminada la vista web utiliza un perfil InPrivate y prevención de seguimiento estricta. Se deniegan solicitudes de permisos de sitios y protocolos externos. Algunas funciones como videollamadas pueden fallar. La lista local de dominios se complementa con reglas de rutas y estilos. En los dominios de YouTube, el filtro retira metadatos de anuncios del reproductor al inicio y en las respuestas de navegación. Si el reproductor indica que está mostrando un anuncio y ofrece el botón de salto, Khaos intenta pulsarlo. No adelanta el video principal ni cambia su velocidad. No existe garantía de eliminación de todos los anuncios, en particular los integrados en el video. El filtro puede afectar páginas legítimas.

En modo Tor, Khaos inicia su propio cliente en una dirección local y espera a que termine de conectarse. Configura un proxy SOCKS5 en un proceso de Khaos separado, desactiva QUIC y limita la resolución local y WebRTC mediante opciones de WebView2. Se limita el acceso a las interfaces de WebRTC en los documentos de la ventana Tor incluso con el filtro de anuncios en pausa. El indicador de verificación refleja una comprobación al iniciar la sesión y el estado del proceso local. Para volver a comprobar la ruta usa [el verificador oficial](https://check.torproject.org/). No se ha auditado todo el tráfico del sistema, del motor, de extensiones de protocolos o de actualizaciones. Las políticas empresariales pueden alterar opciones del motor.

**Esta integración no ofrece las garantías de Tor Browser.** El [Proyecto Tor](https://support.torproject.org/tor-browser/security/using-tor-with-other-browsers/) advierte del riesgo de identificación y de fugas al usar otros navegadores. El motor ejecuta JavaScript y no replica la uniformidad de huella ni el aislamiento por sitio de Tor Browser. No confíes en este prototipo para actividades que exijan anonimato. Tus cuentas, descargas y documentos externos pueden identificarte.

El historial y los favoritos de Khaos viven en memoria. Windows y WebView2 pueden conservar datos técnicos. En `%LOCALAPPDATA%\Orbe` se crean carpetas de motor, perfiles separados para ventanas Tor y TorState con estado y registros técnicos de conexión. El cierre de una sesión no borra todas esas carpetas. No se usan perfiles de otros navegadores.

## Acabado y movimiento

En la primera carga se ve el dominio y una animación alrededor del alien mientras se prepara la vista. La página entra al recibir el primer evento de contenido o de finalización del motor. Durante las navegaciones posteriores la página anterior puede seguir a la vista hasta que el motor la reemplace. La franja bajo la barra y el círculo de la pestaña indican actividad sin estimar un porcentaje. Pulsa la X situada entre Adelante e Inicio para detener la carga. Puedes reintentar con F5.

Ventana Tor abre directamente la ventana independiente. Ante un fallo de transporte al consultar el verificador, Khaos admite dos reintentos en la misma ruta. Un resultado negativo bloquea la navegación.

Se dibujan bordes suavizados mediante GDI+ en las coordenadas físicas de la pantalla. La apertura de la ventana, el cambio de pestañas y la entrada y salida de los paneles duran 360 ms y respetan la preferencia de animaciones de Windows. Prueba Ctrl + T, Ctrl + Tab y el botón de menú seguido de Esc. La línea de color sigue la pestaña activa y los accesos aparecen escalonados. El contenido de los sitios conserva el zoom que hayas elegido. La resolución del video también depende de la fuente y la calidad seleccionada dentro del sitio.

El icono del escritorio incorpora la luna. La portada usa el alien rojo en el modo principal y violeta en la ventana Tor. Comprueba la ruta con el estado de conexión.

## Descarga y uso

Khaos se ofrece gratuitamente para uso personal y profesional. Los componentes, listas, tipografías y marcas de terceros conservan sus propias condiciones. Los avisos se incluyen en licencias/. Para actualizar, consulta [las versiones publicadas](https://github.com/alaskagood/Khaos/releases). La desinstalación conserva los datos del perfil local en %LOCALAPPDATA%\Orbe.
