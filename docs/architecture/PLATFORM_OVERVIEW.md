# Platform Overview

**Status:** Preliminary planning draft, PROPOSED and not owner-approved, pending refinement and review in the relevant Phase 02 batches (not started; this draft does not mean any batch has started, been implemented or been approved). Everything here is **PROPOSED** unless it cites an approved decision. See `PHASE_02_SPECIFICATION.md`.

## 1. Vision

Jenga Digital is a modular platform: a central technology foundation that supports many independent, customizable business systems (D-001). Shared infrastructure is built before individual products. Each product should be customizable per business while reusing the same shared infrastructure.

## 2. Shared infrastructure vs independent products (PROPOSED)

- **Shared platform:** capabilities every product relies on. `MASTER_ARCHITECTURE.md` proposes identity, configuration, licensing, media, integration and system registration. None has a defined interface, schema or endpoint.
- **Independent systems (products):** business systems built later on the shared platform. A product should not depend on the internals of another product.

Product names in `README.md` (for example Jenga Web and Jenga Commerce) are possible future products, not yet approved or started. They appear below only as illustrations.

## 3. Conceptual diagram (PROPOSED, not a design)

```mermaid
flowchart TB
  ORG["Organization (shared identity)"]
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

## 4. Example: Glow Beauty (fictional, conceptual)

Glow Beauty is an invented organization. The example uses Jenga Web and Jenga Commerce as illustrative systems. It is not an instruction to build them.

| Aspect | Where it lives (PROPOSED) |
| --- | --- |
| Glow Beauty's organizational identity (name, legal identity, contacts) | Shared platform, recorded once |
| Which systems Glow Beauty has activated | Shared platform (system registration concept) |
| Jenga Web content, pages and site settings | Inside the Jenga Web boundary |
| Jenga Commerce catalog, orders and pricing | Inside the Jenga Commerce boundary |
| Each product's own administration | Managed independently per product |

What the example shows:

- One organization has one shared identity. Activating a second system does not create a second organization.
- Each activated system is independently managed.
- Product-specific information stays inside the relevant product boundary.
- Exchange between the two systems, if ever wanted, goes through a controlled integration, not direct access to each other's data.

Open questions the example raises (O-01 to O-07) are in `PHASE_02_SPECIFICATION.md` and `DOMAIN_MODEL.md`.
