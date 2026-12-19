
public with sharing class BizSphereCaseLwcController {

    @AuraEnabled(cacheable=true)
    public static List<Case> getCases() {

        List<Case> cases = [
            SELECT Id, CaseNumber, Subject, AccountId,
                   Account.Name, Priority, Status
            FROM Case
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];

        return cases;
    }
}
