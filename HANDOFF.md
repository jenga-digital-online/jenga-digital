# Handoff

## Project identity

Jenga Digital: a long-term modular digital business platform with shared infrastructure and future independent products. Owner works from an Android phone (SPCK, GitHub, Termux). Primary language: TypeScript. Package manager: npm with npm workspaces. Cloudflare (Pages, Workers, D1) and Cloudinary are the approved services but are not configured.

Repository: https://github.com/jenga-digital-online/jenga-digital (branch `main`)

## Access status

- GitHub access works for the owner; commits and pushes succeed from both SPCK and Termux.
- ChatGPT has directly inspected the repository through its connected GitHub integration.
- Some Claude sessions cannot reach GitHub or run npm. Do not assume access either way: inspect the repository, and report what you could not check.

## Delivery tooling (ZIP workflow)

Batches can be delivered as a ZIP and installed in Termux with one command. Commit 7c67adc ("tooling: add ZIP-based batch installer workflow") added `scripts/install-batch-zip.sh`, `scripts/build-batch-zip.sh` and `docs/development/BATCH_ZIP_WORKFLOW.md`. The owner has used it successfully on the phone for Batches 02.1 and 02.2. This is delivery tooling, not a numbered batch. It never stages, commits or pushes: the owner reviews the diff and does that manually.

## Current phase and batch

- Phase 01 ("Repository Governance and Foundation") is **Closed** (owner decision, 21 December 2026).
- Phase 02 ("Core Platform Architecture") is **Defined and owner-approved** (21 December 2026) and is **In progress**. Phase 02 closure is **pending** and needs an explicit owner decision.
- **Batch 02.1** (commit b6dd755) is **approved by the owner** (stated in the Batch 02.2 authorization; the approval date was not stated).
- **Batch 02.2** (commit 2e59878) is **approved by the owner** on 30 December 2026 (stated in the Batch 02.3 authorization).
- **Batch 02.3 (Organization, Tenant and Multi-System Model)** was authorized by the owner on 30 December 2026 and is **implemented (documentation) and awaiting owner review**. It is not approved and not closed.
- **Batches 02.4 and 02.5 are Not started.** Each needs the owner's explicit authorization.
- The next permitted action is owner review of Batch 02.3, then awaiting the owner's explicit authorization before Batch 02.4.

## Approved 12-phase roadmap

Titles and sequence were agreed by the owner. Only Phases 01 and 02 have been defined in detail. Phases 03 to 12 have no detailed specification, are Not started, and are not approved for implementation.

| Phase | Title | Status |
| --- | --- | --- |
| 01 | Repository Governance and Foundation | Closed |
| 02 | Core Platform Architecture | Defined and owner-approved; In progress; closure pending |
| 03 | Database and Data Architecture | Not started; not defined in detail |
| 04 | Identity and Access Management | Not started; not defined in detail |
| 05 | System Registration and Lifecycle | Not started; not defined in detail |
| 06 | Customization and Configuration Engine | Not started; not defined in detail |
| 07 | Media and File Infrastructure | Not started; not defined in detail |
| 08 | Licensing, Plans and Entitlements | Not started; not defined in detail |
| 09 | Platform APIs and Integration Framework | Not started; not defined in detail |
| 10 | Platform Administration and Operations | Not started; not defined in detail |
| 11 | Security, Testing and Recovery | Not started; not defined in detail |
| 12 | Platform Shell and Developer Handover | Not started; not defined in detail |

## Phase 01 batch status

| Batch | Implemented | Tested | Approved by owner |
| --- | --- | --- | --- |
| 01.1 | Yes | Documentation only | Not recorded; awaiting owner confirmation |
| 01.2 | Yes | Structure only; reviewed | Yes |
| 01.3 | Yes | Yes | Yes |
| 01.4 | Yes | Yes | Yes |
| 01.5 | Yes (documentation) | Consistency review only | Yes (21 December 2026) |

Batch 01.5 approval evidence: commit a2dad803d4c5313c821dfba0e571bdf0bf4f88e0; corrective patch 23609a45b012307297efbae16b66e33c151fa244 (`MASTER_ARCHITECTURE.md` only). Details are in `PHASE_STATUS.md`.

## Phase 02 batch status

| Batch | Title | Status |
| --- | --- | --- |
| 02.1 | Platform Vision and Domain Terminology | Implemented (documentation); approved by the owner |
| 02.2 | Core Entities and Conceptual Relationships | Implemented (documentation); approved by the owner (30 December 2026) |
| 02.3 | Organization, Tenant and Multi-System Model | Implemented (documentation); awaiting owner review; not approved |
| 02.4 | Platform and Product Boundaries | Not started |
| 02.5 | Architecture Review and Phase Closure | Not started |

## Objective of the current batch

Batch 02.3: establish a coherent conceptual architecture for organization identity, tenant and data-isolation boundaries, multi-system activation, multiple instances of one system, users acting across organizations and systems, and the customer and subscription relationships that affect the model. The outcome is a stable conceptual basis for Phase 03. Documentation only. Every recommendation is proposed; nothing is recorded as an approved decision.

## Files created or modified (Batch 02.3)

Modified: `docs/architecture/DOMAIN_MODEL.md` (main deliverable: sections 6 and 8, with consistency edits elsewhere), `docs/architecture/CORE_CONCEPTS.md`, `docs/architecture/PLATFORM_OVERVIEW.md`, `docs/architecture/PHASE_02_SPECIFICATION.md`, `PHASE_STATUS.md`, `HANDOFF.md`, `README.md`, `MASTER_ARCHITECTURE.md`.

Reviewed, no change needed: `docs/architecture/PLATFORM_BOUNDARIES.md` (reserved for Batch 02.4).

Unchanged: `DECISIONS.md` (D-001 to D-008 preserved), all code, configuration and package files.

## Work completed

- Phase 01 closed and Phase 02 defined and approved (owner, 21 December 2026).
- Approved 12-phase roadmap restored in the project documents (commit 0ebf042).
- ZIP-based delivery tooling added (commit 7c67adc).
- Batch 02.1 delivered (b6dd755) and approved. Batch 02.2 delivered (2e59878) and approved.
- Batch 02.3 delivered: analysis and a proposed direction for each of O-01 to O-07; the recommended model (distinct Organization and Tenant with one tenant per organization, a two-layer isolation model, one global User identity with Memberships, a Subscription purchased by a Customer for a beneficiary Organization covering one or more Systems, one active instance per organization per system as the baseline); relationship catalogue R-01 to R-15 with diagrams; scenario validation A to G; new open questions O-08 to O-11; term T-10 and supporting terms; handover to Batch 02.4.

## Work not completed

- Owner review and approval of Batch 02.3.
- Batches 02.4 and 02.5: not started. Phase 02 closure: pending.
- Phases 03 to 12: not defined in detail and not started.
- Application code, Cloudflare configuration, Cloudinary configuration, database and authentication do not exist.

## Tests and results

- Documentation consistency review and terminology consistency review against Batches 02.1 and 02.2, a scenario walk-through of A to G, checks that O-01 to O-07 and T-01 to T-10 are recorded, a check that no schema or implementation was introduced, and a whitespace check on the delivered files. These were performed on the document texts by the authoring session, not against a live diff. No code tests apply to Batch 02.3. The installer runs `git diff --check` when the batch ZIP is installed. The last recorded code validation is Batch 01.4 (all passed).
- The ZIP installer and builder were tested on Linux against temporary repositories (27 automated cases, all passed), and the owner has run the installer on the phone.

## Known issues

- `docs/DEVELOPMENT_WORKFLOW.md` and `docs/PHASE_MANAGEMENT.md` remain in `docs/` and were not moved. `docs/DEVELOPMENT_WORKFLOW.md` does not yet mention the ZIP workflow.
- `MASTER_ARCHITECTURE.md` section 5 (proposed) says a tenant represents one business; O-02 says that relationship is undecided. A note records this and Batch 02.3's proposal.
- `PLATFORM_BOUNDARIES.md` says "shared platform" where `CORE_CONCEPTS.md` prefers "the platform" (T-09). Harmonization is left for Batch 02.4.
- Keep the Termux working copy in Termux's own home folder; npm workspaces need symlinks, which shared phone storage does not support.

## Decisions made

None. Approved decisions remain D-001 to D-008. Nothing from the Phase 02 documents has been added to `DECISIONS.md`. The directions proposed in Batches 02.2 and 02.3 are proposals only.

## Terminology and architecture questions

- Architecture questions O-01 to O-07 are all unresolved. Batch 02.3 proposes a direction for each (`docs/architecture/DOMAIN_MODEL.md` section 8.2); none is approved. Alternatives are preserved in section 9 of that document.
- O-08 to O-11 were raised in Batch 02.3 (organization relationships, activation versus subscription, lifecycle and retention, organization administration). No direction is proposed for them.
- Terminology questions T-01 to T-10 (in `docs/architecture/CORE_CONCEPTS.md` section 4) are recorded with working conventions. None is decided.

## Owner decisions still required

1. Review and approval of Batch 02.3 (not yet given).
2. Authorization to start Batch 02.4 (not yet given).
3. For each of O-01 to O-07, whether to accept, change or reject the direction proposed in `DOMAIN_MODEL.md` section 8.2. Accepted directions would then be recorded in `DECISIONS.md` with the next available decision numbers, on the owner's instruction.
4. Whether to answer, defer or assign O-08 to O-11, and the terminology choices T-01 to T-10.
5. Was Batch 01.1 approved? Until the owner confirms, it stays "awaiting owner confirmation".
6. Should the repository directory structure (established in Batch 01.2) be recorded as an approved architectural decision in `DECISIONS.md`?
7. Should `docs/DEVELOPMENT_WORKFLOW.md` and `docs/PHASE_MANAGEMENT.md` move into `docs/development/`, and should they be updated to describe the ZIP workflow?

## Exact next steps

1. Inspect the actual repository first. The repository, not this file, is the source of truth.
2. Await the owner's review of Batch 02.3. Do not mark it approved or closed.
3. Do not start Batch 02.4 or any later batch without the owner's explicit authorization.
4. Do not mark Phase 02 closed. Closure needs an explicit owner decision.
5. Do not add proposed architecture to `DECISIONS.md` without the owner's explicit approval of each item.
6. Do not define or start Phase 03 or later without the owner's explicit approval.
7. Record the owner's answers only as the owner states them. Do not guess.

## Mandatory instruction

**Inspect the repository before continuing.**
