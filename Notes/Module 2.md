# Explore Dart Language

## Dart Internals & Core Concepts

### Dart VM
- Executes Dart code efficiently
- Two phases: compile-time and run-time

### Compilation
- **JIT**: Just-In-Time compilation → Hot Reload, fast development
- **AOT**: Ahead-Of-Time compilation → production, high performance

### Garbage Collection
- Automatically manages memory
- Young generation → frequent cleanup
- Old generation → less frequent cleanup

### Concurrency
- **Isolates** → parallel tasks without shared memory
- **Async/Await** → runs code in the background

### Core Libraries
- **dart:core** → String, int, List, etc.
- **dart:async** → Future, Stream
- **dart:io** → files, network
- **dart:convert** → JSON ↔ Dart objects
- **dart:math** → mathematical functions and constants

## Variables and Data Types in Dart

### Variables
- Used to store data that can change over time
- Declared using `var`, `final`, or `const`

### var
- Type is inferred automatically
- Value can be reassigned

### final
- Value assigned once
- Set at runtime
example:
    final DateTime now = DateTime.now();


### const
- Compile-time constant
- Value cannot change
example: 
    const double pi = 3.14159;


### Data Types
- **int**: integer numbers
- **double**: floating-point numbers
- **String**: text data
- **bool**: true or false
- **List**: ordered collection of items
- **Map**: key-value pairs

### String Interpolation
- Use `$variable` inside strings

### Lists
- Zero-based indexing
- Can add elements using `add()`

### Maps
- Unique keys mapped to values
- Access values using keys
example: 
    String? nullableString;

### Null
- Represents absence of value
- Nullable variables use `?`

### Type Inference & Annotation
- Dart can infer types automatically
- Types can also be explicitly declared

# Functions and Methods in Dart

## 1. Functions in Dart

### What is a Function?

* A function is a reusable block of code
* It performs a specific task
* Helps make code clean, reusable, and maintainable

---

### Defining Functions

* Use `void` if the function does not return a value
* Specify a return type if the function returns a value
* `main()` is the entry point of every Dart application

```dart
void greet() {
  print("Hello World");
}

int add(int a, int b) {
  return a + b;
}

void main() {
  greet();
  print(add(3, 4));
}
```

---

## 2. Function Parameters

### Required Parameters

* Must be provided when calling the function
* Positional by default

```dart
int multiply(int a, int b) {
  return a * b;
}

void main() {
  print(multiply(3, 4)); // 12
}
```

---

### Optional Positional Parameters

* Enclosed in square brackets `[]`
* Can be omitted
* Default value is `null` if not provided

```dart
String fullName(String firstName, [String? middleName, String? lastName]) {
  return "$firstName ${middleName ?? ''} ${lastName ?? ''}";
}
```

---

### Named Parameters

* Enclosed in curly braces `{}`
* Passed by name
* Improve readability
* Can be marked as `required`

```dart
void greet({required String name, String greeting = "Hello"}) {
  print("$greeting $name");
}

void main() {
  greet(name: "Flutter");
  greet(name: "Dart", greeting: "Hi");
}
```

---

### Default Parameters

* Provide default values for optional parameters
* Used with named or positional parameters

```dart
void describe({int age = 18, String city = "Unknown"}) {
  print("Age: $age, City: $city");
}
```

---

## 3. Arrow Functions

* Short syntax for simple functions
* Uses `=>` instead of `{}`

```dart
int add(int a, int b) => a + b;
```

---

## 4. Methods in Dart

### What is a Method?

* A method is a function associated with an object or a class
* Used to perform actions on object data

---

### Common List Methods

```dart
void main() {
  List<String> fruits = ["apple", "banana"];

  fruits.add("orange");           // Add element
  fruits.remove("banana");        // Remove element
  print(fruits.contains("apple")); // true
}
```

---

## 5. Closures in Dart

### What is a Closure?

* A function that remembers variables from its surrounding (lexical) scope
* Keeps access to variables even after the outer function finishes execution

---

### Closure Example

```dart
Function makeAdder(int addBy) {
  return (int i) => addBy + i;
}

void main() {
  var add2 = makeAdder(2);
  var add5 = makeAdder(5);

  print(add2(3)); // 5
  print(add5(3)); // 8
}
```

---

### Why Closures Are Useful

* Create reusable logic
* Maintain state
* Commonly used in callbacks and async programming


## Classes in Dart

### Classes
- Blueprint for creating objects
- Defines properties and behaviors

### Objects
- Instances of a class
- Each object has unique state but shares class characteristics

### Properties
- **Public**: accessible from outside the class
- **Private**: accessible only within the class (prefixed with `_`)

### Methods
- Define an object's behavior
- Can manipulate object properties

### Getters and Setters
- **Getter**: retrieve and calculate property values
- **Setter**: validate and update property values

### Static Methods
- Belong to the class, not instances
- Used for utility functions (e.g., Math operations)
example: 
    class MathUtils {
    static double square(double x) {
        return x * x;
    }
    }

### Anonymous Functions
- Nameless functions for one-time or short operations
- Can be passed as arguments to other functions
example:
    void main() {
    List<int> numbers = [1, 2, 3, 4];

    // Utilisation d'une fonction anonyme pour chaque élément
    numbers.forEach((num) {
        print(num * 2);
    });
    }

### Encapsulation
- Protects sensitive object data
- Access controlled via getters, setters, or methods
- Example: BankAccount class with private balance and controlled deposit/withdraw methods

### Inheritance
- Child class inherits properties and methods from parent class
- Allows hierarchical organization and code reuse
- Example: Animal (parent) and Dog (child)


## Dart Libraries

### Core Library
- `dart:core` → types de base, collections, fonctions utilitaires
- Importée automatiquement

### Math Library
- `dart:math` → fonctions trigonométriques, constantes (`pi`, `e`), génération de nombres aléatoires
- Utile pour calculs simples et avancés

### Async Library
- `dart:async` → Futures et Streams
- `Future` : valeur disponible plus tard, `await` permet d’attendre sans bloquer
- `Stream` : flux d’événements asynchrones, idéal pour les données en continu

### Convert Library
- `dart:convert` → conversion JSON ↔ objets Dart
- Facilite la communication avec des APIs

### HTTP Package
- Facilite les requêtes HTTP et l’interaction avec les APIs REST

### Intl Package
- Support de localisation et internationalisation
- Utile pour adapter les apps à différentes régions et langues

### Path Package
- Manipulation de chemins de fichiers et répertoires
- Fonctions : split, join, normalize

### Custom Libraries
- Permet d’encapsuler fonctions, classes, variables réutilisables
- Utiliser `library` pour créer et `import` pour utiliser dans un autre fichier
- Améliore la modularité et la maintenabilité

## pubspec.yaml File

- Main configuration file of a Dart project
- Defines project metadata, SDK version, and dependencies

### Project Information
- `name`: project name
- `description`: short explanation of the project

### Environment
- Defines compatible Dart SDK version
- Prevents version conflicts

### Dependencies
- External packages used in the application
- Downloaded from pub.dev

### Dev Dependencies
- Packages used only during development
- Commonly used for testing

### Package Installation
- Run `dart pub get` to install dependencies

## Command Line and Utilities in Dart

### Dart SDK
- Collection of tools and libraries for Dart development
- Includes Dart VM, core libraries, and CLI tools
- Required to run and build Dart applications

### Dart Command (`dart`)
- Main command-line tool for Dart
- Used to run, test, analyze, and format code

#### Common Commands
- `dart run` → Run a Dart program
- `dart analyze` → Analyze code for errors and warnings
- `dart test` → Run unit tests
- `dart format` → Format code automatically
- `dart create` → Create a new Dart project

### Pub Tool (`dart pub`)
- Dart package manager
- Manages dependencies using `pubspec.yaml`

#### Common Pub Commands
- `dart pub add` → Add a dependency
- `dart pub get` → Install dependencies
- `dart pub upgrade` → Update dependencies
- `dart pub publish` → Publish a package

### Dart DevTools
- Suite of debugging and performance tools
- Provides a web-based interface

#### Features
- Performance profiling (CPU & execution time)
- Memory analysis (detect memory leaks)
- Widget Inspector for Flutter UI debugging

### Third-Party Productivity Tools

#### Shell Scripting
- Automates repetitive tasks
- Used for testing, setup, and deployment

#### Makefiles
- Automates build and project management tasks
- Defines rules for running commands

#### Continuous Integration (CI)
- Automatically tests and builds code
- Ensures code quality and stability
- Popular tools: GitHub Actions, Travis CI, Circle CI
