@echo off
rem UNIX-like touch-style command
if  "%~1" == "" (
	echo %0: error. specify 1 more arguments.
	exit /b %errorlevel%
)

for %%f in (%*) do (
	if not exist %%f (
		type nul > %%f
	) else (
		copy /b %%f+,, %%f
	)
)
exit /b %errorlevel%
