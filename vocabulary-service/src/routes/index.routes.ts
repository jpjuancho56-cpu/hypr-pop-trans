import { Router } from 'express';
import expressionRoutes from './expressions.routes.js';
import wordRoutes from './words.routes.js';

const router: Router = Router();

router.use('/expressions', expressionRoutes);
router.use('/words', wordRoutes);

export default router;
