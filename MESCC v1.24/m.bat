if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvcm -c cc %1
ntvcm -c ccopt %1
ntvcm -c zsm %1
ntvcm -c hextocom %1


