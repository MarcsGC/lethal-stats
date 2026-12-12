@echo off
rem Genera data\estadisticas.json con las partidas de RoundStats y lo sube a GitHub Pages.
rem Lo lanza el mod RoundStats al acabar cada ronda (opcion ScriptAlAcabar). Tambien puedes abrirlo a mano.
setlocal
cd /d "%~dp0"
set "RS=%APPDATA%\Thunderstore Mod Manager\DataFolder\LethalCompany\profiles\cocotera\BepInEx\RoundStats"
echo ===== %date% %time% >> actualizar.log

set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY (where python >nul 2>nul && set "PY=python")
if not defined PY (
  echo No se encuentra Python. Instalalo desde https://www.python.org >> actualizar.log
  exit /b 1
)

%PY% "%RS%\build_stats.py" "%RS%" "data\estadisticas.json" >> actualizar.log 2>&1 || exit /b 1

set GIT_TERMINAL_PROMPT=0
git add data/estadisticas.json >> actualizar.log 2>&1
git diff --cached --quiet && (echo Sin cambios >> actualizar.log & exit /b 0)
git commit -q -m "Estadisticas actualizadas" >> actualizar.log 2>&1
git push -q >> actualizar.log 2>&1 && echo Subido >> actualizar.log
