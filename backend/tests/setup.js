const fs = require('fs');
const path = require('path');

// Use isolated test DB
process.env.DB_PATH = './data/test.db';
process.env.LOG_LEVEL = 'silent';

// Silence winston during tests
const winston = require('winston');
winston.configure({ transports: [] });

afterAll(() => {
  const dbPath = path.resolve('./data/test.db');
  if (fs.existsSync(dbPath)) fs.unlinkSync(dbPath);
});
