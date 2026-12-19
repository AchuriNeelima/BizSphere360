
@IsTest
private class BizSphereAccountLwcControllerTest {

    @IsTest
    static void testGetAccounts() {

        Account testAccount = new Account(
            Name = 'BizSphere Test Account',
            Type = 'Customer',
            Industry = 'Technology',
            Phone = '9876543210',
            Website = 'https://example.com'
        );
        insert testAccount;

        Test.startTest();
        List<Account> results =
            BizSphereAccountLwcController.getAccounts();
        Test.stopTest();

        System.assertNotEquals(null, results);
        System.assertEquals(1, results.size());
        System.assertEquals(testAccount.Id, results[0].Id);
        System.assertEquals(
            'BizSphere Test Account',
            results[0].Name
        );
        System.assertEquals('Customer', results[0].Type);
        System.assertEquals('Technology', results[0].Industry);
        System.assertEquals('9876543210', results[0].Phone);
        System.assertEquals(
            'https://example.com',
            results[0].Website
        );
    }
}
