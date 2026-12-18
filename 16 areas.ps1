function Get-AreaRectangulo {
    param(
        [double]$Base,
        [double]$Altura
    )
    return $Base * $Altura
}

function Get-AreaCirculo {
    param(
        [double]$Radio
    )
    
    $area = [math]::PI * [math]::Pow($Radio, 2)
    return [math]::Round($area, 2)
}

$base   = [double](Read-Host "Base del rectángulo")
$altura = [double](Read-Host "Altura del rectángulo")
$areaRectangulo = Get-AreaRectangulo -Base $base -Altura $altura
Write-Host "Área del rectángulo: $areaRectangulo"

$radio = [double](Read-Host "Radio del círculo")
$areaCirculo = Get-AreaCirculo -Radio $radio
Write-Host "Área del círculo: $areaCirculo"