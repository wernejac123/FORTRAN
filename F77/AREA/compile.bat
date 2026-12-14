REM I have not tested this yet.
REM I typed it directly on my github page.
REM run c:\devel\watcomf\owsetenv.bat first
REM to set environment for watcomf 1.9

REM compile object files
wfc REAL/rpush.f
wfc REAL/rpop.f
wfc REAL/prstack.f
wfc area.f

REM link object files together into a executable.
wfl *.obj
echo Done
