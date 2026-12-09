# FieldOps AMC Manager — Project Presentation

**Format:** 12-slide portfolio and solution overview  
**Audience:** Clients, Salesforce interviewers, and technical stakeholders  
**Status date:** December 2026

> This presentation distinguishes implemented repository capabilities from planned roadmap items. Apex tests have been authored but have not yet been executed in a Salesforce org. No production deployment is claimed.

## Slide 1 — FieldOps AMC Manager
A connected service-operations platform for asset maintenance businesses.  
**Salesforce DX • Apex • Lightning Web Components**

## Slide 2 — Executive overview
- Asset visibility: maintain installed equipment records and customer ownership.
- Contract control: track AMC dates, status, annual value, and renewal notice periods.
- Service execution: capture requests, validate coverage, and coordinate field work.
- Target industries: solar, HVAC, RO/water purification, and other installed equipment businesses.

## Slide 3 — Business challenge
- Asset records can be scattered across spreadsheets and disconnected systems.
- Teams may struggle to confirm AMC entitlement for a specific service date.
- Requests, technician assignments, and visit updates can be difficult to coordinate.
- Spare-parts usage and stock risks may be disconnected from service work.
- Contract renewals can be missed without a consistent process.

## Slide 4 — Solution capabilities
1. Asset register — customer, equipment type, serial number, installation date, and status.
2. AMC lifecycle — contract dates, value, status, and renewal notice period.
3. Service operations — request intake, priority, status, resolution, and coverage check.
4. Field execution — technician profiles, visit planning, and work completion (planned).
5. Parts management — spare-part catalogue, consumption, and stock controls (planned).
6. Operations insight — workload, SLA risk, and upcoming renewals (planned).

## Slide 5 — End-to-end process
Customer Account → Installed Asset → AMC Contract → Service Request → Technician Visit → Resolution.

The technician scheduling and visit stages are planned follow-on capabilities. The current implementation establishes the customer, asset, contract, and request foundation.

## Slide 6 — Salesforce architecture
- Experience layer: Lightning Web Components and service/manager workspaces (planned).
- Business logic: Apex domain logic and triggers for validation and coverage calculation.
- Data layer: Account, Installed Asset, AMC Contract, Service Request, and future field-service records.
- Platform: Salesforce sharing and permissions; Flows, reports, and dashboards are planned.

## Slide 7 — Data model
**Implemented custom objects**
- Installed Asset — Account lookup; serial number, asset type, installation date, asset status, site address.
- AMC Contract — Account lookup; start/end dates, annual value, contract status, renewal notice days.
- Service Request — Account, Installed Asset, and AMC Contract lookups; subject, description, priority, request status, reported date, resolution summary, AMC Covered.

**Planned data domains:** Technician, Technician Visit, Spare Part, Parts Usage.

## Slide 8 — Implemented business rules
- AMC contract End Date cannot be earlier than Start Date.
- Selected asset and AMC contract must belong to the service request's customer.
- AMC coverage is true only when the selected contract is Active and covers the request date.
- If Reported On is blank, coverage uses the current date.
- A service request cannot be closed without a resolution summary.
- The trigger delegates to a domain class and processes related records in collections.

## Slide 9 — Delivery status
**Implemented in repository**
- Salesforce DX project structure and deployment manifest.
- Installed Asset, AMC Contract, and Service Request metadata.
- Core fields and customer relationships.
- AMC date validation rule.
- Apex service-request coverage and closure validation.
- Initial Apex test classes.
- Architecture and data-model documentation.

**Not yet completed**
- Technician scheduling and visit management.
- Spare-parts inventory and consumption.
- LWC workspaces, operational flows, reports, and dashboards.
- Salesforce-org test execution, security review, and release validation.

## Slide 10 — Roadmap
1. Core data — objects, fields, relationships, and validation.
2. Service flow — request intake, triage, coverage, and closure.
3. Field execution — technician profiles, assignment, and visits.
4. Inventory — spare parts, usage, and stock safeguards.
5. User experience — LWC workspaces, reports, and dashboards.
6. Quality and release — security, org tests, deployment, and handover.

## Slide 11 — Expected operational value
Once the planned modules and dashboards are delivered, service managers should be able to answer:
- Which customer assets are installed and where?
- Which AMC contracts are active, expiring, or expired?
- Is a request covered on the reported date?
- Which requests are open, high priority, or awaiting action?
- Which technician visits are planned or overdue?
- Which spare parts are being consumed or running low?

## Slide 12 — Closing
**From asset records to service accountability.**  
A Salesforce foundation for managing equipment, maintenance contracts, and customer service operations.

Repository: https://github.com/saikiran076/fieldops-amc-manager
