# Data Model

## Implemented in the foundation increment

| Object | Key fields | Relationships |
|---|---|---|
| Installed Asset | Asset Number, Serial Number, Asset Type, Installation Date, Asset Status, Site Address | Lookup to Account |
| AMC Contract | Contract Number, Start Date, End Date, Annual Contract Value, Contract Status, Renewal Notice Days | Lookup to Account |
| Service Request | Request Number, Subject, Description, Priority, Request Status, Reported On, Resolution Summary, AMC Covered | Lookups to Account, Installed Asset, and AMC Contract |

## Planned follow-on capabilities

| Object | Purpose | Relationships |
|---|---|---|
| Technician | Field engineer profile and availability | Optional User link |
| Technician Visit | Planned/actual field visit | Service Request; Technician |
| Spare Part | Catalogue item and stock summary | Referenced by parts usage |
| Parts Usage | Quantity consumed for a visit | Technician Visit; Spare Part |

## Core rules currently implemented

- AMC contract end date must be on or after its start date.
- A service request must not be marked as AMC-covered merely because an asset has an active contract. The selected contract must belong to the selected customer, be Active, and cover the request date.
- If no Reported On date is supplied, coverage is evaluated using the current date.
- Closed service requests require a resolution summary.
- An installed asset selected on a service request must belong to the selected customer account.
- Coverage is calculated in a before-save trigger; the user-entered checkbox value is not trusted.

## Planned rules

- A technician visit must have a planned start and end, with end after start.
- Parts usage quantity must be greater than zero.
- Stock deduction must be transaction-safe; concurrent usage must not silently create negative inventory.

## Naming convention

Custom objects use PascalCase labels and the __c suffix in API names. Fields use descriptive names and end in __c. Apex classes use descriptive nouns or verbs and end in Service, Controller, Action, or Test according to responsibility.
