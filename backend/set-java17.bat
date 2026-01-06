@echo off
echo ============================================
echo  CONFIGURANDO JAVA 17
echo ============================================

:: Configurar Java 17 (tu ruta exacta)
set JAVA_17_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot

:: Verificar si existe
if not exist "%JAVA_17_HOME%" (
    echo ERROR: Java 17 no encontrado en %JAVA_17_HOME%
    pause
    exit /b 1
)

:: Configurar variables
set JAVA_HOME=%JAVA_17_HOME%
set PATH=%JAVA_HOME%\bin;%PATH%

:: Limpiar variables de VS Code que usan Java 25
set JAVA_TOOL_OPTIONS=

:: Mostrar versión
echo.
echo ✅ Java version configurada:
java -version

echo.
echo ✅ Java Home: %JAVA_HOME%
echo.
echo ============================================
echo  LISTO PARA USAR SPRING BOOT CON JAVA 17
echo ============================================
echo.
pause