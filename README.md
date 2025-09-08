# 📅 Taskati App

A simple and elegant task management app built with **Flutter** and **Hive** for local storage.  
Taskati allows users to create, view, and manage their daily tasks with ease , also supports dark mode  

---

## ✨ Features

- 📌 Add, edit, and delete tasks  
- 🗓️ Select tasks by date using a horizontal timeline picker  
- ✅ Mark tasks as complete or keep them as TODO  
- 🗂️ Local data persistence with Hive  
- 🎨 Custom UI with color-coded task cards  
- 📷 Profile image upload (Camera/Gallery)  

---

## 📸 Screenshots


| Splash Screen | Home Screen | Profile Screen |
|---------------|-------------|-----------|
| ![Splash](screenshots/splash.jpg) | ![Home](screenshots/home.jpg) | ![Task](screenshots/profile.jpg) |

---

## 🛠️ Tech Stack

- [Flutter](https://flutter.dev/)  
- [Hive](https://pub.dev/packages/hive) + [hive_flutter](https://pub.dev/packages/hive_flutter)  
- [intl](https://pub.dev/packages/intl) for date formatting  
- [date_picker_timeline](https://pub.dev/packages/date_picker_timeline) for calendar timeline  
- [image_picker](https://pub.dev/packages/image_picker) for profile image handling  

---

## 📂 Project Structure

lib/
│
├── core/
│ ├── models/ # Task model
│ ├── services/ # LocalHelper for Hive
│ ├── utils/ # Colors & Text styles
│ ├── helpers/ # Navigation and Alert Dialogues
| ├── constants/ # App Assets
| └── widgets / # Reusable Widgets
|
├── features/
│ ├── home/ # Home screen & widgets
│ ├── intro/ # Splash screen
│ ├── upload/ # name/image upload screen
| ├── Add Task/ # Add task screen screen
| └── profile/ # profile screen
│
│
└── main.dart # Entry point


---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK installed  
- Android Studio / VS Code  


### 📌 Roadmap

 Implement task editing

 Add notification reminders

 Add dark mode support


### 👨‍💻 Author

Mathew Mina Youssef Aziz – [GitHub](https://github.com/Mathew-Aziz)