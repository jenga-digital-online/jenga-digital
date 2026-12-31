# Phase 02 Specification: Core Platform Architecture

**Status:** Defined. Scope approved by the owner on 21 December 2026. Lifecycle status: **In progress** (closure pending). Batches 02.1 and 02.2 were delivered and approved by the owner. Batch 02.3 was authorized and delivered and awaits owner review (not approved). Batches 02.4 and 02.5 are **Not started**.
**Nature:** documentation only. No application code, dependencies, configuration, database or deployment.
**Later batches:** the owner must explicitly authorize each one. Batch 02.4 has not been authorized.

**Reading rule:** Approval of this phase's scope does not approve any architecture proposed in these documents. Only `DECISIONS.md` records approved decisions. Anything not recorded there is **PROPOSED**.

## 1. Objective

Define the conceptual architecture of Jenga Digital as a central modular platform supporting multiple independent business systems. Establish the core domain concepts, their relationships, the boundaries between shared platform infrastructure and independent products, and the architectural principles that will guide subsequent infrastructure phases.

The architecture must accommodate businesses using multiple Jenga products without requiring unrelated or duplicated organizational identities.

## 2. Scope

The phase establishes:

1. Platform identity and domain terminology.
2. The conceptual core entities and their responsibilities.
3. Relationships between customers, organizations, tenants and users.
4. The conceptual organization/tenant and multi-system model.
5. The relationship between the central platform and independent products.
6. Architectural boundaries and invariants.
7. Unresolved architectural questions and proposed alternatives.
8. A documented basis for the subsequent infrastructure phases.

Where relationships are undecided, the documents record alternatives and trade-offs. They do not silently select one.

## 3. Exclusions

Phase 02 does not implement or finalize the following. The later-phase mapping below follows the owner-agreed roadmap titles and is indicative only; Phases 03 to 12 have agreed titles but no detailed specification, and are Not started.

| Excluded work | Indicative later phase |
| --- | --- |
| Actual D1 database schema and migrations | 03 (Database and Data Architecture) |
| Authentication and authorization implementation | 04 (Identity and Access Management) |
| System registration service | 05 (System Registration and Lifecycle) |
| Configuration engine | 06 (Customization and Configuration Engine) |
| Media infrastructure | 07 (Media and File Infrastructure) |
| Licensing and entitlement implementation | 08 (Licensing, Plans and Entitlements) |
| API and integration implementation | 09 (Platform APIs and Integration Framework) |

Phase 02 also does not: add application functionality, create tables or migrations, add dependencies, configure Cloudflare or Cloudinary, implement authentication, create product modules, or start Phase 03 or any later phase.

## 4. Planned deliverables

| Document | Purpose | State |
| --- | --- | --- |
| `PHASE_02_SPECIFICATION.md` | Formal phase definition (this file) | Defined |
| `PLATFORM_OVERVIEW.md` | Platform vision, shared vs independent, diagram, example | Refined in Batch 02.1 (batch approved by owner; content PROPOSED); pointers added in Batches 02.2 and 02.3 |
| `DOMAIN_MODEL.md` | Entities, relationships, distinctions, open questions | Refined in Batch 02.2 (batch approved by owner) and Batch 02.3 (PROPOSED; awaiting owner review) |
| `CORE_CONCEPTS.md` | Definitions of the nine core concepts | Refined in Batch 02.1 (batch approved by owner; content PROPOSED); supporting terms and T-10 added in Batch 02.3 (awaiting owner review) |
| `PLATFORM_BOUNDARIES.md` | Shared vs product responsibilities and coupling rules | Preliminary planning draft (PROPOSED, not owner-approved) |

The four supporting documents are planned deliverables, developed and reviewed in the batches below. None is owner-approved architecture.

## 5. Batch plan

| Batch | Title | Main objective | Status |
| --- | --- | --- | --- |
| 02.1 | Platform Vision and Domain Terminology | Establish consistent terminology and platform vision | Implemented (documentation); approved by the owner |
| 02.2 | Core Entities and Conceptual Relationships | Define the domain entities and their relationships | Implemented (documentation); approved by the owner |
| 02.3 | Organization, Tenant and Multi-System Model | Establish the conceptual organizational and multi-system model | Implemented (documentation); awaiting owner review; not approved |
| 02.4 | Platform and Product Boundaries | Define shared infrastructure and independent product boundaries | Not started |
| 02.5 | Architecture Review and Phase Closure | Reconcile documents, review decisions and prepare Phase 02 closure | Not started |

Under D-006, work does not continue to the next batch until the owner approves. The owner must explicitly authorize the start of each batch.

## 6. Acceptance criteria for Phase 02

For owner review at Batch 02.5:

1. The five documents exist and use the same terminology.
2. The nine core concepts are defined and are not used interchangeably.
3. The organization, tenant and multi-system model is documented with alternatives and trade-offs for every undecided point.
4. Shared platform and independent product boundaries are documented.
5. Every architectural question that needs an owner decision is listed as an open decision.
6. No unapproved architecture is presented as approved, and `DECISIONS.md` contains only owner-approved entries.
7. No code, dependencies, configuration or database files were changed.
8. The owner decides which proposals, if any, become approved decisions, and the owner closes the phase.

## 7. Dependencies and relationship to later phases

- Depends on Phase 01 being closed (closed by the owner on 21 December 2026) and on approved decisions D-001 to D-008.
- Phase 02 outputs are a documented basis for later infrastructure phases. They do not bind those phases until the owner approves decisions.
- Phases 03 to 12 have owner-agreed roadmap titles (see `PHASE_STATUS.md`) but no detailed specification. They remain Not started and are not approved for implementation.

## 8. Decision discipline

- `DECISIONS.md` is not changed by this phase definition or by Batches 02.1 to 02.3. D-001 to D-008 are preserved.
- Unapproved architecture is labelled **PROPOSED**.
- A conceptual model is not a binding implementation requirement.

## 9. Open decisions register

All items are open and need an owner decision. Alternatives and trade-offs are in `DOMAIN_MODEL.md`.

| ID | Question |
| --- | --- |
| O-01 | How is a Customer related to an Organization? |
| O-02 | Is an Organization the same thing as a Tenant, or distinct? |
| O-03 | Where does the data isolation boundary sit: per organization, per system instance, or a hybrid? |
| O-04 | Is a User identity global across organizations, or scoped to one organization? |
| O-05 | At what level does a Subscription apply: organization, system instance, or feature? |
| O-06 | May one organization hold more than one instance of the same system? |
| O-07 | Does a System instance have its own tenant boundary, or sit inside the organization's? |

Note: section 5 of `MASTER_ARCHITECTURE.md` (PROPOSED) says a tenant represents one business or organization. That treats O-02 as decided. It is not decided. Batch 02.3 reviewed it and proposes, without owner approval, that Organization and Tenant are distinct concepts with one Tenant per Organization (`DOMAIN_MODEL.md` section 8.2). A note in `MASTER_ARCHITECTURE.md` records this.

Batch 02.3 proposed a direction for each of O-01 to O-07 in `DOMAIN_MODEL.md` section 8.2. None is owner-approved, so all seven remain open.

Questions raised in Batch 02.3 (all open; no direction proposed):

| ID | Question |
| --- | --- |
| O-08 | How do organizations relate to each other (parent companies, subsidiaries, agencies managing clients)? |
| O-09 | Must activating a System instance require an active Subscription (trials, free plans, grace periods)? |
| O-10 | What are the lifecycle and retention rules for deactivated instances, ended Memberships and changed purchasers? |
| O-11 | Who may administer an Organization, including the first owner and transfer of ownership? |

Terminology questions T-01 to T-10 are recorded separately in `CORE_CONCEPTS.md` section 4. They are about word meanings and do not resolve or replace O-01 to O-07.

## 10. Batch records

### Batch 02.1 (Platform Vision and Domain Terminology)

Authorized by the owner and delivered as documentation only (commit b6dd755). The owner approved Batch 02.1 as delivered; this is stated in the owner's Batch 02.2 authorization of 29 December 2026, and the exact approval date was not stated. The batch is not closed. Approval of the batch did not add anything to `DECISIONS.md` and did not resolve any O or T question.

- **Delivered:** a refined platform vision and platform vs system distinction (`PLATFORM_OVERVIEW.md`); refined definitions, supporting terms, usage rules and a terminology register (`CORE_CONCEPTS.md`); status updates in related documents.
- **Checks performed:** a documentation consistency review and a terminology consistency review of the document texts. No code tests apply.

### Batch 02.2 (Core Entities and Conceptual Relationships)

Authorized by the owner on 29 December 2026, delivered as documentation only (commit 2e59878), and approved by the owner on 30 December 2026 (stated in the Batch 02.3 authorization). It is not closed. Approval did not add anything to `DECISIONS.md` or resolve any O or T question.

- **Delivered:** an entity catalogue (definition, purpose, what it represents, responsibilities, what it must not be confused with, relationships, status) for the platform, system, customer, organization, tenant, user, system instance and subscription; a relationship model R-01 to R-12 with a conceptual diagram and status labels; a mapping of business identity, platform identity, access identity, system activation and commercial entitlement; a list of additional entities considered and not introduced; proposed directions for O-01, O-05 and the user-to-business-context relationship (all marked proposed, not owner-approved); and a handover list for Batch 02.3 (`DOMAIN_MODEL.md`). Status and pointer updates were made in `PLATFORM_OVERVIEW.md`, `CORE_CONCEPTS.md` and the status documents.
- **Reviewed, no change needed:** `PLATFORM_BOUNDARIES.md` (reserved for Batch 02.4).
- **Checks performed:** a documentation consistency review and a terminology consistency review of the document texts, plus a whitespace check on the delivered files. No code tests apply. `git diff --check` runs when the batch ZIP is installed. No schema, code, dependency or configuration was introduced. Batch 02.3 was not started or preempted.
- **Still proposed:** all entity definitions, responsibilities and relationships. Nothing was added to `DECISIONS.md`.
- **Still open:** O-01 to O-07, T-01 to T-10.

### Batch 02.3 (Organization, Tenant and Multi-System Model)

Authorized by the owner on 30 December 2026 and delivered as documentation only. It is awaiting owner review and is not approved. It is not closed.

- **Delivered:** in `DOMAIN_MODEL.md`, a proposed organization, tenant and multi-system model; analysis and a proposed direction for each of O-01 to O-07 with alternatives, trade-offs and what owner approval is needed; a relationship catalogue R-01 to R-15 with meaning, requirement, reasoning, implications and status; two conceptual diagrams; a model for users and organization context (Membership), for Customer, Subscription and Organization, and for multi-system activation; validation against scenarios A to G; new open questions O-08 to O-11; and a handover to Batch 02.4. In `CORE_CONCEPTS.md`, supporting terms, usage rules 9 and 10 and T-10. Pointers and status updates in the other documents.
- **Reviewed, no change needed:** `PLATFORM_BOUNDARIES.md` (reserved for Batch 02.4).
- **Checks performed:** a documentation consistency review and a terminology consistency review against the approved Batches 02.1 and 02.2, a scenario walk-through of A to G, checks that O-01 to O-07 and T-01 to T-10 are recorded, a check that no schema, SQL or implementation was introduced, and a whitespace check on the delivered files. No code tests apply. `git diff --check` runs when the batch ZIP is installed. Batch 02.4 was not started or preempted.
- **Still proposed:** every recommendation in section 8 of `DOMAIN_MODEL.md`. Nothing was added to `DECISIONS.md`.
- **Still open:** O-01 to O-11, T-01 to T-10.
