# Build Khaos for Windows x64

Use Ubuntu in WSL with Blood 0.0.26 on PATH, Clang and LLD 21, libc6-dev, gcc-mingw-w64-x86-64-posix and NSIS 3.10. Run these commands from a fresh checkout. First prepare the source pixels in Windows PowerShell.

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

In WSL, generate the embedded emblems and build the browser. The script works on a temporary package copy, runs the checks, lint and uncached tests, emits Windows LLVM IR and uses link-time optimization. It maps the runtime's fallback symbols and stack probe to the Windows toolchain. The source images and fonts are embedded as resources.

```bash
blood run marca.blood
bash docs/build.sh full
```

To build the standalone **static document experiment**, use `bash docs/build.sh blood`. It produces Khaos-Blood.exe without initializing WebView2, Tor, the domain list or extension profiles. It supports direct HTTPS only and uses DuckDuckGo Lite. The build substitutes a constant in the temporary package and the linker discards unreachable code. Keep this executable separate from the graphical browser.

## Package

1. In Windows PowerShell run `./instalador/Preparar.ps1`. It creates dist/windows-x64-012, checks file hashes and writes Khaos-portatil.zip. Start with a clean output directory.
2. In WSL run `makensis instalador/Khaos.nsi` to generate Khaos-Setup-x64.exe. The installer runs per user and leaves the default browser unchanged. Install WebView2 Runtime separately if needed.
3. Test installation and removal on a separate Windows account. Check the runtime, Tor signature, external licenses and hashes before distribution. The current builds are unsigned.

To regenerate the optional background art, run `blood run paisaje.blood` in WSL and use FFmpeg in PowerShell before compiling.

```powershell
foreach($name in 'Horizonte','Umbral'){
    ffmpeg -y -i "$name.bmp" -pix_fmt yuvj444p -q:v 2 -frames:v 1 "$name.jpg"
}
```
