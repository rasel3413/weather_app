# Weather App

A simple, single-screen weather application that displays the current weather conditions for the user's geographical location.

## Overview

This coding challenge assesses your ability to design and implement a robust mobile application using Flutter, adhering to professional software engineering standards, specifically the Clean Architecture principles.
The goal is to build a simple, single-screen weather application that displays the current weather conditions for the user's geographical location.

## Core Features (MVP)

The application must include a single primary screen:

### Home Screen:

-   **Automatic Location**: Automatically detect the device's current latitude and longitude upon startup.
-   **Weather Display**: Fetch and display the current weather data based on the detected coordinates.
-   **Data Points**: Must display at least the following information:
    -   City Name / Location Name
    -   Current Temperature (in Celsius or Fahrenheit)
    -   Weather Condition (e.g., "Clear," "Rain," "Clouds")
    -   Weather Icon
    -   Minimum and Maximum Daily Temperatures

## Screenshots

| Screenshot 1                                                                                      | Screenshot 2                                                                                      | Screenshot 3                                                                                      |
| ------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- |
| ![screenshot-1](screenshots/screenshot-2025-11-22_09.27.40.377.png?raw=true "Screenshot 1") | ![screenshot-2](screenshots/screenshot-2025-11-22_09.28.50.447.png?raw=true "Screenshot 2") | ![screenshot-3](screenshots/screenshot-2025-11-22_09.29.03.678.png?raw=true "Screenshot 3") |
| Screenshot 4                                                                                      | Screenshot 5                                                                                      |
| ![screenshot-4](screenshots/screenshot-2025-11-22_09.29.11.721.png?raw=true "Screenshot 4") | ![screenshot-5](screenshots/screenshot-2025-11-22_09.29.22.749.png?raw=true "Screenshot 5") |

## Architecture

The project follows the **Clean Architecture** principles, separating the codebase into three distinct layers:

-   **Data**: Responsible for fetching data from the [WeatherAPI](https://www.weatherapi.com/) and managing the local database.
-   **Domain**: Contains the core business logic and entities of the application.
-   **Presentation**: Handles the UI and state management, using the **GetX** library.

## Dependencies

-   [flutter](https://flutter.dev/)
-   [get](https://pub.dev/packages/get)
-   [http](https://pub.dev/packages/http)
-   [geolocator](https://pub.dev/packages/geolocator)
-   [intl](https://pub.dev/packages/intl)

## How to Run

1.  Clone the repository:
   ```sh
    git clone https://github.com/your-username/weather_app.git
   ```
2.  Install dependencies:
   ```sh
    flutter pub get
   ```
3.  Get your api from [here](https://www.weatherapi.com/)
4.  Run the app:
   ```sh
    flutter run
   ```

**Note**: The API key is currently hardcoded in `lib/data/datasources/remote_weather_datasource.dart`. It is recommended to move it to a more secure location, such as a `.env` file.