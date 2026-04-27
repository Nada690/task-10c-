# Task10 - ASP.NET Core Identity with RBAC

This project implements ASP.NET Core Identity with Role-Based Access Control (RBAC).

## Features

- **Identity System**: Complete user authentication and authorization
- **Role-Based Access Control**: Three roles (Admin, Moderator, User)
- **Registration Workflows**:
  - Standard user registration (assigns "User" role by default)
  - Admin-only registration (can assign Admin/Moderator roles)

## Project Structure

```
Task10/
├── Controllers/
│   ├── AccountController.cs    # Login, Logout, Register (Standard & Admin)
│   ├── AdminController.cs      # Admin-only role management
│   └── InstructorController.cs # Protected with [Authorize]
├── Models/
│   └── ApplicationUser.cs      # Custom Identity user model
├── ViewModels/                 # Form models
├── Views/                      # Razor views
└── Data/
    └── ApplicationDbContext.cs # Database context
```

## Endpoints

| Endpoint | Authorization | Description |
|----------|---------------|-------------|
| `/Account/Register` | Public | Standard user registration |
| `/Account/AdminRegister` | Admin only | Register with role selection |
| `/Account/Login` | Public | User login |
| `/Instructor/Index` | Authenticated | Instructor page |
| `/Admin/Index` | Admin only | Admin dashboard |
| `/Admin/AddRole` | Admin only | Create new roles |
| `/Admin/UserList` | Admin only | View all users |

## Roles

- **Admin**: Full access to all features including role management
- **Moderator**: Intermediate access level
- **User**: Standard user access

## Running the Application

```bash
dotnet run
```

The application will be available at:
- HTTPS: https://localhost:7001
- HTTP: http://localhost:5001

## Database

SQLite is used for development. Roles are auto-seeded on startup.
