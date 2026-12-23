@echo off
cd /d "D:\Download\Happy_birthday"
set GIT=D:\Software\Git\cmd\git.exe
set MSG=%~1
if "%MSG%"=="" set MSG=update site

"%GIT%" add -A
if errorlevel 1 goto fail

"%GIT%" commit -m "%MSG%"
if errorlevel 1 (
  echo.
  echo Nothing changed, or commit failed.
  goto end
)

"%GIT%" push
if errorlevel 1 goto fail

echo.
echo Pushed. GitHub Pages will rebuild in about 1 minute:
echo   https://yanfireall.github.io/happy-birthday/
goto end

:fail
echo.
echo Failed. Check network or run: "%GIT%" status

:end
echo.
pause
