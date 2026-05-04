const { PrismaClient } = require('../generated/prisma');

const prisma = new PrismaClient();

const initializeDb = async () => {
  if (!process.env.DATABASE_URL && !process.env.DB_HOST) {
    throw new Error('DATABASE_URL or DB_HOST must be defined in environment');
  }

  await prisma.$connect();
};

module.exports = {
  prisma,
  initializeDb,
};

