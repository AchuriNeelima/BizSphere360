@IsTest
private class BizSphereAssetServiceTest {

    @IsTest
    static void testGetAllAssets() {

        Test.startTest();

        List<Asset> results =
            BizSphereAssetService.getAllAssets();

        Test.stopTest();

        System.assertNotEquals(
            null,
            results,
            'Asset results should not be null.'
        );
    }
}