
public with sharing class BizSphereInvoiceService {

    @AuraEnabled(cacheable=true)
    public static List<BizSphere_Invoice__c> getPendingInvoices() {

        List<BizSphere_Invoice__c> invoices = [
            SELECT Id,
                   Name,
                   Account__c,
                   Account__r.Name,
                   Invoice_Amount__c,
                   Invoice_Status__c,
                   Due_Date__c,
                   Tax_Amount__c
            FROM BizSphere_Invoice__c
            WHERE Invoice_Status__c IN ('Pending', 'Overdue')
            WITH USER_MODE
            ORDER BY Due_Date__c ASC
        ];

        return invoices;
    }
}
