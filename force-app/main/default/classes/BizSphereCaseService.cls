
public with sharing class BizSphereCaseService {

    @AuraEnabled(cacheable=true)
    public static List<Case> getOpenCases() {

        List<Case> cases = [
            SELECT Id,
                   CaseNumber,
                   Subject,
                   Description,
                   Status,
                   Priority,
                   Origin,
                   AccountId,
                   Account.Name,
                   ContactId,
                   Contact.Name,
                   OwnerId,
                   Owner.Name,
                   CreatedDate
            FROM Case
            WHERE IsClosed = false
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];

        return cases;
    }
}
