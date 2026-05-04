# Local Service Booking - Flutter Frontend

Flutter app for the Local Service Booking platform, running on Chrome.

## Setup

1. Get dependencies:
   ```bash
   flutter pub get
   ```

2. Run on Chrome:
   ```bash
   flutter run -d chrome
   ```

## Screens

### Customer Screens
- Role Selection - Choose customer or provider
- Login/Signup - Authentication
- Home Screen - Browse services
- Service Detail - View service and book
- My Bookings - View booking history

### Provider Screens
- Login/Signup - Authentication
- Dashboard - Manage services
- Add Service - Create new service
- Provider Bookings - View and manage bookings

## Architecture

- **Models** - Data classes
- **Services** - API communication
- **Providers** - State management (Provider package)
- **Screens** - UI pages
- **Widgets** - Reusable components

## API Base URL

`http://localhost:5000`

## Configuration

All API calls are in `lib/services/api_service.dart`. Token storage uses `shared_preferences`.

## Dependencies

- http - HTTP requests
- provider - State management
- shared_preferences - Local storage
