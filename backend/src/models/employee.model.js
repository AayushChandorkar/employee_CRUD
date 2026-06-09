const { z } = require('zod');

const createSchema = z.object({
  name:        z.string().min(1, 'Name is required').max(100),
  employee_id: z.string().min(1, 'Employee ID is required').max(50),
  phone:       z.string().regex(/^\d{10}$/, 'Phone must be exactly 10 digits'),
  email:       z.string().email('Invalid email address'),
  designation: z.string().min(1, 'Designation is required').max(100),
  department:  z.string().min(1, 'Department is required').max(100),
});

const updateSchema = z.object({
  name:        z.string().min(1).max(100).optional(),
  phone:       z.string().regex(/^\d{10}$/, 'Phone must be exactly 10 digits').optional(),
  email:       z.string().email('Invalid email address').optional(),
  designation: z.string().min(1).max(100).optional(),
  department:  z.string().min(1).max(100).optional(),
}).refine((data) => Object.keys(data).length > 0, {
  message: 'At least one field is required',
});

module.exports = { createSchema, updateSchema };
