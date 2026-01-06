@echo off
echo ============================================
echo  VERIFICANDO ARCHIVOS ANGULAR
echo ============================================

echo.
echo 📁 Verificando estructura de archivos...
echo.

:: Verificar archivos críticos
if exist "src\app\services\usuario.service.ts" (
    echo ✅ usuario.service.ts existe
) else (
    echo ❌ ERROR: usuario.service.ts NO existe
)

if exist "src\app\components\usuarios\usuarios.component.ts" (
    echo ✅ usuarios.component.ts existe
) else (
    echo ❌ ERROR: usuarios.component.ts NO existe
)

if exist "src\app\app.module.ts" (
    echo ✅ app.module.ts existe
) else (
    echo ❌ ERROR: app.module.ts NO existe
)

echo.
echo 🔍 Verificando contenido de usuarios.component.ts...
echo.

:: Verificar que tenga @Component
findstr "@Component" "src\app\components\usuarios\usuarios.component.ts" > nul
if %errorlevel% equ 0 (
    echo ✅ Tiene decorador @Component
) else (
    echo ❌ ERROR: Falta decorador @Component
)

:: Verificar que sea una clase exportada
findstr "export class UsuariosComponent" "src\app\components\usuarios\usuarios.component.ts" > nul
if %errorlevel% equ 0 (
    echo ✅ Es una clase exportada
) else (
    echo ❌ ERROR: No es una clase exportada
)

echo.
echo 🔍 Verificando imports en app.module.ts...
echo.

:: Verificar que importe UsuariosComponent
findstr "import.*UsuariosComponent" "src\app\app.module.ts" > nul
if %errorlevel% equ 0 (
    echo ✅ Importa UsuariosComponent
) else (
    echo ❌ ERROR: No importa UsuariosComponent
)

:: Verificar que lo declare
findstr "UsuariosComponent" "src\app\app.module.ts" | findstr "declarations" > nul
if %errorlevel% equ 0 (
    echo ✅ Declara UsuariosComponent
) else (
    echo ❌ ERROR: No declara UsuariosComponent
)

echo.
echo ============================================
echo  EJECUTANDO VERIFICACIÓN DE ANGULAR CLI
echo ============================================
echo.

:: Intentar compilar
echo 🔨 Compilando proyecto...
npx ng version
if %errorlevel% equ 0 (
    echo ✅ Angular CLI funciona
) else (
    echo ❌ Angular CLI tiene problemas
)

echo.
echo 🚀 Si todo está bien, ejecuta: npx ng serve
echo ============================================
pause