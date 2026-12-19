
public with sharing class BizSphereOpportunityLwcController {

    @AuraEnabled(cacheable=true)
    public static List<Opportunity> getOpportunities() {

        List<Opportunity> opportunities = [
            SELECT Id, Name, AccountId, Account.Name,
                   StageName, Amount, CloseDate
            FROM Opportunity
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];

        return opportunities;
    }
}
