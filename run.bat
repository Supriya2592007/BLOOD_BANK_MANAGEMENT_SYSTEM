@echo off
setlocal
cd /d "%~dp0"

if not defined MYSQL_CONNECTOR_JAR (
    set "MYSQL_CONNECTOR_JAR=C:\Users\Deel\Downloads\mysql-connector-j-9.6.0\mysql-connector-j-9.6.0\mysql-connector-j-9.6.0.jar"
)

if not exist "%MYSQL_CONNECTOR_JAR%" (
    echo MySQL Connector/J was not found: "%MYSQL_CONNECTOR_JAR%"
    echo Set MYSQL_CONNECTOR_JAR to the full path of the Connector/J JAR.
    exit /b 1
)

if not exist "build\classes" mkdir "build\classes"
javac -encoding UTF-8 -cp "%MYSQL_CONNECTOR_JAR%" -d "build\classes" sources\*.java
if errorlevel 1 exit /b 1

java -cp "build\classes;%MYSQL_CONNECTOR_JAR%" MainWindow
