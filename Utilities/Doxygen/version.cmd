@echo off
<nul set /p="Doxygen " 
%~dp0doxygen.exe -version
exit /b 0
