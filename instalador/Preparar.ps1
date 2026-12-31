$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
$dest = Join-Path $PWD 'dist/windows-x64-012'
if (Test-Path $dest) { throw "La carpeta de salida ya existe. Utiliza una carpeta de compilación limpia." }
$files = @('Khaos.exe','WebView2Loader.dll','dominios.txt','Orbe-Luna.ico','red/tor.exe','licencias/HaGeZi.txt','licencias/Identidad.md','licencias/LICENSE','licencias/THIRD-PARTY-NOTICES.md','licencias/UNICODE-LICENSE.txt','licencias/WebView2.txt','licencias/chakrapetch-OFL.txt','licencias/lato-OFL.txt','licencias/tor/conjure.txt','licencias/tor/libevent.txt','licencias/tor/lyrebird.txt','licencias/tor/openssl.txt','licencias/tor/tor.txt','licencias/tor/zlib.txt','GUIA.md')
foreach ($file in $files) {
    $to = Join-Path $dest $file
    New-Item -ItemType Directory -Force -Path (Split-Path $to) | Out-Null
    Copy-Item -LiteralPath $file -Destination $to
    if ((Get-FileHash $file).Hash -ne (Get-FileHash $to).Hash){throw $file}
}
Compress-Archive -Path "$dest/*" -DestinationPath "Khaos-portatil.zip" -CompressionLevel Optimal
