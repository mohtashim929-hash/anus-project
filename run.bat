@echo off
rem Compiles and starts MEEZAAB using only the JDK, so Maven is not needed to run it.
cd /d "%~dp0"
where javac >nul 2>&1
if errorlevel 1 (
    echo Java JDK 17 or newer was not found. Install a JDK and try again.
    pause
    exit /b 1
)
if exist out rmdir /s /q out
mkdir out
javac --release 17 -encoding UTF-8 -d out -sourcepath src\main\java src\main\java\com\meezaab\Main.java
if errorlevel 1 (
    echo Compilation failed. See the messages above.
    pause
    exit /b 1
)
start "" javaw -cp out com.meezaab.Main
