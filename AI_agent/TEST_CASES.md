# Test Cases: Employee Management Dashboard

---

## 1. Frontend Test Cases

### TC-FE-001 — Empty State Display

| Field | Details |
|---|---|
| **Module** | Dashboard |
| **Precondition** | No employee records exist in the database |
| **Steps** | 1. Open app at `localhost:8080` |
| **Expected Result** | Empty state illustration, "No Employees Yet" heading, subtitle, and "Add Employee" CTA button are visible. No table is rendered. |
| **Status** | — |

---

### TC-FE-002 — Add Employee Form Opens

| Field | Details |
|---|---|
| **Module** | Add Employee |
| **Precondition** | App is loaded (empty or with data) |
| **Steps** | 1. Click "+ Add Employee" in the top bar or empty state |
| **Expected Result** | Right side drawer slides in with title "Add Employee" and 6 input fields: Full Name, Employee ID, Phone, Email, Designation, Department |
| **Status** | — |

---

### TC-FE-003 — Form Submission with Valid Data

| Field | Details |
|---|---|
| **Module** | Add Employee |
| **Precondition** | Form drawer is open |
| **Steps** | 1. Fill all 6 fields with valid data 2. Click "Add Employee" |
| **Expected Result** | Drawer closes, success snackbar appears, new employee row is visible in the table without page reload |
| **Status** | — |

---

### TC-FE-004 — Required Field Validation (Empty Submission)

| Field | Details |
|---|---|
| **Module** | Form Validation |
| **Precondition** | Form drawer is open |
| **Steps** | 1. Leave all fields empty 2. Click "Add Employee" |
| **Expected Result** | Each field shows inline error: "This field is required". Form is not submitted. |
| **Status** | — |

---

### TC-FE-005 — Phone Validation (Non-Numeric)

| Field | Details |
|---|---|
| **Module** | Form Validation |
| **Precondition** | Form drawer is open |
| **Steps** | 1. Enter letters or special characters in the Phone field |
| **Expected Result** | Characters are rejected by the input formatter. Only digits are accepted. |
| **Status** | — |

---

### TC-FE-006 — Phone Validation (Less Than 10 Digits)

| Field | Details |
|---|---|
| **Module** | Form Validation |
| **Precondition** | Form drawer is open |
| **Steps** | 1. Enter "98765" in the Phone field 2. Submit |
| **Expected Result** | Inline error: "Phone must be exactly 10 digits" |
| **Status** | — |

---

### TC-FE-007 — Email Validation (Invalid Format)

| Field | Details |
|---|---|
| **Module** | Form Validation |
| **Precondition** | Form drawer is open |
| **Steps** | 1. Enter "notanemail" in the Email field 2. Submit |
| **Expected Result** | Inline error: "Enter a valid email address" |
| **Status** | — |

---

### TC-FE-008 — Duplicate Employee ID (409 from API)

| Field | Details |
|---|---|
| **Module** | Add Employee |
| **Precondition** | Employee with ID "EMP001" already exists |
| **Steps** | 1. Open form 2. Enter "EMP001" as Employee ID 3. Submit |
| **Expected Result** | Drawer stays open, error banner inside form shows: "Employee ID already exists" |
| **Status** | — |

---

### TC-FE-009 — Duplicate Email (409 from API)

| Field | Details |
|---|---|
| **Module** | Add Employee / Edit Employee |
| **Precondition** | Employee with email "john@co.com" already exists |
| **Steps** | 1. Open form 2. Enter "john@co.com" in Email 3. Submit |
| **Expected Result** | Error banner inside form shows: "Email already in use" |
| **Status** | — |

---

### TC-FE-010 — Employee Table Display

| Field | Details |
|---|---|
| **Module** | Employee Table |
| **Precondition** | At least one employee exists |
| **Steps** | 1. Open dashboard |
| **Expected Result** | Table renders with columns: NAME, EMPLOYEE ID, DESIGNATION, DEPARTMENT, ACTIONS. Each row has edit (blue) and delete (red) icon buttons. Department shown as a styled chip. |
| **Status** | — |

---

### TC-FE-011 — Long Name/Designation Truncation

| Field | Details |
|---|---|
| **Module** | Employee Table |
| **Precondition** | Employee with a very long name or designation exists |
| **Steps** | 1. View the table row |
| **Expected Result** | Text is truncated with ellipsis in the cell. Full value appears on hover tooltip. |
| **Status** | — |

---

### TC-FE-012 — Edit Employee Form Pre-fill

| Field | Details |
|---|---|
| **Module** | Edit Employee |
| **Precondition** | At least one employee exists in the table |
| **Steps** | 1. Click the edit (pencil) icon on a row |
| **Expected Result** | Drawer opens with title "Edit Employee". All 6 fields are pre-populated with the employee's current data. Employee ID field is disabled. |
| **Status** | — |

---

### TC-FE-013 — Edit Employee Save

| Field | Details |
|---|---|
| **Module** | Edit Employee |
| **Precondition** | Edit drawer is open with pre-filled data |
| **Steps** | 1. Modify Designation to "Senior Engineer" 2. Click "Save Changes" |
| **Expected Result** | Drawer closes, success snackbar appears, updated designation reflects in the table row immediately |
| **Status** | — |

---

### TC-FE-014 — Delete Confirmation Dialog

| Field | Details |
|---|---|
| **Module** | Delete Employee |
| **Precondition** | At least one employee exists |
| **Steps** | 1. Click the delete (trash) icon on a row |
| **Expected Result** | Dialog appears: "Are you sure you want to delete [Name]? This action cannot be undone." with Cancel and Delete buttons |
| **Status** | — |

---

### TC-FE-015 — Delete Cancel

| Field | Details |
|---|---|
| **Module** | Delete Employee |
| **Precondition** | Delete confirmation dialog is open |
| **Steps** | 1. Click "Cancel" |
| **Expected Result** | Dialog closes. Employee record remains in the table. |
| **Status** | — |

---

### TC-FE-016 — Delete Confirm

| Field | Details |
|---|---|
| **Module** | Delete Employee |
| **Precondition** | Delete confirmation dialog is open |
| **Steps** | 1. Click "Delete" |
| **Expected Result** | Dialog closes, success snackbar appears, employee row is removed from the table |
| **Status** | — |

---

### TC-FE-017 — Delete Last Employee → Empty State

| Field | Details |
|---|---|
| **Module** | Delete Employee |
| **Precondition** | Exactly one employee exists |
| **Steps** | 1. Delete the last employee and confirm |
| **Expected Result** | Table disappears. Dashboard reverts to empty state with illustration and "Add Employee" CTA |
| **Status** | — |

---

### TC-FE-018 — Network Failure on Submit

| Field | Details |
|---|---|
| **Module** | Error Handling |
| **Precondition** | Backend server is stopped |
| **Steps** | 1. Open Add Employee form 2. Fill valid data 3. Submit |
| **Expected Result** | Form stays open with data intact. Error banner inside drawer shows: "Something went wrong. Please try again." |
| **Status** | — |

---

### TC-FE-019 — Failed List Load → Error Banner with Retry

| Field | Details |
|---|---|
| **Module** | Error Handling |
| **Precondition** | Backend server is stopped before app loads |
| **Steps** | 1. Load the app with backend offline |
| **Expected Result** | Error banner displayed: "Failed to load employees." with a "Retry" button |
| **Status** | — |

---

### TC-FE-020 — Retry Button Refetches Data

| Field | Details |
|---|---|
| **Module** | Error Handling |
| **Precondition** | Error banner is displayed (backend was offline, now restored) |
| **Steps** | 1. Start backend 2. Click "Retry" |
| **Expected Result** | Employees list loads successfully. Error banner disappears. |
| **Status** | — |

---

### TC-FE-021 — Table Pagination

| Field | Details |
|---|---|
| **Module** | Employee Table |
| **Precondition** | More than 20 employees exist |
| **Steps** | 1. View the table |
| **Expected Result** | Pagination controls appear at the bottom: "Page 1 of N", previous/next chevrons. Clicking next shows the next 20 records. |
| **Status** | — |

---

### TC-FE-022 — SPA Behavior (No Page Reload)

| Field | Details |
|---|---|
| **Module** | CRUD Operations |
| **Precondition** | App is loaded |
| **Steps** | 1. Add, edit, and delete an employee |
| **Expected Result** | All operations complete without a full browser page reload. UI updates in-place. |
| **Status** | — |

---

## 2. Backend Test Cases

### TC-BE-001 — GET /api/employees (Empty)

| Field | Details |
|---|---|
| **Endpoint** | `GET /api/employees` |
| **Precondition** | Database has no records |
| **Request** | `GET http://localhost:3000/api/employees` |
| **Expected Response** | `200 OK` → `{ "success": true, "data": [] }` |
| **Status** | — |

---

### TC-BE-002 — POST /api/employees (Valid)

| Field | Details |
|---|---|
| **Endpoint** | `POST /api/employees` |
| **Precondition** | No employee with the given ID or email exists |
| **Request Body** | `{ "name": "John Doe", "employee_id": "EMP001", "phone": "9876543210", "email": "john@co.com", "designation": "Engineer", "department": "Engineering" }` |
| **Expected Response** | `201 Created` → `{ "success": true, "data": { "id": 1, ... } }` |
| **Status** | — |

---

### TC-BE-003 — GET /api/employees (With Data)

| Field | Details |
|---|---|
| **Endpoint** | `GET /api/employees` |
| **Precondition** | At least one employee exists |
| **Request** | `GET http://localhost:3000/api/employees` |
| **Expected Response** | `200 OK` → `{ "success": true, "data": [ { "id": 1, "name": "John Doe", ... } ] }` |
| **Status** | — |

---

### TC-BE-004 — GET /api/employees/:id (Valid ID)

| Field | Details |
|---|---|
| **Endpoint** | `GET /api/employees/1` |
| **Precondition** | Employee with id=1 exists |
| **Expected Response** | `200 OK` → `{ "success": true, "data": { "id": 1, ... } }` |
| **Status** | — |

---

### TC-BE-005 — GET /api/employees/:id (Invalid ID)

| Field | Details |
|---|---|
| **Endpoint** | `GET /api/employees/9999` |
| **Precondition** | No employee with id=9999 |
| **Expected Response** | `404 Not Found` → `{ "success": false, "error": "Employee not found" }` |
| **Status** | — |

---

### TC-BE-006 — POST /api/employees (Duplicate Employee ID)

| Field | Details |
|---|---|
| **Endpoint** | `POST /api/employees` |
| **Precondition** | Employee with `employee_id: "EMP001"` already exists |
| **Request Body** | `{ ..., "employee_id": "EMP001", "email": "other@co.com", ... }` |
| **Expected Response** | `409 Conflict` → `{ "success": false, "error": "Employee ID already exists" }` |
| **Status** | — |

---

### TC-BE-007 — POST /api/employees (Duplicate Email)

| Field | Details |
|---|---|
| **Endpoint** | `POST /api/employees` |
| **Precondition** | Employee with `email: "john@co.com"` already exists |
| **Request Body** | `{ ..., "employee_id": "EMP999", "email": "john@co.com", ... }` |
| **Expected Response** | `409 Conflict` → `{ "success": false, "error": "Email already in use" }` |
| **Status** | — |

---

### TC-BE-008 — POST /api/employees (Missing Required Fields)

| Field | Details |
|---|---|
| **Endpoint** | `POST /api/employees` |
| **Request Body** | `{ "name": "John" }` (missing 5 fields) |
| **Expected Response** | `422 Unprocessable Entity` → `{ "success": false, "error": "..." }` |
| **Status** | — |

---

### TC-BE-009 — POST /api/employees (Invalid Phone Format)

| Field | Details |
|---|---|
| **Endpoint** | `POST /api/employees` |
| **Request Body** | `{ ..., "phone": "12345", ... }` |
| **Expected Response** | `422 Unprocessable Entity` → `{ "success": false, "error": "Phone must be exactly 10 digits" }` |
| **Status** | — |

---

### TC-BE-010 — POST /api/employees (Invalid Email Format)

| Field | Details |
|---|---|
| **Endpoint** | `POST /api/employees` |
| **Request Body** | `{ ..., "email": "notanemail", ... }` |
| **Expected Response** | `422 Unprocessable Entity` → `{ "success": false, "error": "Invalid email address" }` |
| **Status** | — |

---

### TC-BE-011 — PUT /api/employees/:id (Valid Update)

| Field | Details |
|---|---|
| **Endpoint** | `PUT /api/employees/1` |
| **Precondition** | Employee with id=1 exists |
| **Request Body** | `{ "designation": "Senior Engineer" }` |
| **Expected Response** | `200 OK` → `{ "success": true, "data": { ..., "designation": "Senior Engineer", "updated_at": "..." } }` |
| **Status** | — |

---

### TC-BE-012 — PUT /api/employees/:id (Email Conflict on Update)

| Field | Details |
|---|---|
| **Endpoint** | `PUT /api/employees/1` |
| **Precondition** | Employee id=2 has email "other@co.com" |
| **Request Body** | `{ "email": "other@co.com" }` |
| **Expected Response** | `409 Conflict` → `{ "success": false, "error": "Email already in use" }` |
| **Status** | — |

---

### TC-BE-013 — PUT /api/employees/:id (Not Found)

| Field | Details |
|---|---|
| **Endpoint** | `PUT /api/employees/9999` |
| **Request Body** | `{ "designation": "Manager" }` |
| **Expected Response** | `404 Not Found` → `{ "success": false, "error": "Employee not found" }` |
| **Status** | — |

---

### TC-BE-014 — DELETE /api/employees/:id (Valid)

| Field | Details |
|---|---|
| **Endpoint** | `DELETE /api/employees/1` |
| **Precondition** | Employee with id=1 exists |
| **Expected Response** | `200 OK` → `{ "success": true, "data": null }` |
| **Status** | — |

---

### TC-BE-015 — DELETE /api/employees/:id (Not Found)

| Field | Details |
|---|---|
| **Endpoint** | `DELETE /api/employees/9999` |
| **Precondition** | No employee with id=9999 |
| **Expected Response** | `404 Not Found` → `{ "success": false, "error": "Employee not found" }` |
| **Status** | — |

---

### TC-BE-016 — updated_at Auto-Updates on PUT

| Field | Details |
|---|---|
| **Endpoint** | `PUT /api/employees/1` |
| **Precondition** | Employee exists; note its `updated_at` value |
| **Steps** | 1. Send a PUT request with any field change |
| **Expected Result** | Response `updated_at` value is newer than the original `created_at` / previous `updated_at` |
| **Status** | — |

---

### TC-BE-017 — Health Check Endpoint

| Field | Details |
|---|---|
| **Endpoint** | `GET /health` |
| **Expected Response** | `200 OK` → `{ "status": "ok" }` |
| **Status** | — |

---

### TC-BE-018 — Unknown Route Returns 404

| Field | Details |
|---|---|
| **Endpoint** | `GET /api/unknown` |
| **Expected Response** | `404 Not Found` → `{ "success": false, "error": "Route /api/unknown not found" }` |
| **Status** | — |

---

## 3. Integration Test Cases

### TC-INT-001 — Add Employee End-to-End

| Field | Details |
|---|---|
| **Steps** | 1. Open app 2. Click "+ Add Employee" 3. Fill all fields 4. Submit |
| **Expected Result** | Frontend posts to `POST /api/employees`, backend creates record, frontend displays new row in table |
| **Status** | — |

---

### TC-INT-002 — Edit Employee End-to-End

| Field | Details |
|---|---|
| **Steps** | 1. Click edit on existing row 2. Modify designation 3. Save |
| **Expected Result** | Frontend sends `PUT /api/employees/:id`, backend updates `updated_at`, frontend reflects updated value immediately |
| **Status** | — |

---

### TC-INT-003 — Delete Employee End-to-End

| Field | Details |
|---|---|
| **Steps** | 1. Click delete on a row 2. Confirm in dialog |
| **Expected Result** | Frontend sends `DELETE /api/employees/:id`, backend removes record, row disappears from table |
| **Status** | — |

---

### TC-INT-004 — Conflict Propagation (409)

| Field | Details |
|---|---|
| **Steps** | 1. Add employee with `employee_id: "EMP001"` 2. Try adding another with same ID |
| **Expected Result** | Backend returns 409, frontend displays error message inline in the form drawer |
| **Status** | — |

---

### TC-INT-005 — Hive Cache Fallback on Network Loss

| Field | Details |
|---|---|
| **Steps** | 1. Load app (employees cached in Hive) 2. Stop backend 3. Reload app |
| **Expected Result** | Cached employees are displayed from Hive local storage instead of showing error |
| **Status** | — |

---

## 4. Status Legend

| Symbol | Meaning |
|---|---|
| ✅ Pass | Test executed and passed |
| ❌ Fail | Test executed and failed |
| ⏳ Pending | Not yet executed |
| — | Not run |
