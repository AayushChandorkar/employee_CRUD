const service = require('../services/employee.service');

const getAll = (req, res, next) => {
  try {
    const data = service.getAll();
    res.json({ success: true, data });
  } catch (err) { next(err); }
};

const getById = (req, res, next) => {
  try {
    const data = service.getById(Number(req.params.id));
    res.json({ success: true, data });
  } catch (err) { next(err); }
};

const create = (req, res, next) => {
  try {
    const data = service.create(req.body);
    res.status(201).json({ success: true, data });
  } catch (err) { next(err); }
};

const update = (req, res, next) => {
  try {
    const data = service.update(Number(req.params.id), req.body);
    res.json({ success: true, data });
  } catch (err) { next(err); }
};

const remove = (req, res, next) => {
  try {
    service.remove(Number(req.params.id));
    res.json({ success: true, data: null });
  } catch (err) { next(err); }
};

module.exports = { getAll, getById, create, update, remove };
