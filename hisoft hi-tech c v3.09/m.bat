if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm -c c309.com %1.c -O -LF -DHISOFTC

