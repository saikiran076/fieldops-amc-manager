# FieldOps AMC Manager

A Salesforce-native platform for businesses that maintain solar, HVAC, water-purification (RO), and other installed equipment under annual maintenance contracts (AMCs).

## Business outcomes
- Maintain a reliable register of customer sites and installed assets.
- Track AMC coverage, entitlements, renewal dates, and contract value.
- Capture service requests and manage their lifecycle.
- Plan technician visits and record work performed.
- Track spare-parts usage and low-stock risks.
- Give service managers an operational view of open work and upcoming renewals.

## Project status
**Foundation phase** — repository structure, architecture, and initial data-model decisions are being established. Features will be delivered incrementally with Apex tests and deployment notes.

## Technology
- Salesforce DX source format
- Apex services, triggers, and tests
- Lightning Web Components
- Record-triggered Flows where declarative automation is the better fit
- Custom Metadata for configurable business rules
- Salesforce CLI for deployment

## Repository layout
- force-app/main/default/ — Salesforce metadata
- docs/ — architecture, data model, delivery notes
- manifest/ — deployment package manifests

## Getting started
1. Install Salesforce CLI and authorize a development org.
2. Clone this repository.
3. Run sf project deploy start --source-dir force-app after metadata is added.
4. Run Apex tests before promoting changes.

See [Architecture](docs/architecture.md), [Data Model](docs/data-model.md), and the [Project Presentation](docs/FieldOps_AMC_Manager_Presentation.md) for the solution overview.

## Delivery principles
- Keep each business capability modular.
- Enforce sharing and CRUD/FLS in user-facing Apex.
- Bulkify all trigger and service logic.
- Avoid hard-coded IDs, credentials, and org-specific assumptions.
- Add positive, negative, and bulk test coverage for automation.
- Treat this as a reference implementation; validate security, integrations, and operational processes before production use.
