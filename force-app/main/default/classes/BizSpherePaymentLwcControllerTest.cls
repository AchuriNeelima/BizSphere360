@IsTest
private class BizSpherePaymentLwcControllerTest {

    @IsTest
    static void testGetPayments() {

        Account testAccount = new Account(
            Name = 'BizSphere Payment Test Account'
        );
        insert testAccount;

        BizSphere_Invoice__c testInvoice =
            new BizSphere_Invoice__c(
                Account__c = testAccount.Id,
                Invoice_Amount__c = 5000,
                Invoice_Status__c = 'Pending',
                Due_Date__c = Date.today().addDays(10)
            );
        insert testInvoice;

        BizSphere_Payment__c testPayment =
            new BizSphere_Payment__c(
                BizSphere_Invoice__c = testInvoice.Id,
                Account__c = testAccount.Id,
                Payment_Amount__c = 5000,
                Payment_Method__c = 'UPI',
                Payment_Status__c = 'Successful',
                Payment_Date__c = Date.today(),
                Transaction_ID__c = 'TXN-TEST-001',
                Failed_Payment_Task_Created__c = false
            );
        insert testPayment;

        Test.startTest();

        List<BizSphere_Payment__c> results =
            BizSpherePaymentLwcController.getPayments();

        Test.stopTest();

        System.assertNotEquals(null, results);
        System.assertEquals(1, results.size());
        System.assertEquals(testPayment.Id, results[0].Id);
        System.assertEquals(5000, results[0].Payment_Amount__c);
        System.assertEquals('UPI', results[0].Payment_Method__c);
        System.assertEquals('Successful', results[0].Payment_Status__c);
    }
}