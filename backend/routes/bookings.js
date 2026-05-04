const express = require('express');
const { prisma } = require('../db');
const auth = require('../middleware/auth');

const router = express.Router();

// POST create booking (protected, customer only)
router.post('/', auth, async (req, res) => {
  try {
    const { service_id, booking_date } = req.body;
    const customer_id = req.user.id;

    if (!service_id || !booking_date) {
      return res.status(400).json({ error: 'Missing required fields' });
    }

    const user = await prisma.user.findUnique({
      where: { id: customer_id },
    });

    if (!user || user.role !== 'customer') {
      return res.status(403).json({ error: 'Only customers can create bookings' });
    }

    const service = await prisma.service.findUnique({
      where: { id: Number(service_id) },
    });

    if (!service) {
      return res.status(404).json({ error: 'Service not found' });
    }

    const booking = await prisma.booking.create({
      data: {
        customer_id,
        service_id: Number(service_id),
        booking_date: new Date(booking_date),
      },
    });

    res.status(201).json(booking);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Failed to create booking' });
  }
});

// GET my bookings (protected, customer)
router.get('/my', auth, async (req, res) => {
  try {
    const customer_id = req.user.id;

    const bookings = await prisma.booking.findMany({
      where: { customer_id },
      orderBy: { booking_date: 'desc' },
      include: { service: { select: { title: true } } },
    });

    res.json(
      bookings.map((booking) => ({
        id: booking.id,
        status: booking.status,
        booking_date: booking.booking_date,
        title: booking.service?.title || '',
      }))
    );
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Failed to fetch bookings' });
  }
});

// GET provider bookings (protected, provider only)
router.get('/provider', auth, async (req, res) => {
  try {
    const provider_id = req.user.id;

    const bookings = await prisma.booking.findMany({
      where: {
        service: { provider_id },
      },
      orderBy: { booking_date: 'desc' },
      include: {
        service: { select: { title: true } },
        customer: { select: { name: true } },
      },
    });

    res.json(
      bookings.map((booking) => ({
        id: booking.id,
        status: booking.status,
        booking_date: booking.booking_date,
        title: booking.service?.title || '',
        customer_name: booking.customer?.name || '',
      }))
    );
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Failed to fetch provider bookings' });
  }
});

// PATCH update booking status (protected, provider only)
router.patch('/:id/status', auth, async (req, res) => {
  try {
    const { status } = req.body;
    const booking_id = Number(req.params.id);
    const provider_id = req.user.id;

    if (!status) {
      return res.status(400).json({ error: 'Status is required' });
    }

    const booking = await prisma.booking.findUnique({
      where: { id: booking_id },
      include: { service: true },
    });

    if (!booking || booking.service.provider_id !== provider_id) {
      return res.status(403).json({ error: 'Booking not found or unauthorized' });
    }

    await prisma.booking.update({
      where: { id: booking_id },
      data: { status },
    });

    res.json({ message: 'Booking status updated', status });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Failed to update booking status' });
  }
});

module.exports = router;
