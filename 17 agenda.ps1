$agenda = @{
    "Ana"   = "611223344"
    "Jorge" = "644556677"
    "Lucía" = "622334455"
    "Mario" = "633445566"
}

Write-Host "--- AGENDA ---"

foreach ($nombre in ($agenda.Keys | Sort-Object)) {
    Write-Host "$($nombre): $($agenda[$nombre])"
}

$buscar = Read-Host "Buscar contacto"

if ($agenda.ContainsKey($buscar)) {
    Write-Host "Teléfono de $($buscar): $($agenda[$buscar])" -ForegroundColor Green
}
else {
    Write-Host "$buscar no está en la agenda."
    $telefono = Read-Host "Teléfono de $buscar"
    $agenda[$buscar] = $telefono
    Write-Host "Contacto añadido. La agenda tiene $($agenda.Count) contactos."
}
