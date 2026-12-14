REM run c:\devel\watcomf\owsetenv.bat first
REM to set environment for watcomf 1.9
REM creates rpush.exe instead of area.exe
REM use copy rpush.exe area.exe
REM del rpush.exe to fix

REM compile object files
wfc REAL/rpush.f
wfc REAL/rpop.f
wfc REAL/prstack.f
wfc area.f

REM link object files together into a executable.
wfl *.obj
echo Done
