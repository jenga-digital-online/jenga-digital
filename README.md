# Jenga Digital

Jenga Digital is a long-term, modular digital business platform. It is a central technology foundation that will support multiple independent, customizable business systems.

## Vision and objectives

- Build shared infrastructure first, then products on top of it.
- Allow each business system to be independent and customizable.
- Keep the project buildable and maintainable from an Android phone.
- Keep all project knowledge in the repository so any developer or Claude account can resume work.

Possible future products (not yet approved or started):

- Jenga Web
- Jenga Flow
- Jenga Edu
- Jenga Commerce
- Jenga Connect
- Jenga Insight

## Technology stack

| Area | Tool |
| --- | --- |
| Primary language | TypeScript |
| Package manager and workspaces | npm and npm workspaces |
| Source control and documentation | GitHub (source of truth) |
| Hosting and deployment | Cloudflare (Git-connected): Pages, Workers, D1 |
| Shared media | Cloudinary |
| Manual editing and Git | SPCK Editor and Termux (Android) |
| Testing, builds, debugging | Termux (Android) |
| Architecture, specs, review | ChatGPT |
| Implementation in small batches | Claude |

Installed so far: TypeScript, via npm workspaces. Cloudflare, Cloudinary and all other services are not yet configured.

Last recorded validation: Node.js v26.15.1 and npm 12.2.3 in Termux (Batches 01.3 and 01.4).

## Current development status

Full details and evidence are in `PHASE_STATUS.md`.

- Phase 01 (Repository Governance and Foundation): closed by the owner on 21 December 2026.
- Phase 02 (Core Platform Architecture): defined and approved by the owner on 21 December 2026 as a documentation-only phase. Implementation has not started, and Batch 02.1 needs the owner's explicit authorization.
- Batch 01.1 (documentation): implemented; approval not recorded, awaiting owner confirmation.
- Batch 01.2 (monorepo skeleton): implemented and approved.
- Batch 01.3 (TypeScript foundation): implemented, tested and approved.
- Batch 01.4 (foundation hardening and validation): implemented, tested and approved.
- Batch 01.5 (repository governance completion): implemented (documentation) and approved by the owner on 21 December 2026.
- Phases 03 to 12 are undefined placeholders. Each phase must be defined and approved by the owner before any implementation begins.
- No application code, database, or deployment exists yet.

## Repository structure

This structure was established in Batch 01.2 and contains placeholders only. It is not yet recorded as an approved architectural decision; see `HANDOFF.md`.

| Directory | Purpose |
| --- | --- |
| `apps/` | Platform applications: `platform-web` (future Pages app), `platform-api` (future Workers API) |
| `packages/` | Shared platform packages: `contracts`, `platform-core`, `ui`, `module-kit` |
| `modules/` | Future independent Jenga products, kept separate from the platform |
| `infrastructure/` | Future Cloudflare and Cloudinary configuration |
| `docs/` | Documentation: `architecture/`, `development/`, `batches/`, plus workflow documents |
| `scripts/` | Future automation and maintenance scripts |

Each directory has its own `README.md` explaining its responsibility.

## Working with the workspaces

The repository uses npm workspaces (`apps/*` and `packages/*`). Run these from the repository root:

- `npm install` installs dependencies.
- `npm run typecheck` type-checks every workspace.
- `npm run workspaces:list` lists the six workspaces.
- `npm run validate` runs the type check and lists the workspaces.

Workspaces: `@jenga/platform-web`, `@jenga/platform-api`, `@jenga/contracts`, `@jenga/platform-core`, `@jenga/ui`, `@jenga/module-kit`. They contain only placeholder source files.

## Repository documentation guide

| File | Purpose |
| --- | --- |
| `README.md` | Project introduction (this file) |
| `MASTER_ARCHITECTURE.md` | Platform vision, with approved vs proposed architecture clearly separated |
| `PHASE_STATUS.md` | Status of all 12 infrastructure phases and each batch |
| `DECISIONS.md` | Approved decisions only |
| `HANDOFF.md` | Current state, owner decisions required, and next steps for the next Claude account |
| `docs/DEVELOPMENT_WORKFLOW.md` | Roles and the mobile workflow |
| `docs/PHASE_MANAGEMENT.md` | Phase/batch system, status vocabulary, approval and handoff rules |
| `docs/architecture/PHASE_02_SPECIFICATION.md` | Formal Phase 02 definition (documentation only; Phase 02 not started) |

New contributors and new Claude accounts should read `HANDOFF.md` first, then `PHASE_STATUS.md`, and must inspect the actual repository before changing anything. No batch or phase may start without owner approval.
