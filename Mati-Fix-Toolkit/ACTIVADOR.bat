@echo off
cls
echo Iniciando el script de activacion...
PowerShell -WindowStyle Normal -ExecutionPolicy Bypass -Command " irm https://get.activated.win | iex "
echo.
echo Presione una tecla para salir...
pause >NUL