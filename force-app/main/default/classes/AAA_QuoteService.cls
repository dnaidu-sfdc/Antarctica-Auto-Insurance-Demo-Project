public with sharing class AAA_QuoteService {

    public static AAA_Quote__c createOrUpdateQuote(
        Id accountId,
        AAA_Vehicle__c vehicle,
        AAA_Driver__c driver,
        Integer termMonths
    ) {
        if (accountId == null) {
            throw new AAA_QuoteServiceException('AccountId is required.');
        }
        if (vehicle == null || driver == null) {
            throw new AAA_QuoteServiceException('Vehicle and Driver are required.');
        }
        if (termMonths == null || termMonths <= 0) {
            termMonths = 12;
        }

        AAA_DomainTypes.RatingInput input = new AAA_DomainTypes.RatingInput();
        input.driverAge = calculateAge(driver.AAA_Date_of_Birth__c);
        input.yearsLicensed = driver.AAA_Years_Licensed__c == null ? 0 : Integer.valueOf(driver.AAA_Years_Licensed__c);
        input.accidentsLast5 = (Integer)driver.AAA_Accidents_Last_5_Years__c;
        input.violationsLast5 = (Integer)driver.AAA_Violations_Last_5_Years__c;
        input.vehicleYear = (Integer)vehicle.AAA_Year__c;
        input.vehicleUsage = vehicle.AAA_Usage__c;
        input.annualMileage = (Integer)vehicle.AAA_Annual_Mileage__c;
        input.termMonths = termMonths;

        AAA_DomainTypes.RatingBreakdown rating = AAA_RatingEngine.rate(input);

        if (vehicle.Id == null) insert vehicle; else update vehicle;
        if (driver.Id == null) insert driver; else update driver;

        AAA_Quote__c quote = new AAA_Quote__c();
        quote.AAA_Account__c = accountId;
        quote.AAA_Status__c = 'Offered';
        quote.AAA_Total_Premium__c = rating.totalPremium;
        quote.AAA_Vehicle__c = vehicle.Id;
        quote.AAA_Primary_Driver__c = driver.Id;
        quote.AAA_Term_Months__c = termMonths;
        quote.AAA_Quoted_On__c = System.now();

        insert quote;

        return quote;
    }

    private static Integer calculateAge(Date dob) {
        if (dob == null) return 0;
        Date today = Date.today();
        Integer age = today.year() - dob.year();
        if (today.month() < dob.month() ||
            (today.month() == dob.month() && today.day() < dob.day())) {
            age--;
        }
        return age;
    }

    public class AAA_QuoteServiceException extends Exception {}
}
