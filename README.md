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
| Source control and documentation | GitHub (source of truth) |
| Hosting and deployment | Cloudflare (Git-connected): Pages, Workers, D1 |
| Shared media | Cloudinary |
| Manual editing and Git | SPCK Editor (Android) |
| Testing, builds, debugging | Termux (Android) |
| Architecture, specs, review | ChatGPT |
| Implementation in small batches | Claude |

Nothing in this stack has been installed or configured in the repository yet.

## Current development status

- Current phase: Phase 01 (in progress)
- Current batch: Batch 01.1, Repository Governance and Project Documentation
- Batch 01.1 status: pending implementation until verified by the owner
- No application code, database, or deployment exists yet.

See `PHASE_STATUS.md` for the live status of every phase and batch.

## Repository documentation guide

| File | Purpose |
| --- | --- |
| `README.md` | Project introduction (this file) |
| `MASTER_ARCHITECTURE.md` | Platform vision, with approved vs proposed architecture clearly separated |
| `PHASE_STATUS.md` | Status of all 12 infrastructure phases and each batch |
| `DECISIONS.md` | Approved decisions only |
| `HANDOFF.md` | Current state and exact next steps for the next Claude account |
| `docs/DEVELOPMENT_WORKFLOW.md` | Roles and the manual mobile workflow |
| `docs/PHASE_MANAGEMENT.md` | Phase/batch system, acceptance criteria, handoff rules |

New contributors and new Claude accounts should read `HANDOFF.md` first, then `PHASE_STATUS.md`.