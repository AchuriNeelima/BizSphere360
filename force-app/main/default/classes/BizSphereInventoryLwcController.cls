
public with sharing class BizSphereInventoryLwcController {

    @AuraEnabled(cacheable=true)
    public static List<BizSphere_Inventory__c> getInventories() {

        List<BizSphere_Inventory__c> inventories = [
            SELECT Id, Name, Product__c, Product__r.Name,
                   Quantity_Available__c, Reorder_Level__c,
                   Stock_Status__c
            FROM BizSphere_Inventory__c
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];

        return inventories;
    }
}
