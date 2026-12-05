@echo off
cd /d "%~dp0"
set "MSG=%~1"
if "%MSG%"=="" set /p "MSG=Commit message: "
if "%MSG%"=="" (
  echo No commit message given. Nothing was deployed.
  pause
  exit /b 1
)
echo.
git add .
git commit -m "%MSG%"
git push
echo.
echo Done. Vercel will redeploy in a minute or so.
pause
