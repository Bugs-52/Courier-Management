# Simply Deliver Courier Management System

## Description
A web-based courier management system designed to facilitate the tracking and management of parcels. This application allows users to book parcels, track their status, and manage user accounts through an intuitive interface.

## Features
- User authentication (login/register)
- Parcel booking and tracking
- Admin dashboard for managing users and parcels
- Role-based access for different user types (admin, customer, floor manager)
- Reporting features for parcel statistics

## Installation
1. **Requirements**: 
   - XAMPP or WAMP server installed on your machine.
   - PHP version 7.2 or higher.
   - MySQL database.

2. **Database Setup**:
   - Import the `setup_database.sql` file into your MySQL database to create the necessary tables.

3. **Configuration**:
   - Update the database connection settings in `backend/db_connect.php` to match your local database credentials.

## Usage
- Access the application through your web browser at `http://localhost/Simply_Deliver_Courier_Management_System`.
- Use the login page to authenticate as a user or admin.
- Follow the on-screen instructions to book parcels or manage user accounts.

## File Structure
```
.
├── assets/                  # Contains CSS, JS, and image files
├── backend/                 # PHP scripts for backend logic
├── includes/                # Includes for session management and other utilities
├── layouts/                 # Layout files for consistent page structure
├── pages/                   # Frontend pages for user interaction
├── tests/                   # PHPUnit tests for backend functionality
├── composer.json            # Composer dependencies
├── setup_database.sql       # SQL script for database setup
└── README.md                # Project documentation
```

## Testing
- PHPUnit tests are available in the `tests/` directory. Run the tests using the command:
  ```bash
  ./vendor/bin/phpunit tests/
  ```

