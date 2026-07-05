import { createWord } from '../repositories/words.repository.js';

export async function registerWord(word: string, translation: string) {
  if (!word) {
    return { saved: false, error: 'La palabra es requerida' };
  }

  // 2. Llamada al repositorio
  const savedWord = await createWord(word, translation);

  if (!savedWord) {
    return { saved: false };
  }

  return { saved: true, data: savedWord };
}
