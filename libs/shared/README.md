# Shared Library for Log Analytics Platform

This library contains shared interfaces, types, enums, and constants used across all microservices in the Log Analytics Platform.

## Usage

```typescript
import { ILogEntry, LogLevel } from '@log-analytics/shared';
```

## Structure

- `interfaces/` - TypeScript interfaces
- `enums/` - Shared enumerations
- `types/` - Type definitions
- `constants/` - Shared constants

## Development

```bash
# Build the library
npm run build

# Watch for changes
npm run build:watch

# Clean build artifacts
npm run clean
```