trigger ServiceRequestTrigger on Service_Request__c (before insert, before update) {
    ServiceRequestDomain.validateAndApplyCoverage(Trigger.new);
}