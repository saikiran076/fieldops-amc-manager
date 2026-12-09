# Architecture

## Solution shape
FieldOps AMC Manager is organized around five capabilities:

1. **Asset register** — customer sites and equipment installed at those sites.
2. **AMC lifecycle** — contract coverage, dates, service entitlements, and renewal pipeline.
3. **Service operations** — intake, triage, assignment, visit planning, and resolution.
4. **Parts management** — spare-part catalogue, stock position, and usage against service work.
5. **Operations visibility** — queues and dashboards for workload, SLA risk, and renewals.

## Salesforce design
- Standard **Account** represents the customer.
- Standard **Contact** represents customer-side contacts.
- Custom objects represent installed assets, AMC contracts, service requests, technicians, and parts.
- Apex handles transactional rules that must be bulk-safe and testable.
- Flows handle straightforward notifications and guided updates.
- LWCs provide focused workspaces for dispatchers and service managers.
- Custom Metadata stores configurable SLA and reminder policies.

## Key lifecycle
Customer Account → Installed Asset → AMC Contract → Service Request → Technician Visit → Parts Used

A service request may be linked to an asset and an applicable AMC contract. Contract coverage must be validated server-side; the UI is never the source of truth for entitlement.

## Security and reliability
- Use lookup/master-detail relationships intentionally; avoid cascading deletion of operational history.
- Apply object permissions, field-level security, and sharing to all user-facing entry points.
- Use with sharing for service classes unless a documented system operation requires otherwise.
- Use user-mode database operations where appropriate and supported.
- Validate status transitions and contract date ranges in Apex.
- Make triggers thin and delegate to services.
- Keep callouts asynchronous and credentials in Named Credentials.
- Never commit secrets, customer data, or org-specific IDs.

## Delivery sequence
1. Repository and metadata foundation.
2. Asset and AMC data model.
3. Service-request lifecycle and validation.
4. Technician assignment and visit scheduling.
5. Parts usage and stock controls.
6. Manager dashboards and notification automation.
7. Security review, bulk tests, and deployment guide.
