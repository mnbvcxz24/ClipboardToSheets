@echo off
setlocal
cd /d "%~dp0"
title ClipboardToSheets - Launcher
color 0B
mode con: cols=76 lines=28 >nul 2>nul
cls

echo.
echo  ========================================================================
echo                         CLIPBOARD TO SHEETS
echo                         Windows Launcher
echo  ========================================================================
echo.
echo    Copy clipboard content and send it to your connected Google Sheet.
echo.
echo  ------------------------------------------------------------------------
echo    STARTUP CHECKLIST
echo  ------------------------------------------------------------------------
echo.

where py >nul 2>nul
if %errorlevel%==0 (
    set "PY=py -3"
) else (
    where python >nul 2>nul
    if errorlevel 1 (
        echo  [ERROR] Python was not found.
        echo          Install Python 3.10 or newer and make sure it is on PATH.
        goto FAILED
    )
    set "PY=python"
)

echo  [1/4] Checking Python...
%PY% --version
if errorlevel 1 (
    echo  [ERROR] Python could not run.
    goto FAILED
)

echo.
echo  [2/4] Checking pip...
%PY% -m pip --version
if errorlevel 1 (
    echo  [INFO] pip is not available. Trying to install pip...
    %PY% -m ensurepip --upgrade
    if errorlevel 1 (
        echo  [ERROR] Could not set up pip.
        goto FAILED
    )
)

echo.
echo  [3/4] Installing/checking requirements...
%PY% -m pip install --disable-pip-version-check -r requirements.txt
if errorlevel 1 (
    echo  [ERROR] Package installation failed.
    echo          Check your internet connection and Python setup.
    goto FAILED
)

if not exist "credentials.json" (
    echo.
    echo  [ERROR] credentials.json is missing beside RUN.bat.
    goto FAILED
)

echo.
echo  ------------------------------------------------------------------------
echo    [4/4] LAUNCHING CLIPBOARDTO SHEETS
echo  ------------------------------------------------------------------------
echo.
echo    The console will stay open while the app is running.
echo    Any Python errors will be displayed here for troubleshooting.
echo.
echo  ========================================================================
echo.

%PY% "%~dp0clipboard_to_sheets.py"
set "APP_EXIT_CODE=%ERRORLEVEL%"

echo.
echo  ------------------------------------------------------------------------
if not "%APP_EXIT_CODE%"=="0" (
    color 0C
    echo    [ERROR] ClipboardToSheets stopped with exit code %APP_EXIT_CODE%.
    echo    Copy any traceback above and send it for diagnosis.
) else (
    color 0A
    echo    [CLOSED] ClipboardToSheets has closed normally.
)
echo  ------------------------------------------------------------------------
echo.
echo    Press any key to close this window...
pause >nul
exit /b %APP_EXIT_CODE%

:FAILED
echo.
echo  ========================================================================
color 0C
echo    STARTUP FAILED - Review the message above.
echo  ========================================================================
echo.
echo    Press any key to close this window...
pause >nul
exit /b 1
