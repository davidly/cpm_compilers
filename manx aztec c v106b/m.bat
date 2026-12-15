@echo off

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

if "%1" == "" goto :fail

ntvcm c80 -DAZTECCPM -T -F -DCPMTIME %1.c
ntvcm as -L %1.asm
ntvcm ln -T %1.o m.lib c.lib
goto :done

:fail
echo no input specified

:done

