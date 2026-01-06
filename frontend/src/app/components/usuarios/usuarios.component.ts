import { Component, OnInit } from '@angular/core';
import { UsuarioService, Usuario } from '../../services/usuarios.service';

@Component({
  selector: 'app-usuarios',
  templateUrl: './usuarios.component.html',
  styleUrls: ['./usuarios.component.css']
})
export class UsuariosComponent implements OnInit {
  
  // Datos del formulario
  nuevoUsuario: Usuario = {
    nombre: '',
    email: '',
    password: ''
  };
  
  // Lista de usuarios
  usuarios: Usuario[] = [];
  
  // Estado
  mensaje: string = '';
  error: string = '';
  cargando: boolean = false;
  servidorConectado: boolean = false;
  
  constructor(private usuarioService: UsuarioService) {}
  
  ngOnInit(): void {
    this.probarConexion();
    this.cargarUsuarios();
  }
  
  // Probar conexión con backend
  probarConexion(): void {
    this.cargando = true;
    this.error = '';
    
    this.usuarioService.healthCheck().subscribe({
      next: (respuesta: string) => {
        console.log('✅ Conexión exitosa:', respuesta);
        this.servidorConectado = true;
        this.mensaje = 'Conectado al servidor Spring Boot';
        this.cargando = false;
        
        // Ocultar mensaje después de 3 segundos
        setTimeout(() => {
          this.mensaje = '';
        }, 3000);
      },
      error: (error: Error) => {
        console.error('❌ Error de conexión:', error);
        this.servidorConectado = false;
        this.error = error.message;
        this.cargando = false;
      }
    });
  }
  
  // Guardar nuevo usuario
  guardarUsuario(): void {
    // Validar formulario
    if (!this.validarFormulario()) {
      this.error = 'Por favor completa todos los campos correctamente';
      return;
    }
    
    this.cargando = true;
    this.error = '';
    this.mensaje = '';
    
    console.log('💾 Guardando usuario:', this.nuevoUsuario);
    
    this.usuarioService.crearUsuario(this.nuevoUsuario).subscribe({
      next: (usuarioGuardado: Usuario) => {
        console.log('✅ Usuario guardado:', usuarioGuardado);
        
        // Mostrar mensaje de éxito
        this.mensaje = `Usuario "${usuarioGuardado.nombre}" creado exitosamente`;
        
        // Limpiar formulario
        this.nuevoUsuario = { nombre: '', email: '', password: '' };
        
        // Actualizar lista
        this.cargarUsuarios();
        
        this.cargando = false;
        
        // Ocultar mensaje después de 5 segundos
        setTimeout(() => {
          this.mensaje = '';
        }, 5000);
      },
      error: (error: Error) => {
        console.error('❌ Error al guardar:', error);
        this.error = error.message;
        this.cargando = false;
      }
    });
  }
  
  // Cargar lista de usuarios
  cargarUsuarios(): void {
    this.cargando = true;
    
    this.usuarioService.obtenerUsuarios().subscribe({
      next: (usuarios: Usuario[]) => {
        console.log('📋 Usuarios cargados:', usuarios);
        this.usuarios = usuarios;
        this.cargando = false;
      },
      error: (error: Error) => {
        console.error('❌ Error al cargar usuarios:', error);
        this.error = error.message;
        this.cargando = false;
      }
    });
  }
  
  // Eliminar usuario
  eliminarUsuario(id: number | undefined, nombre: string): void {
    if (!id) return;
    
    if (confirm(`¿Estás seguro de eliminar a "${nombre}"?`)) {
      // Por ahora solo mostramos mensaje
      // Más adelante implementaremos la eliminación real
      this.mensaje = `Función de eliminar pendiente para "${nombre}"`;
      
      setTimeout(() => {
        this.mensaje = '';
      }, 3000);
    }
  }
  
  // Validar formulario
  validarFormulario(): boolean {
    return this.nuevoUsuario.nombre.trim().length >= 3 &&
           this.nuevoUsuario.email.includes('@') &&
           this.nuevoUsuario.email.includes('.') &&
           this.nuevoUsuario.password.trim().length >= 6;
  }
  
  // Limpiar mensajes
  limpiarMensajes(): void {
    this.mensaje = '';
    this.error = '';
  }
}