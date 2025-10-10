import { Component } from '@angular/core';

@Component({
  selector: 'app-about',
  standalone: true,
  template: `
    <div>
      <h1>About Page</h1>
      <p>This is the about page content.</p>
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
export class AboutComponent {
}
