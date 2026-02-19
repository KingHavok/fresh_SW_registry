# Power Automate Flows (Version 1)

## 1) Renewal Reminder Flow

**Trigger:** Recurrence (daily)

**Source:** Applications list

**Logic:**
1. Query active/in-review apps with a populated renewal date.
2. Calculate days until renewal.
3. If days-until-renewal equals one of configured thresholds (90, 60, 30, 14), send reminder.
4. If <=14 days and status is not `In Review`, send escalation notification.

**Recipients:**
- Primary Business Owner
- App Admin security group
- Optional Finance mailbox/group

**Implementation notes:**
- Store sent reminders in a simple log list to prevent duplicate notifications.
- Use UTC date math and normalize to date-only to avoid off-by-one issues.

## 2) Software Request Intake Flow

### Flow A: On Submission

**Trigger:** When item created (Software Requests list)

**Actions:**
1. Set Status to `New` (if not already set by form default).
2. Notify App Admin group with request summary and link.
3. Optional: create Teams adaptive card for triage.

### Flow B: On Status Change

**Trigger:** When item modified (Software Requests list)

**Branching:**
- **Approved**
  1. Create item in Applications list.
  2. Map known fields from request.
  3. Set Application Status=`Proposed`, Source=`Software Request`, Linked Request ID=<request id>.
  4. Notify requester of approval.
- **Rejected**
  1. Notify requester with decision notes.
  2. Mark request closed.
- **More Info Required**
  1. Notify requester with required details.

## 3) Suggested Field Mapping (Request -> Application)

- Request Title -> Application Name
- Vendor -> Vendor (lookup by name if available)
- Website URL -> Vendor Billing Portal URL (temporary, optional)
- Department -> Departments Impacted
- Decision metadata -> Notes append
