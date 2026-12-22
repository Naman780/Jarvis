@echo off
setlocal
cd /d "%~dp0"

py -3.13 setup.py
if not errorlevel 1 goto success
py -3.12 setup.py
if not errorlevel 1 goto success
py -3.11 setup.py
if not errorlevel 1 goto success
python setup.py
if not errorlevel 1 goto success

echo.
echo Setup could not find Python 3.11, 3.12, or 3.13.
echo Install Python 3.13 from https://www.python.org/downloads/
exit /b 1

:success
endlocal
