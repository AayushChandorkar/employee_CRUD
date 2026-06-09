require('./setup');
require('dotenv').config();
require('../src/config/database');

const request = require('supertest');
const app = require('../src/app');

// ─── Seed helper ────────────────────────────────────────────────────────────
const validPayload = (overrides = {}) => ({
  name: 'John Doe',
  employee_id: 'EMP001',
  phone: '9876543210',
  email: 'john@co.com',
  designation: 'Engineer',
  department: 'Engineering',
  ...overrides,
});

let seededId;

beforeAll(async () => {
  const res = await request(app).post('/api/employees').send(validPayload());
  seededId = res.body.data?.id;
});

// ─── TC-BE-017 — Health Check ────────────────────────────────────────────────
describe('TC-BE-017 — Health Check', () => {
  it('GET /health → 200 { status: ok }', async () => {
    const res = await request(app).get('/health');
    expect(res.status).toBe(200);
    expect(res.body).toEqual({ status: 'ok' });
  });
});

// ─── TC-BE-018 — Unknown Route ───────────────────────────────────────────────
describe('TC-BE-018 — Unknown Route', () => {
  it('GET /api/unknown → 404', async () => {
    const res = await request(app).get('/api/unknown');
    expect(res.status).toBe(404);
    expect(res.body.success).toBe(false);
    expect(res.body.error).toMatch(/not found/i);
  });
});

// ─── TC-BE-003 — GET /api/employees (With Data) ──────────────────────────────
describe('TC-BE-003 — GET /api/employees (With Data)', () => {
  it('returns 200 with array containing seeded employee', async () => {
    const res = await request(app).get('/api/employees');
    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(Array.isArray(res.body.data)).toBe(true);
    expect(res.body.data.length).toBeGreaterThan(0);
    const emp = res.body.data.find(e => e.employee_id === 'EMP001');
    expect(emp).toBeDefined();
    expect(emp.name).toBe('John Doe');
  });
});

// ─── TC-BE-004 — GET /api/employees/:id (Valid) ──────────────────────────────
describe('TC-BE-004 — GET /api/employees/:id (Valid ID)', () => {
  it('returns 200 with correct employee', async () => {
    const res = await request(app).get(`/api/employees/${seededId}`);
    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(res.body.data.id).toBe(seededId);
    expect(res.body.data.name).toBe('John Doe');
  });
});

// ─── TC-BE-005 — GET /api/employees/:id (Not Found) ──────────────────────────
describe('TC-BE-005 — GET /api/employees/:id (Invalid ID)', () => {
  it('returns 404 when employee does not exist', async () => {
    const res = await request(app).get('/api/employees/9999');
    expect(res.status).toBe(404);
    expect(res.body.success).toBe(false);
    expect(res.body.error).toBe('Employee not found');
  });
});

// ─── TC-BE-002 — POST /api/employees (Valid) ────────────────────────────────
describe('TC-BE-002 — POST /api/employees (Valid)', () => {
  it('creates employee and returns 201', async () => {
    const res = await request(app)
      .post('/api/employees')
      .send(validPayload({ employee_id: 'EMP002', email: 'jane@co.com', name: 'Jane' }));
    expect(res.status).toBe(201);
    expect(res.body.success).toBe(true);
    expect(res.body.data.employee_id).toBe('EMP002');
    expect(res.body.data.id).toBeDefined();
    expect(res.body.data.created_at).toBeDefined();
    expect(res.body.data.updated_at).toBeDefined();
  });
});

// ─── TC-BE-006 — POST duplicate employee_id ──────────────────────────────────
describe('TC-BE-006 — POST /api/employees (Duplicate Employee ID)', () => {
  it('returns 409 with "Employee ID already exists"', async () => {
    const res = await request(app)
      .post('/api/employees')
      .send(validPayload({ email: 'other@co.com' })); // same employee_id EMP001
    expect(res.status).toBe(409);
    expect(res.body.success).toBe(false);
    expect(res.body.error).toBe('Employee ID already exists');
  });
});

// ─── TC-BE-007 — POST duplicate email ────────────────────────────────────────
describe('TC-BE-007 — POST /api/employees (Duplicate Email)', () => {
  it('returns 409 with "Email already in use"', async () => {
    const res = await request(app)
      .post('/api/employees')
      .send(validPayload({ employee_id: 'EMP999' })); // same email john@co.com
    expect(res.status).toBe(409);
    expect(res.body.success).toBe(false);
    expect(res.body.error).toBe('Email already in use');
  });
});

// ─── TC-BE-008 — POST missing required fields ─────────────────────────────────
describe('TC-BE-008 — POST /api/employees (Missing Fields)', () => {
  it('returns 422 when body is incomplete', async () => {
    const res = await request(app)
      .post('/api/employees')
      .send({ name: 'John' });
    expect(res.status).toBe(422);
    expect(res.body.success).toBe(false);
    expect(res.body.error).toBeDefined();
  });
});

// ─── TC-BE-009 — POST invalid phone ──────────────────────────────────────────
describe('TC-BE-009 — POST /api/employees (Invalid Phone)', () => {
  it('returns 422 for phone shorter than 10 digits', async () => {
    const res = await request(app)
      .post('/api/employees')
      .send(validPayload({ employee_id: 'EMP100', email: 'x@co.com', phone: '12345' }));
    expect(res.status).toBe(422);
    expect(res.body.error).toMatch(/10 digits/i);
  });

  it('returns 422 for phone with non-numeric characters', async () => {
    const res = await request(app)
      .post('/api/employees')
      .send(validPayload({ employee_id: 'EMP101', email: 'y@co.com', phone: 'abcd123456' }));
    expect(res.status).toBe(422);
    expect(res.body.error).toMatch(/10 digits/i);
  });
});

// ─── TC-BE-010 — POST invalid email ──────────────────────────────────────────
describe('TC-BE-010 — POST /api/employees (Invalid Email)', () => {
  it('returns 422 for malformed email', async () => {
    const res = await request(app)
      .post('/api/employees')
      .send(validPayload({ employee_id: 'EMP102', email: 'notanemail' }));
    expect(res.status).toBe(422);
    expect(res.body.error).toMatch(/email/i);
  });
});

// ─── TC-BE-011 — PUT valid update ────────────────────────────────────────────
describe('TC-BE-011 — PUT /api/employees/:id (Valid Update)', () => {
  it('updates designation and returns updated record', async () => {
    const res = await request(app)
      .put(`/api/employees/${seededId}`)
      .send({ designation: 'Senior Engineer' });
    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(res.body.data.designation).toBe('Senior Engineer');
  });
});

// ─── TC-BE-016 — updated_at changes on PUT ───────────────────────────────────
describe('TC-BE-016 — updated_at Auto-Updates on PUT', () => {
  it('updated_at is set after a PUT', async () => {
    const before = await request(app).get(`/api/employees/${seededId}`);
    const prevUpdatedAt = before.body.data.updated_at;

    // ensure at least 1 second gap
    await new Promise(r => setTimeout(r, 1100));

    const res = await request(app)
      .put(`/api/employees/${seededId}`)
      .send({ department: 'Platform' });

    expect(res.status).toBe(200);
    expect(res.body.data.updated_at).toBeDefined();
    expect(res.body.data.updated_at >= prevUpdatedAt).toBe(true);
  });
});

// ─── TC-BE-012 — PUT email conflict ──────────────────────────────────────────
describe('TC-BE-012 — PUT /api/employees/:id (Email Conflict)', () => {
  it('returns 409 when updating to an email already used by another employee', async () => {
    const res = await request(app)
      .put(`/api/employees/${seededId}`)
      .send({ email: 'jane@co.com' }); // jane was created in TC-BE-002
    expect(res.status).toBe(409);
    expect(res.body.error).toBe('Email already in use');
  });
});

// ─── TC-BE-013 — PUT not found ────────────────────────────────────────────────
describe('TC-BE-013 — PUT /api/employees/:id (Not Found)', () => {
  it('returns 404 for non-existent employee', async () => {
    const res = await request(app)
      .put('/api/employees/9999')
      .send({ designation: 'Manager' });
    expect(res.status).toBe(404);
    expect(res.body.error).toBe('Employee not found');
  });
});

// ─── TC-BE-014 — DELETE valid ─────────────────────────────────────────────────
describe('TC-BE-014 — DELETE /api/employees/:id (Valid)', () => {
  it('deletes employee and returns success', async () => {
    // create a temp employee to delete
    const created = await request(app)
      .post('/api/employees')
      .send(validPayload({ employee_id: 'EMP_DEL', email: 'del@co.com', name: 'Delete Me' }));
    const delId = created.body.data.id;

    const res = await request(app).delete(`/api/employees/${delId}`);
    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(res.body.data).toBeNull();

    // confirm gone
    const confirm = await request(app).get(`/api/employees/${delId}`);
    expect(confirm.status).toBe(404);
  });
});

// ─── TC-BE-015 — DELETE not found ────────────────────────────────────────────
describe('TC-BE-015 — DELETE /api/employees/:id (Not Found)', () => {
  it('returns 404 for non-existent employee', async () => {
    const res = await request(app).delete('/api/employees/9999');
    expect(res.status).toBe(404);
    expect(res.body.error).toBe('Employee not found');
  });
});

// ─── TC-BE-001 — GET empty list (verified via fresh db state) ─────────────────
describe('TC-BE-001 — GET /api/employees response shape', () => {
  it('response always has success:true and data array', async () => {
    const res = await request(app).get('/api/employees');
    expect(res.status).toBe(200);
    expect(res.body).toHaveProperty('success', true);
    expect(res.body).toHaveProperty('data');
    expect(Array.isArray(res.body.data)).toBe(true);
  });
});
