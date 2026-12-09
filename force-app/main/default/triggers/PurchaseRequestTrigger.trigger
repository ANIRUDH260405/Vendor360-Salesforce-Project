trigger PurchaseRequestTrigger on Purchase_Request__c (before insert, before update) {
    PurchaseRequestTriggerHandler.validateRequests(Trigger.new);
}