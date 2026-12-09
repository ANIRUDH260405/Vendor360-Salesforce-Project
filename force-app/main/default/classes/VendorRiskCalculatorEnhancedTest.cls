@isTest
private class VendorRiskCalculatorEnhancedTest {

    @isTest
    static void testRiskBoundaries() {

        System.assertEquals('Low', VendorRiskCalculator.getRiskLevel(0));
        System.assertEquals('Low', VendorRiskCalculator.getRiskLevel(29.99));

        System.assertEquals('Medium', VendorRiskCalculator.getRiskLevel(30));
        System.assertEquals('Medium', VendorRiskCalculator.getRiskLevel(59.99));

        System.assertEquals('High', VendorRiskCalculator.getRiskLevel(60));
        System.assertEquals('High', VendorRiskCalculator.getRiskLevel(79.99));

        System.assertEquals('Critical', VendorRiskCalculator.getRiskLevel(80));
        System.assertEquals('Critical', VendorRiskCalculator.getRiskLevel(100));
    }

    @isTest
    static void testNullScore() {

        System.assertEquals(
            'Invalid',
            VendorRiskCalculator.getRiskLevel(null),
            'Null score should return Invalid.'
        );
    }

    @isTest
    static void testInvalidScores() {

        System.assertEquals(
            'Invalid',
            VendorRiskCalculator.getRiskLevel(-1),
            'Negative score should return Invalid.'
        );

        System.assertEquals(
            'Invalid',
            VendorRiskCalculator.getRiskLevel(101),
            'Score above 100 should return Invalid.'
        );
    }
}