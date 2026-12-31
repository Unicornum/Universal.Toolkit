@echo off
setlocal enabledelayedexpansion

for /f "tokens=1,2" %%a in ('%~dp0curl.exe --version ^| findstr /b "curl"') do (
    set "prog_ver=%%a %%b"
)

for /f "tokens=1,2 delims=: " %%a in ('%~dp0curl.exe --version ^| findstr /i "release-date"') do (
    set "release_date=%%b"
)

if defined release_date (
    set "curl_info=!prog_ver! (!release_date!)"
) else (
    set "curl_info=!prog_ver!"
)

echo !curl_info!
endlocal
exit /b 0
