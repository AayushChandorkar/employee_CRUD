const db = require('../config/database');

const findAll = () =>
  db.prepare('SELECT * FROM employees ORDER BY created_at DESC').all();

const findById = (id) =>
  db.prepare('SELECT * FROM employees WHERE id = ?').get(id);

const findByEmployeeId = (employee_id) =>
  db.prepare('SELECT * FROM employees WHERE employee_id = ?').get(employee_id);

const findByEmail = (email, excludeId = null) => {
  if (excludeId) {
    return db
      .prepare('SELECT * FROM employees WHERE email = ? AND id != ?')
      .get(email, excludeId);
  }
  return db.prepare('SELECT * FROM employees WHERE email = ?').get(email);
};

const create = (data) => {
  const stmt = db.prepare(`
    INSERT INTO employees (name, employee_id, phone, email, designation, department)
    VALUES (?, ?, ?, ?, ?, ?)
  `);
  const info = stmt.run(
    data.name, data.employee_id, data.phone,
    data.email, data.designation, data.department
  );
  return findById(info.lastInsertRowid);
};

const update = (id, data) => {
  const keys = Object.keys(data);
  const setParts = keys.map((k) => `${k} = ?`).join(', ');
  const values = keys.map((k) => data[k]);
  db.prepare(
    `UPDATE employees SET ${setParts}, updated_at = strftime('%Y-%m-%dT%H:%M:%SZ','now') WHERE id = ?`
  ).run(...values, id);
  return findById(id);
};

const remove = (id) =>
  db.prepare('DELETE FROM employees WHERE id = ?').run(id);

module.exports = { findAll, findById, findByEmployeeId, findByEmail, create, update, remove };
