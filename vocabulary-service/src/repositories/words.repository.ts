import db from '../db/sqlite.js';

export function createWord(word: string, translation: string) {
  return db
    .prepare(
      `
      INSERT INTO words (
        word,
        translation
      )
      VALUES (?, ?)
      `,
    )
    .run(word, translation);
}
