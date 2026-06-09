const repo = require('../repositories/employee.repository');
const AppError = require('../utils/AppError');

const getAll = () => repo.findAll();

const getById = (id) => {
  const employee = repo.findById(id);
  if (!employee) throw new AppError('Employee not found', 404);
  return employee;
};

const create = (data) => {
  if (repo.findByEmployeeId(data.employee_id)) {
    throw new AppError('Employee ID already exists', 409);
  }
  if (repo.findByEmail(data.email)) {
    throw new AppError('Email already in use', 409);
  }
  return repo.create(data);
};

const update = (id, data) => {
  const existing = repo.findById(id);
  if (!existing) throw new AppError('Employee not found', 404);

  if (data.email && repo.findByEmail(data.email, id)) {
    throw new AppError('Email already in use', 409);
  }
  return repo.update(id, data);
};

const remove = (id) => {
  const existing = repo.findById(id);
  if (!existing) throw new AppError('Employee not found', 404);
  repo.remove(id);
};

module.exports = { getAll, getById, create, update, remove };
