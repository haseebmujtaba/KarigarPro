# Quick Start - 5 Minutes Setup

## 1️⃣ Setup MySQL Database (1 minute)

Open MySQL and paste this:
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
```

## 2️⃣ Start Backend (1 minute)

```bash
cd backend
npm install
npm start
```

Wait for: `Server running on port 5000` ✅

## 3️⃣ Start Frontend (1 minute)

Open new terminal:
```bash
cd frontend
flutter pub get
flutter run -d chrome
```

## Done! 🎉

The app will open in Chrome at `http://localhost:XXXX`

### Test It:
1. Sign up as Customer → Browse services
2. Sign up as Provider → Create services
3. As Customer → Book a service
4. As Provider → Accept bookings

## If Something Goes Wrong:

**Backend won't start?**
- Check `backend/.env` has correct MySQL credentials
- Ensure MySQL is running
- Try: `npm install` again

**Frontend won't load?**
- Try: `flutter clean` then `flutter pub get`
- Ensure backend is running on port 5000

**Can't connect database?**
- Open MySQL and run the SQL script above
- Verify credentials in `backend/.env`

---

See `SETUP_GUIDE.md` for detailed documentation.
