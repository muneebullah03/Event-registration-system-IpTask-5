# 🎉 Mini Events Registration App

A Flutter-based mobile application that allows users to create, view, and register for events.  
The app uses **SQLite (sqflite package)** for local database storage and provides features like event details, QR code generation, and image support.

---

## ✨ Features
- 📌 Add new events with:
  - Title
  - Description
  - Date & Time
  - Location
  - Event Image
- 📅 View a list of upcoming events.
- 🔍 Navigate to a detailed screen for each event.
- 🖼️ Display event details with image and description.
- 📲 Generate a **unique QR Code** for each event.
- 💾 Local database storage using SQLite.

---

## 🛠️ Tech Stack
- **Framework:** Flutter  
- **Language:** Dart  
- **Database:** SQLite (sqflite)  
- **State Management:** Flutter Stateful Widgets (without GetX)  
- **QR Code:** [qr_flutter](https://pub.dev/packages/qr_flutter) package  

---

## 📸 Screenshots
(Add screenshots of your app here – Home Screen, Event Detail Screen, QR Code View)

---

## 🚀 Getting Started

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/mini-events-registration-app.git
cd mini-events-registration-app



lib/
│── main.dart
│── db/
│   └── db_helper.dart
│── models/
│   └── event_registration_models.dart
│── screens/
│   ├── home_screen.dart
│   └── event_detail_screen.dart
