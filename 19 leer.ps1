$archivo = Join-Path $PSScriptRoot "nombres.txt"

$nombres = @("Ana", "Bruno", "Alicia", "Carlos", "Andrés")
Set-Content -Path $archivo -Value $nombres -Encoding UTF8

$lineas = Get-Content -Path $archivo -Encoding UTF8

$n = 1
foreach ($linea in $lineas) {
    Write-Host "$($n): $linea"
    $n++
}

Write-Host "El archivo tiene $($lineas.Count) líneas"

$empiezanPorA = @($lineas | Where-Object { $_ -like "A*" })
Write-Host "Nombres que empiezan por A: $($empiezanPorA.Count)"