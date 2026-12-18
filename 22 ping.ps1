$equipos = @("127.0.0.1", "192.168.1.1", "8.8.8.8", "192.168.1.250")
$responden = 0

Write-Host "Comprobando $($equipos.Count) equipos..."

foreach ($ip in $equipos) {
    if (Test-Connection -ComputerName $ip -Count 1 -Quiet) {
        Write-Host "$ip responde" -ForegroundColor Green
        $responden++
    }
    else {
        Write-Host "$ip no responde" -ForegroundColor Red
    }
}

Write-Host "Han respondido $responden de $($equipos.Count) equipos"
