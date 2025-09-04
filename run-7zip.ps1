# run-7zip.ps1
$exeUrl = "https://www.7-zip.org/a/7z2407-x64.exe"
$installer = "$env:TEMP\7z-x64.exe"

Write-Host "[*] Descargando 7-Zip..." -ForegroundColor Yellow
Invoke-WebRequest -Uri $exeUrl -OutFile $installer -UseBasicParsing

Unblock-File -Path $installer

Write-Host "[*] Instalando 7-Zip..." -ForegroundColor Green
Start-Process $installer -ArgumentList "/S" -Wait

Write-Host "[+] 7-Zip instalado correctamente." -ForegroundColor Green