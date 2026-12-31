# Khaos 0.12 for Windows x64

Use the installer in English or Spanish, or extract the complete portable ZIP and open **Khaos.exe**. Keep the DLL, domain list, licenses and red directory together. Khaos runs under your Windows account and keeps the default browser unchanged. The app interface is in Spanish. Both packages are unsigned.

## Search and navigation

- Type into the center box or press **Ctrl + L**. Regular searches go to [Brave Search](https://search.brave.com/). Pasting an HTTPS address takes you directly to the site. The compact address expands for editing. The copy button copies the full URL.
- The regular window uses [Microsoft WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/) for images, CSS, JavaScript and media. Sites choose how they respond to a dark color preference. Results, thumbnails and information panels vary by query and region.
- The book button on HTTPS pages opens the experimental Blood reader. It requests the document again over a direct connection, omitting scripts, media and external resources. Select the globe to return. A new address or search returns to the graphical engine. Reading mode is unavailable in Tor windows.
- **Ctrl + T** opens a tab, **Ctrl + W** closes it and **Ctrl + Tab** cycles through open tabs. Each window supports eight tabs. Use **Alt + Left** and **Alt + Right** to move through a tab’s history.
- **Ctrl + D** saves a temporary favorite, **Ctrl + B** opens favorites and **Ctrl + H** shows history. **Ctrl + F** finds text. **F1** opens the menu. Use **Ctrl + plus/minus** to zoom and **Ctrl + 0** to reset. **F5** retries a page. The stop button cancels a load.
- Drag an empty section of the tab strip to move the window. Double-click to maximize or restore. Site video fullscreen hides the browser controls. Press **Esc** to leave fullscreen.
- The palette button switches between the wallpaper and a plain background. Khaos respects reduced motion and uses a static background on machines with up to 4 GiB of RAM or two logical processors. The line below the toolbar indicates activity, not a percentage.

## Privacy and limits

Regular connections expose your IP address to sites. The default profile uses InPrivate mode. Windows, network services and downloads can retain data. History and favorites last until you close the window. The shield counts blocked network requests for the tab. Cosmetic hiding is separate. Blocking can break sites and cannot remove every video ad. Turning it off reloads the tab.

**Ventana Tor** opens a separate window without copying the current address. It uses the bundled Tor client and DuckDuckGo search. The window checks its route through [Tor Project](https://check.torproject.org/) before enabling navigation. It allows up to two retries on transient verification failures. A failed check leaves navigation blocked. Only that window accepts v3 onion destinations. Start it directly with `Khaos.exe --tor`. The client can retain technical data. Accounts, fingerprints and other signals can identify you. Review the [Tor Project guidance](https://support.torproject.org/tor-browser/security/using-tor-with-other-browsers/) before relying on this experimental integration.

**Extensiones** enables a separate persistent profile in the regular window. Only load unpacked extensions you trust. The profile can keep site data between sessions. Return to private mode to stop using it in new tabs. Existing tabs keep their original profile. Tor windows do not allow extensions.

## Updates

Download updates from [Releases](https://github.com/alaskagood/Khaos/releases). Close Khaos before installing. Uninstalling retains profile files in `%LOCALAPPDATA%\Orbe`. See [third-party notices](licencias/) and [asset credits](licencias/Identidad.md).
