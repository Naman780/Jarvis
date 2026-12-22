@echo off
setlocal
cd /d "%~dp0"

py -3.13 main.py
if not errorlevel 1 goto success
py -3.12 main.py
if not errorlevel 1 goto success
py -3.11 main.py
if not errorlevel 1 goto success
python main.py
if not errorlevel 1 goto success

echo.
echo The app could not find Python 3.11, 3.12, or 3.13.
echo Run setup.bat first, or install Python 3.13.
exit /b 1

:success
endlocal
