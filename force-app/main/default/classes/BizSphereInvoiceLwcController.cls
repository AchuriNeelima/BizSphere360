
public with sharing class BizSphereInvoiceLwcController {

    @AuraEnabled(cacheable=true)
    public static List<BizSphere_Invoice__c> getInvoices() {

        List<BizSphere_Invoice__c> invoices = [
            SELECT Id, Name, Account__c, Account__r.Name,
                   Invoice_Amount__c, Invoice_Status__c,
                   Due_Date__c, Payment_Date__c
            FROM BizSphere_Invoice__c
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];

        return invoices;
    }
}
