# BizSphere 360 - Automation and Flow Architecture

## Scope and counts

The project contains 14 BizSphere Flow metadata files under `force-app/main/default/flows`: 13 are marked `Active` and one is marked `Draft` in its XML. The folder also contains a separate Salesforce default Report Export Policy Flow in `Draft`; it is not included in the BizSphere count and is documented separately below.

The BizSphere Flow metadata uses API version 68.0. The object, trigger, record-trigger type, start conditions, decisions, DML elements, assignments, and schedule values below are taken from the local Flow XML. A status of `Active` describes the metadata status; it is not evidence that every branch has passed end-to-end testing.

In the tables below:

- **Trigger type** is the XML `triggerType` value.
- **Record trigger type** is the XML `recordTriggerType` value when present. Scheduled Flows do not have a record-trigger type.
- **Assignments** lists standalone Flow Assignment elements. Field values assigned by a Create Records or Update Records element are documented with that element.

## BizSphere Flow inventory

| API name | Object | Trigger type | Record trigger type | Status |
|---|---|---|---|---|
| `BizSphere_Case_Escalation_Automation` | `Case` | `RecordAfterSave` | `CreateAndUpdate` | Active |
| `BizSphere_Case_Escalation_Follow_Up_Automation` | `Case` | `RecordAfterSave` | `CreateAndUpdate` | Active |
| `BizSphere_Failed_Payment_Follow_Up_Automation` | `BizSphere_Payment__c` | `RecordAfterSave` | `CreateAndUpdate` | Active |
| `BizSphere_Invoice_Overdue_Automation` | `BizSphere_Invoice__c` | `Scheduled` | Not present | Active |
| `BizSphere_Invoice_Payment_Reminder_Automation` | `BizSphere_Invoice__c` | `RecordAfterSave` | `CreateAndUpdate` | Draft |
| `BizSphere_Invoice_Payment_Reminder_Task_Automation` | `BizSphere_Invoice__c` | `Scheduled` | Not present | Active |
| `BizSphere_Lead_Follow_Up_Automation` | `Lead` | `RecordAfterSave` | `CreateAndUpdate` | Active |
| `BizSphere_Low_Stock_Alert_Automation` | `BizSphere_Inventory__c` | `RecordAfterSave` | `CreateAndUpdate` | Active |
| `BizSphere_Opportunity_Follow_Up_Automation` | `Opportunity` | `RecordAfterSave` | `CreateAndUpdate` | Active |
| `BizSphere_Opportunity_Won_Automation` | `Opportunity` | `RecordAfterSave` | `CreateAndUpdate` | Active |
| `BizSphere_Order_to_Inventory_Automation` | `Order` | `RecordAfterSave` | `Update` | Active |
| `BizSphere_Payment_to_Invoice_Automation` | `BizSphere_Payment__c` | `RecordAfterSave` | `CreateAndUpdate` | Active |
| `BizSphere_Service_Request_Closure_Automation` | `BizSphere_Service_Request__c` | `RecordBeforeSave` | `CreateAndUpdate` | Active |
| `BizSphere_Service_Request_Follow_Up_Automation` | `BizSphere_Service_Request__c` | `RecordAfterSave` | `Create` | Active |

## Flow details

### `BizSphere_Case_Escalation_Automation`

- **Object and trigger:** `Case`; `RecordAfterSave`; `CreateAndUpdate`; Active.
- **Start conditions:** `Priority = High`; the XML requires the record to have changed to meet the criteria.
- **Decision:** `Check_Case_Priority` checks whether `Priority = High`; the default outcome ends the Flow.
- **Record creates:** None.
- **Record updates:** `Update_Case_Status_to_Escalated` sets `Case.Status = Escalated`.
- **Assignments:** None.

### `BizSphere_Case_Escalation_Follow_Up_Automation`

- **Object and trigger:** `Case`; `RecordAfterSave`; `CreateAndUpdate`; Active.
- **Start conditions:** `Status = Escalated` and `Escalation_Follow_Up_Task_Created__c = false`; the XML requires the record to have changed to meet the criteria.
- **Decisions:** None.
- **Record creates:** `Create_Case_Escalation_Follow_Up_Task` creates a `Task` with today's activity date, the Case owner as Task owner, High priority, Not Started status, subject `Follow Up on Escalated Case`, and the Case Id in `WhatId`.
- **Record updates:** `Mark_Case_Escalation_Follow_Up_Task_Created` sets `Escalation_Follow_Up_Task_Created__c = true` on the Case.
- **Assignments:** None.

### `BizSphere_Failed_Payment_Follow_Up_Automation`

- **Object and trigger:** `BizSphere_Payment__c`; `RecordAfterSave`; `CreateAndUpdate`; Active.
- **Start conditions:** `Payment_Status__c = Failed` and `Failed_Payment_Task_Created__c = false`; the XML requires the record to have changed to meet the criteria.
- **Decision:** `Check_Payment_Failure` checks whether `Payment_Status__c = Failed`; the default outcome ends the Flow.
- **Record creates:** `Create_Failed_Payment_Follow_Up_Task` creates a `Task` with today's activity date, the Payment owner as Task owner, High priority, Not Started status, subject `Investigate Failed Payment`, and the Payment Id in `WhatId`.
- **Record updates:** `Mark_Failed_Payment_Task_Created` sets `Failed_Payment_Task_Created__c = true` on the Payment.
- **Assignments:** None.

### `BizSphere_Invoice_Overdue_Automation`

- **Object and trigger:** `BizSphere_Invoice__c`; `Scheduled`; no `recordTriggerType`; Active.
- **Schedule in XML:** Daily, starting `2026-12-07` at `08:00:00.000Z`.
- **Start conditions:** `Invoice_Status__c = Pending`.
- **Formula:** `Current_Date` is `TODAY()`.
- **Decision:** `Check_Invoice_Due_Date` takes the overdue outcome when `Due_Date__c < Current_Date`. Equality with the current date does not meet this decision condition.
- **Record creates:** None.
- **Record updates:** `Update_Invoice_Status_to_Overdue` sets `Invoice_Status__c = Overdue` on the invoice.
- **Assignments:** None.

### `BizSphere_Invoice_Payment_Reminder_Automation` - Draft

- **Object and trigger:** `BizSphere_Invoice__c`; `RecordAfterSave`; `CreateAndUpdate`; Draft.
- **Start conditions:** `Invoice_Status__c = Pending`, `Payment_Reminder_Task_Created__c = false`, and `Due_Date__c` is not null; the XML requires the record to have changed to meet the criteria.
- **Formula:** `Current_Date` is `TODAY()`.
- **Decision:** `Check_Invoice_Due_Date` takes the reminder outcome when `Due_Date__c <= Current_Date`.
- **Record creates:** `Create_Invoice_Payment_Reminder_Task` creates a `Task` with today's activity date, the invoice owner as Task owner, Normal priority, Not Started status, subject `Follow Up on Pending Invoice Payment`, and the invoice Id in `WhatId`.
- **Record updates:** None.
- **Assignments:** None.
- **Status note:** This Flow is Draft and is not active. It overlaps with the active scheduled reminder Flow in its start criteria and Task subject. This Draft Flow does not update `Payment_Reminder_Task_Created__c` after creating the Task. Review the overlap before considering activation.

### `BizSphere_Invoice_Payment_Reminder_Task_Automation`

- **Object and trigger:** `BizSphere_Invoice__c`; `Scheduled`; no `recordTriggerType`; Active.
- **Schedule in XML:** Daily, starting `2026-12-08` at `20:00:00.000Z`.
- **Start conditions:** `Invoice_Status__c = Pending`, `Payment_Reminder_Task_Created__c = false`, and `Due_Date__c` is not null.
- **Formula:** `Current_Date` is `TODAY()`.
- **Decision:** `Check_Invoice_Due_Date` takes the reminder outcome when `Due_Date__c <= Current_Date`.
- **Record creates:** `Create_Invoice_Payment_Reminder_Task` creates a `Task` with today's activity date, the invoice owner as Task owner, Normal priority, Not Started status, subject `Follow Up on Pending Invoice Payment`, and the invoice Id in `WhatId`.
- **Record updates:** `Mark_Payment_Reminder_Task_Created` sets `Payment_Reminder_Task_Created__c = true` on the invoice.
- **Assignments:** None.

The `Z` suffixes above are the UTC designators recorded in the XML. They are reported as configured in source; this document does not convert them to a user's or org's local time.

### `BizSphere_Lead_Follow_Up_Automation`

- **Object and trigger:** `Lead`; `RecordAfterSave`; `CreateAndUpdate`; Active.
- **Start conditions:** `Lead_Rating__c = Hot`, `Follow_Up_Task_Created__c = false`, and `IsConverted = false`; the XML requires the record to have changed to meet the criteria.
- **Decisions:** None.
- **Record creates:** `Create_Lead_Follow_Up_Task` creates a `Task` with today's activity date, the Lead owner as Task owner, Normal priority, Not Started status, subject `Follow up with Hot Lead`, and the Lead Id in `WhoId`.
- **Record updates:** `Mark_Lead_Follow_Up_Task_Created` sets `Follow_Up_Task_Created__c = true` on the Lead.
- **Assignments:** None.

### `BizSphere_Low_Stock_Alert_Automation`

- **Object and trigger:** `BizSphere_Inventory__c`; `RecordAfterSave`; `CreateAndUpdate`; Active.
- **Start conditions:** `Low_Stock_Alert_Task_Created__c = false`.
- **Decision:** `Check_Stock_Level` takes the low-stock outcome only when `Quantity_Available__c < Reorder_Level__c`.
- **Record creates:** `Create_Low_Stock_Alert_Task` creates a `Task` with today's activity date, the Inventory owner as Task owner, High priority, Not Started status, subject `Low Stock Alert - Replenish Inventory`, and the Inventory Id in `WhatId`.
- **Record updates:** `Mark_Low_Stock_Alert_Task_Created` sets `Low_Stock_Alert_Task_Created__c = true` on the Inventory record.
- **Assignments:** None.
- **Known limitation:** The XML uses strict less-than (`<`), although the Flow description says “reaches or falls below” the reorder level. Quantity exactly equal to the reorder level does not satisfy the decision.

### `BizSphere_Opportunity_Follow_Up_Automation`

- **Object and trigger:** `Opportunity`; `RecordAfterSave`; `CreateAndUpdate`; Active.
- **Start conditions:** `StageName = Proposal/Price Quote`, `Follow_Up_Task_Created__c = false`, and `IsClosed = false`; the XML requires the record to have changed to meet the criteria.
- **Decisions:** None.
- **Record creates:** `Create_Opportunity_Follow_Up_Task` creates a `Task` with today's activity date, the Opportunity owner as Task owner, Normal priority, Not Started status, subject `Follow Up on Sales Proposal`, and the Opportunity Id in `WhatId`.
- **Record updates:** `Mark_Opportunity_Follow_Up_Task_Created` sets `Follow_Up_Task_Created__c = true` on the Opportunity.
- **Assignments:** None.

### `BizSphere_Opportunity_Won_Automation`

- **Object and trigger:** `Opportunity`; `RecordAfterSave`; `CreateAndUpdate`; Active.
- **Start conditions:** `StageName = Closed Won`, `Won_Opportunity_Task_Created__c = false`, and `IsClosed = true`; the XML requires the record to have changed to meet the criteria.
- **Decision:** `Check_Opportunity_Won` checks whether `StageName = Closed Won`; the default outcome ends the Flow.
- **Record creates:** `Create_Opportunity_Won_Follow_Up_Task` creates a `Task` with today's activity date, the Opportunity owner as Task owner, High priority, Not Started status, subject `Process Order for Won Opportunity`, and the Opportunity Id in `WhatId`.
- **Record updates:** `Mark_Won_Opportunity_Task_Created` sets `Won_Opportunity_Task_Created__c = true` on the Opportunity.
- **Assignments:** None.

### `BizSphere_Order_to_Inventory_Automation`

- **Object and trigger:** `Order`; `RecordAfterSave`; `Update`; Active.
- **Start conditions:** `Status = Activated` and `Inventory_Updated__c = false`; the XML requires the record to have changed to meet the criteria.
- **Record lookups and loop:** `Get_Order_Products` retrieves all `OrderItem` records whose `OrderId` is the current Order Id. `Loop_Through_Order_Products` processes that collection in ascending iteration order. For each item, `Get_Matching_Inventory` retrieves the first `BizSphere_Inventory__c` whose `Product__c` equals the item's `Product2Id`.
- **Decision:** `Check_Inventory_Availability` continues to the reduction path only when a matching Inventory record exists and `Quantity_Available__c >= OrderItem.Quantity`. Otherwise, the default path continues to the next Order Item.
- **Assignments:** `Reduce_Inventory_Quantity` subtracts the current Order Item quantity from `Get_Matching_Inventory.Quantity_Available__c`.
- **Record updates:** `Update_Inventory_Record` writes the reduced quantity to the matching Inventory record. When the loop has no more items, `Mark_Inventory_Updated` sets `Order.Inventory_Updated__c = true`.
- **Record creates:** None.
- **Known limitation:** The loop's completion path marks the Order updated even when an item has no matching Inventory record or insufficient stock. In the insufficient-stock test scenario, inventory remained unchanged while the Order flag became true. The flag therefore does not prove that every item was deducted.

### `BizSphere_Payment_to_Invoice_Automation`

- **Object and trigger:** `BizSphere_Payment__c`; `RecordAfterSave`; `CreateAndUpdate`; Active.
- **Start conditions:** `Payment_Status__c = Successful`; the XML requires the record to have changed to meet the criteria.
- **Decisions:** None.
- **Record creates:** None.
- **Record updates:** `Update_Related_Invoice` updates the related invoice through `$Record.BizSphere_Invoice__r`, setting `Invoice_Status__c = Paid` and `Payment_Date__c` to `$Record.Payment_Date__c`.
- **Assignments:** None.
- **Relationship note:** The related invoice is referenced by the Payment's `BizSphere_Invoice__c` field. The Flow update is behavior that uses that direct relationship; it does not create the relationship.

### `BizSphere_Service_Request_Closure_Automation`

- **Object and trigger:** `BizSphere_Service_Request__c`; `RecordBeforeSave`; `CreateAndUpdate`; Active.
- **Start conditions:** `Status__c = Closed`; the XML requires the record to have changed to meet the criteria.
- **Decisions:** None.
- **Record creates:** None.
- **Record updates:** No separate Update Records element; the record is changed in the before-save Flow.
- **Assignments:** `Set_Service_Request_Closed_Date` assigns `$Flow.CurrentDate` to `$Record.Closed_Date__c`.

### `BizSphere_Service_Request_Follow_Up_Automation`

- **Object and trigger:** `BizSphere_Service_Request__c`; `RecordAfterSave`; `Create`; Active.
- **Start conditions:** `Status__c = New`.
- **Decisions:** None.
- **Record creates:** `Create_Service_Request_Follow_Up_Task` creates a `Task` with today's activity date, `$Record.Assigned_To__c` as Task owner, Normal priority, Not Started status, subject `Follow Up on Service Request`, and the Service Request Id in `WhatId`.
- **Record updates:** None.
- **Assignments:** None.

## Automation relationships and limitations

- **Payment to Invoice:** This is a direct Payment-to-Invoice reference used by a record-triggered Flow to update invoice status and payment date.
- **Order to Inventory:** This is a Flow-based process. It retrieves Order Items and matches their product identifiers to Inventory records. No direct Order-to-Inventory reference field is declared by this Flow.
- **Case escalation sequence:** The Case Escalation Flow changes a high-priority Case status to Escalated. The separate Case Escalation Follow-Up Flow starts when its Case criteria are met and creates a Task.
- **Invoice reminders:** The active reminder is scheduled. A similar record-triggered reminder Flow exists in Draft and should not be activated without reviewing possible overlap.
- **Low-stock threshold:** The decision uses `<`, not `<=`; equality does not enter the alert path.
- **Insufficient inventory:** The Order Flow skips the subtraction for a missing or insufficient Inventory match but still reaches the update-flag step after the loop.
- **Verification status:** Flow XML documents configured behavior, not end-to-end test completion. Scheduled invoice automation and several other Flow scenarios still require verification.

## Separate Salesforce default Flow file

`sfdc_default_ReportExport_Protection_Flow` is an additional local XML file, separate from the 14 BizSphere Flows above.

| Property | Value |
|---|---|
| API name | `sfdc_default_ReportExport_Protection_Flow` |
| Event object | `ReportEvent`, provided through the `myVariable_myEvent` input variable |
| Trigger type | No `<triggerType>` element; `processType` is `TransactionSecurityFlow` |
| Record trigger type | Not present |
| Status | Draft |
| Main decision | `ConditionBuilder` matches `(1 OR 2) AND 3`: the event operation is `ReportExported` or `ReportExportedUsingExcelConnector`, and `RowsProcessed > 10000`. |
| Record creates / updates | None |
| Assignments | `EvaluationOutcomeAssignment` sets `EvaluationOutcome = true`; `EvaluationOutcomeAssignmentFalse` sets it to `false`. |

This default report-export policy Flow is not included in the BizSphere total of 13 Active and one Draft Flow.