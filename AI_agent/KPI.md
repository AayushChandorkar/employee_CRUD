# KPI: Employee Management Dashboard

---

## 1. Add Employee Success

**Goal:** Every valid form submission creates an employee record successfully.

| Verification Criteria | Status |
|---|---|
| Form with all 6 fields filled submits without error | Pass |
| New employee appears in dashboard table without page reload | Pass |
| API returns success response for valid payload | Pass |
| Invalid form (missing fields) is blocked before API call | Pass |

---

## 2. Form Validation Coverage

**Goal:** All 6 fields are validated on the frontend before submission.

| Verification Criteria | Status |
|---|---|
| Name field shows error when empty | Pass |
| Employee ID field shows error when empty | Pass |
| Phone field rejects non-numeric characters | Pass |
| Phone field rejects input that is not 10 digits | Pass |
| Email field rejects invalid email format | Pass |
| Designation field shows error when empty | Pass |
| Department field shows error when empty | Pass |
| Errors appear inline per field, not as a single message | Pass |

---

## 3. Empty State Render

**Goal:** Empty state UI is shown immediately when no employee records exist.

| Verification Criteria | Status |
|---|---|
| Empty state illustration renders on dashboard load with zero records | Pass |
| "Add Employee" CTA button is visible in empty state | Pass |
| No table or list is rendered in empty state | Pass |
| Empty state appears after the last employee is deleted | Pass |

---

## 4. CRUD Operations (No Full Page Reload)

**Goal:** All create, read, update, and delete operations complete within the SPA without a full page reload.

| Verification Criteria | Status |
|---|---|
| Adding an employee updates the table in-place | Pass |
| Editing an employee reflects updated data in the table without reload | Pass |
| Deleting an employee removes the row without reload | Pass |
| Employee list loads on dashboard without manual refresh | Pass |

---

## 5. Edit Employee

**Goal:** Edit form pre-populates with existing data and saves correctly.

| Verification Criteria | Status |
|---|---|
| Edit form opens with all current field values pre-filled | Pass |
| Modified fields are saved and reflected in the table on submit | Pass |
| Unmodified fields retain their original values after save | Pass |

---

## 6. Delete Employee

**Goal:** Deletion requires confirmation and removes the record permanently.

| Verification Criteria | Status |
|---|---|
| Confirmation dialog appears before deletion executes | Pass |
| Cancelling the dialog leaves the employee record intact | Pass |
| Confirming deletion removes the employee from the table | Pass |
| Deleting the last employee transitions dashboard to empty state | Pass |

---

## 7. Duplicate Constraint Enforcement

**Goal:** No duplicate `employee_id` or `email` is ever persisted.

| Verification Criteria | Status |
|---|---|
| API returns 409 when `employee_id` already exists | Pass |
| API returns 409 when `email` already exists | Pass |
| Frontend displays "Employee ID already exists" on 409 for employee_id | Pass |
| Frontend displays "Email already in use" on 409 for email | Pass |
| Duplicate is not saved to the database | Pass |

---

## 8. Error Handling

**Goal:** All failure scenarios surface a clear message to the user.

| Verification Criteria | Status |
|---|---|
| Network failure during submit shows toast: "Something went wrong. Please try again." | Pass |
| Form data is retained after a network failure | Pass |
| Failed list load shows error banner: "Failed to load employees." with retry button | Pass |
| Retry button re-fetches the employee list | Pass |

---

## 9. Table Display

**Goal:** Employee table renders all required columns and handles long values gracefully.

| Verification Criteria | Status |
|---|---|
| Table columns present: Name, Employee ID, Designation, Department, Actions | Pass |
| Actions column contains Edit and Delete buttons per row | Pass |
| Very long name or designation is truncated in the table cell | Pass |
| Truncated cell shows full value on tooltip hover | Pass |
| Table supports pagination at 20 records per page | Pass |
