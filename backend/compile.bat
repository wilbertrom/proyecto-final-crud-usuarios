@echo off
echo ============================================
echo  COMPILANDO CON JAVA 17
echo ============================================

:: Configurar Java 17
set JAVA_17_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.11.9-hotspot

:: Verificar si Java 17 existe
if not exist "%JAVA_17_HOME%" (
    echo ERROR: Java 17 no encontrado en %JAVA_17_HOME%
    echo Descarga Java 17 de: https://adoptium.net/temurin/releases/?version=17
    pause
    exit /b 1
)

:: Configurar variables
set JAVA_HOME=%JAVA_17_HOME%
set PATH=%JAVA_HOME%\bin;%PATH%

:: Compilar proyecto
echo.
echo Compilando proyecto...
call mvn clean compile

echo.
echo ============================================
echo  COMPILACIÓN COMPLETADA
echo ============================================
pause