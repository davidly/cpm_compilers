if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm algol %1.alg
ntvcm -p arun %1

