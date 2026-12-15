if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.$$$ 2>nul
del %1.com 2>nul
ntvcm ada %1

