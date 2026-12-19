@IsTest
private class BizSphereCaseServiceTest {

    @IsTest
    static void testGetOpenCases() {

        Account testAccount = new Account(
            Name = 'BizSphere Case Test Account'
        );
        insert testAccount;

        Contact testContact = new Contact(
            FirstName = 'Neelima',
            LastName = 'CaseTest',
            Email = 'neelima.case@example.com',
            AccountId = testAccount.Id
        );
        insert testContact;

        List<Case> testCases = new List<Case>{

            new Case(
                Subject = 'Test Open Support Case',
                Description = 'Testing open case retrieval.',
                Status = 'New',
                Priority = 'High',
                Origin = 'Phone',
                AccountId = testAccount.Id,
                ContactId = testContact.Id
            ),

            new Case(
                Subject = 'Test Working Support Case',
                Description = 'Testing working case retrieval.',
                Status = 'Working',
                Priority = 'Medium',
                Origin = 'Email',
                AccountId = testAccount.Id,
                ContactId = testContact.Id
            )
        };

        insert testCases;

        Test.startTest();

        List<Case> results =
            BizSphereCaseService.getOpenCases();

        Test.stopTest();

        System.assert(
            results.size() >= 2,
            'The service should return the inserted open Cases.'
        );

        Set<String> caseSubjects = new Set<String>();

        for (Case item : results) {
            caseSubjects.add(item.Subject);
        }

        System.assert(
            caseSubjects.contains('Test Open Support Case'),
            'The first open Case should be returned.'
        );

        System.assert(
            caseSubjects.contains('Test Working Support Case'),
            'The second open Case should be returned.'
        );
    }
}