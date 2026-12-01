@echo off
rem ============================================================
rem  run-tests.bat -- non-regression amSysML
rem  Compile chaque fichier .tex du dossier tests\ avec pdflatex.
rem  Sortie 0 si tout compile, 1 sinon.
rem ============================================================
setlocal enabledelayedexpansion
cd /d %~dp0

set FAIL=0
set COUNT=0

for %%f in (*.tex) do (
  set /a COUNT+=1
  pdflatex -interaction=nonstopmode -halt-on-error "%%f" > "%%~nf.out" 2>&1
  if errorlevel 1 (
    echo [FAIL] %%f
    set FAIL=1
  ) else (
    echo [OK]   %%f
  )
)

echo.
if %FAIL%==1 (
  echo %COUNT% fichier^(s^) teste^(s^) -- ECHECS detectes ^(voir *.out^)
  exit /b 1
) else (
  echo %COUNT% fichier^(s^) teste^(s^) -- TOUS LES TESTS PASSENT
  exit /b 0
)
