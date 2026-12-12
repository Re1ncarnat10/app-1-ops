$ErrorActionPreference = 'Stop'
./steam/gracze.ps1 | Set-Content -LiteralPath 'odprawa.txt' -Encoding UTF8
./steam/nowosci.ps1 | Add-Content -LiteralPath 'odprawa.txt' -Encoding UTF8
./steam/opinie.ps1 | Add-Content -LiteralPath 'odprawa.txt' -Encoding UTF8
