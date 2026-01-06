@echo off
echo ============================================
echo  EJECUTANDO SPRING BOOT CON JAVA 17
echo ============================================

:: Primero configurar Java 17
call set-java17.bat

echo.
echo 🔨 Compilando proyecto...
call mvn clean compile

echo.
echo 🚀 Iniciando Spring Boot...
echo.
call mvn spring-boot:run

pause