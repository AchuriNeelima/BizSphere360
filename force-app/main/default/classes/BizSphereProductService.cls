
public with sharing class BizSphereProductService {

    @AuraEnabled(cacheable=true)
    public static List<Product2> getActiveProducts() {

        List<Product2> products = [
            SELECT Id,
                   Name,
                   ProductCode,
                   Description,
                   IsActive,
                   Family
            FROM Product2
            WHERE IsActive = true
            WITH USER_MODE
            ORDER BY Name ASC
        ];

        return products;
    }
}
