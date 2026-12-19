
public with sharing class BizSpherePaymentService {

    @AuraEnabled(cacheable=true)
    public static List<BizSphere_Payment__c> getFailedPayments() {

        List<BizSphere_Payment__c> payments = [
            SELECT Id,
                   Name,
                   Account__c,
                   Account__r.Name,
                   BizSphere_Invoice__c,
                   BizSphere_Invoice__r.Name,
                   Payment_Amount__c,
                   Payment_Date__c,
                   Payment_Method__c,
                   Payment_Status__c,
                   Transaction_ID__c,
                   Payment_Reference__c
            FROM BizSphere_Payment__c
            WHERE Payment_Status__c = 'Failed'
            WITH USER_MODE
            ORDER BY Payment_Date__c DESC
        ];

        return payments;
    }
}
