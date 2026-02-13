# AGENTS.md

## Repo purpose
The frontend is a [Next.js](https://nextjs.org/) application that is composed by two layers.

## Tech stack
- Node.js
- Docker

## Build / test / lint / run (best-effort)

### Bootstrap
- `npm install`

### Build
- `npm run build`

### Test
- (not detected; check README/Makefile/package scripts)

### Lint / format
- `npm run lint`

### Run
- `npm run start`
- `npm run dev`

## Project layout (where to look)
- Start with `README.md` and `.github/workflows/`.
- Common conventions (if present): `src/`, `lib/`, `cmd/`, `internal/`, `packages/`.
- Look for build entrypoints: `Makefile`, `package.json`, `go.mod`, `pyproject.toml`.

## CI / workflows
- `build-frontend-service.yml`

## Common gotchas
- Some commands above are **best-effort guesses** based on repository signals; prefer README/Makefile/package scripts when they disagree.
- If CI fails, check workflow logs for exact tool versions and required secrets.
