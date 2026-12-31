@echo off
chcp 65001 >nul
setlocal

set "EXE_PATH=%~dp0SourceMonitor.exe"
set "XML_PATH=%~dp0Empty.xml"
set "SM_VERSION="

for /f "tokens=2 delims=*" %%A in ('""%EXE_PATH%" /c "%XML_PATH%" 2^>^&1" ^| findstr /C:"Begin Session"') do (
    for /f "tokens=1 delims=:" %%B in ("%%A") do (
        for /f "tokens=*" %%C in ("%%B") do set "SM_VERSION=%%C"
    )
)

echo %SM_VERSION%
exit /b 0
