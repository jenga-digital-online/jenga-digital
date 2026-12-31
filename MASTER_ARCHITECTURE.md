# Master Architecture

This document describes the intended architecture of Jenga Digital.

**Reading rule:** Only items listed in `DECISIONS.md` are approved. Everything else here is **PROPOSED** or **ESTABLISHED (not a decision)** and may change. Proposed items must not be built until they are approved and recorded in `DECISIONS.md`.

## 1. Approved vs proposed

### Approved (see DECISIONS.md)

- Jenga Digital is a modular platform with shared infrastructure built before products (D-001).
- Development is mobile-first, from an Android phone (D-002).
- Tooling roles: ChatGPT, Claude, SPCK, GitHub, Termux, Cloudflare, Cloudinary (D-003).
- TypeScript is the primary language (D-004).
- GitHub is the source of truth (D-005).
- Work proceeds in phases and small batches (D-006).
- npm is the package manager and npm workspaces is the workspace strategy; active workspaces are `apps/*` and `packages/*` (D-007).
- TypeScript foundation conventions: `@jenga/` private packages, shared strict `tsconfig.base.json`, a `typecheck` script per workspace (D-008).

### Established, not recorded as a decision

- The repository directory structure (section 3). It was established in Batch 01.2, which the owner approved. Whether it should also be recorded as an approved architectural decision is awaiting owner confirmation (see `HANDOFF.md`).
- Phase 02 ("Core Platform Architecture") is defined and its scope approved by the owner on 21 December 2026, as a documentation-only phase. It is in progress: Batches 02.1 and 02.2 were approved by the owner; Batch 02.3 was authorized and delivered and is awaiting owner review; Batches 02.4 and 02.5 are not started. See `PHASE_STATUS.md` and `docs/architecture/PHASE_02_SPECIFICATION.md`. The scope is approved; the architecture it produces is PROPOSED until recorded in `DECISIONS.md`.
- The 12-phase infrastructure roadmap (titles and sequence) was agreed by the owner and is recorded in `PHASE_STATUS.md`. Only Phases 01 and 02 are defined in detail.
- The four documents `PLATFORM_OVERVIEW.md`, `DOMAIN_MODEL.md`, `CORE_CONCEPTS.md` and `PLATFORM_BOUNDARIES.md` in `docs/architecture/` hold proposed architecture, not owner-approved decisions. The first and third were refined in Batch 02.1, the second in Batches 02.2 and 02.3, and the fourth remains a preliminary planning draft pending Batch 02.4.

### Proposed (not yet approved, except where marked Approved)

Everything in sections 4 to 10 below.

## 2. Modular platform vision

Jenga Digital is a central platform that supports many independent business systems. Each product (for example Jenga Web or Jenga Flow) should be customizable per business while reusing the same shared infrastructure.

## 3. Repository structure (established in Batch 01.2)

- `apps/`: platform applications (`platform-web`, `platform-api`).
- `packages/`: shared platform packages (`contracts`, `platform-core`, `ui`, `module-kit`).
- `modules/`: future independent products, kept separate from the platform. Not an active workspace.
- `infrastructure/`: future Cloudflare and Cloudinary configuration.
- `docs/`: documentation (`architecture/`, `development/`, `batches/`, plus workflow documents).
- `scripts/`: delivery tooling for installing batch ZIPs; future automation and maintenance scripts.

Each directory has its own `README.md`. Only placeholders exist for the platform itself; no platform functionality is implemented.

## 4. Shared infrastructure vs independent products (PROPOSED)

- **Shared infrastructure:** common services every product relies on (identity, configuration, licensing, media, integration, system registration). Built first.
- **Independent products:** business systems built later on top of shared services. A product should not depend on the internals of another product.

Terminology: see `docs/architecture/CORE_CONCEPTS.md`. In these documents "system" and "product" are used as working synonyms for the same concept (T-01, not decided).

## 5. Multi-tenant architecture (PROPOSED)

- A tenant represents one business or organization using the platform.
- Tenant data is logically isolated from other tenants.
- A tenant may enable one or more products.
- Exact isolation mechanism, data model, and identifiers are not yet decided.

Note: whether a tenant is the same thing as an organization is an open question (O-02 in `docs/architecture/PHASE_02_SPECIFICATION.md`). The first bullet above does not settle it. Batch 02.3 proposes, without owner approval, that Organization and Tenant are distinct concepts with one Tenant per Organization (`docs/architecture/DOMAIN_MODEL.md` section 8.2). If the owner approves, the first bullet would be reworded.

## 6. Shared services (PROPOSED)

- **System registration:** records which products and tenants exist and what each is enabled for.
- **Identity:** authentication and authorization of users within tenants.
- **Configuration:** per-tenant and per-product settings, kept separate from code.
- **Licensing:** controls which products or features a tenant may use.
- **Media:** shared handling of images and files, intended to use Cloudinary.
- **Integration:** a controlled way for products and external systems to exchange data.

No service has a defined interface, schema, or endpoint yet.

## 7. Intended Cloudflare architecture (PROPOSED)

- Git-connected deployment from GitHub.
- Cloudflare Pages for frontends.
- Cloudflare Workers for server-side logic.
- Cloudflare D1 for relational data.

No Cloudflare project, Worker, or database has been created.

## 8. Development constraints

> **Approved (D-002, D-006):** Development must be mobile-first and doable from an Android phone; work proceeds in small batches.
> All other items in this section remain proposed and not yet approved.

- All work must be doable from an Android phone with SPCK and Termux.
- Work is delivered in small batches with complete files.

## 9. Open questions (for ChatGPT architecture specs)

- Tenant isolation strategy.
- Identity and session approach.
- Licensing model.
- Whether the directory structure in section 3 is recorded as an approved decision.
- Detailed scope of Phases 03 to 12 (roadmap titles are agreed, but no detailed specification exists). Phase 02 is defined (documentation only, in progress); its open architecture questions O-01 to O-11 are in `docs/architecture/PHASE_02_SPECIFICATION.md`, and its terminology questions T-01 to T-10 are in `docs/architecture/CORE_CONCEPTS.md`.

## 10. Change process

Moving anything from Proposed or Established to Approved requires the owner's approval and an entry in `DECISIONS.md`.
