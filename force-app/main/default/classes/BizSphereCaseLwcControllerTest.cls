
@IsTest
private class BizSphereCaseLwcControllerTest {

    @IsTest
    static void testGetCases() {

        Account testAccount = new Account(
            Name = 'Test Case Account'
        );
        insert testAccount;

        Case testCase = new Case(
            AccountId = testAccount.Id,
            Subject = 'Test BizSphere Support Case',
            Status = 'New',
            Origin = 'Phone',
            Priority = 'High'
        );
        insert testCase;

        Test.startTest();
        List<Case> results =
            BizSphereCaseLwcController.getCases();
        Test.stopTest();

        System.assertNotEquals(null, results);
        System.assertEquals(1, results.size());
        System.assertEquals(testCase.Id, results[0].Id);
        System.assertEquals(
            'Test BizSphere Support Case',
            results[0].Subject
        );
        System.assertEquals(testAccount.Id, results[0].AccountId);
        System.assertEquals('Escalated', results[0].Status);
        System.assertEquals('High', results[0].Priority);
    }
}
