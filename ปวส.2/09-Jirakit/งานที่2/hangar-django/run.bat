@echo off
chcp 65001 >nul
cd /d "%~dp0"

if not exist venv\Scripts\activate.bat (
    echo Creating virtual environment...
    py -m venv venv
    call venv\Scripts\activate.bat
    python -m pip install django django-tailwind-cli
) else (
    call venv\Scripts\activate.bat
)

start "" cmd /c "timeout /t 8 >nul & start http://127.0.0.1:8000"

python manage.py tailwind runserver
pause