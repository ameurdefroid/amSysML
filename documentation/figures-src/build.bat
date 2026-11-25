@echo off
REM Compile les figures de la documentation et les copie dans figures\
REM Usage : build.bat  (depuis documentation\figures-src\)
for %%f in (fig-*.tex) do (
  echo === %%f ===
  pdflatex -interaction=nonstopmode %%f || goto :err
  copy /y %%~nf.pdf ..\figures\ >nul
)
del /q *.aux *.log *.out 2>nul
echo OK - PDF copies dans ..\figures\
goto :eof
:err
echo ECHEC
exit /b 1
