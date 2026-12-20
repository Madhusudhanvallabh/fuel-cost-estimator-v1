@echo off
setlocal
echo ==== Journey Cost Calculator - APK builder ====
echo Needs: Node.js 18+, JDK 17+, Android SDK (installed with Android Studio)
echo.
where node >nul 2>nul || (echo Node.js not found. Install from https://nodejs.org & pause & exit /b 1)
where java >nul 2>nul || (echo Java JDK not found. Install JDK 17 & pause & exit /b 1)
if "%ANDROID_HOME%"=="" if exist "%LOCALAPPDATA%\Android\Sdk" set ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk
if "%ANDROID_HOME%"=="" (echo ANDROID_HOME not set and SDK not found. Install Android Studio first. & pause & exit /b 1)

call npm install || goto :err
if not exist android call npx cap add android || goto :err
call npx cap sync android || goto :err

echo sdk.dir=%ANDROID_HOME:\=/%> android\local.properties
pushd android
call gradlew.bat assembleDebug || (popd & goto :err)
popd

copy /Y android\app\build\outputs\apk\debug\app-debug.apk JourneyCostCalculator.apk >nul
echo.
echo DONE: JourneyCostCalculator.apk created in this folder.
pause & exit /b 0
:err
echo Build failed - see messages above.
pause & exit /b 1
