do {
    $entrada = Read-Host "Dividendo (o 'salir')"

    if ($entrada -ne "salir") {
        try {
            $dividendo = [double]$entrada
            $divisor   = [double](Read-Host "Divisor")

            if ($divisor -eq 0) {
                throw [System.DivideByZeroException]::new()
            }

            $resultado = $dividendo / $divisor
            Write-Host "Resultado: $([math]::Round($resultado, 2))" -ForegroundColor Green
        }
        catch [System.DivideByZeroException] {
            Write-Host "Error: no se puede dividir entre cero." -ForegroundColor Red
        }
        catch {
            Write-Host "Error: lo que has escrito no es un número." -ForegroundColor Red
        }
        finally {
            Write-Host "Fin del cálculo"
        }
    }
} until ($entrada -eq "salir")

Write-Host "Adiós"
