# Domain Model

**Status:** Preliminary planning draft, PROPOSED and not owner-approved, pending refinement and review in Batches 02.2 and 02.3 (not started; this draft does not mean either batch has started, been implemented or been approved). Everything here is **PROPOSED**. Definitions are in `CORE_CONCEPTS.md`. Open decisions use the IDs in `PHASE_02_SPECIFICATION.md`.

## 1. Core entities

| Entity | Responsibility (working statement) |
| --- | --- |
| Customer | The party that purchases a Jenga service |
| Organization | The business or institution that uses Jenga services |
| Tenant | The logical boundary used to isolate an organization's data |
| User | A person who accesses the platform, possibly on behalf of an organization |
| System (product) | An independent Jenga business system |
| System instance | One independently activated instance of a system |
| Subscription | The commercial entitlement to use a system |
| Multi-system activation | The state of one organization having more than one system activated |

The Jenga Digital platform itself is the shared context in which these entities exist.

## 2. Distinctions that must hold

These terms are not interchangeable:

| Situation | Concept |
| --- | --- |
| A person purchasing a Jenga service | Customer |
| A business or institution using a Jenga service | Organization |
| A person accessing the platform on behalf of an organization | User |
| The logical boundary that isolates an organization's data | Tenant |
| An independently activated product instance | System instance |

One real person can be a Customer, a User of one or more organizations, and the owner of an Organization at the same time. Each role is a different concept.

## 3. Relationships

| Relationship | Status |
| --- | --- |
| An Organization can activate one or more Systems without duplicating its identity | Required by the approved phase objective |
| A User acts for an Organization | Open (O-04) |
| A Customer purchases for an Organization | Open (O-01) |
| An Organization has a Tenant boundary | Open (O-02, O-03, O-07) |
| A Subscription entitles use of a System | Open (O-05) |
| An Organization holds more than one instance of the same System | Open (O-06) |

## 4. Open questions, alternatives and trade-offs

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
