# Platform Boundaries

**Status:** Preliminary planning draft, PROPOSED and not owner-approved, pending refinement and review in Batch 02.4 (not started; this draft does not mean the batch has started, been implemented or been approved). Everything here is **PROPOSED**. None of it is binding until the owner approves it and it is recorded in `DECISIONS.md`.

## 1. Shared platform responsibilities (PROPOSED)

Taken from the PROPOSED shared services in `MASTER_ARCHITECTURE.md` section 6. No interface, schema or endpoint is defined.

- **System registration:** which systems and organizations exist and what each has activated.
- **Identity:** who an organization and its users are.
- **Configuration:** settings kept separate from code.
- **Licensing:** which systems or features an organization may use.
- **Media:** shared handling of images and files.
- **Integration:** a controlled way for systems and external parties to exchange data.

## 2. Independent product responsibilities (PROPOSED)

- Product-specific logic, features and user experience.
- Product-specific data and its lifecycle.
- Product-specific administration and settings.
- Honouring the shared platform's view of identity and entitlement.

## 3. Ownership of information

| Information | Owner (PROPOSED) |
| --- | --- |
| Organizational identity (recorded once) | Shared platform |
| Which systems an organization has activated | Shared platform |
| User identity and access rules | Shared platform (scope open, O-04) |
| Entitlements and subscriptions | Shared platform (level open, O-05) |
| Product content, records and settings | The relevant product |
| Data created inside a system instance | The relevant system instance |

## 4. Rules against unnecessary coupling (PROPOSED)

1. A product does not depend on the internals of another product.
2. A product does not read or write another product's data directly.
3. Exchange between products goes through a controlled integration, not direct access.
4. Shared organizational identity is stored once on the platform and referenced by products, not copied into each product.
5. Product-specific information does not move into the shared platform unless the owner approves it as shared.
6. The platform does not contain product-specific business logic.
7. A product can be activated or deactivated for an organization without changing another product.

## 5. Architectural invariants (PROPOSED)

- An organization's data is isolated from other organizations' data (isolation mechanism undecided).
- One organization does not need duplicated identities to use several products.
- Each activated system instance is independently managed.
- Shared infrastructure is built before products (D-001, approved).

## 6. Open points

The location of the isolation boundary (O-03, O-07) and the scope of user identity (O-04) affect these rules. They are listed in `PHASE_02_SPECIFICATION.md` and are resolved by the owner, not by this document.
