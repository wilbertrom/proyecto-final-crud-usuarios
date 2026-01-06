package com.estadias.crudusuarios.repository;

import com.estadias.crudusuarios.entity.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;

@Repository
public interface UsuarioRepository extends JpaRepository<Usuario, Long> {
    
    // Método para buscar por email
    Optional<Usuario> findByEmail(String email);
    
    // Método para verificar si existe un email
    boolean existsByEmail(String email);
}