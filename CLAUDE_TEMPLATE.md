# CLAUDE.md Template
# Copy this to your project root as CLAUDE.md and customize

# Project: [PROJECT_NAME]

## Overview
[One-paragraph description of what this project does]

## Tech Stack
- Language: [e.g., TypeScript, Python]
- Framework: [e.g., Next.js, FastAPI]
- Database: [e.g., PostgreSQL, MongoDB]
- Infrastructure: [e.g., AWS, Vercel]

## Quick Commands
```bash
# Development
[command]        # Start dev server

# Testing
[command]        # Run all tests
[command]        # Run single test file

# Linting/Formatting
[command]        # Lint code
[command]        # Format code

# Build/Deploy
[command]        # Build for production
[command]        # Deploy
```

## Architecture

### Directory Structure
```
src/
├── components/   # [describe]
├── lib/          # [describe]
├── pages/        # [describe]
└── utils/        # [describe]
```

### Key Patterns
- [Pattern 1: e.g., "All API routes go through middleware in src/middleware/"]
- [Pattern 2: e.g., "State management uses Zustand stores in src/stores/"]
- [Pattern 3: e.g., "Database queries use repository pattern in src/repositories/"]

## Code Conventions

### Naming
- Files: [e.g., kebab-case for files, PascalCase for components]
- Functions: [e.g., camelCase, verb-first for actions]
- Constants: [e.g., SCREAMING_SNAKE_CASE]

### Style
- [e.g., "Prefer named exports over default exports"]
- [e.g., "Use async/await over .then() chains"]
- [e.g., "Colocate tests with source files as *.test.ts"]

### Imports
- [e.g., "Use absolute imports with @/ prefix"]
- [e.g., "Order: external deps, internal modules, relative imports"]

## Common Pitfalls
<!-- Update this section whenever Claude makes a mistake -->
<!-- Say: "Update CLAUDE.md so you don't make that mistake again" -->

- [ ] [Pitfall 1: e.g., "Don't forget to run migrations after schema changes"]
- [ ] [Pitfall 2: e.g., "The auth middleware must be applied before rate limiting"]

## Environment Variables
```
# Required
[VAR_NAME]       # [description]

# Optional
[VAR_NAME]       # [description, default value]
```

## Testing Strategy
- Unit tests: [where they live, how to run]
- Integration tests: [where they live, how to run]
- E2E tests: [where they live, how to run]

## Notes Directory
Task-specific context is maintained in `docs/notes/`. Update after every PR.

---

## Self-Improvement Log
<!-- Claude will append learnings here -->
