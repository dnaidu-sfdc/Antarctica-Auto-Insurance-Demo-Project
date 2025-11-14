@IsTest
private class AAA_RatingEngineTest {

    @IsTest
    static void testBasicRating() {
        AAA_DomainTypes.RatingInput input = new AAA_DomainTypes.RatingInput();
        input.driverAge = 35;
        input.yearsLicensed = 12;
        input.accidentsLast5 = 0;
        input.violationsLast5 = 0;
        input.vehicleYear = Date.today().year() - 2;
        input.vehicleUsage = 'Commute';
        input.annualMileage = 12000;
        input.termMonths = 12;

        AAA_DomainTypes.RatingBreakdown rating = AAA_RatingEngine.rate(input);

        System.assert(rating.totalPremium > 0, 'Premium should be positive');
        System.assertNotEquals(null, rating.explanation, 'Explanation should be populated');
    }

}
