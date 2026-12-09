@IsTest
private class VendorRiskSummaryControllerTest {
    @IsTest
    static void testGetRiskAssessments() {
        Account vendor = new Account(Name = 'Test Vendor 360');
        insert vendor;

        Vendor_Risk_Assessment__c assessment =
            new Vendor_Risk_Assessment__c(
                Vendor__c = vendor.Id,
                Risk_Score__c = 85,
                Risk_Level__c = 'Critical',
                Assessment_Date__c = Date.today(),
                Risk_Remarks__c = 'Test risk assessment'
            );
        insert assessment;

        Test.startTest();
        List<Vendor_Risk_Assessment__c> results =
            VendorRiskSummaryController.getRiskAssessments();
        Test.stopTest();

        System.assertEquals(1, results.size());
        System.assertEquals('Critical', results[0].Risk_Level__c);
        System.assertEquals('Test Vendor 360', results[0].Vendor__r.Name);
    }
}