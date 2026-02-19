# SharePoint Information Architecture (Version 1)

This document maps each entity to recommended SharePoint list column types.

## Applications list

| Column | Type | Required | Notes |
|---|---|---:|---|
| Application Name | Single line text | Yes | Title field can be renamed |
| Vendor | Lookup (Vendors) | No | Indexed |
| Category | Choice | No | SaaS/Desktop/Mobile/etc |
| Status | Choice | Yes | Proposed/Active/In Review/Retiring/Retired |
| Criticality | Choice | No | Low/Medium/High |
| Description / Purpose | Multiple lines text | No | |
| Primary Business Owner | Person/Group | Yes | |
| Technical Owner | Person/Group | No | |
| Departments Impacted | Lookup multi (Departments) | No | Indexed if feasible |
| Licence Model | Choice | No | |
| Licences Purchased | Number | No | |
| Licences Assigned | Number | No | |
| Assignment Tracking Enabled | Yes/No | No | |
| Billing Frequency | Choice | No | Monthly/Annual/Other |
| Cost Per Billing Period | Currency | No | |
| Currency Code | Choice | No | e.g., USD, GBP, EUR |
| Approx Annual Cost | Currency | No | Can be maintained by flow |
| Cost Centre / GL Code | Single line text | No | |
| Payment Method | Choice | No | Invoice/Credit card/Direct debit/Other |
| Payment Reference | Single line text | No | No full card details |
| Vendor Billing Portal URL | Hyperlink | No | |
| Contract Start Date | Date | No | |
| Renewal Date | Date | No | Required OR Renewal Unknown = true |
| Renewal Unknown | Yes/No | No | Allows unknown renewals |
| Auto Renew | Choice | No | Yes/No/Unknown |
| Notice Period Days | Number | No | |
| Cancellation Notes | Multiple lines text | No | |
| Reminder Schedule | Single line text | No | e.g. 90,60,30,14 |
| Data Classification | Choice | No | Public/Internal/Confidential/Restricted |
| Contains Personal Data | Yes/No | No | |
| Security Review Date | Date | No | |
| SLA Tier | Choice | No | None/Standard/Premium |
| Support Model | Choice | No | Vendor/MSP/Internal |
| Trust/Status URL | Hyperlink | No | |
| Linked Request ID | Lookup (Software Requests) | No | |
| Source | Choice | Yes | Manual/Imported/Software Request |
| Tags | Managed metadata or text | No | |
| Notes | Multiple lines text | No | |

## Vendors list

Use `Vendor Name` as title-equivalent text column. Include optional account, sales/support contacts, URLs, and notes.

## Departments list

- Department Name (text, required)
- Cost Centre (text, optional)

## Software Requests list

Capture requester/problem/outcome/commercial/risk and workflow state with:

- Status choice: New, Under Review, More Info Required, Approved, Rejected
- Reviewer person
- Decision notes/date

## Licence Assignments list

- Application (lookup)
- User (person)
- Licence Type (text)
- Assigned Date (date)
- Notes (text)

## Integrations list

- Source Application (lookup Applications)
- Target Application (lookup Applications)
- Integration Type (choice: API/SSO/File export/Manual)
- Criticality (choice)
- Notes (text)

## Recommended indexing

At minimum, index in `Applications` list:

- Vendor
- Status
- Renewal Date
- Departments Impacted
