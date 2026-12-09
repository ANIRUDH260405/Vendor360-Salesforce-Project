public with sharing class VendorPerformanceSummaryController {
    @AuraEnabled(cacheable=true)
    public static List<Vendor_Performance__c> getPerformances() {
        return [
            SELECT Id, Name, Vendor__r.Name, Quality_Score__c,
                   Delivery_Rate__c, Defect_Rate__c, Total_Orders__c,
                   Evaluation_Date__c, Performance_Rating__c
            FROM Vendor_Performance__c
            WITH USER_MODE
            ORDER BY Evaluation_Date__c DESC
            LIMIT 200
        ];
    }
}