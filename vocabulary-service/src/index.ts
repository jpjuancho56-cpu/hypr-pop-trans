import express from 'express';

import expressionsRoutes from './routes/expressions.routes.js';

import { initializedDatabase } from './db/init.js';

import apiRoutes from './routes/index.routes.js';

initializedDatabase();

const app = express();

app.use(express.json());

app.use('/api', apiRoutes);

app.listen(3000, () => {
  console.log('Server listening on port 3000');
});
