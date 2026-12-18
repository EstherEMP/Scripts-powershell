$numero = [int](Read-Host "¿Qué tabla quieres?")

for ($i = 1; $i -le 10; $i++) {
    Write-Host "$numero x $i = $($numero * $i)"
}
