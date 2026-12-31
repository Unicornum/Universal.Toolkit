@echo off

for /f "delims=" %%i in ('%~dp07z.exe i') do @echo %%i & goto :done1
:done1

for /f "delims=" %%i in ('%~dp07za.exe i') do @echo %%i & goto :done2
:done2

exit /b 0
