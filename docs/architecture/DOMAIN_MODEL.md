# Domain Model

**Status:** Planning draft refined in Batch 02.2 (implemented, awaiting owner review; not owner-approved). Everything here is **PROPOSED** unless a statement is marked Confirmed. Terminology is in `CORE_CONCEPTS.md`. Open decisions use the IDs in `PHASE_02_SPECIFICATION.md`.

## 1. Purpose and limits

This document establishes a conceptual model of the core platform entities: what each one represents, why it exists, what it is responsible for and how it relates to the others. It is the conceptual basis for Phase 03 (Database and Data Architecture).

It is conceptual architecture documentation only. It defines no tables, schemas, identifiers, storage, services or APIs, and it does not decide how anything is represented in a database.

It does not resolve the open decisions O-01 to O-07 or the terminology questions T-01 to T-09. The detailed organization, tenant and multi-system model belongs to Batch 02.3. Where this document recommends a direction, the recommendation is **proposed, not owner-approved**.

### Status labels used in this document

- **Confirmed:** recorded in `DECISIONS.md` (D-001 to D-008) or in the owner-approved Phase 02 objective and scope.
- **Proposed:** a working model that the owner has not approved.
- **Unresolved:** depends on an open decision (O-01 to O-07) or a terminology question (T-01 to T-09).
- **Deferred:** an implementation detail that belongs to a later phase.

### Confirmed principles and owner-stated constraints

- Jenga Digital is a modular platform with shared infrastructure built before products (D-001, approved).
- A business must be able to use several Jenga systems without unrelated or duplicated organizational identities (approved Phase 02 objective).
- The Batch 02.2 authorization states these constraints: multiple independent products under one shared platform; organizations that may use several systems; shared infrastructure without unnecessarily duplicating organization identity; independent product evolution without destabilizing the platform; future customization and configuration; future licensing and subscription management; a clear separation between platform and product responsibilities. They are owner-stated requirements for this batch. They are not recorded in `DECISIONS.md`.
- The owner approved Batch 02.1 as delivered (stated in the Batch 02.2 authorization). That approval does not by itself record any terminology choice or architecture decision in `DECISIONS.md`.

## 2. Entity overview

| Entity | Responsibility (working statement) | Concept status |
| --- | --- | --- |
| Jenga Digital platform | The shared context in which the other entities exist | Confirmed concept (D-001); responsibilities Proposed |
| System (product) | An independent Jenga business system | Confirmed concept (D-001); boundaries Proposed |
| Customer | The party that purchases a Jenga service | Proposed; relation to Organization Unresolved (O-01) |
| Organization | The business or institution that uses Jenga services | Need Confirmed (approved objective); model Proposed |
| Tenant | The logical boundary used to isolate an organization's data | Purpose Proposed; placement Unresolved (O-02, O-03, O-07) |
| User | A person who accesses the platform, possibly on behalf of an organization | Proposed; scope Unresolved (O-04) |
| System instance | One independently activated instance of a system | Proposed; multiplicity Unresolved (O-06, O-07) |
| Subscription | The commercial entitlement to use a system | Proposed; level Unresolved (O-05) |
| Multi-system activation | The state of one organization having more than one system activated | A state, not an entity; the capability is Confirmed (approved objective) |

## 3. Entity catalogue

Each entry gives the definition, purpose, what it represents, what it is conceptually responsible for, what it must not be confused with, its key relationships (IDs from section 6) and its status. Responsibilities are working statements, not implementation requirements.

### 3.1 Jenga Digital platform

- **Definition:** the shared technology foundation: the capabilities that more than one system relies on.
- **Purpose:** so that individual systems do not each rebuild shared capabilities, and so that one place knows which organizations exist and which systems each has activated.
- **Represents:** the shared context, not a business, a customer or a product.
- **Conceptually responsible for:** recording an organization's identity once (R-02); knowing which systems an organization has activated (R-03); providing the proposed shared capabilities listed in `MASTER_ARCHITECTURE.md` section 6.
- **Not to be confused with:** a system, or the "Platform Shell" in the Phase 12 roadmap title.
- **Key relationships:** R-01, R-02, R-11.
- **Status:** Confirmed concept (D-001). Its detailed responsibilities are Proposed.

### 3.2 System (product)

- **Definition:** an independent business application supported by the platform.
- **Purpose:** to deliver a specific business capability and to evolve on its own schedule without destabilizing the platform or other systems.
- **Represents:** the kind of application (the offering), not any single activation of it.
- **Conceptually responsible for:** its own logic, features, user experience, data and administration (see `PLATFORM_BOUNDARIES.md` section 2); honouring the platform's view of identity and entitlement.
- **Not to be confused with:** a system instance, the platform or a subscription.
- **Key relationships:** R-01, R-04, R-05, R-12.
- **Status:** Confirmed concept (independent systems under a shared platform, D-001). Boundaries are Proposed. Naming is T-01.

### 3.3 Customer

- **Definition:** the party that purchases a Jenga service and is commercially responsible for it.
- **Purpose:** to give commercial accountability a home: who buys, who is responsible for the arrangement, who is contacted about it.
- **Represents:** a commercial party, which may differ from the business that uses the service.
- **Conceptually responsible for:** the purchase and the commercial relationship, including the Subscriptions it holds (proposed).
- **Not to be confused with:** an Organization, a User, or an organization's own customers (end customers, see `CORE_CONCEPTS.md` section 2).
- **Key relationships:** R-05, R-06.
- **Status:** Proposed concept (the owner-approved scope names customers). Its relation to Organization is Unresolved (O-01). The two senses of "customer" are T-03.

### 3.4 Organization

- **Definition:** a business or institution that has a presence on the platform and uses, or intends to use, one or more systems.
- **Purpose:** to give a business one identity so that it can use several systems without duplicated organizational identities.
- **Represents:** business identity.
- **Conceptually responsible for:** its organizational identity (recorded once, on the platform); being the party for which systems are activated; being the business context in which users act.
- **Not to be confused with:** a Tenant, a Customer or a User.
- **Key relationships:** R-02, R-03, R-05, R-06, R-07, R-08.
- **Status:** the need is Confirmed (approved objective). The model is Proposed. Whether an Organization is a Tenant is Unresolved (O-02); its relation to Customer is Unresolved (O-01).

### 3.5 Tenant

- **Definition:** a logical boundary that isolates one party's data from another's.
- **Purpose:** so that one organization's data is protected from other organizations, and so that the isolation rule can be reasoned about separately from business identity.
- **Represents:** a boundary, not a person, a business or a payer.
- **Conceptually responsible for:** nothing about business identity. It delimits which data belongs together and must stay apart.
- **Not to be confused with:** an Organization. Whether they are the same thing is open (O-02). In common software usage "tenant" often means the customer organization itself (T-05); here it is used only as a boundary.
- **Key relationships:** R-08, R-09.
- **Status:** the purpose is Proposed (it matches the proposed multi-tenant direction in `MASTER_ARCHITECTURE.md` section 5). Where the boundary sits is Unresolved (O-02, O-03, O-07).

### 3.6 User

- **Definition:** a natural person who signs in to the platform or to a system, typically acting for an organization.
- **Purpose:** so that people can access the platform and systems and can be recognized when they do.
- **Represents:** a person's access identity.
- **Conceptually responsible for:** its own sign-in identity and its association with the organization context or contexts in which it acts (proposed).
- **Not to be confused with:** a Customer (the party that pays), the owner of an Organization, or an end customer.
- **Key relationships:** R-07, R-10.
- **Status:** Proposed. Whether the identity is global or per organization is Unresolved (O-04). Who counts as a User is T-04. Authentication and access rules are Deferred (Phase 04).

### 3.7 System instance

- **Definition:** one activation of a system for an organization, managed independently of other activations.
- **Purpose:** so that the same system can be activated separately for different organizations, with each activation managed, configured and, if ever needed, deactivated on its own.
- **Represents:** system activation.
- **Conceptually responsible for:** holding that system's own information for that activation.
- **Not to be confused with:** the system itself, a technical deployment or environment (T-07), or a subscription.
- **Key relationships:** R-03, R-04, R-09, R-10, R-11.
- **Status:** Proposed. Whether an organization may hold several instances of one system is Unresolved (O-06). Whether an instance has its own tenant boundary is Unresolved (O-07). Lifecycle detail is Deferred (Phase 05).

### 3.8 Subscription

- **Definition:** the commercial arrangement under which an organization is permitted to use a system.
- **Purpose:** to keep the commercial permission to use a system separate from its technical activation.
- **Represents:** commercial entitlement.
- **Conceptually responsible for:** the fact and terms of the permission. Terms, plans, periods and features are Deferred (Phase 08).
- **Not to be confused with:** a system instance. Licence, plan and entitlement are related but not defined here (T-06).
- **Key relationships:** R-05, R-06.
- **Status:** Proposed. The level at which it applies is Unresolved (O-05). Payment and licensing logic are outside Phase 02.

### 3.9 Multi-system activation (a state, not an entity)

- **Definition:** the state in which one organization has activated more than one system while keeping one organizational identity.
- **Why it is listed:** it is the capability the approved Phase 02 objective requires. It is a consequence of R-02 and R-03, so no separate entity is introduced.
- **Status:** the capability is Confirmed. The model that delivers it is Proposed.

## 4. Additional entities considered

No additional core entity is introduced in this batch. These candidates were considered and are not added, to avoid unnecessary abstraction.

| Candidate | Why it was considered | Outcome |
| --- | --- | --- |
| Membership (a user's association with an organization) | It arises from R-07 | Not introduced. Recorded as a relationship. Whether it needs its own concept depends on O-04; Batch 02.3 and Phase 04 will examine it. |
| Role or permission | People need different access | Deferred to Phase 04 (Identity and Access Management). |
| Plan or entitlement item | A subscription may cover features | Deferred to Phase 08 (Licensing, Plans and Entitlements). |
| Environment or deployment | Systems run somewhere | Technical, not a domain entity (T-07). |
| Platform administrator | Someone operates the platform | Deferred to Phase 10 (Platform Administration and Operations). |
| Catalogue entry for a system | The platform must know which systems exist | Covered by the System concept. Revisit in Phase 05. |

## 5. Kinds of identity, activation and entitlement

Which entity carries which concern (PROPOSED):

| Concern | Entity | Status and notes |
| --- | --- | --- |
| Business identity | Organization | Need Confirmed; model Proposed. |
| Platform identity (how the platform recognizes parties across systems) | Organization for businesses, User for people | Proposed. Scope of the user identity is Unresolved (O-04). The word "identity" has two senses (T-08). |
| Access identity (who signs in) | User | Proposed. Mechanism Deferred (Phase 04). |
| System activation | System instance (multi-system activation is the state) | Proposed. Multiplicity Unresolved (O-06). |
| Commercial entitlement | Subscription, with the Customer as purchaser | Proposed. Level Unresolved (O-05). Terms Deferred (Phase 08). |
| Data isolation | Tenant | Proposed purpose. Placement Unresolved (O-02, O-03, O-07). |

## 6. Conceptual relationships

| ID | Relationship | Status | Open IDs |
| --- | --- | --- | --- |
| R-01 | The platform provides shared capabilities that independent systems rely on, and systems stay independent | Confirmed principle (D-001); detail Proposed | T-09 (wording) |
| R-02 | An Organization's identity is recorded once, on the platform | Need Confirmed (approved objective); mechanism Proposed | O-02 |
| R-03 | An Organization can have more than one system activated without duplicating its identity | Requirement Confirmed (approved objective); model Proposed | O-06, O-07 |
| R-04 | A System instance is an activation of one System | Proposed (follows from the definitions) | None |
| R-05 | A Subscription entitles an Organization to use a System | Proposed; level Unresolved | O-05, O-06, T-06 |
| R-06 | A Customer purchases services for an Organization and holds the related Subscriptions | Unresolved | O-01, T-03 |
| R-07 | A User acts for an Organization | Unresolved | O-04, T-04 |
| R-08 | A Tenant isolates an Organization's data | Unresolved | O-02, O-03 |
| R-09 | A Tenant boundary encloses the data of System instances | Unresolved | O-03, O-07 |
| R-10 | A User reaches a System instance through the Organization context in which the user acts | Proposed direction; detail Deferred (Phase 04) | O-04 |
| R-11 | A System instance uses shared platform capabilities | Proposed | None |
| R-12 | Systems do not depend on each other's internals and exchange information only through a controlled integration | Proposed (see `PLATFORM_BOUNDARIES.md` section 4) | None |

### Conceptual relationship diagram (PROPOSED, not a design)

Solid lines are relationships that are confirmed or proposed with no open question about whether they exist. Dashed lines depend on an open decision. The diagram shows concepts only. It says nothing about storage or services.

```mermaid
flowchart TB
  PLAT["Jenga Digital platform"]
  SYS["System (product)"]
  ORG["Organization"]
  INST["System instance"]
  SUB["Subscription"]
  CUS["Customer"]
  USR["User"]
  TEN["Tenant (boundary)"]
  PLAT -->|"R-01 provides shared capabilities to"| SYS
  PLAT -->|"R-02 records identity of"| ORG
  ORG -->|"R-03 activates"| INST
  INST -->|"R-04 is an activation of"| SYS
  INST -->|"R-11 uses shared capabilities of"| PLAT
  SUB -.->|"R-05 entitles use of"| SYS
  SUB -.->|"R-05 held for"| ORG
  CUS -.->|"R-06 purchases for"| ORG
  USR -.->|"R-07 acts for"| ORG
  USR -.->|"R-10 reaches through the organization"| INST
  TEN -.->|"R-08 isolates data of"| ORG
  TEN -.->|"R-09 encloses data of"| INST
```

### Relationships essential to long-term modularity

- **R-01** separates the platform from the systems, so each can change without destabilizing the other.
- **R-02** keeps organizational identity in one place, so adding a system never duplicates it.
- **R-03** is the multi-system capability the approved objective requires.
- **R-04** lets each activation be managed independently of the others.
- **R-11** lets systems reuse shared capabilities instead of rebuilding them.
- **R-12** keeps systems from becoming coupled to one another.

The relationships that depend on open decisions (R-05 to R-10) can be settled in different ways without breaking the essential relationships above.

## 7. Analysis of the relationships this batch examines

These analyses explain options and consequences. They give a proposed direction where justified. **None is owner-approved, and O-01 and O-05 remain open.**

### 7.1 Customer and Organization (O-01)

- **Options:** (A) Customer is always a distinct concept from Organization; (B) Customer is a role of an Organization or a User. The alternatives are in section 9.
- **Consequences of A:** commercial responsibility can differ from the business that uses the service, for example an agency or a parent company buying for another business. It needs a rule for the common case where the same party is both purchaser and business.
- **Consequences of B:** fewer concepts, but the purchaser and the business identity are blurred, and responsibility for a subscription depends on who happens to hold the role.
- **Proposed direction (not owner-approved):** treat Customer as conceptually distinct from Organization. One real-world party may play both roles. Whether the two are stored separately is a Phase 03 question.
- **Still open:** the owner decides O-01.

### 7.2 Subscription and System or System instance (O-05)

- **Options:** (A) per organization; (B) per system instance; (C) per feature or entitlement.
- **Consequences:** a subscription tied to an instance depends on whether several instances may exist (O-06). A subscription tied to features overlaps Phase 08.
- **Proposed direction (not owner-approved):** conceptually a Subscription relates an Organization to a System (R-05) and is not itself an instance. Plan and feature granularity is Deferred to Phase 08 as detail beneath the Subscription. If the owner later wants per-instance commercial terms, this direction would need revisiting together with O-06.
- **Still open:** the owner decides O-05.

### 7.3 Users and business contexts (O-04)

- **Proposed direction (not owner-approved):** a User acts for an Organization (R-07), and reaches a System instance through the organization context in which the user acts (R-10).
- **Left open:** whether the user identity is global across organizations or scoped to one (O-04). Access rules are Deferred (Phase 04).

## 8. Handover to Batch 02.3

This batch only lists these relationships. It does not analyse them beyond listing. Batch 02.3 (Organization, Tenant and Multi-System Model) is expected to examine:

- R-02 and R-03 (identity once, several activations) together with O-06.
- R-08 and R-09 (what a Tenant isolates) together with O-02, O-03 and O-07.
- R-07 and R-10 (users and business contexts) together with O-04.

## 9. Open questions, alternatives and trade-offs

These are preserved from the earlier draft. They remain unresolved.

### O-01 Customer and Organization
- **A. Customer is always a separate entity from Organization.** Clear for personal purchases and for agencies buying for others. More entities to manage.
- **B. Customer is a role of an Organization or a User.** Fewer entities. Blurs the person who pays with the business that uses the service.

### O-02 Organization and Tenant
- **A. Same thing (one organization is one tenant).** Simplest. Matches the PROPOSED wording in `MASTER_ARCHITECTURE.md` section 5. Couples business identity to the isolation mechanism.
- **B. Distinct, one organization has one tenant.** Keeps the terms separate. Adds an entity with a 1:1 relationship.
- **C. Distinct, one organization has several tenants.** Flexible, for example for separate environments or business units. Increases complexity and the risk of duplicated identity.

### O-03 Isolation boundary
- **A. Per organization.** Shared identity and data are easy to join. A product could see too much.
- **B. Per system instance.** Strong product separation. Shared organizational data must be referenced across boundaries.
- **C. Hybrid.** Organizational identity at organization level, product data per instance. Most precise, most complex.

### O-04 User identity scope
- **A. One global identity, linked to many organizations.** One login for people who work with several organizations. Needs clear rules about what each organization can see.
- **B. Separate user per organization.** Simple isolation. A person has several logins and duplicated identity.

### O-05 Subscription level
- **A. Per organization.** Simple. Less control over individual systems.
- **B. Per system instance.** Matches independent activation. More subscriptions to track.
- **C. Per feature or entitlement.** Most flexible. Overlaps with licensing, which is outside Phase 02.

### O-06 Multiple instances of one system
- **A. One instance per organization per system.** Simple.
- **B. Several instances allowed.** Supports multiple brands or branches. Requires the instance to be a first-class concept.

### O-07 System instance and tenant boundary
- **A. Instance sits inside the organization's boundary.** Simple. Less isolation between products.
- **B. Instance has its own boundary.** Stronger isolation. Needs a defined way to link back to the shared organizational identity.

None of these alternatives is selected. The owner decides which become approved decisions.

## 10. Deferred and excluded

- Database representation, identifiers and migrations: Phase 03.
- Authentication, authorization, roles and access rules: Phase 04.
- System registration and lifecycle: Phase 05.
- Configuration, media, licensing, plans and entitlements, APIs and integration, administration: Phases 06 to 10.

The phase numbers are indicative. Phases 03 to 12 have agreed titles but no detailed specification.
