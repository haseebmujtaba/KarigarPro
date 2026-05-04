# Local Service Booking App - Complete Setup Guide

A full-stack two-sided marketplace application for local services. Customers can browse and book services, while service providers can list and manage their services.

## Tech Stack

- **Frontend**: Flutter (runs on Chrome)
- **Backend**: Node.js + Express.js
- **Database**: MySQL

## Prerequisites

1. **Node.js** - Download from [nodejs.org](https://nodejs.org/)
2. **Flutter** - Download from [flutter.dev](https://flutter.dev/docs/get-started/install)
3. **MySQL** - Download from [mysql.com](https://dev.mysql.com/downloads/mysql/) or use a MySQL service
4. **Git** (optional)

## Project Structure

```
test/
├── backend/               # Node.js Express server
│   ├── server.js
│   ├── package.json
│   ├── .env              # Configuration file
│   ├── db.js             # Database connection
│   ├── middleware/
│   │   └── auth.js       # JWT authentication middleware
│   └── routes/
│       ├── auth.js       # Authentication endpoints
│       ├── services.js   # Service management endpoints
│       └── bookings.js   # Booking management endpoints
└── frontend/             # Flutter app
    ├── pubspec.yaml
    ├── lib/
    │   ├── main.dart
    │   ├── models/       # Data models
    │   ├── providers/    # State management
    │   ├── services/     # API communication
    │   ├── screens/      # UI screens
    │   └── widgets/      # Reusable components
```

## Step 1: Set Up MySQL Database

### Option A: Using MySQL Command Line

1. Start MySQL service on your system
2. Open MySQL command line or terminal:
   ```bash
   mysql -u root -p
   ```
   (Enter your MySQL password when prompted)

3. Create the database and tables:
   ```sql
   CREATE DATABASE local_service_db;
   USE local_service_db;

   CREATE TABLE users (
     id INT AUTO_INCREMENT PRIMARY KEY,
     name VARCHAR(100),
     email VARCHAR(100) UNIQUE,
     password VARCHAR(255),
     role ENUM('customer', 'provider'),
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );

   CREATE TABLE services (
     id INT AUTO_INCREMENT PRIMARY KEY,
     provider_id INT,
     title VARCHAR(100),
     description TEXT,
     price DECIMAL(10,2),
     category VARCHAR(50),
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
     FOREIGN KEY (provider_id) REFERENCES users(id)
   );

   CREATE TABLE bookings (
     id INT AUTO_INCREMENT PRIMARY KEY,
     customer_id INT,
     service_id INT,
     status ENUM('pending', 'accepted', 'completed', 'cancelled') DEFAULT 'pending',
     booking_date DATE,
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
     FOREIGN KEY (customer_id) REFERENCES users(id),
     FOREIGN KEY (service_id) REFERENCES services(id)
   );

   EXIT;
   ```

### Option B: Using MySQL GUI (MySQL Workbench)
1. Open MySQL Workbench
2. Create new connection with default settings
3. Execute the SQL script above in a new query tab

## Step 2: Set Up Backend (Node.js)

1. Navigate to the backend folder:
   ```bash
   cd backend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Update `.env` file with your MySQL credentials:
   ```
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=your_mysql_password
   DB_NAME=local_service_db
   JWT_SECRET=supersecretkey
   PORT=5000
   ```

4. Start the backend server:
   ```bash
   npm start
   ```

   You should see:
   ```
   Server running on port 5000
   ```

   Keep this terminal open while testing the app.

## Step 3: Set Up Frontend (Flutter)

1. In a new terminal, navigate to the frontend folder:
   ```bash
   cd frontend
   ```

2. Get Flutter dependencies:
   ```bash
   flutter pub get
   ```

3. Ensure you have Chrome installed (required for Flutter web)

4. Run the Flutter app on Chrome:
   ```bash
   flutter run -d chrome
   ```

   The app will automatically open in your default browser at `http://localhost:port`

## Running the Complete App

You need 3 terminal windows:

### Terminal 1: MySQL
- Ensure MySQL service is running
- Most systems: MySQL runs automatically as a service
- Check: `mysql -u root -p` should connect

### Terminal 2: Backend
```bash
cd backend
npm start
```
Expected output: `Server running on port 5000`

### Terminal 3: Frontend
```bash
cd frontend
flutter run -d chrome
```
Expected output: Chrome opens with the app running

## Testing the App

### 1. Register as Customer
1. Click "I need a service" on role selection screen
2. Click "Sign up" on login screen
3. Fill in: Name, Email, Password
4. Click "Sign Up"

### 2. Register as Provider
1. Click "I provide services" on role selection screen
2. Click "Sign up" on login screen
3. Fill in: Name, Email, Password
4. Click "Sign Up"

### 3. Create Services (Provider)
1. Log in as provider
2. Click the "+" button to add a service
3. Fill in: Title, Description, Price, Category
4. Click "Create Service"

### 4. Browse Services (Customer)
1. Log in as customer
2. Browse services on home screen
3. Filter by category
4. Click on a service to view details

### 5. Book a Service (Customer)
1. Select a service
2. Click date picker and select a booking date
3. Click "Book Now"
4. You'll see a success message

### 6. Manage Bookings (Provider)
1. Log in as provider
2. Click "Bookings" tab
3. Accept or reject pending bookings
4. Mark accepted bookings as completed

## Troubleshooting

### Backend won't start
- Check if port 5000 is in use: `lsof -i :5000` (Mac/Linux) or `netstat -ano | findstr :5000` (Windows)
- Check MySQL connection in `.env`
- Ensure `npm install` completed successfully

### Frontend won't build
- Run `flutter clean` then `flutter pub get`
- Ensure Chrome is installed
- Check no other Flutter instances are running

### Database connection errors
- Verify MySQL is running
- Check `.env` credentials match your MySQL setup
- Ensure database `local_service_db` exists
- Verify all tables are created

### Can't connect frontend to backend
- Backend must be running on port 5000
- Check firewall isn't blocking localhost:5000
- Verify `.env` has correct `PORT=5000`

### Port already in use
Backend: Change `PORT` in `.env` and update frontend base URL
Frontend: Usually Flutter handles Chrome port automatically

## API Endpoints Reference

### Auth
- `POST /api/auth/register` - Create new account
- `POST /api/auth/login` - Log in

### Services
- `GET /api/services` - Get all services
- `GET /api/services/:id` - Get service details
- `POST /api/services` - Create service (provider only)
- `DELETE /api/services/:id` - Delete service (provider only)

### Bookings
- `POST /api/bookings` - Create booking (customer only)
- `GET /api/bookings/my` - Get customer's bookings
- `GET /api/bookings/provider` - Get provider's bookings
- `PATCH /api/bookings/:id/status` - Update booking status

## App Features

### Customer Features
- ✅ Register and login
- ✅ Browse all available services
- ✅ Filter services by category
- ✅ View service details (title, description, price, provider)
- ✅ Book services with selected date
- ✅ View booking history and status
- ✅ Logout

### Provider Features
- ✅ Register and login
- ✅ Create and list services
- ✅ Delete services
- ✅ View all bookings for their services
- ✅ Accept or reject bookings
- ✅ Mark bookings as completed
- ✅ Logout

### UI/UX
- ✅ Material Design 3
- ✅ Primary color: #1D9E75 (Teal Green)
- ✅ Rounded cards with shadows
- ✅ Loading spinners for async operations
- ✅ Success/error snackbars
- ✅ Responsive design

## Security Notes

⚠️ **For Development Only**

This is a development setup. For production:
- Use environment variables from a secure service
- Never commit `.env` to version control
- Use HTTPS
- Implement rate limiting
- Add input validation on both frontend and backend
- Use secure password hashing (already implemented with bcryptjs)
- Implement role-based access control more strictly
- Add CORS restrictions

## Default Test Credentials

You'll need to create your own credentials by registering through the app. No default test accounts exist in the database.

## Performance Tips

1. Use SQLite or PostgreSQL for better performance
2. Add database indexing for frequently queried columns
3. Implement caching for service listings
4. Add pagination to service lists
5. Optimize image uploads if adding images

## Next Steps to Enhance

1. Add image uploads for services
2. Add user profiles and ratings
3. Implement real-time messaging
4. Add payment integration
5. Add email notifications
6. Add service reviews and ratings
7. Implement advanced search and filtering
8. Add location-based services

## Support

For issues or questions:
1. Check the Troubleshooting section above
2. Verify all prerequisites are installed
3. Check console for error messages
4. Ensure all three services (MySQL, Backend, Frontend) are running

---

**Created**: April 2026
**Stack**: Flutter + Node.js + Express + MySQL
**Status**: Fully Functional
