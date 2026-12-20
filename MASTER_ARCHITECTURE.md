# Master Architecture

This document describes the intended architecture of Jenga Digital.

**Reading rule:** Only items listed in `DECISIONS.md` are approved. Everything else here is **PROPOSED** and may change. Proposed items must not be built until they are approved and recorded in `DECISIONS.md`.

## 1. Approved vs proposed

### Approved (see DECISIONS.md)

- Jenga Digital is a modular platform with shared infrastructure built before products.
- TypeScript is the primary language.
- GitHub is the source of truth.
- Development is mobile-first (Android phone).
- Tooling roles: ChatGPT, Claude, SPCK, GitHub, Termux, Cloudflare, Cloudinary.
- Work proceeds in phases and small batches.

### Proposed (not yet approved)

Everything in sections 3 to 9 below.

## 2. Modular platform vision

Jenga Digital is a central platform that supports many independent business systems. Each product (for example Jenga Web or Jenga Flow) should be customizable per business while reusing the same shared infrastructure.

## 3. Shared infrastructure vs independent products (PROPOSED)

- **Shared infrastructure:** common services every product relies on (identity, configuration, licensing, media, integration, system registration). Built first.
- **Independent products:** business systems built later on top of shared services. A product should not depend on the internals of another product.

## 4. Multi-tenant architecture (PROPOSED)

- A tenant represents one business or organization using the platform.
- Tenant data is logically isolated from other tenants.
- A tenant may enable one or more products.
- Exact isolation mechanism, data model, and identifiers are not yet decided.

## 5. Shared services (PROPOSED)

- **System registration:** records which products and tenants exist and what each is enabled for.
- **Identity:** authentication and authorization of users within tenants.
- **Configuration:** per-tenant and per-product settings, kept separate from code.
- **Licensing:** controls which products or features a tenant may use.
- **Media:** shared handling of images and files, intended to use Cloudinary.
- **Integration:** a controlled way for products and external systems to exchange data.

No service has a defined interface, schema, or endpoint yet.

## 6. Intended Cloudflare architecture (PROPOSED)

- Git-connected deployment from GitHub.
- Cloudflare Pages for frontends.
- Cloudflare Workers for server-side logic.
- Cloudflare D1 for relational data.

No Cloudflare project, Worker, or database has been created.

## 7. Development constraints

- All work must be doable from an Android phone with SPCK and Termux.
- Work is delivered in small batches with complete files.

## 8. Open questions (for ChatGPT architecture specs)

- Tenant isolation strategy.
- Identity and session approach.
- Licensing model.
- Repository layout (single repo vs workspace layout).

## 9. Change process

Moving anything from Proposed to Approved requires the owner's approval and an entry in `DECISIONS.md`.