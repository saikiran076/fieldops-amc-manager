@IsTest
private class ServiceRequestDomainTest {
    @TestSetup
    static void setupData() {
        Account customer = new Account(Name = 'FieldOps Test Customer');
        insert customer;

        insert new Installed_Asset__c(
            Account__c = customer.Id,
            Asset_Type__c = 'Solar',
            Serial_Number__c = 'SOL-1001',
            Asset_Status__c = 'Active'
        );

        insert new AMC_Contract__c(
            Account__c = customer.Id,
            Start_Date__c = Date.today().addDays(-10),
            End_Date__c = Date.today().addDays(30),
            Contract_Status__c = 'Active',
            Renewal_Notice_Days__c = 30
        );
    }

    @IsTest
    static void appliesActiveContractCoverage() {
        Account customer = [SELECT Id FROM Account WHERE Name = 'FieldOps Test Customer' LIMIT 1];
        Installed_Asset__c asset = [SELECT Id FROM Installed_Asset__c LIMIT 1];
        AMC_Contract__c contractRecord = [SELECT Id FROM AMC_Contract__c LIMIT 1];

        Service_Request__c request = new Service_Request__c(
            Account__c = customer.Id,
            Installed_Asset__c = asset.Id,
            AMC_Contract__c = contractRecord.Id,
            Subject__c = 'Solar inverter inspection',
            Request_Status__c = 'New',
            Priority__c = 'Medium',
            Reported_On__c = System.now()
        );

        Test.startTest();
        insert request;
        Test.stopTest();

        Service_Request__c saved = [
            SELECT AMC_Covered__c FROM Service_Request__c WHERE Id = :request.Id
        ];
        System.assertEquals(true, saved.AMC_Covered__c, 'An active in-date AMC should cover the request.');
    }

    @IsTest
    static void blocksClosingWithoutResolution() {
        Account customer = [SELECT Id FROM Account WHERE Name = 'FieldOps Test Customer' LIMIT 1];
        Service_Request__c request = new Service_Request__c(
            Account__c = customer.Id,
            Subject__c = 'Unresolved service issue',
            Request_Status__c = 'Closed',
            Priority__c = 'High'
        );

        Test.startTest();
        try {
            insert request;
            System.assert(false, 'Expected validation to prevent closing without a resolution.');
        } catch (DmlException expectedException) {
            System.assert(expectedException.getMessage().contains('resolution summary'));
        }
        Test.stopTest();
    }
}