@echo off
setlocal
echo ========================================
echo   Electronic Rental Platform Server
echo ========================================
echo.

cd /d "%~dp0"

py -3.12 --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python 3.12 was not found.
    echo Install it with: winget install -e --id Python.Python.3.12
    echo Then close and reopen this terminal and run this file again.
    pause
    exit /b 1
)

set "VENV_PYTHON=%~dp0.venv\Scripts\python.exe"
set "SETUP_ENV="

if not exist "%VENV_PYTHON%" set "SETUP_ENV=1"
if exist "%VENV_PYTHON%" (
    "%VENV_PYTHON%" -c "import sys; raise SystemExit(sys.version_info[:2] != (3, 12))" >nul 2>&1
    if errorlevel 1 set "SETUP_ENV=1"
    "%VENV_PYTHON%" -c "import django" >nul 2>&1
    if errorlevel 1 set "SETUP_ENV=1"
)

if defined SETUP_ENV (
    echo Creating or repairing the project virtual environment...
    py -3.12 -m venv --clear "%~dp0.venv"
    if errorlevel 1 (
        echo ERROR: Could not create the virtual environment.
        pause
        exit /b 1
    )

    echo Installing project dependencies...
    "%VENV_PYTHON%" -m pip install -r "%~dp0requirements.txt"
    if errorlevel 1 (
        echo ERROR: Dependency installation failed.
        pause
        exit /b 1
    )
)

echo.
echo Starting Django development server...
echo.
echo Access the platform at: http://127.0.0.1:8000/
echo Admin login: admin / admin123
echo.
echo Press Ctrl+C to stop the server
echo ========================================
echo.

"%VENV_PYTHON%" "%~dp0manage.py" runserver

pause
