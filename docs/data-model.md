# Data Model

This is the initial logical model. API names and field definitions will be implemented in Salesforce metadata in the next delivery increments.

| Object | Purpose | Important relationships |
|---|---|---|
| Account (standard) | Customer/business | Parent of sites/assets and contracts |
| Contact (standard) | Customer contact | Related to Account |
| Installed Asset | Equipment installed at a customer site | Account; optional site/contact |
| AMC Contract | Maintenance agreement and coverage | Account; covers one or more assets |
| Service Request | Reported fault or maintenance request | Account; Installed Asset; applicable AMC |
| Technician | Field engineer profile and availability | Optional User link |
| Technician Visit | Planned/actual field visit | Service Request; Technician |
| Spare Part | Catalogue item and stock summary | Referenced by parts usage |
| Parts Usage | Quantity consumed for a visit | Technician Visit; Spare Part |

## Core rules
- Contract start date must be on or before end date.
- A service request must not be marked as AMC-covered solely because an asset has an active contract; the contract must cover that asset and the request date must fall within the coverage period.
- Closed service requests require a resolution summary.
- A technician visit must have a planned start and end, with end after start.
- Parts usage quantity must be greater than zero.
- Stock deduction must be transaction-safe; concurrent usage must not silently create negative inventory.

## Naming convention
Custom objects use PascalCase labels and the __c suffix in API names. Fields use descriptive names with the __c suffix. Apex classes use descriptive nouns or verbs and end in Service, Controller, Action, or Test according to responsibility.
