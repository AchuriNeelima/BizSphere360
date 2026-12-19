@IsTest
private class BizSphereTaskServiceTest {

    @IsTest
    static void testGetOpenTasks() {

        Task testTask = new Task(
            Subject = 'BizSphere Test Follow Up',
            Status = 'Not Started',
            Priority = 'Normal',
            ActivityDate = Date.today().addDays(5)
        );

        insert testTask;

        Test.startTest();

        List<Task> results =
            BizSphereTaskService.getOpenTasks();

        Test.stopTest();

        Boolean foundTask = false;

        for (Task taskRecord : results) {
            if (taskRecord.Id == testTask.Id) {
                foundTask = true;

                System.assertEquals(
                    'Not Started',
                    taskRecord.Status
                );
            }
        }

        System.assert(
            foundTask,
            'The open test task should be returned.'
        );
    }
}