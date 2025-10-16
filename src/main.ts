import { bootstrapApplication } from '@angular/platform-browser';
import { appConfig } from './app/app.config';
import { AppComponent } from './app/app.component';
import { SafButton, SafIcon, SafCheckbox, SafCheckboxGroup, SafTextField, SafLogo   } from '@saffron/core-components';

SafButton();
SafIcon();
SafCheckbox();
SafCheckboxGroup();
SafTextField();
SafLogo();

bootstrapApplication(AppComponent, appConfig)
  .catch((err) => console.error(err));
