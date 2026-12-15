if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm -c prun pascal %1.pas,l=console:

ntvcm -p -c prun %1.pco

