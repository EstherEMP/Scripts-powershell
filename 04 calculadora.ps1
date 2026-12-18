$a = [int](Read-Host "Primer número")
$b = [int](Read-Host "Segundo número")

Write-Host "$a + $b = $($a + $b)"
Write-Host "$a - $b = $($a - $b)"
Write-Host "$a * $b = $($a * $b)"

if ($b -eq 0) {
    Write-Host "No se puede dividir entre cero." -ForegroundColor Red
}
else {
    # [math]::Round(valor, decimales) redondea el resultado
    Write-Host "$a / $b = $([math]::Round($a / $b, 2))"
    Write-Host "Resto de $a / $b = $($a % $b)"
}
