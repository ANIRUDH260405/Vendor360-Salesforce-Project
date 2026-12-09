@IsTest
private class VendorPerformanceSummaryControllerTest {
    @IsTest
    static void testGetPerformances() {
        Account vendor = new Account(Name = 'Performance Test Vendor');
        insert vendor;

        Vendor_Performance__c performance = new Vendor_Performance__c(
            Vendor__c = vendor.Id,
            Quality_Score__c = 95,
            Delivery_Rate__c = 95,
            Defect_Rate__c = 5,
            Total_Orders__c = 20,
            Evaluation_Date__c = Date.today()
        );
        insert performance;

        Test.startTest();
        List<Vendor_Performance__c> results =
            VendorPerformanceSummaryController.getPerformances();
        Test.stopTest();

        System.assertEquals(1, results.size());
        System.assertEquals('Performance Test Vendor', results[0].Vendor__r.Name);
        System.assertEquals(95, results[0].Quality_Score__c);
        System.assertEquals('Excellent', results[0].Performance_Rating__c);
    }
}