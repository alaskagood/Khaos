# Identidad y recursos de Khaos

El alien de Khaos aparece en la portada y en la ventana. El icono con la luna creciente se reserva para el acceso directo de escritorio. La [marca de Brave](https://brave.com/brave-branding-assets/) y el [logotipo de Tor](https://styleguide.torproject.org/brand-assets/) identifican las referencias de diseño en el repositorio. Khaos es un proyecto independiente.

## Tipografía

- [Chakra Petch Bold](https://fonts.google.com/specimen/Chakra+Petch) se usa para el nombre y el reloj. [Fuente original](https://github.com/google/fonts/tree/main/ofl/chakrapetch) y [licencia OFL](chakrapetch-OFL.txt).
- [Lato Regular y Bold](https://fonts.google.com/specimen/Lato) se usan en los controles y textos. [Fuente original](https://github.com/google/fonts/tree/main/ofl/lato) y [licencia OFL](lato-OFL.txt).

Las fuentes están dentro del ejecutable y se cargan en memoria para el proceso de Khaos. Los símbolos nativos de la barra usan Segoe Fluent Icons de Windows.

## Iconos de sitios

Las marcas y los logotipos corresponden a sus respectivos titulares. Se usan para identificar los destinos y los controles asociados. Su inclusión no implica patrocinio. Estas son las fuentes de los archivos usados en la portada y la barra.

- [YouTube](https://www.youtube.com/s/desktop/10f48ce7/img/favicon_144x144.png)
- [Google](https://www.google.com/images/branding/googleg/1x/googleg_standard_color_128dp.png)
- [Wikipedia](https://www.wikipedia.org/static/apple-touch/wikipedia.png)
- [GitHub](https://github.githubassets.com/assets/GitHub-Mark-ea2971cee799.png)
- [Reddit](https://www.redditstatic.com/shreddit/assets/favicon/64x64.png)
- [Spotify](https://open.spotifycdn.com/cdn/images/icons/Spotify_MWP_192.ebf939fd.png)
- [DuckDuckGo](https://duckduckgo.com/static-assets/favicons/DDG-icon_256x256.png)
- [Tor Project](https://www.torproject.org/static/images/favicon/favicon.ico) y [logotipo de Tor](https://www.torproject.org/static/images/tor-logo@2x.png?h=244cd4ae)

La portada usa copias locales de estos recursos. Al abrir un sitio, la pestaña obtiene su icono del motor mediante [ICoreWebView2_15](https://learn.microsoft.com/en-us/microsoft-edge/webview2/reference/win32/icorewebview2_15). Si no hay icono disponible, se muestra el símbolo de web. El icono que proporciona una página no verifica la autenticidad del sitio.
