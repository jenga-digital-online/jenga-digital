# Platform Overview

**Status:** Planning draft refined in Batch 02.1. The owner approved Batch 02.1 as delivered; the content remains **PROPOSED** architecture, not recorded in `DECISIONS.md`. Everything here is **PROPOSED** unless it cites an approved decision or the owner-approved Phase 02 objective. Terminology is in `CORE_CONCEPTS.md`. Entity definitions, responsibilities and relationships (Batch 02.2), and the organization, tenant and multi-system model (Batch 02.3, awaiting owner review), are in `DOMAIN_MODEL.md`. Open questions are in `PHASE_02_SPECIFICATION.md` and `DOMAIN_MODEL.md`.

## 1. How statements are labelled

- **Established:** an approved decision (D-001 to D-008) or the owner-approved Phase 02 objective.
- **Proposed:** a working statement that the owner has not approved.
- **Open:** an unresolved question, identified by an ID (O-01 to O-11 for architecture questions, T-01 to T-10 for terminology questions).

## 2. Vision

**Established.** Jenga Digital is a modular platform: a central technology foundation that supports many independent, customizable business systems, with shared infrastructure built before individual products (D-001). The approved Phase 02 objective adds that a business must be able to use several Jenga systems without unrelated or duplicated organizational identities.

**Proposed vision statement.** One platform, many independent systems: an organization is known once, and can activate the systems it needs.

## 3. Purpose (PROPOSED)

- Give each organization one shared identity and one place from which its systems are activated.
- Provide shared capabilities once, so individual systems do not each rebuild them.
- Let each system evolve, be managed and be activated independently.
- Allow new systems to be added later without redesigning the shared foundation.

## 4. The platform and independent systems (PROPOSED)

| Aspect | Jenga Digital platform | Independent system |
| --- | --- | --- |
| Role | Shared foundation that more than one system relies on | A business application addressing a distinct business need |
| Contains business logic for a specific product | No | Yes, its own |
| Knows about | Organizations, which systems each has activated, shared capabilities | Its own information and rules |
| Managed | As shared infrastructure | Independently, per system and per activation |
| Depends on other systems' internals | No | No |

Shared capabilities proposed in `MASTER_ARCHITECTURE.md`: system registration, identity, configuration, licensing, media and integration. None has a defined interface, schema or endpoint. Whether this list is complete or correctly divided is open.

Product names in `README.md` (for example Jenga Web and Jenga Commerce) are possible future systems, not approved or started. They appear below only as illustrations.

## 5. Conceptual diagram (PROPOSED, not a design)

```mermaid
flowchart TB
  ORG["Organization (identified once)"]
  subgraph PLAT["Jenga Digital platform: shared infrastructure"]
    REG["System registration"]
    IDN["Identity"]
    CFG["Configuration"]
    LIC["Licensing"]
    MED["Media"]
    INT["Integration"]
  end
  subgraph PROD["Independent Jenga systems"]
    A["System instance A"]
    B["System instance B"]
  end
  ORG -->|"identified once on"| PLAT
  ORG -->|"activates"| A
  ORG -->|"activates"| B
  A -->|"uses shared services"| PLAT
  B -->|"uses shared services"| PLAT
  A -.->|"only via a controlled integration"| B
```

The diagram shows concepts and directions of dependency only. It says nothing about storage, services or deployment.

## 6. Example: Glow Beauty (fictional, conceptual)

Glow Beauty is an invented organization. The example uses Jenga Web and Jenga Commerce as illustrative systems. It is not an instruction to build them.

| Aspect | Where it lives (PROPOSED) |
| --- | --- |
| Glow Beauty's organizational identity (name, legal identity, contacts) | Platform, recorded once |
| Which systems Glow Beauty has activated | Platform (system registration concept) |
| Jenga Web content, pages and site settings | Inside the Jenga Web boundary |
| Jenga Commerce catalog, orders and pricing | Inside the Jenga Commerce boundary |
| Glow Beauty's own shoppers | End customers of the organization, inside the relevant system; not platform Customers (T-03) |
| Each system's own administration | Managed independently per system |

What the example shows:

- One organization has one shared identity. Activating a second system does not create a second organization.
- Each activated system instance is independently managed.
- System-specific information stays inside the relevant system boundary.
- Exchange between the two systems, if ever wanted, goes through a controlled integration, not direct access to each other's data.

## 7. What this document does not decide

It does not decide how Customer, Organization and Tenant relate (O-01, O-02), where the isolation boundary sits (O-03, O-07), whether a user identity is global (O-04), at what level a Subscription applies (O-05), or whether an organization may hold several instances of one system (O-06). Those belong to later Phase 02 batches and to the owner.

It also does not settle the terminology questions T-01 to T-10 in `CORE_CONCEPTS.md`.

## 8. Where entity detail lives

This overview does not repeat entity definitions or relationships. For what each entity represents and is responsible for, for the conceptual relationship model and diagrams, and for the organization, tenant and multi-system model, see `DOMAIN_MODEL.md` (Batches 02.2 and 02.3; proposed and not owner-approved).
