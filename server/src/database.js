import mysql from 'mysql2/promise';
import fs from 'node:fs/promises';

export async function initializeDatabase() {
  const host = process.env.DB_HOST || '127.0.0.1';
  const port = Number(process.env.DB_PORT || 3306);
  const database = process.env.DB_NAME || 'adoption_portal';
  const user = process.env.DB_USER || 'root';
  const password = process.env.DB_PASSWORD || '';

  const connection = await mysql.createConnection({ host, port, user, password });
  try {
    const [schemas] = await connection.query(
      'SELECT SCHEMA_NAME FROM information_schema.SCHEMATA WHERE SCHEMA_NAME = ?',
      [database]
    );
    if (schemas.length === 0) {
      const escapedDatabase = database.replace(/`/g, '``');
      await connection.query(
        'CREATE DATABASE `' + escapedDatabase + '` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci'
      );
    }
  } finally {
    await connection.end();
  }

  const pool = mysql.createPool({
    host,
    port,
    database,
    user,
    password,
    waitForConnections: true,
    connectionLimit: 10
  });

  try {
    const schema = await fs.readFile(
      new URL('../Database/adoption_portal.sql', import.meta.url),
      'utf8'
    );
    const tableStatements = [...schema.matchAll(/CREATE TABLE\s+`([^`]+)`[\s\S]*?;/gi)];
    if (tableStatements.length === 0) {
      throw new Error('No CREATE TABLE statements found in Database/adoption_portal.sql.');
    }

    const createdTables = new Set();
    for (const [statement, tableName] of tableStatements) {
      const [existingTables] = await pool.query(
        'SELECT TABLE_NAME FROM information_schema.TABLES WHERE TABLE_SCHEMA = ? AND TABLE_NAME = ?',
        [database, tableName]
      );

      if (existingTables.length === 0) {
        createdTables.add(tableName);
      }

      await pool.query(statement.replace(/^CREATE TABLE/i, 'CREATE TABLE IF NOT EXISTS'));
    }

    const alterStatements = [...schema.matchAll(/ALTER TABLE\s+`([^`]+)`[\s\S]*?;/gi)];
    for (const [statement, tableName] of alterStatements) {
      if (createdTables.has(tableName)) {
        await pool.query(statement);
      }
    }

    const insertStatements = [...schema.matchAll(/INSERT INTO\s+`([^`]+)`[\s\S]*?;/gi)];
    if (insertStatements.length > 0) {
      const connection = await pool.getConnection();
      try {
        const emptyTables = new Set();
        for (const [, tableName] of insertStatements) {
          if (emptyTables.has(tableName)) {
            continue;
          }

          const [rows] = await connection.query(
            'SELECT COUNT(*) AS rowCount FROM `' + tableName.replace(/`/g, '``') + '`'
          );
          if (rows[0].rowCount === 0) {
            emptyTables.add(tableName);
          }
        }

        if (emptyTables.size > 0) {
          await connection.query('SET FOREIGN_KEY_CHECKS = 0');
          try {
            for (const [statement, tableName] of insertStatements) {
              if (emptyTables.has(tableName)) {
                await connection.query(statement);
              }
            }
          } finally {
            await connection.query('SET FOREIGN_KEY_CHECKS = 1');
          }
        }
      } finally {
        connection.release();
      }
    }

    return pool;
  } catch (error) {
    await pool.end();
    throw error;
  }
}
