# Proyecto CRUD Completo - Gestión de Usuarios

## Autor
Wilbert Romero Paredes

## Descripción
Proyecto completo de CRUD (Create, Read, Update, Delete) para gestión de usuarios desarrollado con tecnologías modernas:

- Backend: Spring Boot 3 + PostgreSQL
- Frontend: Angular 17
- Base de datos: PostgreSQL

## Estructura del proyecto
MiProyectoCRUD/
├── backend/     # API REST Spring Boot
├── frontend/    # Aplicación Angular
└── README.md    # Este archivo

## Requisitos previos
- Java 17 o superior
- Node.js 18 o superior
- PostgreSQL 15 o superior
- Angular CLI 17 o superior
- Maven 3.8 o superior

## Instalación y ejecución

### 1. Configurar base de datos PostgreSQL
```sql
CREATE DATABASE crudusuarios;
2. Ejecutar Backend (Spring Boot)
bash
cd backend
# Configurar credenciales de PostgreSQL en src/main/resources/application.properties
# Ejecutar el servidor
mvn spring-boot:run
# O usar el archivo batch
run-spring.bat
3. Ejecutar Frontend (Angular)
bash
cd frontend
# Instalar dependencias
npm install
# Iniciar servidor de desarrollo
ng serve --open
# O usar el archivo batch
start-angular.bat
Endpoints de la API REST
GET http://localhost:8080/api/usuarios - Obtener todos los usuarios

GET http://localhost:8080/api/usuarios/{id} - Obtener usuario por ID

POST http://localhost:8080/api/usuarios - Crear nuevo usuario

PUT http://localhost:8080/api/usuarios/{id} - Actualizar usuario

DELETE http://localhost:8080/api/usuarios/{id} - Eliminar usuario

Tecnologías utilizadas
Backend
Spring Boot 3.1.5

Spring Data JPA

PostgreSQL Driver

Hibernate ORM

Lombok

Spring Web

Spring Validation

Frontend
Angular 17

TypeScript

RxJS

HTML5/CSS3

Bootstrap (opcional)
Estructura de código
Backend
text
src/main/java/com/estadias/crudusuarios/
├── controller/     # UsuarioController.java
├── model/          # Usuario.java (Entidad)
├── repository/     # UsuarioRepository.java
├── service/        # UsuarioService.java e implementación
└── exception/      # Manejo de excepciones
text
src/app/
├── components/usuarios/    # Componente principal
├── services/              # Servicio de usuarios
├── models/                # Interfaces TypeScript
└── app.module.ts         # Módulo principal