# Demo

Angular project with Saffron Styles integration.

## Prerequisites

- Node.js (version 18 or higher)
- npm (version 9 or higher)

## Installation

### 1. Clone the repository

```bash
git clone <repository-url>
cd demo
```

### 2. Install dependencies

```bash
npm install
```

### 3. Saffron Styles Configuration

Saffron libraries are already included in the project dependencies:

- `@saffron/core-components`: ^3.12.0
- `@saffron/core-styles`: ^3.6.1

Saffron styles are automatically imported in `angular.json`:

```json
"styles": [
  "node_modules/@saffron/core-styles/dist/index.css",
  "src/styles.scss"
]
```

For detailed Saffron installation instructions, please refer to the [Saffron Installation Guide](https://saffron.thomsonreuters.com/?path=/docs/get-started-developing-installing-saffron--docs).

## Running the Project

### Development server

To start the development server:

```bash
npm start
```

or

```bash
ng serve
```

Navigate to `http://localhost:4200/`. The application will automatically reload if you change any of the source files.

### Production build

To build the project for production:

```bash
npm run build
```

The build artifacts will be stored in the `dist/` directory.

### Running tests

To execute the unit tests via Karma:

```bash
npm test
```

## Technologies Used

- **Angular**: ^17.3.0
- **Saffron Core Components**: ^3.12.0
- **Saffron Core Styles**: ^3.6.1
- **TypeScript**: ~5.4.2
- **RxJS**: ~7.8.0


## Available Scripts

- `npm start` - Starts the development server
- `npm run build` - Builds the project for production
- `npm run watch` - Builds the project in development mode with watch
- `npm test` - Runs unit tests

## Using Saffron Components

To use Saffron components in your application, import them in your components:

```typescript
import { Component } from '@angular/core';
import { SaffronButtonComponent } from '@saffron/core-components';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [SaffronButtonComponent],
  template: `
    <saffron-button>Click me</saffron-button>
  `
})
export class AppComponent {}
```

## Additional Documentation

- [Angular Documentation](https://angular.io/docs)
- [Saffron Documentation](https://saffron.thomsonreuters.com/?path=/docs/home--docs)
- [Saffron Installation Guide](https://saffron.thomsonreuters.com/?path=/docs/get-started-developing-installing-saffron--docs)

## Support

For issues or questions, please open an issue in the repository.
