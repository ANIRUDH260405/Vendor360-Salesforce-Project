public with sharing class VendorRiskSummaryController {
    @AuraEnabled(cacheable=true)
    public static List<Vendor_Risk_Assessment__c> getRiskAssessments() {
        return [
            SELECT Id, Name, Risk_Score__c, Risk_Level__c,
                   Assessment_Date__c, Risk_Remarks__c, Vendor__r.Name
            FROM Vendor_Risk_Assessment__c
            WITH USER_MODE
            ORDER BY Assessment_Date__c DESC
            LIMIT 50
        ];
    }
}