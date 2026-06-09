const express = require('express');
const cors = require('cors');
const employeeRoutes = require('./routes/employee.routes');
const errorHandler = require('./middleware/errorHandler');

const app = express();

app.use(cors({ origin: '*' }));
app.use(express.json());

app.get('/health', (_, res) => res.json({ status: 'ok' }));
app.use('/api/employees', employeeRoutes);

app.use((req, res) =>
  res.status(404).json({ success: false, error: `Route ${req.path} not found` })
);
app.use(errorHandler);

module.exports = app;
