# AcademiaX - Kill all processes using microservices ports
$ports = @(8080, 8081, 8082, 8083, 8084, 8085, 8761)

Write-Host "Checking and stopping any processes on ports: $($ports -join ', ')..." -ForegroundColor Cyan

foreach ($port in $ports) {
    $connections = Get-NetTCPConnection -LocalPort $port -ErrorAction SilentlyContinue
    if ($connections) {
        foreach ($conn in $connections) {
            $pidToKill = $conn.OwningProcess
            if ($pidToKill -and $pidToKill -ne 0) {
                Write-Host "Killing Process ID $pidToKill listening on Port $port..." -ForegroundColor Yellow
                Stop-Process -Id $pidToKill -Force -ErrorAction SilentlyContinue
            }
        }
    } else {
        Write-Host "Port $port is clean and ready." -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "All microservice ports are now completely free!" -ForegroundColor Green
Write-Host "You can now run your Spring Boot applications." -ForegroundColor Cyan
