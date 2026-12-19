@IsTest
private class BizSphereInvoiceServiceTest {

    @IsTest
    static void testGetPendingInvoices() {

        // Create test Account
        Account testAccount = new Account(
            Name = 'BizSphere Test Account'
        );
        insert testAccount;

        // Create test Invoices
        List<BizSphere_Invoice__c> testInvoices =
            new List<BizSphere_Invoice__c>{

                // Pending Invoice
                new BizSphere_Invoice__c(
                    Account__c = testAccount.Id,
                    Invoice_Amount__c = 10000,
                    Invoice_Status__c = 'Pending',
                    Due_Date__c = Date.today().addDays(5)
                ),

                // Overdue Invoice
                new BizSphere_Invoice__c(
                    Account__c = testAccount.Id,
                    Invoice_Amount__c = 20000,
                    Invoice_Status__c = 'Overdue',
                    Due_Date__c = Date.today().addDays(-5)
                ),

                // Paid Invoice
                new BizSphere_Invoice__c(
                    Account__c = testAccount.Id,
                    Invoice_Amount__c = 15000,
                    Invoice_Status__c = 'Paid',
                    Due_Date__c = Date.today(),
                    Payment_Date__c = Date.today()
                )
            };

        insert testInvoices;

        // Execute Apex method
        Test.startTest();

        List<BizSphere_Invoice__c> results =
            BizSphereInvoiceService.getPendingInvoices();

        Test.stopTest();

        // Verify results
        System.assertEquals(
            2,
            results.size(),
            'Only Pending and Overdue invoices should be returned.'
        );

        for (BizSphere_Invoice__c invoice : results) {
            System.assert(
                invoice.Invoice_Status__c == 'Pending' ||
                invoice.Invoice_Status__c == 'Overdue',
                'Paid invoices should not be returned.'
            );
        }
    }
}