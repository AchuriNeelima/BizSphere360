
public with sharing class BizSphereServiceRequestService {

    @AuraEnabled(cacheable=true)
    public static List<BizSphere_Service_Request__c> getOpenPriorityRequests() {

        List<BizSphere_Service_Request__c> requests = [
            SELECT Id,
                   Name,
                   Subject__c,
                   Account__c,
                   Account__r.Name,
                   Contact__c,
                   Contact__r.Name,
                   Request_Type__c,
                   Priority__c,
                   Status__c,
                   Assigned_To__c,
                   Assigned_To__r.Name,
                   Opened_Date__c,
                   Description__c
            FROM BizSphere_Service_Request__c
            WHERE Status__c IN (
                'New',
                'In Progress',
                'Waiting for Customer'
            )
            AND Priority__c IN ('High', 'Critical')
            WITH USER_MODE
            ORDER BY Opened_Date__c ASC
        ];

        return requests;
    }
}
