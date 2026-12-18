# Flutter Supabase CRUD App

A Flutter CRUD application that uses Supabase REST API for database operations and BLoC for state management.

## Features
- Create new posts
- Fetch posts from Supabase database
- Update existing posts
- Delete posts
- Manage application states using BLoC

## Tech Stack
- Flutter
- Dart
- BLoC State Management
- Supabase REST API
- HTTP
- JSON
- PostgreSQL

## Project Architecture

The project follows a layered architecture with separate files for:

- **Models:** Handles JSON serialization and data models.
- **Services:** Manages API requests to Supabase.
- **Repository:** Connects the service layer with BLoC.
- **BLoC:** Manages events and application states.
- **UI:** Displays data and handles user interactions.

## Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/isAtharv18/Supabase-CRUD-Flutter-App.git
```

### 2. Navigate to the project
```bash
cd post_fetch_data
```

### 3. Install dependencies
```bash
flutter pub get
```

### 4. Configure Environment Variables

Create a `.env` file in the root directory of your project:

```env
SUPABASE_URL=YOUR_SUPABASE_URL
SUPABASE_KEY=YOUR_SUPABASE_PUBLISHABLE_KEY
```

Add your actual Supabase project URL and publishable key.

**Important:** Never upload your `.env` file or secret/service-role keys to GitHub.

### 5. Run the application
```bash
flutter run
```

## Developer

**Atharv Chavan**

- GitHub: https://github.com/isAtharv18
- LinkedIn: https://www.linkedin.com/in/atharv-chavan18/
