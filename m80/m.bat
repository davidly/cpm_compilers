if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm m80 =%1.mac /X /O /L /Z
ntvcm l80 %1,%1/N/E



