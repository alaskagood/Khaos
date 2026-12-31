<div align="center">

<img src="Orbe-alien.png" width="88" alt="Khaos">

# Khaos

**A free experimental Windows browser built with [Blood](https://github.com/anomalyco/blood)**

[Windows x64 installer · 6.39 MB](https://github.com/alaskagood/Khaos/releases/latest/download/Khaos-Setup-x64.exe)　·　[Portable ZIP · 7.80 MB](https://github.com/alaskagood/Khaos/releases/latest/download/Khaos-portatil.zip)　·　[SHA-256](https://github.com/alaskagood/Khaos/releases/latest/download/SHA256SUMS.txt)

</div>

## Demo

![Khaos searches for the Orion Nebula, opens Wikipedia, shows its privacy controls and switches tabs](docs/Khaos.webp)

*17 seconds of Khaos on Windows. Recorded in a diagnostic build with scripted navigation. Camera movements and cuts were added in Blender. Network waits have been shortened.*

## Get started

Pick **English** or **Español** in the installer. For the portable version, extract the entire archive and open **Khaos.exe**. The browser interface is in Spanish. You need [Microsoft WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/). Both packages are unsigned.

- **Search** with [Brave Search](https://search.brave.com/) from the center field or press **Ctrl + L**. Paste a URL to visit it directly. Pages open with their own layout, images, JavaScript and video.
- **Check the shield** to see blocked requests on a page. The filter runs locally. It can miss ads embedded in videos and may interfere with some sites.
- **Open Ventana Tor** for an independent window. Wait for the route check before navigating. The regular window connects directly. Extensions are optional and available only in the regular window's persistent profile.

[User guide](GUIA.md) · [Build instructions](docs/Compilar.md) · [Release history](https://github.com/alaskagood/Khaos/releases)

## Inside Khaos 0.12

Blood 0.0.26 compiles the desktop interface, tab management, URL handling, domain index and request filtering to native Windows code. Khaos uses WebView2 for the interactive web, a small [JavaScript and CSS filter](orbe/filtro.blood) for page elements, and the bundled Tor client for the optional network route.

The [experimental renderer](orbe/html.blood) in Blood handles UTF-8 HTML, [basic CSS](orbe/estilos.blood), links, [line wrapping and section navigation](orbe/lectura.blood). It uses WinHTTP and Windows drawing APIs. Try it from the book button or compile the separate `blood` target. It lacks a JavaScript engine, multimedia support, full CSS and Tor. The installer opens the graphical version.

## Performance

![Khaos 0.11 and 0.12 measured on the same Windows desktop](docs/Rendimiento.svg)

The median private memory of the **start page** fell from 37.11 MB to 24.81 MB. The app now builds the domain index just before the first web view, or when you inspect protection. That moves some startup work to the first visit. These numbers exclude web content and Tor. [Method and raw measurements](docs/Mediciones.md).

Khaos requests a [lower memory target](https://learn.microsoft.com/en-us/microsoft-edge/webview2/reference/win32/icorewebview2_19) for hidden web views and restores the normal target on return. While a web page fills the window, the app keeps a drawing surface for the toolbar instead of duplicating the page area. Computers with at most 4 GiB of RAM or two logical processors use a static wallpaper. A thin activity line replaces the full-page loading animation.

## Design references and privacy

![Brave's filtering inspired Khaos. The Tor Project provides the optional network client.](docs/Referencias.png)

Khaos is independent. [Brave](https://brave.com/) inspired the blocking controls. The separate network window uses [Tor](https://www.torproject.org/). The logos identify these projects and do not imply endorsement.

The route check confirms a connection at one point in time. Fingerprinting, account logins and other identifiers remain risks. This experimental browser lacks the full protections of Tor Browser. Read the [Tor Project guidance](https://support.torproject.org/tor-browser/security/using-tor-with-other-browsers/) before depending on anonymity.

## Distribution

Khaos is free for personal and professional use. Updates are manual. See the [licenses](licencias/) and [asset credits](licencias/Identidad.md).

- [WebView2Loader.dll x64](https://www.nuget.org/packages/Microsoft.Web.WebView2/1.0.4402.50), Microsoft 1.0.4402.50. SHA-256 `AAB9CEDC175F7C4173A864E4D8B5708CCDE7A2BD5FD07EA7365E85944E6AAFF3`.
- [Tor Expert Bundle 16.0.4 x64](https://dist.torproject.org/torbrowser/16.0.4/tor-expert-bundle-windows-x86_64-16.0.4.tar.gz), Tor 0.4.9.18. The original bundle signature was checked using the [project key](https://support.torproject.org/tor-browser/getting-started/verifying-tor-browser/). SHA-256 of red/tor.exe is `67A4E82AF0FF88E04D0CDA06D185CE9F140001F182D485295F6E0442925ABF43`.
- [HaGeZi Multi PRO](https://raw.githubusercontent.com/hagezi/dns-blocklists/main/wildcard/pro-onlydomains.txt), 241,909 domains, version 2026.1229.1503.17, unchanged under GPLv3. Replace dominios.txt with an updated list in the same format and restart.
