if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm janus %1 /L
ntvcm jlink %1


