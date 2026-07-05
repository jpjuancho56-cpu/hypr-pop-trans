import { Router } from 'express';
import { registerWord } from '../services/words.service.js';

const router: Router = Router();

router.post('/', async (req, res) => {
  console.log('Received word:');
  console.dir(req.body, { depth: null });

  const { word, translation } = req.body;

  try {
    const result = await registerWord(word, translation);

    if (!result.saved) {
      return res
        .status(400)
        .json({ success: false, message: result.error || 'No se pudo guardar' });
    }

    res.status(201).json({
      success: true,
      data: result.data,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: 'Internal Server Error' });
  }
});

export default router;
