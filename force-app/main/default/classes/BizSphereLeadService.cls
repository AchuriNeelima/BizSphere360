
public with sharing class BizSphereLeadService {

    @AuraEnabled(cacheable=true)
    public static List<Lead> getOpenLeads() {

        List<Lead> leads = [
            SELECT Id,
                   Name,
                   FirstName,
                   LastName,
                   Company,
                   Email,
                   Phone,
                   Status,
                   LeadSource,
                   Rating,
                   CreatedDate
            FROM Lead
            WHERE IsConverted = false
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];

        return leads;
    }
}
