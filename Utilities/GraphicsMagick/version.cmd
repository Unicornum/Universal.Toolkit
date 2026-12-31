@echo off
chcp 65001 >nul

for /f "delims=" %%A in ('%~dp0gm.exe -version') do (
    echo %%A
    goto :done
)

:done
exit /b 0
