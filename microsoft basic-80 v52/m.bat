if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm -c -p mbasica %1.bas

