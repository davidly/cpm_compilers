if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.COM 2>nul

ntvcm FLTCOMP %1
