@echo off
setlocal
set GRADLE_VERSION=8.7
set CACHE_DIR=%USERPROFILE%\.gradle\janthra-gradle
set DIST=%CACHE_DIR%\gradle-%GRADLE_VERSION%\bin\gradle.bat
if exist "%DIST%" goto run
if not exist "%CACHE_DIR%" mkdir "%CACHE_DIR%"
echo Downloading Gradle %GRADLE_VERSION%...
powershell -NoProfile -Command "$u='https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip'; $z='%CACHE_DIR%\gradle-%GRADLE_VERSION%.zip'; Invoke-WebRequest -Uri $u -OutFile $z; Expand-Archive -Force $z '%CACHE_DIR%'"
:run
call "%DIST%" %*
endlocal
