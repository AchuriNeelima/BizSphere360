@IsTest
private class BizSphereProductServiceTest {

    @IsTest
    static void testGetActiveProducts() {

        List<Product2> testProducts = new List<Product2>{

            new Product2(
                Name = 'BizSphere Test Active Laptop',
                ProductCode = 'BIZ-TEST-001',
                Description = 'Test active product',
                IsActive = true,
                Family = 'Hardware'
            ),

            new Product2(
                Name = 'BizSphere Test Active Mouse',
                ProductCode = 'BIZ-TEST-002',
                Description = 'Test active product',
                IsActive = true,
                Family = 'Hardware'
            ),

            new Product2(
                Name = 'BizSphere Test Inactive Product',
                ProductCode = 'BIZ-TEST-003',
                Description = 'Test inactive product',
                IsActive = false,
                Family = 'Hardware'
            )
        };

        insert testProducts;

        Test.startTest();

        List<Product2> results =
            BizSphereProductService.getActiveProducts();

        Test.stopTest();

        System.assertEquals(
            2,
            results.size(),
            'Only active products should be returned.'
        );

        for (Product2 item : results) {
            System.assertEquals(
                true,
                item.IsActive,
                'Inactive products should not be returned.'
            );
        }
    }
}