# Project Boundaries: Employee Management Dashboard

---

## What This Project Is

A Flutter Web app with a Node.js + SQLite backend for managing employee records via CRUD operations.

---

## What Is Included

- Employee dashboard with add, view, edit, and delete functionality
- Form validation and inline error display
- REST API with 5 endpoints
- Empty state and error state handling

---

## What Is Not Included

- No login, authentication, or user roles
- No search, filter, or sorting on the employee list
- No bulk import or export
- No file or photo uploads
- No audit logs or change history
- No multi-instance or high-concurrency support

---

## Technology Boundaries

| Layer | Technology |
|---|---|
| Frontend | Flutter Web |
| Backend | Node.js REST API |
| Database | SQLite (single instance) |

---

## Deployment Boundary

Local / single-host only. Not designed for public internet or multi-user concurrent access.

---

## User Boundary

Single user type — HR Manager. No role separation. All users have full CRUD access.
