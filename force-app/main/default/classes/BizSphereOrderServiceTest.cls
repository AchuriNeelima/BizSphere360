@IsTest
private class BizSphereOrderServiceTest {

    @IsTest
    static void testGetAllOrders() {

        Account testAccount = new Account(
            Name = 'BizSphere Order Test Account'
        );
        insert testAccount;

        Order testOrder = new Order(
            AccountId = testAccount.Id,
            EffectiveDate = Date.today(),
            Status = 'Draft',
            Description = 'Testing BizSphere Order Service'
        );

        insert testOrder;

        Test.startTest();

        List<Order> results =
            BizSphereOrderService.getAllOrders();

        Test.stopTest();

        System.assertEquals(
            1,
            results.size(),
            'The service should return the inserted test order.'
        );

        System.assertEquals(
            testOrder.Id,
            results[0].Id,
            'The inserted order should be returned.'
        );

        System.assertEquals(
            'Draft',
            results[0].Status,
            'The order status should be Draft.'
        );

        System.assertEquals(
            testAccount.Id,
            results[0].AccountId,
            'The order should belong to the test account.'
        );
    }
}