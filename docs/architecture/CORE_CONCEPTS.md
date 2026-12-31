# Core Concepts

**Status:** Planning draft refined in Batch 02.1. The owner approved Batch 02.1 as delivered; the definitions remain **PROPOSED** working definitions, and no terminology choice is recorded in `DECISIONS.md`. Batch 02.3 added supporting terms, usage rules 9 and 10 and the terminology question T-10 (awaiting owner review). The nine core definitions are unchanged. Only decisions D-001 to D-008 are approved. Terms are not interchangeable unless this document says so.

## How to read this document

- **Established:** an approved decision or the owner-approved Phase 02 objective.
- **Proposed:** a working definition or convention that the owner has not approved.
- **Open:** an unresolved question. O-01 to O-07 are architecture questions (see `PHASE_02_SPECIFICATION.md`); O-08 to O-11 were raised in Batch 02.3. T-01 to T-10 are terminology questions (section 4 below).

## 1. Core concepts

These are definitions. What each concept is responsible for, and how the concepts relate, is in `DOMAIN_MODEL.md` (Batch 02.2) and is not repeated here.

### 1.1 Jenga Digital platform

**Definition (PROPOSED).** The shared technology foundation of Jenga Digital: the capabilities that more than one system relies on. It is not a business system, and it is not specific to any one organization.

**Established:** the platform is modular and shared infrastructure is built before products (D-001).

**Not to be confused with:** an individual system, or the "Platform Shell" named in the Phase 12 roadmap title (a separate, undefined concept).

**Open:** which capabilities are shared is proposed in `MASTER_ARCHITECTURE.md` section 6 and is not decided (T-09).

### 1.2 System (product)

**Definition (PROPOSED).** An independent business application that the platform supports, addressing a distinct business need. A system is a kind of application that can be activated for an organization; it is not any single activation (see System instance). A system does not depend on the internals of another system.

**Working convention:** "system" and "product" refer to the same concept. "System" is preferred in architecture text. "Product" is used in product names and commercial context (for example the possible future products listed in `README.md`, which are not approved or started).

**Not to be confused with:** a system instance, or the platform.

**Open:** T-01.

### 1.3 Customer

**Definition (PROPOSED).** The party that purchases a Jenga service and is commercially responsible for it.

**Not to be confused with:** an Organization, a User, or an organization's own customers (see End customer in section 2).

**Open:** the relationship to Organization (O-01); the two senses of "customer" (T-03).

### 1.4 Organization

**Definition (PROPOSED).** A business or institution that has a presence on the platform and uses, or intends to use, one or more systems. Its identifying information is recorded once.

**Working convention:** "organization" is the architectural term. "Business" is used only informally (T-02).

**Not to be confused with:** a Tenant, a Customer or a User.

**Open:** whether an Organization is the same as a Tenant (O-02) and how it relates to a Customer (O-01). Neither is decided here.

### 1.5 Tenant

**Definition (PROPOSED).** A logical boundary that isolates one party's data from another's. It is a boundary, not a person, a business or a payer.

**Not to be confused with:** an Organization. Whether they are the same thing is open (O-02) and is not decided by this document.

**Open:** where the boundary sits (O-03, O-07). In common software usage "tenant" often means the customer organization itself (T-05); these documents use it only as a boundary.

### 1.6 User

**Definition (PROPOSED).** A natural person who signs in to the platform or to a system, typically acting for an organization.

**Not to be confused with:** a Customer (the party that pays). A User is not automatically the Customer or the owner of an Organization.

**Open:** whether the identity is global or per organization (O-04); who counts as a User (T-04).

### 1.7 System instance

**Definition (PROPOSED).** One activation of a system for an organization, managed independently of other activations and holding that system's own information for that activation.

**Not to be confused with:** the system itself, or a technical deployment or environment (T-07).

**Open:** whether an organization may hold several instances of the same system (O-06); whether an instance has its own tenant boundary (O-07).

### 1.8 Subscription

**Definition (PROPOSED).** The commercial arrangement under which an organization is permitted to use a system.

**Not to be confused with:** a system instance. Licensing and entitlement implementation are outside Phase 02.

**Open:** the level at which it applies (O-05); how it relates to licence, plan and entitlement (T-06).

### 1.9 Multi-system activation

**Definition (PROPOSED).** The state in which one organization has activated more than one system while keeping a single organizational identity.

**Established:** the capability, that a business can use several Jenga systems without duplicated organizational identities, is part of the owner-approved Phase 02 objective. The model that delivers it is not decided.

**Note:** it describes a state of an organization, not a separate product or entity.

## 2. Supporting terms (PROPOSED)

- **Organizational identity:** the information that identifies an organization on the platform (for example its name and contacts), recorded once. It is distinct from signing in (T-08).
- **Activation:** the act or state of an organization having a system instance in use. It is distinct from registration (T-07).
- **Membership:** a person's association with one organization, through which the person acts for it. Proposed in Batch 02.3 (T-10); needed only if one person identity can serve several organizations (O-04).
- **Purchaser and beneficiary:** the Customer is the purchaser and commercial owner of a Subscription. The Organization that the Subscription benefits is the beneficiary. They may be the same party or different parties (O-01).
- **Organization-level data and instance data domain:** organization-level data is what the platform holds about an organization (its identity, memberships and activations). An instance data domain is the data a System instance holds for its own use. Neither is a Tenant. Proposed in Batch 02.3 (O-03, O-07).
- **End customer:** a customer of an organization, served through one of its systems (for example a shopper of the fictional Glow Beauty). An end customer is not a platform Customer. Whether end customers are Users is open (T-03, T-04).

## 3. Consistent usage rules (PROPOSED)

1. Do not use "customer", "organization" and "tenant" as synonyms.
2. Do not use "system" and "system instance" as synonyms: the first is the kind of application, the second is one activation of it.
3. Do not use "user" for the party that pays.
4. Say "end customer" for an organization's own customers.
5. Use "organization" in architecture text. Use "business" only informally.
6. Prefer "system". Use "product" in names and commercial context.
7. Where a relationship is undecided, cite the open decision ID (O or T) instead of assuming an answer.
8. Use "the platform" or "the Jenga Digital platform". The "shared platform" wording in `PLATFORM_BOUNDARIES.md` means the same thing. Harmonizing it is left for Batch 02.4.
9. Use "membership" for the association between a person and an organization. Do not call it an account.
10. Use "tenant" only for the isolation boundary. Never use it for a deployment environment, a database, a hosting account or an organization.

## 4. Terminology register

These are questions about words and their meanings. They are separate from the architecture questions O-01 to O-07, which remain open and unresolved. None is decided here.

**T-01: "system" and "product".**
- Alternatives: (A) synonyms, one preferred; (B) product is the commercial offering and system its technical realization; (C) keep both with distinct meanings defined later.
- Working use in Batch 02.1: A, preferring "system".
- Needs: owner confirmation or choice.

**T-02: "organization", "business" and "account".**
- Alternatives: (A) organization as the architectural term; (B) business; (C) account. "Account" is not used here because it can blur organization, customer and tenant.
- Working use: A.
- Needs: owner confirmation.

**T-03: two meanings of "customer".**
- The platform Customer purchases a Jenga service. An organization also has its own customers (for example shoppers in a commerce system).
- Alternatives: (A) "Customer" for the purchaser and "end customer" for the organization's customers; (B) rename the purchaser (for example "purchaser" or "billing party").
- Working use: A.
- Needs: owner confirmation. Related to O-01.

**T-04: who counts as a "User".**
- Alternatives: (A) staff acting for an organization; (B) anyone who signs in, including end customers; (C) separate terms for platform users and system-level users.
- Working use: a person who signs in to the platform or a system, typically for an organization; the boundary is undecided.
- Needs: later batch or owner decision. Related to O-04.

**T-05: "tenant" in common usage.**
- In software generally, "tenant" often means the customer organization itself.
- Working use: Tenant means an isolation boundary only. Whether an Organization is a Tenant is O-02.
- Needs: owner decision through O-02. Not decided here.

**T-06: subscription, licence, plan and entitlement.**
- These overlap. The Phase 08 roadmap title uses "Licensing, Plans and Entitlements", so the terms may need to be kept distinct.
- Working use: only "Subscription" is defined here. The others are used loosely and are not defined.
- Needs: later Phase 02 batch or Phase 08. Related to O-05.

**T-07: "activation", "registration", "enabling" and "deployment".**
- The documents use "activates", "registration" and "enabled".
- Working use: activation is an organization having a system instance in use; registration is the platform recording it. A technical deployment or environment is not a system instance.
- Needs: later batch. Lifecycle detail belongs to a later phase.

**T-08: two meanings of "identity".**
- It can mean who an organization or person is (identifying information) or signing in and proving who one is (authentication). The proposed shared capability "identity" may combine both.
- Working use: "organizational identity" for the first; "signing in" for the second.
- Needs: later batch or phase. Related to O-04.

**T-09: naming the platform.**
- Documents say "platform", "Jenga Digital platform", "central platform" and "shared platform". "Platform Shell" is a Phase 12 roadmap title, not defined.
- Working use: "the platform" or "the Jenga Digital platform".
- Needs: harmonize in Batch 02.4.

**T-10: "membership", "access context" and "association".**
- Alternatives: (A) "Membership" for the association between a person and an organization; (B) "access context"; (C) leave it as an unnamed relationship.
- Working use in Batch 02.3: A.
- Needs: owner confirmation. Relevant only if O-04 is resolved as recommended in `DOMAIN_MODEL.md` section 8.2.

## 5. What Batch 02.1 does and does not establish

- It delivers refined proposed terminology and a register of terminology questions.
- It does not approve any architecture. Approval of the delivered batch by the owner would not by itself add anything to `DECISIONS.md`.
- It does not resolve O-01 to O-07, finalize the entity relationships (Batch 02.2) or the organization, tenant and multi-system model (Batch 02.3), or define boundaries (Batch 02.4).
- Batch 02.2 builds on these definitions in `DOMAIN_MODEL.md` without changing them. T-01 to T-10 remain open.
