# BizSphere 360 – Security and Access Control

## 1. Introduction

BizSphere 360 uses Salesforce security features to protect business records and control access to application functionality.

The security architecture combines:

- Organization-Wide Defaults (OWD)
- Profiles
- Permission Sets
- Object-Level Security
- Field-Level Security
- Record-Level Sharing
- Apex Sharing Enforcement

The objective is to provide employees with appropriate access while protecting sensitive business information.

## 2. Organization-Wide Defaults (OWD)

Organization-Wide Defaults define the baseline record access available to users.

The configured OWD settings for BizSphere 360 are:

| Salesforce Object | OWD Setting |
|---|---|
| Lead | Private |
| Account | Private |
| Contract | Private |
| Opportunity | Private |
| Case | Private |
| Contact | Controlled by Parent |
| Order | Controlled by Parent |
| Asset | Controlled by Parent |
| Campaign | Public Full Access |
| Product | Public Read/Write |

Private access restricts record visibility to record owners and users who receive additional access through the Salesforce sharing model.

Controlled by Parent means access is inherited from the associated parent record.

## 3. Profile-Based Access

Salesforce profiles provide the baseline permissions for users.

BizSphere 360 uses a Standard User profile for its employee access testing.

The profile determines baseline permissions such as:

- Object permissions
- Field permissions
- System permissions
- Application access

Additional access is provided through permission sets where required.

## 4. Permission Set Configuration

A custom permission set named **BizSphere Employee Access** was configured for employee access.

The permission set provides Read, Create, and Edit permissions for the following custom objects:

| Custom Object | Read | Create | Edit | Delete |
|---|---|---|---|---|
| BizSphere Inventories | Yes | Yes | Yes | No |
| BizSphere Invoices | Yes | Yes | Yes | No |
| BizSphere Payments | Yes | Yes | Yes | No |
| BizSphere Service Requests | Yes | Yes | Yes | No |

The permission set does not grant View All Records or Modify All Records for these custom objects.

This configuration supports controlled employee access without granting unrestricted record-management privileges.

## 5. Field-Level Security

Field-Level Security controls whether users can view or edit individual fields.

BizSphere 360 uses Salesforce field permissions to restrict access to fields according to the assigned profile and permission sets.

Field access should be reviewed whenever new custom fields or business requirements are introduced.

## 6. Apex Security Enforcement

Apex classes in BizSphere 360 use the `with sharing` declaration.

Example:

```apex
public with sharing class BizSphereAccountService {
    // Account-related operations
}
```

The `with sharing` declaration enforces record-level sharing rules for applicable Apex operations.

The project's query services and Lightning Web Component controllers also use `WITH USER_MODE` in SOQL queries.

Example:

```apex
List<Account> accounts = [
    SELECT Id, Name
    FROM Account
    WITH USER_MODE
];
```

`WITH USER_MODE` enforces the running user's applicable object and field permissions for the query.

These mechanisms help ensure that Apex operations respect Salesforce security controls.

## 7. Lightning Web Component Security

BizSphere 360 uses Lightning Web Components for its user interface.

The application includes management components for:

- Accounts
- Leads
- Opportunities
- Cases
- Inventory
- Invoices
- Payments

The components communicate with Apex controller classes.

The Apex controllers use sharing enforcement and user-mode queries to support secure data access.

Component visibility and record access should be configured according to the employee's assigned permissions.

## 8. Record-Level Sharing

Record-level security determines which individual records a user can access.

BizSphere 360 uses Private OWD settings for key CRM objects, including Accounts, Leads, Opportunities, and Cases.

Additional record access can be provided through Salesforce ownership, role hierarchy, sharing rules, teams, or other supported sharing mechanisms.

**Verification note:** The employee record-sharing verification was not fully completed. Therefore, this document does not claim that all intended employee record visibility scenarios have been verified.

## 9. Security Testing

Security configuration was reviewed through Salesforce setup and permission-set configuration.

The following areas were addressed:

- Employee permission-set configuration.
- Object-level Read, Create, and Edit access.
- Restriction of Delete, View All Records, and Modify All Records permissions for the listed custom objects.
- Apex `with sharing` enforcement.
- SOQL `WITH USER_MODE` usage.

Additional testing is recommended for:

- Field-level access under the employee profile.
- Record visibility across different users.
- Sharing-rule behavior.
- Access to records owned by other employees.
- Negative access scenarios.

## 10. Security Best Practices

1. Follow the principle of least privilege.
2. Avoid granting unnecessary administrative permissions.
3. Use permission sets to manage additional employee access.
4. Keep sensitive fields protected through Field-Level Security.
5. Use `with sharing` for Apex classes that should enforce record-level sharing.
6. Use user-mode operations where user permissions must be enforced.
7. Review employee access whenever responsibilities change.
8. Test security changes using non-administrator accounts.
9. Avoid exposing credentials, tokens, or sensitive configuration in source control.

## 11. Conclusion

BizSphere 360 uses Salesforce's built-in security model to manage employee access and protect business data.

The combination of OWD, permission sets, field-level security, Apex sharing enforcement, and user-mode queries provides the foundation for controlled application access.

Further record-sharing and end-to-end security verification should be completed before production use.