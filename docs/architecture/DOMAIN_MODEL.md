# Domain Model

**Status:** Planning draft refined in Batch 02.2 (owner-approved as delivered) and Batch 02.3 (implemented, awaiting owner review; not approved). The content remains **PROPOSED** architecture. Everything here is **PROPOSED** unless a statement is marked Confirmed. Terminology is in `CORE_CONCEPTS.md`. Open decisions use the IDs in `PHASE_02_SPECIFICATION.md`.

## 1. Purpose and limits

This document establishes a conceptual model of the core platform entities: what each one represents, why it exists, what it is responsible for and how it relates to the others. It is the conceptual basis for Phase 03 (Database and Data Architecture).

It is conceptual architecture documentation only. It defines no tables, schemas, identifiers, storage, services or APIs, and it does not decide how anything is represented in a database.

It does not resolve the open decisions O-01 to O-07 or the terminology questions T-01 to T-10. The detailed organization, tenant and multi-system model is proposed in section 8 (Batch 02.3). Where this document recommends a direction, the recommendation is **proposed, not owner-approved**.

### Status labels used in this document

- **Confirmed:** recorded in `DECISIONS.md` (D-001 to D-008) or in the owner-approved Phase 02 objective and scope.
- **Proposed:** a working model that the owner has not approved.
- **Unresolved:** depends on an open decision (O-01 to O-07) or a terminology question (T-01 to T-10).
- **Deferred:** an implementation detail that belongs to a later phase.

### Confirmed principles and owner-stated constraints

- Jenga Digital is a modular platform with shared infrastructure built before products (D-001, approved).
- A business must be able to use several Jenga systems without unrelated or duplicated organizational identities (approved Phase 02 objective).
- The Batch 02.2 authorization states these constraints: multiple independent products under one shared platform; organizations that may use several systems; shared infrastructure without unnecessarily duplicating organization identity; independent product evolution without destabilizing the platform; future customization and configuration; future licensing and subscription management; a clear separation between platform and product responsibilities. They are owner-stated requirements for this batch. They are not recorded in `DECISIONS.md`.
- The owner approved Batch 02.1 and Batch 02.2 as delivered (stated in the Batch 02.2 and Batch 02.3 authorizations; the 02.2 approval was given on 30 December 2026). Those approvals do not by themselves record any terminology choice or architecture decision in `DECISIONS.md`. Directions proposed in Batches 02.2 and 02.3 remain proposals.

## 2. Entity overview

| Entity | Responsibility (working statement) | Concept status |
| --- | --- | --- |
| Jenga Digital platform | The shared context in which the other entities exist | Confirmed concept (D-001); responsibilities Proposed |
| System (product) | An independent Jenga business system | Confirmed concept (D-001); boundaries Proposed |
| Customer | The party that purchases a Jenga service | Proposed; relation to Organization Unresolved (O-01); Batch 02.3 recommends a distinct concept (Proposed) |
| Organization | The business or institution that uses Jenga services | Need Confirmed (approved objective); model Proposed; Batch 02.3 recommends one Tenant boundary per Organization (Proposed) |
| Tenant | The logical boundary used to isolate an organization's data | Purpose Proposed; placement Unresolved (O-02, O-03, O-07); Batch 02.3 recommends a boundary distinct from Organization (Proposed) |
| User | A person who accesses the platform, possibly on behalf of an organization | Proposed; scope Unresolved (O-04); Batch 02.3 recommends one identity with Memberships (Proposed) |
| Membership | A person's association with one organization (supporting concept) | Proposed in Batch 02.3 (T-10); needed only if O-04 is resolved as recommended |
| System instance | One independently activated instance of a system | Proposed; multiplicity Unresolved (O-06, O-07); Batch 02.3 recommends one active instance per organization per system as the baseline (Proposed) |
| Subscription | The commercial entitlement to use a system | Proposed; level Unresolved (O-05); Batch 02.3 recommends one purchaser, one beneficiary organization and one or more systems (Proposed) |
| Multi-system activation | The state of one organization having more than one system activated | A state, not an entity; the capability is Confirmed (approved objective) |

## 3. Entity catalogue

These entries record the Batch 02.2 baseline. Where Batch 02.3 refines a relationship or recommends a direction, see sections 6 and 8.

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
- **Key relationships:** R-05, R-06, R-14.
- **Status:** Proposed concept (the owner-approved scope names customers). Its relation to Organization is Unresolved (O-01). The two senses of "customer" are T-03.

### 3.4 Organization

- **Definition:** a business or institution that has a presence on the platform and uses, or intends to use, one or more systems.
- **Purpose:** to give a business one identity so that it can use several systems without duplicated organizational identities.
- **Represents:** business identity.
- **Conceptually responsible for:** its organizational identity (recorded once, on the platform); being the party for which systems are activated; being the business context in which users act.
- **Not to be confused with:** a Tenant, a Customer or a User.
- **Key relationships:** R-02, R-03, R-05, R-07, R-08, R-14.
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
- **Key relationships:** R-03, R-04, R-09, R-10, R-11, R-15.
- **Status:** Proposed. Whether an organization may hold several instances of one system is Unresolved (O-06). Whether an instance has its own tenant boundary is Unresolved (O-07). Lifecycle detail is Deferred (Phase 05).

### 3.8 Subscription

- **Definition:** the commercial arrangement under which an organization is permitted to use a system.
- **Purpose:** to keep the commercial permission to use a system separate from its technical activation.
- **Represents:** commercial entitlement.
- **Conceptually responsible for:** the fact and terms of the permission. Terms, plans, periods and features are Deferred (Phase 08).
- **Not to be confused with:** a system instance. Licence, plan and entitlement are related but not defined here (T-06).
- **Key relationships:** R-05, R-06, R-15.
- **Status:** Proposed. The level at which it applies is Unresolved (O-05). Payment and licensing logic are outside Phase 02.

### 3.9 Multi-system activation (a state, not an entity)

- **Definition:** the state in which one organization has activated more than one system while keeping one organizational identity.
- **Why it is listed:** it is the capability the approved Phase 02 objective requires. It is a consequence of R-02 and R-03, so no separate entity is introduced.
- **Status:** the capability is Confirmed. The model that delivers it is Proposed.

## 4. Additional entities considered

No additional core entity is introduced in this batch. These candidates were considered and are not added, to avoid unnecessary abstraction.

| Candidate | Why it was considered | Outcome |
| --- | --- | --- |
| Membership (a user's association with an organization) | It arises from R-07 | Not introduced in Batch 02.2. Batch 02.3 proposes it as a supporting concept (T-10), needed if one person identity serves several organizations (O-04). If the owner chooses organization-scoped user identities, it is not needed. |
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
| Platform identity (how the platform recognizes parties across systems) | Organization for businesses, User for people, with Memberships linking them | Proposed. Scope of the user identity is Unresolved (O-04); Batch 02.3 recommends one global identity. The word "identity" has two senses (T-08). |
| Access identity (who signs in) | User | Proposed. Mechanism Deferred (Phase 04). |
| System activation | System instance (multi-system activation is the state) | Proposed. Multiplicity Unresolved (O-06). |
| Commercial entitlement | Subscription, with the Customer as purchaser | Proposed. Level Unresolved (O-05). Terms Deferred (Phase 08). |
| Data isolation | Tenant | Proposed purpose. Placement Unresolved (O-02, O-03, O-07). |

## 6. Relationship catalogue

Updated in Batch 02.3. IDs R-01 to R-12 are kept from Batch 02.2 and are refined where noted. R-13 to R-15 are new. "Required", "Optional" and "Unresolved" describe the relationship in the recommended model (section 8). Every relationship is **Proposed** unless it says Confirmed. Nothing here is owner-approved architecture.

### R-01 Platform and System
- **Meaning:** the platform provides shared capabilities that independent systems rely on, and systems stay independent.
- **Requirement:** Required.
- **Reasoning:** this is what "modular platform with shared infrastructure" means (D-001).
- **Implications:** later phases define the shared capabilities (Phases 04 to 09). Wording of "shared platform" is T-09.
- **Status:** Confirmed principle (D-001); detail Proposed.

### R-02 Platform and Organization
- **Meaning:** the platform records an Organization's identity once.
- **Requirement:** Required.
- **Reasoning:** the approved Phase 02 objective forbids unrelated or duplicated organizational identities.
- **Implications:** Phase 03 decides representation. Systems reference the organization rather than copying it (`PLATFORM_BOUNDARIES.md` section 4).
- **Status:** need Confirmed (approved objective); mechanism Proposed.

### R-03 Organization and System instance
- **Meaning:** an Organization activates systems, and each activation is a System instance. One Organization may have instances of several different systems.
- **Requirement:** Required for multi-system use. Whether several instances of the same system are allowed is Unresolved (O-06; recommended restriction in section 8).
- **Reasoning:** this is the multi-system capability the approved objective requires.
- **Implications:** Phase 05 (System Registration and Lifecycle) records and manages activations.
- **Status:** requirement Confirmed (approved objective); model Proposed.

### R-04 System instance and System
- **Meaning:** a System instance is an activation of exactly one System.
- **Requirement:** Required.
- **Reasoning:** it follows from the definitions and keeps the kind of application separate from its activations.
- **Implications:** a system's release lifecycle is independent of any instance's activation lifecycle.
- **Status:** Proposed.

### R-05 Subscription, Organization and System
- **Meaning:** a Subscription entitles one beneficiary Organization to use one or more Systems. It is not an activation.
- **Requirement:** Required for commercial entitlement. Whether activation depends on an active Subscription is Unresolved (O-09).
- **Reasoning:** keeps the commercial permission separate from technical activation, and lets one arrangement cover several systems. Refines the Batch 02.2 proposal.
- **Implications:** Phase 08 defines plans, features and limits beneath the Subscription.
- **Status:** Proposed (O-05).

### R-06 Customer and Subscription
- **Meaning:** a Customer purchases a Subscription and is commercially responsible for it.
- **Requirement:** Required (every Subscription has a purchaser).
- **Reasoning:** separates who buys from who uses (O-01).
- **Implications:** Phase 08 defines billing and payment. Changing the purchaser changes this relationship only.
- **Status:** Proposed (O-01, O-05).

### R-07 User and Organization, through Membership
- **Meaning:** a User acts for an Organization through a Membership: the association between that person and that organization.
- **Requirement:** Optional for a User (a person may exist before joining an organization); Required for acting in an organization context.
- **Reasoning:** one person identity can serve several organizations without merging their data (O-04).
- **Implications:** Phase 04 defines roles and access on top of Memberships. Ending a Membership does not delete the person.
- **Status:** Proposed (O-04, T-10). Refines Batch 02.2.

### R-08 Organization and Tenant
- **Meaning:** each Organization has exactly one Tenant boundary. The Tenant is the isolation boundary, not the business.
- **Requirement:** Required.
- **Reasoning:** separates business identity from the isolation mechanism (O-02).
- **Implications:** Phase 03 may represent the two together or apart. The conceptual separation does not force a physical one.
- **Status:** Proposed (O-02).

### R-09 Tenant and System instance
- **Meaning:** a Tenant boundary encloses all System instances of its Organization. Each instance has its own data domain inside it.
- **Requirement:** Required.
- **Reasoning:** protects organizations from each other and keeps instances independent of each other (O-03, O-07).
- **Implications:** Phase 03 decides how data domains are represented.
- **Status:** Proposed (O-03, O-07).

### R-10 User and System instance
- **Meaning:** a User reaches a System instance through a Membership in the Organization that owns the instance.
- **Requirement:** Required for access. Whether a given Membership may use a given instance is an access decision.
- **Reasoning:** makes organization context the path to every system.
- **Implications:** Phase 04 defines access rules.
- **Status:** Proposed direction; detail Deferred (Phase 04).

### R-11 System instance and Platform
- **Meaning:** a System instance uses shared platform capabilities.
- **Requirement:** Required.
- **Reasoning:** the reason the platform exists (D-001).
- **Implications:** Phases 04 to 09 define the capabilities.
- **Status:** Proposed.

### R-12 System and System
- **Meaning:** systems do not depend on each other's internals and exchange information only through a controlled integration.
- **Requirement:** Required.
- **Reasoning:** keeps products independently evolvable (see `PLATFORM_BOUNDARIES.md` section 4).
- **Implications:** Phase 09 defines integration. Batch 02.4 reviews the coupling rules.
- **Status:** Proposed.

### R-13 Organization and Organization
- **Meaning:** relationships between organizations, such as a parent company with subsidiaries or an agency with client organizations.
- **Requirement:** Unresolved. Not modelled. Each Organization is treated independently (O-08).
- **Reasoning:** scenario D is met through Customer and Subscription, so no organization hierarchy is needed yet.
- **Implications:** adding one later must not duplicate organizational identity.
- **Status:** Unresolved (O-08).

### R-14 Customer and Organization
- **Meaning:** a Customer may be an Organization, may be a person, or may be neither (for example an agency that buys and uses nothing). The link between the two exists through Subscriptions, not as a direct mandatory relationship. One real-world party may play both roles and should be recognized once.
- **Requirement:** Optional.
- **Reasoning:** the purchaser and the user of a service can differ (O-01).
- **Implications:** Phase 03 decides how a party playing several roles is represented.
- **Status:** Proposed (O-01, T-03).

### R-15 System instance and Subscription
- **Meaning:** whether activating a System instance requires an active entitlement.
- **Requirement:** Unresolved (O-09).
- **Reasoning:** trials, free plans and grace periods are business decisions that the model should not prejudge.
- **Implications:** Phases 05 and 08.
- **Status:** Unresolved (O-09).

### Conceptual relationship diagram (PROPOSED, not a design)

This shows the model recommended in section 8. Solid lines are relationships of the recommended model. Dashed lines are deferred or unresolved detail. The diagram shows concepts only. It says nothing about storage or services.

```mermaid
flowchart TB
  PLAT["Jenga Digital platform"]
  SYS["System (product)"]
  ORG["Organization"]
  TEN["Tenant boundary"]
  INST["System instance"]
  USR["User"]
  MEM["Membership"]
  CUS["Customer"]
  SUB["Subscription"]
  PLAT -->|"R-01 provides shared capabilities to"| SYS
  PLAT -->|"R-02 records identity of"| ORG
  ORG -->|"R-08 has one"| TEN
  TEN -->|"R-09 encloses"| INST
  ORG -->|"R-03 activates"| INST
  INST -->|"R-04 is an activation of"| SYS
  USR -->|"R-07 holds"| MEM
  MEM -->|"R-07 in"| ORG
  CUS -->|"R-06 purchases"| SUB
  SUB -->|"R-05 beneficiary"| ORG
  SUB -->|"R-05 covers"| SYS
  MEM -.->|"R-10 access decided in Phase 04"| INST
  INST -.->|"R-15 activation may need entitlement"| SUB
```

### Relationships essential to long-term modularity

- **R-01** separates the platform from the systems, so each can change without destabilizing the other.
- **R-02** keeps organizational identity in one place, so adding a system never duplicates it.
- **R-03** is the multi-system capability the approved objective requires.
- **R-04** lets each activation be managed independently of the others.
- **R-09** gives each instance its own data domain inside the organization's boundary.
- **R-11** lets systems reuse shared capabilities instead of rebuilding them.
- **R-12** keeps systems from becoming coupled to one another.

The relationships that depend on open decisions (R-05 to R-08, R-10, R-13 to R-15) can be settled in different ways without breaking these essential ones.

## 7. Analysis of the relationships this batch examines

These analyses explain options and consequences. They give a proposed direction where justified. **None is owner-approved, and O-01 and O-05 remain open.**

They are the Batch 02.2 proposals, kept as history. Batch 02.3 refines them in section 8 (O-01, O-04, O-05) and the refinements supersede these where they differ.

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

## 8. Organization, tenant and multi-system model (Batch 02.3)

**Status: PROPOSED.** Everything in this section is a recommendation with analysis. None of it is owner-approved. For each question the owner decides whether to accept, change or reject the direction; only then can a decision be recorded in `DECISIONS.md`. Nothing is added to `DECISIONS.md` by this batch. Phase 03 decides database representation and Phase 04 decides identity and access.

### 8.1 The model in brief

1. **A business is represented once.** An Organization has one identity on the platform (R-02). Systems reference it and do not copy it.
2. **An organization activates several independent systems.** Each activation is a System instance (R-03, R-04). Activating another system adds an instance and leaves the organization unchanged.
3. **A system differs from an instance.** The System is the kind of application. The instance is one organization's activation of it, managed on its own.
4. **Tenant isolation has two layers.** The Tenant is one boundary per Organization that protects it from every other organization (R-08). Inside it, each System instance has its own data domain (R-09).
5. **Users act through memberships.** One User identity can hold Memberships in several organizations. Each Membership is an access context for one organization (R-07, R-10).
6. **A Customer purchases for an Organization.** The Customer holds commercial responsibility. The Organization is the beneficiary and holds usage responsibility (R-06, R-14).
7. **A Subscription ties them together.** It is purchased by one Customer, benefits one Organization and covers one or more Systems (R-05).
8. **Instances are managed independently.** Each has its own lifecycle and configuration, and does not read other instances' data except through a controlled integration (R-12).
9. **Platform-level identity is preserved without duplicating business records.** The organization and the person are each recognized once on the platform. Systems keep only their own product data.
10. **Expansion stays simple.** New systems add instances. New commercial arrangements add Subscriptions. Neither changes the organization, the tenant or the user.

### 8.2 Analysis and recommendation for each open question

The alternatives as first recorded are preserved in section 9. Each recommendation below is **Proposed**. Owner approval is required to adopt it.

#### O-01 Customer and Organization
- **Questions asked:** separate concepts? One party both? Purchase for a different organization? Commercial and usage responsibility separate?
- **Options:** (A) Customer is a concept distinct from Organization; (B) Customer is a role of an Organization or a User.
- **Analysis:** B is simpler, but when an agency or parent company buys for another business, the party responsible for the arrangement and the business that uses it are different, and a role-only model cannot express that without ambiguity. A costs one more concept.
- **Recommendation (Proposed):** A. Customer and Organization are separate concepts. One real-world party may be both and should be recognized once. A Customer may purchase for a different Organization. Commercial responsibility belongs to the Customer. Usage responsibility belongs to the Organization.
- **Consequences:** every Subscription has a purchaser and a beneficiary. Changing the purchaser changes only the Customer link. In the common case where one party is both, no extra step is needed in principle (Phase 03 decides how that is represented).
- **Owner approval needed:** to adopt A.

#### O-02 Organization and Tenant
- **Options:** (A) the same thing; (B) distinct, one Tenant per Organization; (C) distinct, an Organization may have several Tenants.
- **Analysis:** A is the simplest, but it ties what a business is to how its data is isolated, so a future change to isolation would change business identity. C invites duplicated identity, because several tenants tempt each to carry its own copy of the business, which the approved objective forbids. Separate branches or environments are better served by instances (O-06) or by separate organizations. B costs one extra concept with a one-to-one link, but it keeps identity and isolation independent and leaves room for later change.
- **Recommendation (Proposed):** B. Organization and Tenant are distinct concepts. Each Organization has exactly one Tenant boundary. Phase 03 may still represent them together.
- **Consequences:** "tenant" is used only for the boundary. It is never a deployment environment, database, hosting account or physical infrastructure. The first bullet of `MASTER_ARCHITECTURE.md` section 5 would be reworded if the owner approves.
- **Owner approval needed:** to adopt B.

#### O-03 Tenant isolation boundary
- **Options:** (A) per organization; (B) per system instance; (C) layered: an organization boundary with instance data domains inside it. An "organization plus system" boundary is the same as an instance boundary while an organization has at most one instance of each system.
- **Analysis:** A alone lets every system of an organization see every other system's data, which contradicts R-12. B alone puts organizational identity on the wrong side of the boundary, so identity would have to be copied or reached across boundaries, which fragments it. C keeps identity at organization level and still separates systems.
- **Risk of C:** two layers of rules. The inner layer is already required by R-12, so the added complexity is small.
- **Recommendation (Proposed):** C. The Tenant (organization level) is the outer boundary. Each System instance has its own data domain inside it. A data domain is not a Tenant.
- **Consequences:** organizational data is shared inside the tenant by reference. Instance data is private to the instance. Crossing between instances is a controlled integration.
- **Owner approval needed:** to adopt C.

#### O-04 User identity scope
- **Options:** (A) one global identity; (B) a separate user identity per organization; (C) one global identity with organization-specific Memberships; (D) separate identities that are linked.
- **Analysis:** B duplicates a person for each organization, so a person working for two businesses has two logins and no shared identity. A without contexts gives no way to say which organization a person is acting for. D adds linking rules and still needs contexts. C gives one identity per person and one context per organization.
- **Risk of C:** information about a person could leak between organizations. Each organization must see only its own Membership and the person details that context needs. Phase 04 defines the rules.
- **Recommendation (Proposed):** C. One User identity per person on the platform, with a Membership for each organization the person acts for. Roles and access rules attach to Memberships in Phase 04.
- **Consequences:** Membership becomes a proposed supporting concept (T-10). If the owner chooses B, Membership is not needed.
- **Owner approval needed:** to adopt C.

#### O-05 Subscription scope
- **Options:** (A) per organization; (B) per system; (C) per system instance; (D) a commercial arrangement covering several systems; (E) per feature or entitlement.
- **Analysis:** an instance-level subscription depends on whether several instances are allowed (O-06) and mixes commercial permission with activation. A subscription for a single system forces separate arrangements for bundles. A feature-level subscription overlaps Phase 08.
- **Recommendation (Proposed):** a Subscription is purchased by one Customer, benefits one Organization and covers one or more Systems. It is not an activation and is not tied to an instance. Plans, features and limits (for example a limit on the number of instances) are entitlement detail beneath it, in Phase 08.
- **Differences:** the **purchaser** (Customer) buys; the **commercial owner** (also the Customer) is responsible for the arrangement; the **beneficiary** (Organization) is permitted to use the service; **activation** (System instance) is the technical state of use; **entitlement** is what the Subscription permits.
- **Consequences:** an organization with two systems may have one bundled Subscription or two separate ones. An agency buying for several clients holds one Subscription per beneficiary.
- **Owner approval needed:** to adopt this scope.

#### O-06 Multiple instances of one system
- **Options:** (A) one instance per organization per system; (B) several independently managed instances; (C) several only under specific circumstances.
- **Analysis:** several instances serve branches or departments, but each instance adds a configuration set, a data domain, access decisions, licensing limits and a lifecycle to manage. Branches and departments can often be handled inside a system by the system's own structure. Truly independent businesses are separate organizations.
- **Recommendation (Proposed):** baseline A for Phase 02: one active instance per organization per system, not because several instances are impossible but because no case yet justifies the complexity. Keep System instance a first-class concept with its own identity, and do not define an instance as merely "the pair of organization and system". That leaves the owner free to allow several instances later, as an exception defined with the system, limited by entitlement and kept in the same tenant, without redefining Organization, Tenant or Subscription.
- **Consequences:** configuration, access, isolation, licensing and lifecycle all stay simple. Revisit when a concrete system needs several instances.
- **Owner approval needed:** to adopt the baseline and the first-class rule.

#### O-07 Tenant and System instance
- **Options:** (A) a Tenant contains one instance; (B) a Tenant contains several instances; (C) each instance has its own isolation boundary; (D) organizational identity and instance data use different boundaries.
- **Analysis:** A conflicts with the multi-system requirement. C makes every instance a tenant, which fragments the organization and confuses Tenant with instance.
- **Recommendation (Proposed):** B with D. A Tenant contains all of its Organization's System instances. Organizational identity lives at organization level. Each instance has its own data domain, which is a sub-boundary and not a new tenant. A Tenant is never a deployment environment, database, hosting account or physical infrastructure.
- **Owner approval needed:** to adopt this relationship.

### 8.3 Isolation, conceptually

Two unrelated organizations using the same system each have their own tenant boundary and their own instance of that system. The shared system is the same kind of application. The data is never shared. The diagram is conceptual and says nothing about how isolation is implemented.

```mermaid
flowchart TB
  subgraph PLAT["Jenga Digital platform"]
    subgraph TA["Tenant boundary: Organization A"]
      OA["Organization A identity (recorded once)"]
      A1["Instance: Jenga Web (own data domain)"]
      A2["Instance: Jenga Commerce (own data domain)"]
    end
    subgraph TB2["Tenant boundary: Organization B"]
      OB["Organization B identity (recorded once)"]
      B1["Instance: Jenga Web (own data domain)"]
    end
  end
  OA --> A1
  OA --> A2
  OB --> B1
  A1 -.->|"only via a controlled integration"| A2
```

### 8.4 Multi-system activation

An organization is activated for a system by creating a System instance (R-03). Each instance has its own configuration (Phase 06) and lifecycle (Phase 05) and its own data domain. The organization's identity does not change when instances are added or removed. Multi-system activation is the state of an organization having more than one instance of different systems. It needs no entity of its own.

### 8.5 Users and organization context

A person has one User identity. For each organization the person acts for, there is a Membership. When the person works in a system, the Membership tells the platform which organization context applies. Switching organization means switching Membership, not signing in as another person. Phase 04 defines roles, permissions and sign-in.

### 8.6 Customer, Subscription and Organization

| Concept | Role in a purchase |
| --- | --- |
| Customer | Purchaser and commercial owner of the Subscription |
| Organization | Beneficiary: the business that uses the service |
| Subscription | The arrangement that entitles the beneficiary to the covered Systems |
| System instance | The activation that puts the entitlement to use |
| User | A person acting for the Organization, unrelated to who paid |

### 8.7 Scenario validation

These are conceptual checks of the recommended model. They are not tests of any implementation.

| Scenario | How the model handles it | Result and limits |
| --- | --- | --- |
| A. One business, multiple systems | One Organization, one Tenant boundary, one instance each of Jenga Web and Jenga Commerce (R-02, R-03, R-09). Identity recorded once. Each instance has its own data domain and is managed independently. | Supported. Cross-system exchange needs a controlled integration (Phase 09). |
| B. Multiple people, one business | One User identity per person and one Membership each in the same Organization (R-07). Owner, manager and employee differences are roles on Memberships. | Supported. Roles and access are Phase 04. Who administers the organization is open (O-11). |
| C. One person, two businesses | One User identity with two Memberships, one per Organization. The two organizations have separate tenant boundaries and share nothing but the person. Each sees only its own Membership. | Supported under the recommended O-04. The privacy rules about what each organization sees are Phase 04. |
| D. Purchaser and beneficiary | A Customer (the agency) purchases a Subscription that benefits another Organization and covers its Systems (R-05, R-06, R-14). The agency is not a member of the beneficiary organization unless it also holds a Membership. | Supported. Agency access to a client's systems is not implied. Organization groups are not modelled (O-08). |
| E. Multiple instances of one system | Recommended baseline: one instance per organization per system. Branches and departments are handled inside the system or as separate organizations. The model stays able to allow several instances later (O-06). | Restricted by proposal, extensible by owner decision. Revisit when a concrete system needs it. |
| F. Data isolation | Two unrelated organizations each have a Tenant boundary, and each has its own instance of the shared system with its own data domain (section 8.3). | Supported at the concept level. The isolation mechanism is Phase 03 and Phase 11. |
| G. Organization changes | See below. | Supported at the concept level. Lifecycle behavior is later work (O-10). |

**Scenario G in detail**

- **Add a system:** a new instance is created and a Subscription covers the system. The organization, tenant and memberships are unchanged. Needs Phase 05 and Phase 08.
- **Deactivate a system:** that instance is deactivated. Other instances, the organization and the tenant are unaffected. What happens to the instance's data is open (O-10). Needs Phase 05.
- **Change the purchaser:** the Customer on the Subscription changes, or a new Subscription is bought by another Customer. The organization, its instances and its data are unaffected, because commercial responsibility is separate from use. Needs Phase 08.
- **A user leaves one organization:** that Membership ends. The person's identity and Memberships in other organizations remain. The organization keeps its own data. How the person's earlier records are treated is open (O-10). Needs Phase 04.

### 8.8 New open questions raised in Batch 02.3

These are new and unresolved. No direction is proposed for them. They are in the register in `PHASE_02_SPECIFICATION.md`.

- **O-08:** how organizations relate to each other (parent companies, subsidiaries, agencies managing clients).
- **O-09:** whether activating a System instance requires an active Subscription (trials, free plans, grace periods).
- **O-10:** lifecycle and retention rules: deactivated instances, ended Memberships, changed purchasers.
- **O-11:** who may administer an Organization, including the first owner and transfer of ownership.

### 8.9 Handover to Batch 02.4 (Platform and Product Boundaries)

Batch 02.4 is not started. It is expected to take the following as inputs and not as decisions:

- Which information belongs to the platform (organizational identity, Memberships, activation records, Subscriptions) and which belongs to a System instance's data domain.
- What a system may know about the organization and the user, and how it references them without copying them.
- The rules for controlled integration between instances of the same organization (R-12).
- The wording of "the platform" and "shared platform" (T-09).
- Which of the shared capabilities in `MASTER_ARCHITECTURE.md` section 6 serve which relationship above.

## 9. Open questions, alternatives and trade-offs

These are preserved from the earlier draft. They remain unresolved. The Batch 02.3 recommendation for each is in section 8.2 (Proposed, not owner-approved). New questions O-08 to O-11 are in section 8.8.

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

- Database representation of organizations, tenants, memberships, instances and subscriptions, identifiers and migrations: Phase 03.
- Authentication, authorization, roles and access rules: Phase 04.
- System registration and lifecycle: Phase 05.
- Configuration, media, licensing, plans and entitlements, APIs and integration, administration: Phases 06 to 10.

The phase numbers are indicative. Phases 03 to 12 have agreed titles but no detailed specification.
