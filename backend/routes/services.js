const express = require('express');
const { prisma } = require('../db');
const auth = require('../middleware/auth');

const router = express.Router();

// GET all services with provider name
router.get('/', async (req, res) => {
  try {
    const services = await prisma.service.findMany({
      orderBy: { created_at: 'desc' },
      include: { provider: { select: { name: true } } },
    });

    res.json(
      services.map((service) => ({
        ...service,
        provider_name: service.provider.name,
      }))
    );
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Failed to fetch services' });
  }
});

// GET my services (protected, provider only)
router.get('/my', auth, async (req, res) => {
  try {
    const provider_id = req.user.id;

    const user = await prisma.user.findUnique({
      where: { id: provider_id },
    });

    if (!user || user.role !== 'provider') {
      return res.status(403).json({ error: 'Only providers can access their services' });
    }

    const services = await prisma.service.findMany({
      where: { provider_id },
      orderBy: { created_at: 'desc' },
    });

    res.json(services);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Failed to fetch services' });
  }
});

// GET single service
router.get('/:id', async (req, res) => {
  try {
    const service = await prisma.service.findUnique({
      where: { id: Number(req.params.id) },
      include: { provider: { select: { name: true } } },
    });

    if (!service) {
      return res.status(404).json({ error: 'Service not found' });
    }

    res.json({
      ...service,
      provider_name: service.provider.name,
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Failed to fetch service' });
  }
});

// POST create service (protected, provider only)
router.post('/', auth, async (req, res) => {
  try {
    const { title, description, price, category } = req.body;
    const provider_id = req.user.id;

    const user = await prisma.user.findUnique({
      where: { id: provider_id },
    });

    if (!user || user.role !== 'provider') {
      return res.status(403).json({ error: 'Only providers can create services' });
    }

    if (!title || !description || !price || !category) {
      return res.status(400).json({ error: 'Missing required fields' });
    }

    const service = await prisma.service.create({
      data: {
        provider_id,
        title,
        description,
        price: Number(price),
        category,
      },
    });

    res.status(201).json(service);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Failed to create service' });
  }
});

// DELETE service (protected, provider only)
router.delete('/:id', auth, async (req, res) => {
  try {
    const provider_id = req.user.id;
    const service_id = Number(req.params.id);

    const service = await prisma.service.findUnique({
      where: { id: service_id },
    });

    if (!service || service.provider_id !== provider_id) {
      return res.status(403).json({ error: 'Service not found or unauthorized' });
    }

    await prisma.service.delete({
      where: { id: service_id },
    });

    res.json({ message: 'Service deleted' });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Failed to delete service' });
  }
});

module.exports = router;

