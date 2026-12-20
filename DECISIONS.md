# Decisions

This file records **approved** decisions only. Nothing here may be added without the owner's approval. Proposed architecture lives in `MASTER_ARCHITECTURE.md`.

## D-001: Platform approach

Jenga Digital is a modular platform. Shared infrastructure is developed before individual products.

## D-002: Mobile-first development workflow

The owner works primarily from an Android phone. No laptop or desktop may be assumed. All workflows must be practical on a phone.

## D-003: Approved tools and roles

- ChatGPT: architecture, specifications, independent review.
- Claude: implementation in small batches.
- SPCK Editor: manual file creation/editing, Git commits and pushes.
- GitHub: source control and permanent project documentation.
- Termux: testing, builds, debugging, command-line operations.
- Cloudflare: Git-connected deployment, Pages, Workers and D1.
- Cloudinary: shared media infrastructure.

## D-004: Primary language

TypeScript is the primary programming language.

## D-005: Source of truth

GitHub is the source of truth for code and project documentation.

## D-006: Work in phases and batches

Development proceeds in phases made of small batches. Work does not continue to the next batch until the owner approves.