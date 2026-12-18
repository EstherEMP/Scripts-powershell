$top = Get-Process |
    Sort-Object -Property WorkingSet64 -Descending |
    Select-Object -First 5 Name, Id,
        @{Name = "MemoriaMB"; Expression = { [math]::Round($_.WorkingSet64 / 1MB, 1) } }

$top | Format-Table -AutoSize | Out-Host

$total = (Get-Process | Measure-Object).Count
Write-Host "Procesos en ejecución: $total"
