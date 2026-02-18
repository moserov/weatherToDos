# Weather + Todo: Architecture Demo

A quick, one-hour sprint with multiple state streams and clean data separation in Flutter. Proof of concept for scaling complex dashboards using the BLoC pattern.

## 🛠 Project Blueprint
Strict layered architecture to keep the business logic testable and decoupled from the UI.

- **Data Layer:** Standardized repositories handle all the "heavy lifting." I used mock services with artificial delays to simulate real-world API latency.
- **Domain Layer:** Pure Dart models. No Flutter-specific code here, just the raw data structures for Weather and Todos.
- **Presentation Layer:** - **BLoC:** Manages state transitions (Loading, Loaded, Success).
  - **Widgets:** Built to be "dumb"—they just listen to the BLoC and render what they're told.

## 🧠 Key Logic Points
- **Multi-State Management:** The dashboard pulls from two independent BLoCs (Weather and Todo) via a `MultiBlocProvider` in the app root.
- **Immutability:** State updates use value-based equality. When a todo is toggled, I emit a brand new list and object instance to ensure the UI reacts instantly.
- **Lifecycle:** The app triggers an initial data fetch via the cascade operator (`..add(LoadTodosEvent())`) the moment the providers are created.

## 🚀 Technical Highlights
- **State Management:** BLoC (with Equatable for performance)
- **Patterns:** Repository Pattern, Factory Constructors, and Dependency Injection principles
- **UI:** Responsive Column/ListView layouts and custom Dialogs

## 🏁 Running the App
1. `flutter pub get`
2. `flutter run`
