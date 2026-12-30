# Compilar Khaos desde el código fuente

Se usa Ubuntu WSL con Blood 0.0.26, Clang, LLD, libc6-dev y gcc-mingw-w64-x86-64-posix. Desde la raíz del repositorio, prepara primero los píxeles del PNG en PowerShell.

```powershell
Add-Type -AssemblyName System.Drawing
$im = [System.Drawing.Bitmap]::FromFile("$pwd\Orbe-alien.png")
$area = [System.Drawing.Rectangle]::new(0,0,$im.Width,$im.Height)
$bits = $im.LockBits($area,[System.Drawing.Imaging.ImageLockMode]::ReadOnly,[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$bytes = [byte[]]::new($bits.Stride*$im.Height)
[Runtime.InteropServices.Marshal]::Copy($bits.Scan0,$bytes,0,$bytes.Length)
$im.UnlockBits($bits)
$out = [System.IO.BinaryWriter]::new([System.IO.File]::Create("$pwd\Fuente.bgra"))
$out.Write([int]$im.Width)
$out.Write([int]$im.Height)
$out.Write($bytes)
$out.Dispose()
$im.Dispose()
```

En Ubuntu WSL, desde la raíz del proyecto, coloca Blood 0.0.26 en el PATH y ejecuta lo siguiente. La compilación utiliza las imágenes JPEG incluidas en el repositorio.

```bash
set -eu
(cd orbe && blood check && blood lint && BLOOD_NO_VERDICT_CACHE=1 blood test)
blood run marca.blood
set -eu
cd orbe
temp=$(mktemp -d)
export BLOOD_CPU=generic
blood build orbe.main --emit-ir --target x86_64-pc-windows-msvc -o "$temp/ir"
out="$PWD/../Khaos.exe"
printf '1 ICON "%s/../Orbe.ico"\n2 RCDATA "%s/../Horizonte.jpg"\n3 RCDATA "%s/../Emblema.bgra"\n4 RCDATA "%s/../Umbral.jpg"\n5 ICON "%s/../Orbe-Tor.ico"\n6 RCDATA "%s/../EmblemaTor.bgra"\n10 RCDATA "%s/../marcas/YouTube.png"\n11 RCDATA "%s/../marcas/Google.png"\n12 RCDATA "%s/../marcas/Wikipedia.png"\n13 RCDATA "%s/../marcas/GitHub.png"\n14 RCDATA "%s/../marcas/Reddit.png"\n15 RCDATA "%s/../marcas/Spotify.png"\n16 RCDATA "%s/../marcas/DuckDuckGo.png"\n17 RCDATA "%s/../marcas/Tor.png"\n18 RCDATA "%s/../marcas/Tor-wordmark.png"\n20 RCDATA "%s/../tipografias/ChakraPetch-Bold.ttf"\n21 RCDATA "%s/../tipografias/Lato-Regular.ttf"\n22 RCDATA "%s/../tipografias/Lato-Bold.ttf"\n' "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" | x86_64-w64-mingw32-windres -J rc -O coff -o "$temp/ir/orbe_icon.o"
cd "$temp/ir"
ls *.ll | xargs -P8 -n1 clang --target=x86_64-pc-windows-msvc -Wno-override-module -ffp-contract=off -c -O2
for f in *.o; do x86_64-w64-mingw32-objcopy --remove-section=.drectve --redefine-sym __chkstk=___chkstk_ms --redefine-sym blood_restore_abnormal_exit=__blood_default_blood_restore_abnormal_exit --redefine-sym blood_restore_abnormal_exit_async=__blood_default_blood_restore_abnormal_exit_async "$f"; done; x86_64-w64-mingw32-gcc *.o -o "$out" -Wl,--stack,8388608 -lws2_32 -lbcrypt -lsynchronization -lucrt -luser32 -lgdi32 -lgdiplus -lshlwapi -lwinhttp -ldwmapi -lole32 -mwindows -s
```

Para regenerar los dos fondos opcionales, ejecuta `blood run paisaje.blood` antes de compilar. En Windows usa FFmpeg para codificarlos como en la compilación publicada.

```powershell
foreach($name in 'Horizonte','Umbral'){
    ffmpeg -y -i "$name.bmp" -pix_fmt yuvj444p -q:v 2 -frames:v 1 "$name.jpg"
}
```

## Empaquetado de Windows

1. En PowerShell, desde la raíz, ejecuta `./instalador/Preparar.ps1` en un directorio de compilación limpio. Verifica los archivos y crea `dist/windows-x64` y el ZIP.
2. En WSL con NSIS 3.10 instalado, ejecuta `makensis instalador/Khaos.nsi`. Genera `Khaos-Setup-x64.exe` para la cuenta actual. El instalador no instala WebView2 ni modifica el navegador predeterminado.
3. Verifica la instalación y la desinstalación en un perfil de prueba. Verifica la procedencia, las versiones y las licencias de los componentes externos antes de redistribuir. Los ejecutables de Khaos y su instalador se distribuyen sin firma de editor.
