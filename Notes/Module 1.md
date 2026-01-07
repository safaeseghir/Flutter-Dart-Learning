# Introduction
Topics:
Building a basic Flutter app
Using variables, funcions, and methods in Dart
Debugging in Dart
Creating layouts in Flutter with navigation
Calling an API back ennd in Flutter 
Fi nal project:
Develloping a Time Tracking app

# Introduction to flutter 
**what's flutter:**
A tool for building cross-platform(multiplatform) mobile applications.
A framework for creating apps for ios, Android and the web.
Open source UI software development toolkit by google
Multiple platform building from a single codebase

**Benifits of Flutter :**
Single codebase
Hot reload
Exprssive UIs
High performance

**Flutter widgets :**
in flutter everythings is a widget 
Building blocks of applications
Stateless widget does not change (text, icon,...)
Stateful widgets change with interaction(counter ... )

**Dynamic and interactive apps :**
Flutter connects to data sources and backends (APIs, Firebase, Local databases)

**Packages and plugins :**
Pre-written code 
UI components 
Networking tools
State management packages 
Device integrations (maps, gps, sensors ....)

**Testing and Debugging in Flutter :**
Unit testing 
widget testing
Interaction testing
Debugging tools 

**Three main layers of flutter :**
Framework : Widgets + UI + code Dart (used by the devoloper)
Engine : Rendu, annimations, runtime (Flutter intern level)
Embedder: Interaction wit plateform (Android/IOS/Web/Desktop)

# Environnement de développement Flutter 

**Main components of Flutter :**
Flutter software developement kit (SDK)
Dart programming language 
Integrated development environment (IDE) 
Emulators and physical devices 

**Fluter SDK :**
Developement tools, including Dart SDK 
Librairies 
Native machine code compiling 
Debbuging

**Dart programming language :**
An Open-source programming language
Optimized for UI development
Easy to learn form developers damiliar with other programming languages
Supports both AOT and JIT compilation  

**IDEs form flutter deveopment :**
Code completion, debugging, and emulation 
Streamline the development process
Visual Studio Code, IntelliJ IDEA, and Android Studio

**Emulators and physical devices** 
Testing on emulators simulates mobile devices on a computer
Testing on physical devices provides real environments
Emulators are great for quicly testing apps across devices 
Physical devices examine the actual performance and user experience

# Comparison flutter with others mobile frameworks

**key comparison factors for mobile frameworks :**
Performance
Development speed 
code reusability
UI and customization 
Community and ecosystem

# Flutter Toolchain, SDK, and Tools
**What's Flutter toolchain :**
Collection of tools and libraries
Helps streamline (Development, Testing and Deployment)

**Flutter toolchain components :**
    Dart SDK 
    Flutter framework
    Flutter engine
    Development tools 
Dart SDK : Optimized for building user interfaces
           Programming language to write flutter code 
           Provides strong typing and asynchronous programming
           Easy to learn for developers 
           Supports both AOT(Ahead-Of-Time) compilation and JIT(Just-In-Time) compilation


Flutter framework : Provides core UI componenets and APIs
                    Includes pre-designed widgets, tools, and libraries
                    Prvides APIs to interact with operating system and services
                    Allows creation of complex UIs
                    Enables high customization and flexibility 

Flutter Engine :  Runtime environnement that renders Flutter apps
                  Handles drawing of new frames
                  Manages textures 
                  Deals with platform-specific graphics 
                  Interfaces with operating system to access input services 

Development tools : IDE, Flutter CLI, Flutter DevTools

# Introduction to Flutter Utilities
Flutter utilities are tools that enhance the Flutter development workflow by helping with debugging, performance optimization, and faster development.

**Key Flutter Utilities**
- Flutter DevTools
- Flutter Inspector
- Dart Analyzer
- Flutter Doctor
- Hot Reload

**Flutter DevTools**
- Widget Inspector:A Flutter DevTools tool that visually represents the widget tree, enabling developers to inspect the layout and structure of their UI.
- Timeline view (performance):A Flutter DevTools tool that monitors app performance over time, aiding developers in diagnosing issues like slow rendering or excessive memory usage.
- Memory profiler
- Performance view

**Flutter Inspector**
- Visualizes widget tree
- Helps debug UI layout issues
- Useful for layout and positioning problems

**Dart Analyzer**
- Static analysis tool
- Detects errors and bad practices
- Improves code quality
- Integrated with IDE

**Flutter Doctor**
- Command-line diagnostic tool
- Checks Flutter environment
- Detects configuration issues

**Hot Reload**
- Instantly applies code changes
- Preserves app state
- Speeds up UI development

# Dart Basics for Flutter

Dart is a client-optimized language used by Flutter to build fast and reactive user interfaces.

**Why Dart?**
- Easy to learn
- High performance
- Optimized for UI development
- Used by Flutter for cross-platform apps

**main() function**
- Entry point of every Dart application
- Code execution starts here

    ```dart
    void main() {
    print("Hello World!");
    }
**print() function**
Outputs text to the console
Useful for debugging and logging

**Variables**
Used to store data
Dart supports type inference using var

**Data Types**
int
double
String
bool
List


**Functions**
Encapsulate reusable code
Can take parameters and return values

```dart
void greet(String name) {
  print("Hello $name");
}
```

# Lab : Créer une application Flutter Web Hello World

**enable web development in Flutter:** flutter config --enable-web

**Verify that Flutter recognizes the web environment by running:** flutter devices

**create a new Flutter project named hello_world_web:**flutter create hello_world_web

**Update all libraries:** flutter pub get
