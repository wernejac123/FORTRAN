REM I have not tested this yet.
REM I typed it directly on my github page.
REM run c:\devel\watcomf\owsetenv.bat first
REM to set environment for watcomf 1.9

REM compile object files
wcc REAL/rpush.f
wcc REAL/rpop.f
wcc REAL/prstack.f
wcc area.f

REM link object files together into a executable.
wcl *.obj
echo Done
