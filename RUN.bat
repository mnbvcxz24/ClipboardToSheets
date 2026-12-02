@echo off
setlocal
cd /d "%~dp0"
title ClipboardToSheets Setup

where py >nul 2>nul
if %errorlevel%==0 (
    set "PY=py -3"
    set "PYW=pyw -3"
) else (
    where python >nul 2>nul
    if errorlevel 1 (
        echo Python was not found.
        echo Install Python 3.10 or newer from https://www.python.org/downloads/
        echo Make sure Python is added to PATH, then run this file again.
        pause
        exit /b 1
    )
    set "PY=python"
    set "PYW=pythonw"
)

echo.
echo Checking Python and pip...
%PY% -m pip --version
if errorlevel 1 (
    echo pip is not available. Trying to install pip...
    %PY% -m ensurepip --upgrade
    if errorlevel 1 (
        echo.
        echo ERROR: Could not set up pip.
        pause
        exit /b 1
    )
)

echo.
echo Checking and installing requirements...
%PY% -m pip install --disable-pip-version-check -r requirements.txt
if errorlevel 1 (
    echo.
    echo ERROR: Package installation failed.
    echo Check your internet connection and Python setup.
    pause
    exit /b 1
)

if not exist "credentials.json" (
    echo.
    echo ERROR: Missing credentials.json.
    echo Place your Google service-account JSON key beside RUN.bat
    echo and name it exactly credentials.json.
    pause
    exit /b 1
)

echo.
echo Requirements are ready.
echo Launching ClipboardToSheets...
start "" %PYW% "%~dp0clipboard_to_sheets.py"
if errorlevel 1 (
    echo.
    echo ERROR: Windows could not launch the app.
    echo Check that pythonw is installed with your Python installation.
    pause
    exit /b 1
)

echo.
echo Launch command sent successfully.
echo The app should now appear. If it does not, the Python app may be
echo encountering a startup error. Keep this window open for reference.
echo.
pause
