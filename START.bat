@echo off
title MediCare AI Server
color 0A
echo.
echo  ============================================
echo    MediCare AI - Starting Server
echo  ============================================
echo.

:: Try to find node
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo  Node.js not found in PATH.
    echo  Trying to install via winget...
    winget install OpenJS.NodeJS.LTS --silent --accept-source-agreements --accept-package-agreements
    if %errorlevel% neq 0 (
        echo.
        echo  Could not auto-install Node.js.
        echo  Please install manually from: https://nodejs.org
        echo  Then run this batch file again.
        pause
        exit /b 1
    )
    :: Reload PATH
    for /f "delims=" %%i in ('where node') do set NODE_PATH=%%i
)

echo  Node.js found!
node --version

:: Install dependencies if needed
if not exist "server\node_modules" (
    echo.
    echo  Installing server dependencies...
    cd server
    npm install
    cd ..
)

echo.
echo  Starting MediCare AI server on port 4000...
echo  Open your browser at: http://localhost:4000
echo.
node server\index.js
pause
