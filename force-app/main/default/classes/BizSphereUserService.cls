
public with sharing class BizSphereUserService {

    @AuraEnabled(cacheable=true)
    public static List<User> getActiveUsers() {

        List<User> users = [
            SELECT Id, Name, Username, Email,
                   IsActive, Profile.Name, UserRole.Name
            FROM User
            WHERE IsActive = true
            WITH USER_MODE
            ORDER BY Name ASC
        ];

        return users;
    }
}
