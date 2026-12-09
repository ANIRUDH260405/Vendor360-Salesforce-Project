public class PurchaseRequestTriggerHandler {

    public static void validateRequests(List<Purchase_Request__c> requests) {

        for (Purchase_Request__c request : requests) {

            if (request.Status__c == 'Submitted') {

                if (request.Vendor__c == null) {
                    request.addError(
                        'A vendor must be selected before submitting a purchase request.'
                    );
                }

                if (String.isBlank(request.Purpose__c)) {
                    request.addError(
                        'Purchase request purpose is required before submission.'
                    );
                }
            }
        }
    }
}