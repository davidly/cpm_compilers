if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm algolm %1
ntvcm runalg %1

