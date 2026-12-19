
public with sharing class BizSphereAssetService {

    @AuraEnabled(cacheable=true)
    public static List<Asset> getAllAssets() {

        List<Asset> assets = [
            SELECT Id, Name, AccountId, Account.Name,
                   Product2Id, Product2.Name,
                   Status, PurchaseDate, InstallDate,
                   SerialNumber
            FROM Asset
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];

        return assets;
    }
}
