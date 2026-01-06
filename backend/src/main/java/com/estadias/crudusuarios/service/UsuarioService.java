package com.estadias.crudusuarios.service;

import com.estadias.crudusuarios.entity.Usuario;
import com.estadias.crudusuarios.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class UsuarioService {

    @Autowired
    private UsuarioRepository usuarioRepository;

    // Obtener todos los usuarios
    @Transactional(readOnly = true)
    public List<Usuario> obtenerTodos() {
        return usuarioRepository.findAll();
    }

    // Obtener usuario por ID
    @Transactional(readOnly = true)
    public Usuario obtenerPorId(Long id) {
        Optional<Usuario> usuario = usuarioRepository.findById(id);
        if (usuario.isEmpty()) {
            throw new RuntimeException("Usuario no encontrado con ID: " + id);
        }
        return usuario.get();
    }

    // Guardar nuevo usuario
    public Usuario guardar(Usuario usuario) {
        // Validaciones básicas
        if (usuario.getNombre() == null || usuario.getNombre().trim().isEmpty()) {
            throw new RuntimeException("El nombre es requerido");
        }
        
        if (usuario.getEmail() == null || usuario.getEmail().trim().isEmpty()) {
            throw new RuntimeException("El email es requerido");
        }
        
        if (usuario.getPassword() == null || usuario.getPassword().trim().isEmpty()) {
            throw new RuntimeException("La contraseña es requerida");
        }
        
        // Verificar si el email ya existe
        Optional<Usuario> usuarioExistente = usuarioRepository.findByEmail(usuario.getEmail());
        if (usuarioExistente.isPresent()) {
            throw new RuntimeException("El email " + usuario.getEmail() + " ya está registrado");
        }
        
        return usuarioRepository.save(usuario);
    }

    // Actualizar usuario existente
    public Usuario actualizar(Long id, Usuario usuarioActualizado) {
        // Buscar usuario existente
        Usuario usuarioExistente = obtenerPorId(id);
        
        // Verificar si el email cambió y ya existe
        if (!usuarioExistente.getEmail().equals(usuarioActualizado.getEmail())) {
            Optional<Usuario> usuarioConEmail = usuarioRepository.findByEmail(usuarioActualizado.getEmail());
            if (usuarioConEmail.isPresent()) {
                throw new RuntimeException("El email " + usuarioActualizado.getEmail() + " ya está registrado");
            }
        }
        
        // Actualizar campos
        usuarioExistente.setNombre(usuarioActualizado.getNombre());
        usuarioExistente.setEmail(usuarioActualizado.getEmail());
        
        // Solo actualizar password si se proporcionó uno nuevo
        if (usuarioActualizado.getPassword() != null && 
            !usuarioActualizado.getPassword().trim().isEmpty()) {
            usuarioExistente.setPassword(usuarioActualizado.getPassword());
        }
        
        return usuarioRepository.save(usuarioExistente);
    }

    // Eliminar usuario
    public void eliminar(Long id) {
        // Verificar que el usuario existe
        if (!usuarioRepository.existsById(id)) {
            throw new RuntimeException("Usuario no encontrado con ID: " + id);
        }
        
        usuarioRepository.deleteById(id);
    }

    // Buscar por email
    @Transactional(readOnly = true)
    public Optional<Usuario> buscarPorEmail(String email) {
        return usuarioRepository.findByEmail(email);
    }

    // Verificar si existe un email
    @Transactional(readOnly = true)
    public boolean existeEmail(String email) {
        return usuarioRepository.existsByEmail(email);
    }
}