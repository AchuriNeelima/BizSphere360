
@IsTest
private class BizSphereInvoiceLwcControllerTest {

    @IsTest
    static void testGetInvoices() {

        Account testAccount = new Account(
            Name = 'BizSphere Test Account'
        );
        insert testAccount;

        BizSphere_Invoice__c testInvoice = new BizSphere_Invoice__c(
            Account__c = testAccount.Id,
            Invoice_Amount__c = 15000,
            Invoice_Status__c = 'Pending',
            Due_Date__c = Date.today().addDays(10)
        );
        insert testInvoice;

        Test.startTest();
        List<BizSphere_Invoice__c> results =
            BizSphereInvoiceLwcController.getInvoices();
        Test.stopTest();

        System.assertNotEquals(null, results);
        System.assertEquals(1, results.size());
        System.assertEquals(testInvoice.Id, results[0].Id);
        System.assertEquals(15000, results[0].Invoice_Amount__c);
        System.assertEquals('Pending', results[0].Invoice_Status__c);
        System.assertEquals(testAccount.Id, results[0].Account__c);
    }
}
