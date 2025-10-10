import { Component } from '@angular/core';

@Component({
  selector: 'app-home',
  standalone: true,
  template: `
    <div>
      <h1>Welcome to the Home Page</h1>
      <p>This is the home page content.</p>
    </div>
  `,
  styles: [`
    h1 {
      font-family: Lato;
      color: #333;
    }
    div {
      padding: 20px;
    }
  `]
})
export class HomeComponent {
}
