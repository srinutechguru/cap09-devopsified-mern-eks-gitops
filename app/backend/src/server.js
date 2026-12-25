const express = require('express');
const cors = require('cors');
const mongoose = require('mongoose');
const client = require('prom-client');
const Task = require('./models/Task');

const app = express();
const PORT = process.env.PORT || 5000;
const MONGO_URI = process.env.MONGO_URI || 'mongodb://mongodb:27017/merndb';
const APP_ENV = process.env.APP_ENV || 'dev';
const APP_VERSION = process.env.APP_VERSION || 'v1.0.0';

app.use(cors());
app.use(express.json());

// Prometheus Metrics
client.collectDefaultMetrics();
const httpRequests = new client.Counter({
  name: 'srinutechguru_cap09_http_requests_total',
  help: 'Total HTTP requests served by cap09 MERN backend',
  labelNames: ['method', 'route', 'env']
});

app.use((req, _res, next) => {
  httpRequests.inc({ method: req.method, route: req.path, env: APP_ENV });
  next();
});

app.get('/health', (_req, res) => {
  const dbReady = mongoose.connection.readyState === 1;
  res.status(dbReady ? 200 : 503).json({
    service: 'cap09-mern-backend',
    environment: APP_ENV,
    version: APP_VERSION,
    mongoConnected: dbReady
  });
});

app.get('/metrics', async (_req, res) => {
  res.set('Content-Type', client.register.contentType);
  res.end(await client.register.metrics());
});

app.get('/api/tasks', async (_req, res) => {
  const tasks = await Task.find().sort({ createdAt: -1 });
  res.json(tasks);
});

app.post('/api/tasks', async (req, res) => {
  try {
    const task = await Task.create({ title: req.body.title, status: req.body.status || 'todo' });
    res.status(201).json(task);
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

if (require.main === module) {
  mongoose.connect(MONGO_URI)
    .then(() => {
      console.log(`[OK] Connected to MongoDB at ${MONGO_URI}`);
      app.listen(PORT, () => console.log(`[OK] cap09-mern-backend listening on :${PORT} (${APP_ENV})`));
    })
    .catch((err) => {
      console.error('[ERROR] MongoDB connection failed:', err.message);
      process.exit(1);
    });
}

module.exports = app;
