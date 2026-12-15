if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm pli %1
rem ntvcm pli %1 $L$I$S >%1.lst
ntvcm link %1

del *.$$$

