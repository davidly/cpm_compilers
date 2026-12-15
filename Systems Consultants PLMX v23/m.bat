@echo off

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.com 2>nul
del %1.rel 2>nul
del %1.mac 2>nul
del %1.prn 2>nul
del %1.sym 2>nul

ntvcm plmx %1 ;C+L+
ntvcm m80 =%1 /L
ntvcm link %1,BDOSCALL,RLIB[S]

del %1.rel 2>nul
del %1.mac 2>nul
del %1.prn 2>nul
del %1.sym 2>nul

