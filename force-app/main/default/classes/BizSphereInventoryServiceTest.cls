@IsTest
private class BizSphereInventoryServiceTest {

    @IsTest
    static void testGetLowStockInventories() {

        List<BizSphere_Inventory__c> testInventories =
            new List<BizSphere_Inventory__c>{

                new BizSphere_Inventory__c(
                    Name = 'Test Low Stock',
                    Quantity_Available__c = 5,
                    Reorder_Level__c = 10
                ),

                new BizSphere_Inventory__c(
                    Name = 'Test Out of Stock',
                    Quantity_Available__c = 0,
                    Reorder_Level__c = 5
                ),

                new BizSphere_Inventory__c(
                    Name = 'Test In Stock',
                    Quantity_Available__c = 20,
                    Reorder_Level__c = 10
                )
            };

        insert testInventories;

        Test.startTest();
        List<BizSphere_Inventory__c> results =
            BizSphereInventoryService.getLowStockInventories();
        Test.stopTest();

        System.assertEquals(2, results.size());

        for (BizSphere_Inventory__c item : results) {
            System.assertNotEquals('In Stock', item.Stock_Status__c);
        }
    }
}