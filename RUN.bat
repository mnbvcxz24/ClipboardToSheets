@echo off
setlocal
cd /d "%~dp0"
title ClipboardToSheets - Startup Diagnostics

where py >nul 2>nul
if %errorlevel%==0 (
    set "PY=py -3"
) else (
    where python >nul 2>nul
    if errorlevel 1 (
        echo ERROR: Python was not found.
        echo Install Python 3.10 or newer and make sure it is available on PATH.
        pause
        exit /b 1
    )
    set "PY=python"
)

echo.
echo [1/4] Checking Python...
%PY% --version
if errorlevel 1 (
    echo ERROR: Python could not run.
    pause
    exit /b 1
)

echo.
echo [2/4] Checking pip...
%PY% -m pip --version
if errorlevel 1 (
    echo pip is not available. Trying to install pip...
    %PY% -m ensurepip --upgrade
    if errorlevel 1 (
        echo ERROR: Could not set up pip.
        pause
        exit /b 1
    )
)

echo.
echo [3/4] Installing/checking requirements...
%PY% -m pip install --disable-pip-version-check -r requirements.txt
if errorlevel 1 (
    echo ERROR: Package installation failed.
    echo Check your internet connection and Python setup.
    pause
    exit /b 1
)

if not exist "credentials.json" (
    echo ERROR: credentials.json is missing beside RUN.bat.
    pause
    exit /b 1
)

echo.
echo [4/4] Starting ClipboardToSheets in diagnostic mode...
echo The console will remain open while the app runs.
echo If the app crashes, its Python error will appear below.
echo Close the app normally to return here.
echo.
%PY% "%~dp0clipboard_to_sheets.py"
set "APP_EXIT_CODE=%errorlevel%"

echo.
echo ClipboardToSheets process ended with exit code %APP_EXIT_CODE%.
echo If a traceback or error appeared above, copy it and send it for diagnosis.
pause
exit /b %APP_EXIT_CODE%
