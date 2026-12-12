@echo off
rem Ejecutalo UNA vez, despues de crear el repositorio vacio MarcsGC/lethal-stats en GitHub.
cd /d "%~dp0"
git --version >nul 2>nul || (echo Necesitas Git: https://git-scm.com/download/win & pause & exit /b 1)

if not exist .git (
  git init -b main
  git remote add origin https://github.com/MarcsGC/lethal-stats.git
)
git config user.email >nul 2>nul || (
  git config user.name "MarcsGC"
  git config user.email "MarcsGC@users.noreply.github.com"
)

call actualizar.bat
git add -A
git commit -m "Web de estadisticas"
echo.
echo Subiendo a GitHub. Si se abre una ventana para iniciar sesion, entra con tu cuenta MarcsGC.
git push -u origin main
echo.
echo Listo. Ahora activa GitHub Pages: Settings - Pages - Branch: main / (root) - Save.
pause
