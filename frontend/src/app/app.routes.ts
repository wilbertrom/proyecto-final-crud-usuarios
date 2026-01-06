import { Routes } from '@angular/router';
import { UsuariosComponent } from './components/usuarios/usuarios.component';

export const appRoutes: Routes = [
  { path: '', component: UsuariosComponent },
  { path: 'usuarios', component: UsuariosComponent },
  { path: '**', redirectTo: '', pathMatch: 'full' }
];