# Using Plugins in Flutter

- Flutter plugins provide access to native device features (camera, GPS, storage).
- Plugins act as a bridge between Flutter (Dart) and platform-specific code.
- **Benefits of plugins:**
  - Faster development and code reuse
  - Cross-platform support with a single API
  - Strong community support
- **Common plugins:**
  - http – HTTP requests
  - shared_preferences – persistent simple data storage
  - firebase_core – Firebase integration
  - sqflite – SQLite database
  - google_maps_flutter – Google Maps integration
- **Steps to use a plugin:**
  1. Search on pub.dev
  2. Add dependency in pubspec.yaml
  3. Run `flutter pub get`
  4. Import the plugin
  5. Use it in Dart code
- **Plugin compatibility management:**
  - Manage version constraints
  - Resolve dependency conflicts
  - Test on Android and iOS
- **Troubleshooting:**
  - Plugin not found → check pubspec.yaml
  - Version conflicts → update dependencies
  - Platform-specific issues → test and read documentation
- Follow best practices: keep plugins updated and test thoroughly.

# Native Mobile Features in Flutter

- Native mobile features are functionalities provided by the operating system.
- Examples include camera, GPS, file system, sensors, and notifications.
- Flutter apps sometimes require native integration to access hardware or platform APIs.
- Native features enhance performance and user experience.
- Common native feature use cases:
  - Camera for photos, videos, and QR scanning
  - GPS for location-based services
  - Bluetooth for device communication
  - Native sharing and in-app purchases
  - Push notifications
  - Biometric authentication
- Flutter uses plugins to access native mobile features.
- Examples of native plugins:
  - Camera plugin
  - Location services plugin
  - Sensor plugins
  - Firebase messaging for notifications
- Steps to use native features (camera example):
  1. Add plugin to pubspec.yaml
  2. Run `flutter pub get`
  3. Request platform permissions
  4. Initialize camera controller
  5. Display live camera preview
  6. Capture images
- Native features allow Flutter apps to deliver seamless and optimized experiences.


# Managing State in Flutter

- State represents data used by Flutter to build the UI.
- When state changes, Flutter rebuilds the UI to reflect updates.
- State includes any data that can change during a widget’s lifecycle.
- Two main types of state in Flutter:
  - Ephemeral state: temporary and local to a single widget.
  - App state: shared across multiple parts of the application.
- Examples of ephemeral state:
  - Checkbox value
  - TextField input
- Examples of app state:
  - User authentication status
  - App theme settings
- Reasons for using state management:
  - Separate business logic from UI
  - Improve performance and maintainability
- setState:
  - Used in StatefulWidget
  - Notifies Flutter that the state has changed
  - Suitable for simple and local state
- InheritedWidget:
  - Used for more complex and shared state
  - Passes data down the widget tree
  - Updates dependent widgets when data changes
- Proper state management ensures consistent UI and optimal performance.
# Calling APIs in Flutter 

## Overview
APIs (Application Programming Interfaces) allow Flutter applications to communicate with external servers to fetch or send data. This enables apps to display real-time and dynamic information such as weather updates, user data, or notifications.



## What is an API?
An API is a bridge that allows your application to request data from a server and receive a response.

**Real-life example:**
- A weather app asks a server for today’s weather.
- The server responds with temperature and conditions.
- The app displays the result to the user.



## Why API Calls are Asynchronous
API calls depend on:
- Internet speed
- Server response time

If Flutter waits synchronously, the app may freeze.  
To avoid this, Flutter uses **asynchronous programming**.


## Key Asynchronous Concepts

### Future
A `Future` represents a value that will be available later.

Example:
- Ordering coffee → you wait → coffee arrives  
The coffee = `Future`


### async / await
- `async` marks a function that takes time.
- `await` waits for the result without blocking the UI.

```dart
await fetchData();
```

# Using Flutter with Firebase



## What is Firebase?
Firebase is a Backend-as-a-Service (BaaS) platform by Google that provides ready-to-use tools and services for mobile and web applications.


## Why Use Firebase with Flutter?
- No need to build a custom backend
- Real-time data synchronization
- Built-in authentication
- Easy media storage
- Analytics and crash reporting
- Push notifications support


## Setting Up Firebase with Flutter

### Step 1: Create a Firebase Project
- Go to Firebase Console
- Click **Add Project**
- Follow the setup instructions


### Step 2: Add Your App
- Select Android or iOS
- Enter package name / bundle ID
- Download configuration file:
  - `google-services.json` (Android)
  - `GoogleService-Info.plist` (iOS)
- Add the file to your project


### Step 3: Add Dependencies
Add Firebase packages to `pubspec.yaml`:
- firebase_core
- firebase_auth
- cloud_firestore
- firebase_storage
- firebase_analytics
- firebase_messaging


### Step 4: Initialize Firebase
Initialize Firebase in `main.dart` to connect the app with the Firebase project.


## Common Firebase Use Cases

### Authentication
- Email & password login
- Social media login (Google, Facebook)
- Secure user access


### Cloud Firestore
- Real-time NoSQL database
- Automatic data sync
- Offline support


### Cloud Storage
- Store images, videos, and files
- Useful for media-heavy apps


### Firebase Analytics
- Track user behavior
- Monitor app usage
- Create custom events


### Firebase Cloud Messaging (FCM)
- Send push notifications
- Engage users effectively


## Best Practices

- Use latest compatible Firebase packages
- Define strict security rules
- Use Firebase Authentication
- Use Provider or Riverpod for state management
- Use batch writes in Firestore
- Implement pagination for large data
- Handle errors with try-catch blocks
- Use Firebase Crashlytics for crash reports
- Use Firebase Performance Monitoring
- Separate business logic from UI
- Write unit and integration tests

# Data Persistence with Flutter

## Overview
Data persistence refers to the ability of data to remain available after the application is closed or the device is restarted. It ensures long-term access to user data and enhances user experience.


## Why Data Persistence is Important
- Maintains data across app sessions
- Enables offline access
- Improves performance
- Enhances user experience
- Supports cross-platform compatibility


## Choosing a Persistence Solution
When selecting a persistence solution, consider:
- Data size
- Data complexity
- Offline access requirements
- Cross-platform synchronization
- Target platforms (Mobile, Web, Desktop)


## Local Storage Options

### SharedPreferences / NSUserDefaults
- Stores simple key-value data
- Ideal for user settings and app preferences
- Lightweight and fast


### SQLite
- Relational database
- Handles complex structured data
- Uses SQL queries
- Works on Android and iOS


### Hive
- Lightweight NoSQL database
- Written in Dart
- Fast read/write operations
- No platform-specific dependencies
- Works on mobile and desktop


### File System Storage
- Read and write files directly
- Used for images, videos, and documents
- Requires permission and path management


## Advanced Storage Solutions

### Cloud Firestore
- Firebase NoSQL database
- Real-time data synchronization
- Offline support
- Scalable and cloud-based


### PostgreSQL
- Advanced relational database
- Server-side or cloud-based
- Strong transactional support
- Suitable for enterprise applications


### Realm
- Real-time database
- Offline-first architecture
- Cloud synchronization
- Handles complex data models efficiently


## Platform-Specific Considerations

### iOS
- UserDefaults for simple data
- Core Data for complex data
- Follow Apple storage guidelines


### Android
- SharedPreferences for lightweight storage
- SQLite or Room for structured data


### Web
- IndexedDB for large structured data
- LocalStorage and SessionStorage available
- Browser compatibility considerations


### Desktop
- SQLite and file storage
- Similar persistence approach to mobile platforms


# Using Local Storage with Flutter

## Overview
Local storage allows an application to save data directly on the device, enabling offline functionality and improving performance by reducing load times.


## Importance of Local Storage
- Retain user settings, app state, or cached data
- Ensure offline accessibility
- Improve user experience and app reliability
- Enhance app performance


## Local Storage Methods

### SharedPreferences / NSUserDefaults
- Simple key-value storage
- Ideal for user preferences and settings
- Lightweight and fast

### SQLite
- Relational database
- Handles complex, structured data
- Uses SQL queries
- Works on Android and iOS

### Hive
- Lightweight NoSQL database
- Written in Dart
- Fast read/write operations
- No platform-specific dependencies
- Mobile & Desktop compatible

### File Storage
- Direct file read/write
- Used for documents, images, and media
- Requires permission and path management

### LocalStorage / JSON
- Serialize/deserialize data using JSON
- Useful for complex data structures
- Allows smooth storage and retrieval


## Best Practices

- Initialize storage early in the app lifecycle
- Implement CRUD operations (Create, Read, Update, Delete)
- Encode and decode data in JSON format
- Use state management (Provider, Riverpod, Bloc) to reflect changes in the UI
- Encrypt sensitive data
- Store only necessary data to optimize storage
- Maintain a consistent data schema and handle migrations properly


