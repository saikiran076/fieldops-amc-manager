public with sharing class ServiceRequestDomain {
    public static void validateAndApplyCoverage(List<Service_Request__c> requests) {
        Set<Id> assetIds = new Set<Id>();
        Set<Id> contractIds = new Set<Id>();

        for (Service_Request__c request : requests) {
            if (request.Installed_Asset__c != null) {
                assetIds.add(request.Installed_Asset__c);
            }
            if (request.AMC_Contract__c != null) {
                contractIds.add(request.AMC_Contract__c);
            }
            if (request.Request_Status__c == 'Closed' &&
                String.isBlank(request.Resolution_Summary__c)) {
                request.addError('Enter a resolution summary before closing this service request.');
            }
            request.AMC_Covered__c = false;
        }

        Map<Id, Installed_Asset__c> assetsById = assetIds.isEmpty()
            ? new Map<Id, Installed_Asset__c>()
            : new Map<Id, Installed_Asset__c>([
                SELECT Id, Account__c FROM Installed_Asset__c WHERE Id IN :assetIds
            ]);

        Map<Id, AMC_Contract__c> contractsById = contractIds.isEmpty()
            ? new Map<Id, AMC_Contract__c>()
            : new Map<Id, AMC_Contract__c>([
                SELECT Id, Account__c, Contract_Status__c, Start_Date__c, End_Date__c
                FROM AMC_Contract__c WHERE Id IN :contractIds
            ]);

        for (Service_Request__c request : requests) {
            if (request.Installed_Asset__c != null && request.Account__c != null) {
                Installed_Asset__c asset = assetsById.get(request.Installed_Asset__c);
                if (asset != null && asset.Account__c != request.Account__c) {
                    request.addError('The installed asset must belong to the selected customer account.');
                }
            }

            if (request.AMC_Contract__c == null) {
                continue;
            }

            AMC_Contract__c contractRecord = contractsById.get(request.AMC_Contract__c);
            if (contractRecord == null) {
                continue;
            }
            if (request.Account__c != null && contractRecord.Account__c != request.Account__c) {
                request.addError('The AMC contract must belong to the selected customer account.');
                continue;
            }

            Date serviceDate = request.Reported_On__c == null
                ? Date.today()
                : request.Reported_On__c.date();

            request.AMC_Covered__c =
                contractRecord.Contract_Status__c == 'Active' &&
                contractRecord.Start_Date__c != null &&
                contractRecord.End_Date__c != null &&
                serviceDate >= contractRecord.Start_Date__c &&
                serviceDate <= contractRecord.End_Date__c;
        }
    }
}