
public with sharing class BizSphereOpportunityService {

    @AuraEnabled(cacheable=true)
    public static List<Opportunity> getOpenOpportunities() {

        List<Opportunity> opportunities = [
            SELECT Id,
                   Name,
                   AccountId,
                   Account.Name,
                   StageName,
                   Amount,
                   CloseDate,
                   Probability
            FROM Opportunity
            WHERE IsClosed = false
            WITH USER_MODE
            ORDER BY CloseDate ASC
        ];

        return opportunities;
    }
}
