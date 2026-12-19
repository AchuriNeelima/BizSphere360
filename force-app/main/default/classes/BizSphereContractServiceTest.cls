@IsTest
private class BizSphereContractServiceTest {

    @IsTest
    static void testGetAllContracts() {

        Account testAccount = new Account(
            Name = 'BizSphere Contract Test Account'
        );
        insert testAccount;

        Contract testContract = new Contract(
            AccountId = testAccount.Id,
            StartDate = Date.today(),
            ContractTerm = 12,
            Status = 'Draft',
            OwnerId = UserInfo.getUserId(),
            Description = 'Testing BizSphere Contract Service'
        );

        insert testContract;

        Test.startTest();

        List<Contract> results =
            BizSphereContractService.getAllContracts();

        Test.stopTest();

        System.assertEquals(
            1,
            results.size(),
            'The service should return the inserted contract.'
        );

        System.assertEquals(
            testContract.Id,
            results[0].Id,
            'The inserted contract should be returned.'
        );

        System.assertEquals(
            'Draft',
            results[0].Status,
            'The contract status should be Draft.'
        );

        System.assertEquals(
            testAccount.Id,
            results[0].AccountId,
            'The contract should belong to the test account.'
        );
    }
}