import { Routes } from '@angular/router';
import { HomeComponent } from './home.component';

export const routes: Routes = [
<<<<<<< Updated upstream
  { path: '', pathMatch: 'full', redirectTo: 'home' },
  { path: '**', redirectTo: '' }
=======
  { path: '', component: HomeComponent }
>>>>>>> Stashed changes
];
