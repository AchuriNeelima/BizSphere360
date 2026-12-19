@IsTest
private class BizSphereUserServiceTest {

    @IsTest
    static void testGetActiveUsers() {

        Test.startTest();

        List<User> results =
            BizSphereUserService.getActiveUsers();

        Test.stopTest();

        System.assertNotEquals(
            null,
            results,
            'Active user results should not be null.'
        );

        Boolean foundCurrentUser = false;

        for (User userRecord : results) {

            System.assertEquals(
                true,
                userRecord.IsActive,
                'Only active users should be returned.'
            );

            if (userRecord.Id == UserInfo.getUserId()) {
                foundCurrentUser = true;
            }
        }

        System.assert(
            foundCurrentUser,
            'The current active user should be included.'
        );
    }
}