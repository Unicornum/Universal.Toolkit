@echo off
setlocal

for /f "delims=" %%a in ('OpenCppCoverage.exe 2^>^&1 ^| findstr /b /c:"OpenCppCoverage Version:"') do (
    set "VER_LINE=%%a"
)

if not defined VER_LINE (
    echo OpenCppCoverage не найден или не удалось получить версию.
    exit /b 1
)

echo %VER_LINE%
endlocal
exit /b 0
