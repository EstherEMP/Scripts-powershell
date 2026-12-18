$nombre = Read-Host "Nombre del servicio"

$servicio = Get-Service -Name $nombre -ErrorAction SilentlyContinue

if ($null -eq $servicio) {
    Write-Host "El servicio no existe" -ForegroundColor Yellow
}
else {
    Write-Host "Servicio: $($servicio.DisplayName)"
    if ($servicio.Status -eq "Running") {
        Write-Host "Estado: EN MARCHA" -ForegroundColor Green
    }
    else {
        Write-Host "Estado: PARADO" -ForegroundColor Red
    }
}

$todos    = Get-Service -ErrorAction SilentlyContinue
$enMarcha = @($todos | Where-Object { $_.Status -eq "Running" }).Count
$parados  = @($todos | Where-Object { $_.Status -eq "Stopped" }).Count

Write-Host "Servicios en marcha: $enMarcha"
Write-Host "Servicios parados: $parados"
