if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.com

ntvcm -8 sbasic %1.bas

ntvcm -c -p -n %1
