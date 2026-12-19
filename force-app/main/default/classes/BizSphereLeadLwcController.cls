
public with sharing class BizSphereLeadLwcController {

    @AuraEnabled(cacheable=true)
    public static List<Lead> getLeads() {

        List<Lead> leads = [
            SELECT Id, Name, Company, Email, Phone, Status
            FROM Lead
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];

        return leads;
    }
}
