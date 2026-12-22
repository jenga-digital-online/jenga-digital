# Core Concepts

**Status:** Preliminary planning draft, PROPOSED and not owner-approved, pending refinement and review in Batch 02.1 (not started; this draft does not mean the batch has started, been implemented or been approved). The definitions are **PROPOSED** working definitions, to be settled in Batch 02.1. Terms are not interchangeable. Use each one only in its defined sense.

## 1. Jenga Digital platform
The central, shared foundation. It provides shared infrastructure that independent systems rely on (D-001). It is not itself a business product.

## 2. Independent Jenga system / product
A business system built on the platform, for example the possible future products listed in `README.md`. It is independently managed and does not depend on the internals of another system. Not the same as a system instance.

## 3. Customer
The party that purchases a Jenga service. A Customer buys; a Customer does not necessarily use the service. Not the same as an Organization or a User. Relationship to Organization: open (O-01).

## 4. Organization / business
The business or institution that uses Jenga services. It has one shared identity on the platform, recorded once. Not the same as a Tenant, although that is open (O-02).

## 5. Tenant
The logical boundary used to isolate an organization's data from other organizations. It is a boundary, not a person or a business. Where the boundary sits is open (O-02, O-03, O-07).

## 6. User
A person who accesses the platform, often on behalf of an organization. A User is not automatically the Customer. Whether the identity is global or per organization is open (O-04).

## 7. System instance
One independently activated instance of a system for an organization. It is managed independently and holds its product-specific information. Whether an organization can hold several of the same system is open (O-06).

## 8. Subscription
The commercial entitlement to use a system. It is not the system instance itself. The level at which it applies is open (O-05). Licensing and entitlement implementation are outside Phase 02.

## 9. Multi-system activation
The condition of one organization having more than one system activated, without duplicating its organizational identity. It describes a state of an organization, not a separate product.

## Consistent usage rules

- Do not use "customer", "organization" and "tenant" as synonyms.
- Do not use "system" and "system instance" as synonyms: the first is the product, the second is an activated instance of it.
- Do not use "user" for the party that pays.
- Where a relationship is undecided, name the open decision ID instead of assuming an answer.
