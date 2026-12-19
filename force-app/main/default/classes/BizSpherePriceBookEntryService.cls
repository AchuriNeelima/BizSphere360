
public with sharing class BizSpherePriceBookEntryService {

    @AuraEnabled(cacheable=true)
    public static List<PricebookEntry> getActivePriceBookEntries(Id pricebookId) {

        List<PricebookEntry> entries = [
            SELECT Id, Pricebook2Id, Product2Id,
                   Product2.Name, UnitPrice, IsActive,
                   UseStandardPrice
            FROM PricebookEntry
            WHERE Pricebook2Id = :pricebookId
            AND IsActive = true
            WITH USER_MODE
            ORDER BY Product2.Name ASC
        ];

        return entries;
    }
}
