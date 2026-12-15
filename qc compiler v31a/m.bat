if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm cc %1
ntvcm m80 =%1/Z
ntvcm L80 %1/N,CRUNLIB.REL,%1,/S/E
