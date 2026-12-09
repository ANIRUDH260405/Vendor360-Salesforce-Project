public class VendorRiskCalculator {

    public static String getRiskLevel(Decimal score) {

        // Handle null and invalid scores
        if (score == null || score < 0 || score > 100) {
            return 'Invalid';
        }

        if (score >= 80) {
            return 'Critical';
        } else if (score >= 60) {
            return 'High';
        } else if (score >= 30) {
            return 'Medium';
        } else {
            return 'Low';
        }
    }
}