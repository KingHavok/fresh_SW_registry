# Software & SaaS Asset Registry
## Version 1 Specification (Including Front Door Intake)
Prepared for Microsoft 365 Tenant Deployment

## 1. Purpose

This application provides a lightweight Software and SaaS Asset Registry for small to mid-sized businesses operating within Microsoft 365.

It enables organisations to:

- Track software and SaaS platforms in use
- Understand cost, licensing and renewal exposure
- Assign clear business ownership
- Store contracts and key vendor details
- Manage renewal notice periods
- Provide a structured front door for new software requests

This is not a multi-tenant SaaS platform. Each client will deploy their own instance inside their Microsoft 365 tenant.

## 2. Design Principles

- Built entirely within Microsoft 365
- No custom infrastructure or server hosting
- Simple enough for small business
- Governance without bureaucracy
- Commercial visibility first, technical modelling second
- No storage of secrets or sensitive payment data

## 3. Platform Architecture

### 3.1 Core Components

- **Data Store:** SharePoint Lists
- **Document Storage:** SharePoint Document Library
- **App Interface:** Power Apps Canvas App
- **Automation:** Power Automate
- **Optional Reporting:** Power BI template

### 3.2 Per Client Deployment

Each tenant will include:

- Dedicated SharePoint Site: "Software Register"
- Lists:
  - Applications
  - Vendors
  - Departments
  - Software Requests
  - Licence Assignments
  - Integrations
- Document Library: "Contracts"
- Power App deployed in Teams
- Power Automate reminder flows
- Security groups for role-based access

## 4. User Roles

### 4.1 App Admin
- Full create, read, update, delete access
- Manage reference lists
- Configure reminders
- Review and approve software requests

### 4.2 Editor
- Create and update records
- Upload documents
- Submit and manage requests

### 4.3 Viewer
- Read-only access

Permissions aligned to Microsoft 365 security groups.

## 5. Data Model

### 5.1 Applications (Core Entity)

#### Identity
- Application Name (required)
- Vendor (lookup to Vendors)
- Category (SaaS, Desktop, Mobile, Infrastructure, Security, Finance, HR, Other)
- Status (Proposed, Active, In Review, Retiring, Retired)
- Criticality (Low, Medium, High)
- Description / Purpose

#### Ownership
- Primary Business Owner (required)
- Technical Owner (optional)
- Department(s) impacted (multi-select)
- Key stakeholders (optional)

#### Licensing
- Licence Model (Per user, Per device, Usage-based, Site licence, Other)
- Licences Purchased (number)
- Licences Assigned (number)
- Licence Assignment Tracking Enabled (Yes/No)

#### Commercial
- Billing Frequency (Monthly, Annual, Other)
- Cost Per Billing Period
- Currency
- Approx Annual Cost (calculated or entered)
- Cost Centre / GL Code (optional)
- Payment Method (Invoice, Credit card, Direct debit, Other)
- Payment Reference (eg Card ending 1234, no full card data)
- Vendor Billing Portal URL (optional)

#### Renewal & Contract
- Contract Start Date (optional)
- Renewal Date (required or flagged Unknown)
- Auto Renew (Yes, No, Unknown)
- Notice Period (days)
- Cancellation Notes
- Reminder Schedule (default 90, 60, 30, 14 days)

#### Risk & Compliance
- Data Classification (Public, Internal, Confidential, Restricted)
- Contains Personal Data (Yes, No)
- Security Review Date (optional)
- SLA Tier (None, Standard, Premium)
- Support Model (Vendor, MSP, Internal)
- Trust / Status Page URL

#### Documentation
- Linked Contract Documents (SharePoint library)
- Related Documents
- Linked Request ID (if created from intake)

#### Metadata
- Source (Manual, Imported, Software Request)
- Tags
- Notes

### 5.2 Vendors

- Vendor Name
- Customer / Account Number
- Website
- Sales Contact Name
- Sales Contact Email
- Sales Contact Phone
- Support Contact Name
- Support Contact Email
- Support Contact Phone
- Support Portal URL
- Trust / Status URL
- Notes

### 5.3 Departments

- Department Name
- Cost Centre (optional)

### 5.4 Software Requests (Front Door Intake)

#### Request Details
- Request Title
- Requester (auto captured)
- Department
- Date Submitted (auto)
- Business Problem / Need
- Desired Outcome

#### Proposed Solution
- Specific Product Name (optional)
- Vendor (optional)
- Website URL
- Already in informal use? (Yes, No, Unknown)

#### Commercial
- Estimated Budget
- Urgency (Low, Medium, High)
- Target Go Live Date

#### Risk Indicators
- Will it store customer or employee data? (Yes, No, Unsure)
- Will it integrate with existing systems? (Yes, No, Unsure)
- Requires Microsoft 365 SSO? (Yes, No, Unsure)

#### Workflow
- Status (New, Under Review, More Info Required, Approved, Rejected)
- Reviewer
- Decision Notes
- Decision Date
- Suggested Alternative (optional)

### 5.5 Licence Assignments (Version 1.5 Included)

- Application (lookup)
- User
- Licence Type (if multiple tiers exist)
- Assigned Date
- Notes

Optional bulk upload supported via CSV.

### 5.6 Integrations (Lightweight Mapping)

- Source Application
- Target Application
- Integration Type (API, SSO, File export, Manual)
- Criticality (Low, Medium, High)
- Notes

No deep dependency engine in Version 1.

## 6. Application Screens

### 6.1 Dashboard
- Renewals due in next 30, 60, 90 days
- High criticality apps
- Applications missing key fields
- Total estimated annual spend
- Credit card billed applications list

### 6.2 Applications
- Search
- Filter by vendor, department, status, renewal window, criticality
- Export to CSV

### 6.3 Application Detail
- Full editable record
- Linked documents
- Linked vendor
- Linked integrations
- Linked licence assignments

### 6.4 Vendors
- Vendor list
- View linked applications

### 6.5 Software Requests
- My Requests
- Requests Under Review
- All Requests (Admin only)

### 6.6 Reports
- Spend by vendor
- Spend by department
- Renewal calendar
- Licence allocation summary

## 7. Automation (Power Automate)

### 7.1 Renewal Reminders
Triggered based on Renewal Date.

Notify:
- Primary Business Owner
- App Admin group
- Optional Finance group

Default reminder schedule:
- 90 days
- 60 days
- 30 days
- 14 days

Escalation if Renewal Date within 14 days and status not In Review.

### 7.2 Software Request Workflow

#### On Submission
- Notify Admin group
- Set status to New

#### On Status Change

If Approved:
- Automatically create Application record
- Populate known fields
- Set status to Proposed
- Notify requester

If Rejected:
- Notify requester with reason
- Mark closed

If More Info Required:
- Notify requester

## 8. Data Import & Export

### 8.1 CSV Import Template (Applications)

Columns:
- ApplicationName
- VendorName
- Category
- Status
- Criticality
- PrimaryBusinessOwnerEmail
- Department
- LicenceModel
- LicencesPurchased
- BillingFrequency
- CostPerPeriod
- Currency
- PaymentMethod
- RenewalDate
- AutoRenew
- NoticePeriodDays
- VendorPortalURL
- TrustStatusURL
- Notes

### 8.2 Export
- Full Applications list to CSV
- Renewal report export
- Licence assignment export

## 9. Security & Compliance

- Microsoft Entra ID authentication only
- Role-based SharePoint permissions
- SharePoint list versioning enabled
- No storage of passwords, API keys or full payment card numbers
- Rely on Microsoft 365 audit logging

## 10. Performance Requirements

- Support up to 2,000 application records
- Indexed columns on:
  - Vendor
  - Status
  - Renewal Date
  - Department
- Responsive mobile experience in Power Apps

## 11. Acceptance Criteria

1. An Editor can create a complete Application record in under 2 minutes.
2. Renewal reminders trigger correctly based on configured schedule.
3. Approved Software Requests automatically generate Application records.
4. Viewer role cannot edit records.
5. Dashboard highlights missing Owners or Renewal Dates.
6. CSV import works using provided template.
7. No sensitive payment data can be entered beyond a reference label.

## 12. Not in Scope (Deliberate Exclusions)

- Automated software discovery agents
- Direct integration with Entra enterprise applications
- Contract lifecycle management
- Procurement approval chains beyond basic review
- Automated SLA monitoring
- Secrets or credential storage
- Deep architectural modelling

## 13. Future Scope (Version 2)

Potential enhancements once adoption is proven:

### Governance & Approval
- Multi-stage procurement workflow
- Finance and legal approval routing
- Policy acknowledgement enforcement

### Integration & Discovery
- Read-only sync with Entra enterprise applications
- Integration with Defender for Cloud Apps
- Basic shadow IT discovery

### Risk & Compliance
- Risk scoring model
- Vendor risk assessment forms
- Review reminders for security assessments

### Reporting
- Power BI packaged dashboards
- Budget forecasting
- Trend analysis

### Advanced Dependency Mapping
- Visual integration graph
- Impact analysis engine

## 14. Lifecycle Model

Software Request  
→ Under Review  
→ Approved  
→ Application Created  
→ Active  
→ Renewal Cycle  
→ Retiring  
→ Retired
