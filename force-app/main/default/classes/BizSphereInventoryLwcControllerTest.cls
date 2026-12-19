@IsTest
private class BizSphereInventoryLwcControllerTest {

    @IsTest
    static void testGetInventories() {

        Test.startTest();

        List<BizSphere_Inventory__c> results =
            BizSphereInventoryLwcController.getInventories();

        Test.stopTest();

        System.assertNotEquals(
            null,
            results,
            'Inventory list should not be null.'
        );
    }
}