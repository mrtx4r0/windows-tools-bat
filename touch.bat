@echo off

if  "%~1" == "" (
	echo %0: error. specify 1 more arguments.
	pause
	exit /b %errorlevel%
)

for %%f in (%*) do (
	if not exist %%f (
		type nul > %%f
	) else (
		copy /b %%f+,, %%f
	)
)
pause
exit /b %errorlevel%