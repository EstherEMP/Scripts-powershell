$contrasena = Read-Host "Escribe una contraseña"

[bool]$valida = $true

if ($contrasena.Length -lt 8) {
    Write-Host "- Debe tener al menos 8 caracteres" -ForegroundColor Yellow
    $valida = $false
}

if (-not ($contrasena -match "\d")) {
    Write-Host "- Le falta al menos un número" -ForegroundColor Yellow
    $valida = $false
}

if (-not ($contrasena -cmatch "[A-Z]")) {
    Write-Host "- Le falta al menos una letra mayúscula" -ForegroundColor Yellow
    $valida = $false
}

if ($valida) {
    Write-Host "Contraseña válida" -ForegroundColor Green
}
else {
    Write-Host "Contraseña NO válida" -ForegroundColor Red
}
