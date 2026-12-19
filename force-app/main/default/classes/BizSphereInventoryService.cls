
public with sharing class BizSphereInventoryService {

    @AuraEnabled(cacheable=true)
    public static List<BizSphere_Inventory__c> getLowStockInventories() {

        List<BizSphere_Inventory__c> inventories = [
            SELECT Id, Name, Product__c,
                   Quantity_Available__c,
                   Reorder_Level__c,
                   Stock_Status__c
            FROM BizSphere_Inventory__c
            WHERE Stock_Status__c IN ('Low Stock', 'Out of Stock')
            WITH USER_MODE
            ORDER BY Name
        ];

        return inventories;
    }
}
