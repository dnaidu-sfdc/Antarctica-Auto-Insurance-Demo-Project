@IsTest
private class AAA_QuoteServiceTest {

    @IsTest
    static void testCreateOrUpdateQuote() {
        Account acc = new Account(Name = 'Antarctica Test Customer');
        insert acc;

        AAA_Vehicle__c veh = new AAA_Vehicle__c(
            Name = '2022 Polar SUV',
            AAA_VIN__c = 'VINTEST123',
            AAA_Year__c = Date.today().year() - 1,
            AAA_Make__c = 'Polar Motors',
            AAA_Model__c = 'Glacier',
            AAA_Usage__c = 'Commute',
            AAA_Annual_Mileage__c = 12000
        );

        AAA_Driver__c drv = new AAA_Driver__c(
            Name = 'Jane Iceberg',
            AAA_Date_of_Birth__c = Date.today().addYears(-35),
            AAA_License_Number__c = 'LIC-ANT-001',
            AAA_Years_Licensed__c = 15,
            AAA_Accidents_Last_5_Years__c = 0,
            AAA_Violations_Last_5_Years__c = 0
        );

        Test.startTest();
        AAA_Quote__c q = AAA_QuoteService.createOrUpdateQuote(
            acc.Id, veh, drv, 12
        );
        Test.stopTest();

        System.assertNotEquals(null, q.Id, 'Quote should be inserted');
        System.assertEquals('Offered', q.AAA_Status__c, 'Quote should be offered');
        System.assert(q.AAA_Total_Premium__c > 0, 'Premium should be positive');
    }

}
