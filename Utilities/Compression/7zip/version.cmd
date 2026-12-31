@echo off

for /f "delims=" %%i in ('7z.exe i') do @echo %%i & goto :done1
:done1

for /f "delims=" %%i in ('7za.exe i') do @echo %%i & goto :done2
:done2

pause
