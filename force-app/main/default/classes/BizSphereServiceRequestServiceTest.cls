@IsTest
private class BizSphereServiceRequestServiceTest {

    @IsTest
    static void testGetOpenPriorityRequests() {

        Account testAccount = new Account(
            Name = 'BizSphere Service Request Test Account'
        );
        insert testAccount;

        List<BizSphere_Service_Request__c> testRequests =
            new List<BizSphere_Service_Request__c>{

                new BizSphere_Service_Request__c(
                    Subject__c = 'Test High Priority Request',
                    Account__c = testAccount.Id,
                    Request_Type__c = 'Technical Support',
                    Priority__c = 'High',
                    Status__c = 'New',
                    Opened_Date__c = Date.today(),
                    Assigned_To__c = UserInfo.getUserId()
                ),

                new BizSphere_Service_Request__c(
                    Subject__c = 'Test Critical Priority Request',
                    Account__c = testAccount.Id,
                    Request_Type__c = 'Technical Support',
                    Priority__c = 'Critical',
                    Status__c = 'In Progress',
                    Opened_Date__c = Date.today(),
                    Assigned_To__c = UserInfo.getUserId()
                ),

                new BizSphere_Service_Request__c(
                    Subject__c = 'Test Low Priority Request',
                    Account__c = testAccount.Id,
                    Request_Type__c = 'Technical Support',
                    Priority__c = 'Low',
                    Status__c = 'New',
                    Opened_Date__c = Date.today(),
                    Assigned_To__c = UserInfo.getUserId()
                )
            };

        insert testRequests;

        Test.startTest();

        List<BizSphere_Service_Request__c> results =
            BizSphereServiceRequestService.getOpenPriorityRequests();

        Test.stopTest();

        System.assertEquals(
            2,
            results.size(),
            'Only open High and Critical priority requests should be returned.'
        );

        for (BizSphere_Service_Request__c request : results) {

            System.assert(
                request.Priority__c == 'High' ||
                request.Priority__c == 'Critical',
                'Only High and Critical priority requests should be returned.'
            );

            System.assert(
                request.Status__c == 'New' ||
                request.Status__c == 'In Progress' ||
                request.Status__c == 'Waiting for Customer',
                'Only open requests should be returned.'
            );
        }
    }
}