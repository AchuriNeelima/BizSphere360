# BizSphere 360 - Project Overview and System Architecture

## 1. Project Overview

### 1.1 Project Purpose

BizSphere 360 is a Salesforce-based Customer Relationship Management (CRM) application designed to bring important business operations into one centralized platform.

It supports customer management, sales tracking, inventory monitoring, invoice processing, payment tracking, and customer service operations.

The project demonstrates how Salesforce standard objects, custom objects, Apex, Lightning Web Components (LWC), and Flow automation can work together to support business processes.

### 1.2 Business Problem

Businesses may manage customer information, sales activities, inventory, invoices, payments, and service requests across separate systems or manual processes.

This can lead to:

- Scattered customer and business information.
- Difficulty tracking leads and sales opportunities.
- Delays in identifying low inventory.
- Limited visibility into pending and overdue invoices.
- Difficulty monitoring payment failures.
- Manual follow-up work for customer service teams.

### 1.3 Proposed Solution

BizSphere 360 provides a centralized Salesforce CRM environment with:

- Customer and contact management.
- Lead and opportunity tracking.
- Product and inventory management.
- Invoice and payment tracking.
- Case and service request management.
- Dashboard-based business visibility.
- Automated follow-up and operational workflows.

### 1.4 Main Users

The application is designed to support business users such as:

- Sales representatives.
- Sales and business managers.
- Inventory staff.
- Finance and billing staff.
- Customer service representatives.
- Salesforce administrators.

## 2. Salesforce System Architecture

### 2.1 Architecture Overview

BizSphere 360 uses Salesforce as its application platform.

The architecture is organized into four main layers:

1. **User Interface Layer:** Salesforce Lightning Experience and custom Lightning Web Components.
2. **Application Logic Layer:** Apex service classes and LWC controllers.
3. **Automation Layer:** Salesforce Flow Builder and scheduled automation.
4. **Data Layer:** Standard Salesforce objects and custom BizSphere objects.

### 2.2 Architecture Components

#### A. User Interface Layer

The application includes eight custom Lightning Web Components:

| Component | Responsibility |
|---|---|
| bizSphereDashboard | Displays business summary metrics. |
| bizSphereAccountManager | Displays and filters account records. |
| bizSphereLeadManager | Displays and filters lead records. |
| bizSphereOpportunityManager | Displays and filters opportunities. |
| bizSphereInventoryManager | Displays inventory and stock status. |
| bizSphereInvoiceManager | Displays invoice information and status. |
| bizSpherePaymentManager | Displays payment records and status. |
| bizSphereCaseManager | Displays customer cases and their status. |

These components provide focused views of business records inside the BizSphere 360 Salesforce application.

#### B. Application Logic Layer

Apex is used to retrieve and process Salesforce data.

The project contains 20 service classes and corresponding test classes for areas including:

- Accounts and contacts.
- Leads and opportunities.
- Inventory, invoices, and payments.
- Service requests and cases.
- Orders and contracts.
- Products and price book entries.
- Campaigns and campaign members.
- Assets, tasks, and users.
- Dashboard and analytics data.

Seven LWC controller classes support the custom components that retrieve records for the user interface.

#### C. Automation Layer

Salesforce Flow Builder is used to automate selected business processes.

Examples include:

- Payment-to-invoice updates.
- Failed payment follow-up.
- High-priority case escalation.
- Case follow-up.
- Low-stock alerts.
- Order-to-inventory processing.
- Scheduled invoice overdue processing.
- Scheduled invoice payment reminder tasks.

The retrieved project metadata contained 13 active BizSphere Flows and one draft BizSphere Flow. Not every active Flow has completed end-to-end verification.

#### D. Data Layer

The system uses standard Salesforce objects together with four custom BizSphere objects.

**Custom objects**

| Object API Name | Purpose |
|---|---|
| BizSphere_Inventory__c | Stores inventory-related information. |
| BizSphere_Invoice__c | Stores invoice information and payment-related status. |
| BizSphere_Payment__c | Stores payment transaction information. |
| BizSphere_Service_Request__c | Stores customer service request information. |

**Important standard objects**

| Salesforce Object | Purpose |
|---|---|
| Account | Stores business/customer account information. |
| Contact | Stores people associated with accounts. |
| Lead | Stores prospective customer information. |
| Opportunity | Tracks potential sales. |
| Case | Tracks customer issues and support requests. |
| Product2 | Stores product information. |
| Order | Represents customer orders. |
| Contract | Stores business agreements. |
| Campaign | Supports marketing campaign management. |
| CampaignMember | Associates leads and contacts with campaigns. |
| PricebookEntry | Connects products with price books and prices. |
| Asset | Tracks customer-owned products or assets. |
| Task | Stores follow-up and activity records. |
| User | Represents Salesforce users. |

## 3. Conceptual Data Model

The following describes the business-level data associations. It is not a verified ER diagram of every Salesforce lookup or master-detail field.

- **Account and Contact:** Contacts are associated with customer accounts.
- **Account and Opportunity:** Opportunities can be associated with accounts.
- **Account and Case:** Customer cases can be associated with accounts.
- **Account and Invoice:** Invoice records include customer/account information.
- **Invoice and Payment:** Payment processing is designed to work with invoice records.
- **Product and Inventory:** Product information is used in inventory operations.
- **Order and Inventory:** Order processing interacts with inventory automation.
- **Lead and Campaign:** Leads can participate in marketing campaigns.
- **Contact and Campaign:** Contacts can participate in marketing campaigns.
- **Task and Business Records:** Tasks support follow-up activities related to business records.

**Relationship verification note:** Exact relationship field names, relationship types, required fields, and deletion behavior must be confirmed from the Salesforce object metadata before publishing a detailed ER diagram.

## 4. Business Automation Flow

### 4.1 Payment Processing

1. A payment record is created or updated.
2. Salesforce Flow evaluates the payment status.
3. Successful payment processing can update the related invoice.
4. Failed payment processing can initiate a follow-up workflow.

### 4.2 Customer Service

1. A customer case is created or updated.
2. Salesforce evaluates case information and priority.
3. High-priority cases can be escalated.
4. Follow-up automation supports further action.

### 4.3 Inventory Management

1. Inventory records store available stock information.
2. Inventory automation evaluates stock conditions.
3. Low-stock alerts support replenishment follow-up.
4. Order-related automation interacts with inventory records.

### 4.4 Invoice Management

1. Invoice records store invoice amount, due date, and status.
2. Scheduled automation is configured for overdue invoice processing.
3. A separate scheduled automation is configured for invoice payment reminder tasks.

**Verification status:** Scheduled invoice automation is configured, but its end-to-end execution remains pending verification. A scheduled job being present does not, by itself, prove that the intended records or tasks were processed successfully.

## 5. Security Architecture

The project includes Salesforce security controls at multiple levels.

### 5.1 Record-Level Security

Organization-Wide Defaults (OWD) are configured for standard objects, including private access for selected customer, sales, and service records.

Contact, Order, and Asset access is controlled by parent records. Campaign and Product have broader access settings.

### 5.2 Object and Field Access

The `BizSphere Employee Access` permission set provides selected access to BizSphere custom objects.

The project also includes Apex class access for the employee-facing components and services.

### 5.3 Apex Security

The project uses:

- `public with sharing` on relevant Apex classes.
- SOQL queries using `WITH USER_MODE` in the updated query services and LWC controllers.

These controls support record-sharing and user-permission enforcement. They do not, by themselves, establish that every possible security scenario has been tested.

**Security verification limitation:** Employee component access was checked, but complete record-sharing verification remains incomplete.

## 6. Testing and Verification Status

### Verified

- 20 Apex service classes and their corresponding test classes are present.
- Seven LWC controller test classes passed.
- The latest full local Apex test run passed: 27 tests, zero failures.
- Eight custom LWC components were added to the BizSphere 360 application.
- Employee access to the eight components was checked.
- Selected payment and case automation scenarios were exercised.
- Inventory workflow checks were reported as complete.

### Pending or Incomplete

- Scheduled invoice automation end-to-end verification.
- Verification of all active Flow scenarios.
- Complete record-sharing verification.
- Confirmation of exact custom-object relationship metadata.
- Full local-source and deployment-package completeness.

The test results above describe the checks completed so far; they should not be interpreted as proof that every business workflow or deployment scenario has been verified.

## 7. Technology Stack

- Salesforce Platform.
- Salesforce Lightning Experience.
- Apex.
- Lightning Web Components.
- JavaScript, HTML, and CSS.
- Salesforce Flow Builder.
- SOQL.
- Salesforce CLI.
- Visual Studio Code.
- Salesforce API version 68.0.

## 8. Project Status

BizSphere 360 has implemented its core CRM components, Apex services, selected automation, and employee access configuration.

The project is currently in its documentation and verification stage. Some scheduled automation, record-sharing scenarios, and source metadata completeness still require confirmation.

## 9. Conclusion

BizSphere 360 demonstrates a Salesforce CRM solution that combines customer management, sales operations, inventory, invoicing, payments, and customer service in one application.

It showcases Salesforce development concepts including Apex, Lightning Web Components, Flow automation, data modeling, permission configuration, and automated testing.

The project documentation intentionally distinguishes implemented functionality from areas that remain pending or incompletely verified.
