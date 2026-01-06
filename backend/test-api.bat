@echo off
echo ============================================
echo  PROBANDO API CON JAVA 17
echo ============================================

:: Configurar Java 17
call set-java17.bat

echo.
echo 📊 Probando conexión a PostgreSQL...
echo.

:: Probar health endpoint
echo 🔍 Health check:
curl -s http://localhost:8080/api/usuarios/health || echo "❌ Spring Boot no está corriendo"

echo.
echo 👥 Listar usuarios:
curl -s http://localhost:8080/api/usuarios || echo "❌ No se pudo conectar"

echo.
echo ============================================
echo  PRUEBAS COMPLETADAS
echo ============================================
pause