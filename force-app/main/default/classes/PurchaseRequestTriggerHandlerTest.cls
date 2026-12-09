@isTest
private class PurchaseRequestTriggerHandlerTest {

    @testSetup
    static void setupData() {
        insert new Account(Name = 'Test Vendor');
    }

    private static Purchase_Request__c createRequest(
        Id vendorId,
        String purpose
    ) {
        return new Purchase_Request__c(
            Vendor__c = vendorId,
            Request_Date__c = Date.today(),
            Required_By_Date__c = Date.today().addDays(10),
            Request_Amount__c = 5000,
            Purpose__c = purpose,
            Status__c = 'Submitted',
            Priority__c = 'Medium'
        );
    }

    @isTest
    static void testValidRequest() {
        Account vendor = [SELECT Id FROM Account WHERE Name = 'Test Vendor' LIMIT 1];
        Purchase_Request__c request = createRequest(vendor.Id, 'Office equipment purchase');

        Test.startTest();
        insert request;
        Test.stopTest();

        System.assertNotEquals(null, request.Id);
    }

    @isTest
    static void testMissingVendor() {
        Purchase_Request__c request = createRequest(null, 'Office equipment purchase');

        Test.startTest();
        Database.SaveResult result = Database.insert(request, false);
        Test.stopTest();

        System.assertEquals(false, result.isSuccess());
    }

    @isTest
    static void testMissingPurpose() {
        Account vendor = [SELECT Id FROM Account WHERE Name = 'Test Vendor' LIMIT 1];
        Purchase_Request__c request = createRequest(vendor.Id, '');

        Test.startTest();
        Database.SaveResult result = Database.insert(request, false);
        Test.stopTest();

        System.assertEquals(false, result.isSuccess());
    }

    @isTest
    static void testBulkRequests() {
        Account vendor = [SELECT Id FROM Account WHERE Name = 'Test Vendor' LIMIT 1];
        List<Purchase_Request__c> requests = new List<Purchase_Request__c>();

        for (Integer i = 0; i < 200; i++) {
            requests.add(createRequest(vendor.Id, 'Bulk test request ' + i));
        }

        Test.startTest();
        insert requests;
        Test.stopTest();

        System.assertEquals(200, requests.size());
    }
}
