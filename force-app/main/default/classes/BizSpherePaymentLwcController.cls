
public with sharing class BizSpherePaymentLwcController {

    @AuraEnabled(cacheable=true)
    public static List<BizSphere_Payment__c> getPayments() {

        List<BizSphere_Payment__c> payments = [
            SELECT Id, Name, BizSphere_Invoice__c,
                   BizSphere_Invoice__r.Name,
                   BizSphere_Invoice__r.Account__r.Name,
                   Payment_Amount__c, Payment_Method__c,
                   Payment_Status__c, Payment_Date__c
            FROM BizSphere_Payment__c
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];

        return payments;
    }
}

