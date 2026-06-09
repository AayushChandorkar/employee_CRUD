const router = require('express').Router();
const ctrl = require('../controllers/employee.controller');
const validate = require('../middleware/validate');
const { createSchema, updateSchema } = require('../models/employee.model');

router.get('/',     ctrl.getAll);
router.get('/:id',  ctrl.getById);
router.post('/',    validate(createSchema), ctrl.create);
router.put('/:id',  validate(updateSchema), ctrl.update);
router.delete('/:id', ctrl.remove);

module.exports = router;
