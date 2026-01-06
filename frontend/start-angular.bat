@echo off
echo ============================================
echo  EJECUTANDO ANGULAR FRONTEND
echo ============================================

echo.
echo 🔧 Limpiando cache de Angular...
call ng cache clean

echo.
echo 📦 Instalando dependencias (si es necesario)...
call npm install --legacy-peer-deps

echo.
echo 🚀 Iniciando Angular en modo desarrollo...
echo.

:: Ejecutar Angular con configuración simple
call ng serve --port 4200 --host localhost --disable-host-check --live-reload

echo.
echo ============================================
echo  SI FALLA, EJECUTA ESTOS COMANDOS MANUALMENTE:
echo  1. ng version
echo  2. npm list @angular/core
echo  3. npx ng serve
echo ============================================
pause