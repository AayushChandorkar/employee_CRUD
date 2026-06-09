# PRD: Employee Management Dashboard

---

## 1. Problem Statement

Organizations need a centralized interface to manage employee records. Currently, there is no dashboard to add, view, update, or delete employee information, resulting in unstructured data management. This PRD defines requirements for an Employee Management Dashboard that enables full CRUD operations on employee records.

---

## 2. Solution Overview

A Flutter Web application with an Employee Management Dashboard that:
- Presents an empty state UI when no employees exist
- Allows users to add employees with structured details
- Supports viewing, editing, and deleting employee records
- Persists data via a Node.js REST API backed by SQLite

---

## 3. User Flow

### 3.1 Empty Dashboard State
1. User navigates to `/dashboard`
2. System checks for existing employee records
3. If no records exist → display empty state with CTA: "Add Employee"
4. If records exist → display employee list/table

### 3.2 Add Employee
1. User clicks "Add Employee"
2. System opens Add Employee form (modal or side drawer)
3. User fills in required fields:
   - Name
   - Employee ID
   - Phone
   - Email ID
   - Designation
   - Department
4. User submits form
5. System validates inputs → POST to API
6. On success → employee appears in dashboard list
7. On failure → display inline error message

### 3.3 View Employees
1. Dashboard displays all employees in a paginated table
2. Each row shows: Name, Employee ID, Designation, Department, Actions (Edit | Delete)

### 3.4 Edit Employee
1. User clicks "Edit" on an employee row
2. System opens Edit form pre-filled with current data
3. User modifies fields and submits
4. System validates → PUT to API
5. On success → updated data reflects in table

### 3.5 Delete Employee
1. User clicks "Delete" on an employee row
2. System shows confirmation dialog: "Are you sure you want to delete [Name]?"
3. User confirms → DELETE to API
4. On success → employee removed from table; if last record, show empty state

---

## 4. API Design

**Base URL:** `http://localhost:3000/api`

### 4.1 Data Model

| Field         | Type    | Constraints                        |
|---------------|---------|------------------------------------|
| id            | INTEGER | Primary Key, Auto Increment        |
| name          | TEXT    | NOT NULL                           |
| employee_id   | TEXT    | NOT NULL, UNIQUE                   |
| phone         | TEXT    | NOT NULL, 10-digit numeric         |
| email         | TEXT    | NOT NULL, UNIQUE, valid email      |
| designation   | TEXT    | NOT NULL                           |
| department    | TEXT    | NOT NULL                           |
| created_at    | TEXT    | ISO 8601 datetime, auto-set        |
| updated_at    | TEXT    | ISO 8601 datetime, auto-updated    |

### 4.2 Endpoints

| Method | Endpoint              | Description              |
|--------|-----------------------|--------------------------|
| GET    | `/employees`          | Fetch all employees      |
| GET    | `/employees/:id`      | Fetch single employee    |
| POST   | `/employees`          | Create new employee      |
| PUT    | `/employees/:id`      | Update employee by id    |
| DELETE | `/employees/:id`      | Delete employee by id    |

### 4.3 Request / Response Contracts

#### POST `/employees` — Request Body
```json
{
  "name": "John Doe",
  "employee_id": "EMP001",
  "phone": "9876543210",
  "email": "john.doe@company.com",
  "designation": "Software Engineer",
  "department": "Engineering"
}
```

#### GET `/employees` — Response
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "name": "John Doe",
      "employee_id": "EMP001",
      "phone": "9876543210",
      "email": "john.doe@company.com",
      "designation": "Software Engineer",
      "department": "Engineering",
      "created_at": "2026-06-09T10:00:00Z",
      "updated_at": "2026-06-09T10:00:00Z"
    }
  ]
}
```

#### Error Response (any endpoint)
```json
{
  "success": false,
  "error": "Employee ID already exists"
}
```

---

## 5. Functional Requirements

### REQ-EMP-001: Empty Dashboard State
**Priority:** P0
**Acceptance:** When zero employee records exist, dashboard displays an empty state illustration and an "Add Employee" CTA button. No table or list is rendered.

### REQ-EMP-002: Add Employee
**Priority:** P0
**Acceptance:** User can submit a form with all 6 fields. On success, the new employee appears in the dashboard list without full page reload.

### REQ-EMP-003: List Employees
**Priority:** P0
**Acceptance:** All employees are displayed in a table with columns: Name, Employee ID, Designation, Department, Actions. Table supports pagination (20 records/page).

### REQ-EMP-004: Edit Employee
**Priority:** P1
**Acceptance:** Edit form pre-populates with existing data. On save, the updated record is reflected immediately in the table.

### REQ-EMP-005: Delete Employee
**Priority:** P1
**Acceptance:** A confirmation dialog appears before deletion. On confirm, the employee is removed. If the last employee is deleted, the empty state is shown.

### REQ-EMP-006: Form Validation
**Priority:** P0
**Acceptance:** All fields are required. Email must match valid format. Phone must be 10 digits. Employee ID must be unique. Errors are shown inline per field.

### REQ-EMP-007: Unique Constraints
**Priority:** P0
**Acceptance:** API returns a 409 error if `employee_id` or `email` already exists. Frontend displays the conflict message to the user.

---

## 6. User Stories

**As an** HR Manager, **I want to** add a new employee from the dashboard **so that** I can maintain up-to-date staff records.
- **Given** I am on the empty dashboard, **When** I click "Add Employee" and fill in all details, **Then** the employee appears in the list.

**As an** HR Manager, **I want to** edit an existing employee's details **so that** I can correct or update their information.
- **Given** an employee exists in the list, **When** I click "Edit" and change a field, **Then** the updated value is saved and shown in the table.

**As an** HR Manager, **I want to** delete an employee **so that** I can remove records of employees who have left.
- **Given** an employee exists, **When** I click "Delete" and confirm, **Then** the employee is permanently removed from the system.

---

## 7. Edge Cases

| Scenario | Expected Behavior |
|---|---|
| Duplicate `employee_id` on create | API returns 409; frontend shows "Employee ID already exists" |
| Duplicate `email` on create/edit | API returns 409; frontend shows "Email already in use" |
| Network failure during submit | Show toast: "Something went wrong. Please try again." Form data is retained |
| Delete last employee | After deletion, dashboard reverts to empty state |
| Empty list on load (API error) | Show error banner: "Failed to load employees." with retry button |
| Phone number with non-numeric chars | Frontend validation rejects before API call |
| Very long name/designation | Truncate display in table cell with tooltip showing full value |

---

## 8. KPIs (Acceptance Criteria)

| Metric | Target |
|---|---|
| Add Employee success rate | 100% for valid inputs |
| Form validation coverage | All 6 fields validated before submission |
| API response time (GET /employees) | < 300ms for up to 500 records |
| Empty state renders | Within 200ms of dashboard load when no data |
| CRUD operations complete | Without full page reload (SPA behavior) |
| Duplicate constraint enforcement | 100% — no duplicate employee_id or email persisted |

---

## 9. Limitations

- **No authentication/authorization** in scope. Dashboard is accessible without login.
- **No bulk import** (CSV/Excel upload) in this version.
- **No search or filter** on the employee list in v1.
- **No role-based access** — all users have full CRUD access.
- **SQLite** does not support concurrent writes at scale; suitable for single-instance deployment only.
- **No audit trail** — edit/delete history is not logged in v1.
- **No photo/avatar** upload for employee profiles in this version.
