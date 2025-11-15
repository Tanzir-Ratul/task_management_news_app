# Task Management and News App

This is a Flutter project that combines task management functionalities with a news feed.

## Table of Contents
- [Installation](#installation)
- [How to Run the Project](#how-to-run-the-project)
- [API Setup Instructions](#api-setup-instructions)
- [Project Structure Overview](#project-structure-overview)
- [Contact Information](#contact-information)

## Installation

1.  **Clone the repository:**
    ```bash
    git clone <repository_url>
    cd task_management_news_app
    ```

2.  **Get Flutter dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Ensure all dependencies are compatible:**
    ```bash
    flutter pub upgrade
    ```

## How to Run the Project

### Prerequisites
-   Flutter SDK installed and configured.
-   Android Studio or VS Code with Flutter and Dart plugins.
-   An Android emulator/device or iOS simulator/device.

### Run on Android
1.  Open an Android emulator or connect an Android device.
2.  Run the app:
    ```bash
    flutter run
    ```

### Run on iOS
1.  Open an iOS simulator or connect an iOS device.
2.  Run the app:
    ```bash
    flutter run
    ```

## API Setup Instructions

### News API
This project uses the [News API](https://newsapi.org) to fetch news articles.

1.  **Get an API Key:**
    *   Go to [https://newsapi.org/register](https://newsapi.org/register) and sign up for a free developer account.
    *   You will receive an API key.

2.  **Integrate API Key:**
    *   The API key is currently hardcoded in `lib/app/data/providers/news_api_provider.dart`.
    *   For production applications, it is recommended to store API keys more securely (e.g., using environment variables or Flutter flavors).
    *   The current API key used is `c9f184bfe42d40319253edd00e7d4b41`.

## Project Structure Overview

The project follows a clean architecture pattern, separating concerns into different layers:

```
lib/
├── app/
│   ├── data/                 # Data layer: models, providers (API, database)
│   │   ├── models/           # Data models (e.g., Task, NewsArticle)
│   │   └── providers/        # Data sources (e.g., DatabaseProvider, NewsApiProvider)
│   ├── domain/               # Domain layer: entities, repositories
│   │   ├── entities/         # Core business entities (e.g., TaskEntity)
│   │   └── repositories/     # Abstractions for data operations (e.g., TaskRepository, NewsRepository)
│   ├── presentation/         # Presentation layer: UI, controllers, bindings, routes
│   │   ├── bindings/         # GetX bindings for dependency injection
│   │   ├── controllers/      # GetX controllers for state management
│   │   ├── pages/            # UI pages/screens
│   │   └── routes/           # GetX routing definitions
│   └── main.dart             # Application entry point
```

## Contact Information

-   **Name:** Tanzir Ratul
-   **Email:** tanzir.ratul@gmail.com
-   **Phone No:** 01717700476