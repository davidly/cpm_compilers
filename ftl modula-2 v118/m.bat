if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.rel 2>nul
del %1.com 2>nul

ntvcm m2 %1.mod
ntvcm ml %1

del %1.rel 2>nul

