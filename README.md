# Local Service Booking App

A full-stack local service booking platform with a dedicated backend API and a Flutter frontend app.

The repository includes:
- `backend/` — Node.js + Express backend with Prisma and PostgreSQL
- `frontend/` — Flutter web frontend for customers and service providers
- `SETUP_GUIDE.md` — detailed installation and local configuration instructions
- `QUICKSTART.md` — a fast startup guide

> Note: The repository root also contains a default starter Flutter project scaffold. The main app implementation is located inside `frontend/`.

## Features

### Backend
- REST API built with Express.js
- PostgreSQL database access through Prisma ORM
- JWT authentication and role-based access control
- Service management for providers
- Booking handling for customers and providers
- Health check endpoint at `/api/health`

### Frontend
- Flutter web application
- Customer and provider role flows
- Service browsing, booking, and booking history views
- Provider service creation and booking management
- Persistent session support using local storage

## Repository Structure

```
/test
├── backend/                # Node.js backend API
│   ├── db.js
│   ├── server.js
│   ├── routes/
│   ├── middleware/
│   ├── generated/prisma/
│   └── package.json
├── frontend/               # Flutter frontend application
│   ├── lib/
│   ├── pubspec.yaml
│   └── README.md
├── SETUP_GUIDE.md          # Full setup instructions
├── QUICKSTART.md           # Quick start instructions
├── PROJECT_OVERVIEW.md     # Project summary
└── README.md               # This file
```

## Tech Stack

- Backend: Node.js, Express, Prisma, PostgreSQL, JWT
- Frontend: Flutter, Provider, HTTP, shared_preferences
- Database: PostgreSQL (local or hosted)

## Getting Started

### 1. Start the Backend

```bash
cd backend
npm install
```

Create a `.env` file in `backend/` with at least one of the following:

```env
DATABASE_URL=postgresql://postgres:password@localhost:5432/local_service_db
JWT_SECRET=supersecretkey
PORT=5000
```

If you prefer separate values, include:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=local_service_db
DB_USER=postgres
DB_PASSWORD=your_password
JWT_SECRET=supersecretkey
PORT=5000
```

Start the backend:

```bash
npm start
```

The API should be available at `http://localhost:5000`.

### 2. Start the Frontend

```bash
cd frontend
flutter pub get
flutter run -d chrome
```

The Flutter app will launch in Chrome and communicate with the backend API.

## API Endpoints

### Auth
- `POST /api/auth/register` — register a new customer or provider
- `POST /api/auth/login` — authenticate and receive a JWT token

### Services
- `GET /api/services` — list all services
- `GET /api/services/:id` — get details for a service
- `POST /api/services` — create a service (provider only)
- `DELETE /api/services/:id` — delete a service (provider only)

### Bookings
- `POST /api/bookings` — create a new booking (customer only)
- `GET /api/bookings/my` — list customer bookings
- `GET /api/bookings/provider` — list provider bookings
- `PATCH /api/bookings/:id/status` — update booking status

## Notes

- The backend uses Prisma and requires a valid PostgreSQL connection.
- The frontend uses `http`, `provider`, and `shared_preferences`.
- Additional setup details are available in `backend/README.md`, `frontend/README.md`, and `SETUP_GUIDE.md`.

## Useful Commands

```bash
# Backend
cd backend
npm install
npm start

# Frontend
cd frontend
flutter pub get
flutter run -d chrome
```

## Learn More
- See `backend/README.md` for backend-specific instructions
- See `frontend/README.md` for frontend-specific instructions
- See `SETUP_GUIDE.md` for a full development environment walkthrough
