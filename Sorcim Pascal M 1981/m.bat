if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm -c prun pascal %1.pas, L=%1.lst

ntvcm -p -c prun %1.pco

ntvcm -p -c prunz80 %1.pco


