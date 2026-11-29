@echo off
echo ========================================================
echo   AcademiaX - Stopping All Microservices Ports
echo ========================================================

for %%p in (8080 8081 8082 8083 8084 8085 8761) do (
    for /f "tokens=5" %%a in ('netstat -aon ^| findstr ":%%p " ^| findstr "LISTENING"') do (
        echo [INFO] Freeing Port %%p (PID: %%a)...
        taskkill /F /PID %%a >nul 2>&1
    )
)

echo.
echo [SUCCESS] Sabhi Microservice Ports (8080, 8081, 8082, 8083, 8084, 8085, 8761) free ho gaye hain!
echo Ab aap Spring Boot easily run kar sakte hain.
echo.
pause
