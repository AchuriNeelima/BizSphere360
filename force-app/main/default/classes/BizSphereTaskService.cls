
public with sharing class BizSphereTaskService {

    @AuraEnabled(cacheable=true)
    public static List<Task> getOpenTasks() {

        List<Task> tasks = [
            SELECT Id, Subject, Status, Priority,
                   ActivityDate, OwnerId, Owner.Name,
                   WhatId, WhoId, Description
            FROM Task
            WHERE IsClosed = false
            WITH USER_MODE
            ORDER BY ActivityDate ASC NULLS LAST
        ];

        return tasks;
    }
}
