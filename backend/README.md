# Local Service Booking - Backend API

Node.js + Express.js backend for the Local Service Booking app.

## Setup

1. Install dependencies:
   ```bash
   npm install
   ```

2. Configure `.env`:
   ```bash
   DATABASE_URL=postgres://username:password@localhost:5432/local_service_db
   JWT_SECRET=supersecretkey
   PORT=5000
   ```

   Or, if you prefer separate connection values:
   ```bash
   DB_HOST=localhost
   DB_PORT=5432
   DB_NAME=local_service_db
   DB_USER=your_user
   DB_PASSWORD=your_password
   JWT_SECRET=supersecretkey
   PORT=5000
   ```

3. Start server:
   ```bash
   npm start
   ```

## API Routes

### Auth (`/api/auth`)
- `POST /register` - Register new user
- `POST /login` - Login user

### Services (`/api/services`)
- `GET /` - Get all services
- `GET /:id` - Get service details
- `POST /` - Create service (provider only)
- `DELETE /:id` - Delete service (provider only)

### Bookings (`/api/bookings`)
- `POST /` - Create booking (customer only)
- `GET /my` - Get customer bookings
- `GET /provider` - Get provider bookings
- `PATCH /:id/status` - Update booking status

## Database

Uses PostgreSQL with 3 tables: `users`, `services`, `bookings`.

The backend now uses Prisma ORM for database access.

For local development, the PostgreSQL data directory is `backend/pgdata`.
You can start the database manually with:

```powershell
& 'C:\Program Files\PostgreSQL\18\bin\pg_ctl.exe' -D 'C:\Users\HP\test\backend\pgdata' -l 'C:\Users\HP\test\backend\postgres.log' start
```

### Prisma setup

When you change the schema, run:

```powershell
cd backend
npm run prisma:generate
npm run prisma:push
```

### Supabase deployment

For deployment on Supabase, configure the `DATABASE_URL` in `backend/.env` to your Supabase Postgres connection string.

Example:

```env
DATABASE_URL=postgresql://postgres:password@db.supabase.co:5432/postgres
```

Then deploy the backend with the same Prisma schema and the Supabase database URL.

## Security

- JWT token authentication
- Password hashing with bcryptjs
- CORS enabled for local development
