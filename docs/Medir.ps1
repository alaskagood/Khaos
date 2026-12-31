param([Parameter(Mandatory)][string]$Antes,[Parameter(Mandatory)][string]$Despues,[int]$Pares=7,[string]$Base="0.11",[string]$Target="0.12")
$ErrorActionPreference='Stop'
function Measure-KhaosHome([string]$File,[string]$Version,[int]$Round) {
    $exe=(Resolve-Path -LiteralPath $File).Path
    $psi=[Diagnostics.ProcessStartInfo]::new($exe)
    $psi.WorkingDirectory=[IO.Path]::GetDirectoryName($exe)
    $psi.UseShellExecute=$false
    $clock=[Diagnostics.Stopwatch]::StartNew()
    $proc=[Diagnostics.Process]::Start($psi)
    try {
        do {
            Start-Sleep -Milliseconds 5
            $proc.Refresh()
            if ($proc.HasExited -or $clock.ElapsedMilliseconds -gt 12000) {throw 'Inicio interrumpido'}
        } until ($proc.MainWindowHandle -ne 0)
        if (!$proc.WaitForInputIdle(6000)) {throw 'No respondió la ventana'}
        $ready=$clock.ElapsedMilliseconds
        Start-Sleep -Milliseconds 1150
        $proc.Refresh()
        $private=$proc.PrivateMemorySize64
        $mem=$proc.WorkingSet64
        $cpu=$proc.TotalProcessorTime.TotalMilliseconds
        [pscustomobject]@{par=$Round;version=$Version;exe_bytes=(Get-Item $exe).Length;inicio_ms=$ready;privada_bytes=$private;residente_bytes=$mem;cpu_ms=[int]$cpu}
    } finally {
        if (!$proc.HasExited) {
            [void]$proc.CloseMainWindow()
            if (!$proc.WaitForExit(6000)) {throw 'Cierra la ventana de prueba para continuar'}
        }
        $proc.Dispose()
    }
}
for ($i=0;$i -le $Pares;$i++){
    $order=if($i%2){@(0,1)}else{@(1,0)}
    foreach($j in $order){
        $sample=Measure-KhaosHome @($Antes,$Despues)[$j] @($Base,$Target)[$j] $i
        if($i -gt 0){$sample}
    }
}
