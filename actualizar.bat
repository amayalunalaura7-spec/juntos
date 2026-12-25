@echo off
powershell -NoProfile -ExecutionPolicy Bypass -Command "$files = Get-ChildItem -Path '.\fotos' -Include *.jpg,*.jpeg,*.png,*.webp,*.gif -File | Sort-Object { [int]($_.BaseName -replace '\D','') -as [int] }, Name | ForEach-Object { 'fotos/' + $_.Name }; $json = ($files | ConvertTo-Json -Compress); if (-not $json) { $json = '[]' }; if ($files.Count -eq 1) { $json = '[' + $json + ']' }; Set-Content -Path '.\fotos.js' -Value ('window.MIS_FOTOS = ' + $json + ';') -Encoding UTF8"
echo Listo! Ya se actualizaron todas las fotos en fotos.js.
pause