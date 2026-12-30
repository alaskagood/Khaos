# Medición de la portada

Estas pruebas comparan dos versiones de Khaos para Windows x64 con la misma lista de dominios, resolución de 2560 × 1600, escala del 150 % y animaciones habilitadas. La ventana inicial ocupa 1830 × 1230 píxeles. Los valores de la gráfica se calculan sobre los [datos en bruto](mediciones.csv).

| Mediana | 0.10 | 0.11 |
|---|---:|---:|
| Tamaño del ejecutable | 26 845 184 B | 5 151 744 B |
| Inicio de la ventana | 149 ms | 131 ms |
| Memoria privada | 51 036 160 B | 37 117 952 B |
| Memoria residente | 76 754 944 B | 46 141 440 B |
| CPU acumulada | 688 ms | 656 ms |

Se descarta una apertura de calentamiento por versión. El [script](Medir.ps1) alterna el orden dentro de cada uno de los siete pares. El tiempo de inicio acaba al detectar la ventana y volver de WaitForInputIdle. Incluye la granularidad del sondeo y no mide el tiempo hasta que una web es interactiva. Tras esperar 1150 ms más se consultan PrivateMemorySize64, WorkingSet64 y TotalProcessorTime del proceso principal. Se cierra solo la ventana de prueba.

Las barras usan la mediana de cada columna, normalizada al valor de 0.10 en la misma fila. Se usa 1 MB = 1 000 000 bytes. La reducción corresponde a 100 × (1 − nuevo / anterior). La CPU acumulada cubre el inicio y la espera, sin medir consumo sostenido. Sus rangos se solapan, de 625 a 750 ms en 0.10 y de 578 a 766 ms en 0.11. No se midieron pestañas web, procesos secundarios del motor, Tor ni tráfico de red.

## Repetir en Windows

Usa dos carpetas completas con las dos versiones, sin cambiar el modo de energía, el tamaño de la ventana ni la escala durante las pruebas. Evita interactuar con las ventanas de medición.

```powershell
./docs/Medir.ps1 -Antes .\anterior\Khaos.exe -Despues .\actual\Khaos.exe -Pares 7 | Export-Csv -NoTypeInformation resultado.csv
```
