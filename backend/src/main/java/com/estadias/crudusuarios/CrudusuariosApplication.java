package com.estadias.crudusuarios;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class CrudusuariosApplication {

	public static void main(String[] args) {
		SpringApplication.run(CrudusuariosApplication.class, args);
		System.out.println("✅ API de Usuarios iniciada en http://localhost:8080");
		System.out.println("📊 Endpoints disponibles:");
		System.out.println("  GET  http://localhost:8080/api/usuarios");
		System.out.println("  POST http://localhost:8080/api/usuarios");
		System.out.println("  GET  http://localhost:8080/api/usuarios/health");
	}

}