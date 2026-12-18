param(
    [string]$Carpeta = $HOME,
    [int]$Cantidad = 10
)

# Si la carpeta indicada no existe, la creamos
if (-not (Test-Path $Carpeta)) {
    New-Item -Path $Carpeta -ItemType Directory | Out-Null
}

$fecha      = Get-Date -Format "yyyy-MM-dd"
$archivoCsv = Join-Path $Carpeta "procesos_$fecha.csv"
$archivoTxt = Join-Path $Carpeta "resumen_$fecha.txt"

$procesos = Get-Process

$procesos |
    Sort-Object -Property CPU -Descending |
    Select-Object -First $Cantidad Name, Id,
        @{Name = "CPU";       Expression = { [math]::Round($_.CPU, 2) } },
        @{Name = "MemoriaMB"; Expression = { [math]::Round($_.WorkingSet64 / 1MB, 1) } } |
    Export-Csv -Path $archivoCsv -NoTypeInformation -Delimiter ";" -Encoding UTF8

$usuario = $env:USERNAME
if (-not $usuario) { $usuario = $env:USER }

$resumen = @"
=== RESUMEN DEL SISTEMA ===
Equipo:      $([Environment]::MachineName)
Usuario:     $usuario
Fecha:       $(Get-Date -Format 'dd/MM/yyyy HH:mm')
PowerShell:  $($PSVersionTable.PSVersion)
Procesos:    $($procesos.Count)
"@

$resumen | Out-File -FilePath $archivoTxt -Encoding UTF8

Write-Host "Informe creado:" -ForegroundColor Green
Write-Host $archivoCsv
Write-Host $archivoTxt