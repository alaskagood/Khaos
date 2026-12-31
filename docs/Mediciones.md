# Start page benchmark

The [raw measurements](samples-012.csv) compare the graphical x64 builds on one Windows desktop at 2560 × 1600, 150% display scaling and an initial 1830 × 1230 window. Both had animations enabled and the same domain list available. Numbers below are medians of seven pairs after one warm-up pair. One MB is 1,000,000 bytes.

| Main process | 0.11 | 0.12 |
|---|---:|---:|
| Executable | 5,151,744 B | 4,708,352 B |
| Window startup | 111 ms | 100 ms |
| Private memory | 37,113,856 B | 24,813,568 B |
| Working set | 46,112,768 B | 38,952,960 B |
| Cumulative CPU time | 500 ms | 438 ms |

[Medir.ps1](Medir.ps1) alternates the launch order. Startup ends after the main window appears and WaitForInputIdle returns. After another 1,150 ms, the script reads PrivateMemorySize64, WorkingSet64 and TotalProcessorTime. Each chart row is normalized to 0.11. CPU time includes startup, and the two observed ranges overlap. Older 0.10 and 0.11 samples remain in [mediciones.csv](mediciones.csv).

The measurements exclude web views, network traffic, Tor and time to first interactive page. Version 0.12 defers domain indexing until the first web view or a protection check. Its start page saves memory partly by moving work to a later step. Low-end hardware and sustained web workloads were not benchmarked.

```powershell
./docs/Medir.ps1 -Antes .\old\Khaos.exe -Despues .\new\Khaos.exe -Pares 7 | Export-Csv -NoTypeInformation samples.csv
```
