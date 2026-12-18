$productos = @("leche", "pan", "huevos", "arroz", "tomates")

Write-Host "Hay $($productos.Count) productos"
Write-Host "Primero: $($productos[0])"
Write-Host "Último: $($productos[-1])"

$n = 1
foreach ($producto in $productos) {
    Write-Host "$n. $producto"
    $n++
}

$nuevo = Read-Host "Añade un producto"
$productos += $nuevo

Write-Host "Ahora hay $($productos.Count) productos"