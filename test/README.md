# TaskFlow API

A production-quality Flutter application that demonstrates professional app architecture, REST API integration, and modern UI design. The app fetches user data from a public API, displays it, and allows for searching and viewing detailed user profiles.

## Project Overview

TaskFlow API is built to showcase best practices in Flutter development for a real-world application. It serves as a strong example of how to structure a scalable and maintainable project, handle asynchronous operations gracefully, and create a beautiful, responsive user interface that supports both light and dark modes.

## Features

- **Splash Screen**: A simple, elegant entry point to the application.
- **REST API Integration**: Fetches user data from the JSONPlaceholder API.
- **Strongly-Typed Models**: Parses JSON into robust Dart model classes, avoiding `dynamic` types.
- **MVVM Architecture**: Separates UI from business logic using the Provider package for state management.
- **State Management**:
  - **Loading State**: Displays a loading spinner while fetching data.
  - **Empty State**: Informs the user when a search yields no results.
  - **Error Handling**: Catches and displays various errors (No Internet, Timeout, Server Errors) with a retry option.
- **User List & Search**: Displays a list of users and allows real-time searching by name, username, or email.
- **User Details**: A dedicated screen showing comprehensive details for a selected user.
- **Modern UI/UX**:
  - Material 3 design principles.
  - Professional typography with Google Fonts.
  - Beautifully designed cards with rounded corners and shadows.
  - Generated user avatars for a polished look.
- **Responsive Design**: The UI adapts to different screen sizes.
- **Dark Mode Support**: A complete and consistent dark theme.

## Architecture

The project follows a clean, scalable architecture inspired by **MVVM (Model-View-ViewModel)**.

- **Model**: Represents the data structure (e.g., `User`, `Address`). Located in `lib/models/`.
- **View**: The UI part of the application (e.g., `HomeScreen`, `UserDetailsScreen`). Located in `lib/screens/`. The Views are composed of reusable `Widgets` from `lib/widgets/`.
- **ViewModel**: Manages the state for the View and handles business logic (e.g., `HomeViewModel`). It interacts with the `Service` layer to fetch data. Located alongside its corresponding View (e.g., `lib/screens/home/`).
- **Service**: Responsible for communicating with external resources, like the REST API (e.g., `UserService`). Located in `lib/services/`.

This separation of concerns makes the code easier to test, maintain, and scale.

## Packages Used

| Package                                       | Usage                               |
| --------------------------------------------- | ----------------------------------- |
| **provider** | State Management (MVVM)             |
| **http**         | REST API Communication              |
| **google_fonts** | Professional Typography             |

## API Used

This project uses the **JSONPlaceholder API**, a free fake online REST API for testing and prototyping.

- **Endpoint**: `https://jsonplaceholder.typicode.com/users`

## Folder Structure

The project adheres to a feature-first, layered folder structure.

```
lib/
├── core/
│   ├── api/              # API client, exceptions, and constants
│   └── constants/        # App-wide constants
├── models/               # Data models (User, Address, etc.)
├── screens/
│   ├── home/             # Home screen view and viewmodel
│   ├── splash/           # Splash screen
│   └── user_details/     # User details screen
├── services/             # API service layer
├── theme/                # App theme (light/dark mode, colors, typography)
├── utils/                # Utility classes like AppRouter
├── widgets/              # Reusable UI widgets (cards, error displays, etc.)
└── main.dart             # App entry point
```

## Installation

1.  **Clone the repository:**
    ```sh
    git clone <repository-url>
    cd taskflow_api
    ```

2.  **Install dependencies:**
    ```sh
    flutter pub get
    ```

3.  **Run the application:**
    ```sh
    flutter run
    ```

## Future Improvements

- **Unit & Widget Testing**: Write comprehensive tests for ViewModels, Services, and Widgets to ensure code reliability.
- **Integration Testing**: Add tests for the complete user flow, from fetching data to displaying details.
- **Local Caching**: Implement a local database (like `sqflite` or `hive`) to cache API data, enabling offline access and reducing network requests.
- **Pull-to-Refresh on Details**: Add refresh functionality to the user details screen.
- **Animations**: Introduce subtle animations for a more fluid user experience.
- **Dependency Injection**: Integrate a service locator like `get_it` to decouple services and view models.

---

*This project was built to demonstrate advanced Flutter skills and adherence to production-quality standards.*