# Project Scope: Employee Management Dashboard

---

## 1. Project Overview

A Flutter Web single-page application that provides HR managers with a centralized interface to manage employee records through full CRUD operations. The backend is a Node.js REST API persisting data in SQLite.

---

## 2. Objectives

- Provide a structured UI to add, view, edit, and delete employee records
- Eliminate unstructured data management by centralizing all employee information
- Enforce data integrity through frontend validation and backend constraints
- Deliver a responsive, reload-free experience using SPA behavior

---

## 3. In Scope

### 3.1 Frontend (Flutter Web)

| Feature | Description |
|---|---|
| Empty State UI | Illustration + "Add Employee" CTA when no records exist |
| Add Employee Form | Modal or side drawer with 6 fields; inline validation |
| Employee Table | Paginated list (20 records/page) with Name, Employee ID, Designation, Department, Actions |
| Edit Employee Form | Pre-populated form; saves changes in-place |
| Delete Confirmation | Dialog prompt before permanent deletion |
| Inline Field Errors | Per-field validation messages on the form |
| Error Toast | Network failure notification with form data retained |
| Error Banner | Failed list load message with retry button |
| Long Value Handling | Truncated cell text with full value on tooltip hover |

### 3.2 Backend (Node.js + SQLite)

| Feature | Description |
|---|---|
| REST API | Base URL: `http://localhost:3000/api` |
| GET /employees | Fetch all employee records |
| GET /employees/:id | Fetch a single employee by ID |
| POST /employees | Create a new employee record |
| PUT /employees/:id | Update an existing employee record |
| DELETE /employees/:id | Permanently delete an employee record |
| Unique Constraint — employee_id | Returns 409 on duplicate |
| Unique Constraint — email | Returns 409 on duplicate |
| Auto timestamps | `created_at` and `updated_at` set automatically |

### 3.3 Data Model

| Field | Type | Constraint |
|---|---|---|
| id | INTEGER | Primary Key, Auto Increment |
| name | TEXT | NOT NULL |
| employee_id | TEXT | NOT NULL, UNIQUE |
| phone | TEXT | NOT NULL, 10-digit numeric |
| email | TEXT | NOT NULL, UNIQUE, valid format |
| designation | TEXT | NOT NULL |
| department | TEXT | NOT NULL |
| created_at | TEXT | ISO 8601, auto-set |
| updated_at | TEXT | ISO 8601, auto-updated |

### 3.4 Validation Rules

| Field | Rule |
|---|---|
| All fields | Required — no empty submission |
| Phone | Exactly 10 digits, numeric only |
| Email | Must match valid email format |
| Employee ID | Must be unique across all records |
| Email | Must be unique across all records |

---

## 4. Out of Scope

| Item | Reason |
|---|---|
| Authentication / Authorization | Not required in v1 |
| Role-based access control | All users have full CRUD access |
| Bulk import (CSV / Excel) | Not in this version |
| Search and filter on employee list | Deferred to v2 |
| Employee photo / avatar upload | Not in this version |
| Audit trail (edit / delete history) | Not logged in v1 |
| Concurrent write support at scale | SQLite is single-instance only |
| Pagination beyond 20 records/page | Fixed page size in v1 |

---

## 5. Deliverables

| Deliverable | Details |
|---|---|
| Flutter Web App | SPA with dashboard, forms, table, and error states |
| Node.js REST API | 5 endpoints with SQLite persistence |
| PRD | Requirements, user flows, API contracts |
| KPI Document | Verification criteria with Pass/Fail status per feature |
| Project Scope | This document |

---

## 6. Acceptance Criteria Summary

All items below must pass before the project is considered complete.

| Area | Criteria |
|---|---|
| Add Employee | Valid submission creates record; appears in table without page reload |
| Form Validation | All 6 fields validated; errors shown inline per field |
| Empty State | Renders on zero records; appears after last deletion |
| CRUD — No Reload | All operations complete without full page refresh |
| Edit Employee | Form pre-fills; updated values reflect in table on save |
| Delete Employee | Confirmation dialog shown; record removed on confirm |
| Duplicate Enforcement | 409 returned and displayed for duplicate employee_id or email |
| Error Handling | Toast on network failure; banner with retry on list load failure |
| Table Display | Correct columns; truncation with tooltip; pagination at 20/page |

---

## 6. Constraints

| Constraint | Impact |
|---|---|
| SQLite backend | Suitable only for single-instance, low-concurrency deployment |
| No auth layer | Dashboard is publicly accessible — internal/trusted network use only |
| v1 feature freeze | No search, filter, bulk ops, or audit trail until a future version |

---

## 7. Assumptions

- The application is deployed and accessed on a trusted internal network
- A single Node.js server instance is sufficient for the expected usage volume
- HR managers are the sole users and have full CRUD access by design
- The Flutter Web app and Node.js API run on the same host (`localhost`) during development
