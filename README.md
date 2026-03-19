# 📚 Cloud-Based Library Management System

A full-stack, cross-platform Library Management application built with Flutter and Firebase. This system provides real-time cloud synchronization, secure role-based access control, and is fully optimized for web deployment.

## 🚀 Live Demo
https://pawan-library-app.netlify.app/#/login

## ✨ Key Features
* **Secure Authentication:** Integrated Google Sign-In via Firebase Authentication.
* **Role-Based Access Control (RBAC):** * **Librarian (Admin):** Full CRUD (Create, Read, Update, Delete) privileges for inventory management.
  * **Student:** Secure viewing, issuing, and returning of books with automated inventory limits.
* **Real-Time Cloud Database:** Utilizes Cloud Firestore Streams to instantly sync book availability and inventory counts across all active clients without requiring page refreshes.
* **Smart Inventory Logic:** Prevents students from issuing out-of-stock books or holding duplicate copies of the same title.
* **Responsive Web Design:** Compiled to highly optimized HTML/JS/CSS using Flutter's CanvasKit renderer and deployed seamlessly via Netlify.

## 🛠️ Tech Stack
* **Frontend:** Flutter & Dart
* **Backend:** Google Firebase (Auth & Firestore)
* **Architecture:** Provider Pattern (State Management)
* **Deployment:** Netlify

## 📁 Project Architecture
The codebase follows a strict, scalable directory structure:
```text
lib/
├── models/             # Data models (Book, User)
├── providers/          # State management (Auth, Inventory logic)
├── routes/             # Centralized app navigation
├── screens/
│   ├── auth/           # Login and Registration UI
│   └── home/           # Cloud Dashboard UI
├── services/           # Backend integration (Firebase Auth & Firestore)
└── utils/              # Global constants and theme data

⚙️ Local Setup Instructions
To run this project locally on your machine:

Clone the repository.

Ensure you have the Flutter SDK installed.

Install dependencies:

Bash
flutter pub get

This project requires a Firebase backend. You must configure your own Firebase project and generate a firebase_options.dart file using the FlutterFire CLI:

Bash
flutterfire configure
Run the application on Chrome:

Bash
flutter run -d chrome

Once you drop that folder into Netlify and get your live URL, just replace the `[Insert Your Netlify Link Here]` placeholder in the README, and your project is 100% complete and ready to submit! Let me know if you run into any snags on that Netlify Drop page.