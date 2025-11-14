public with sharing class AAA_PolicyService {

    public static AAA_Policy__c bindQuote(Id quoteId, Date effectiveDate) {
        if (quoteId == null) {
            throw new AAA_PolicyServiceException('QuoteId is required.');
        }
        if (effectiveDate == null) {
            effectiveDate = Date.today();
        }

        AAA_Quote__c quote = [
            SELECT Id, Name, AAA_Account__c, AAA_Status__c,
                   AAA_Total_Premium__c,
                   AAA_Vehicle__c, AAA_Primary_Driver__c,
                   AAA_Term_Months__c
            FROM AAA_Quote__c
            WHERE Id = :quoteId
        ];

        if (quote.AAA_Status__c == 'Declined') {
            throw new AAA_PolicyServiceException('Cannot bind a declined quote.');
        }

        Date expiryDate = effectiveDate.addMonths(quote.AAA_Term_Months__c);

        AAA_Policy__c pol = new AAA_Policy__c();
        pol.AAA_Account__c = quote.AAA_Account__c;
        pol.AAA_Quote__c = quote.Id;
        pol.AAA_Effective_Date__c = effectiveDate;
        pol.AAA_Expiry_Date__c = expiryDate;
        pol.AAA_Premium__c = quote.AAA_Total_Premium__c;
        pol.AAA_Status__c = 'Bound';
        pol.AAA_Vehicle__c = quote.AAA_Vehicle__c;
        pol.AAA_Primary_Driver__c = quote.AAA_Primary_Driver__c;

        insert pol;

        quote.AAA_Status__c = 'Bound';
        update quote;

        return pol;
    }

    public class AAA_PolicyServiceException extends Exception {}
}
