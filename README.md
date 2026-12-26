
# 🏠 RentEasy

### Find Your Space. Find Your People. Rent with Confidence.

**RentEasy** is a smart rental property management platform built with Flutter and Firebase. It connects tenants, property owners, and administrators in one ecosystem, making property discovery, rental management, and roommate finding easier and more reliable.

---

## 📌 About The Project

Finding a suitable rental property is not always easy. Tenants often face problems like fake property listings, misleading reviews, difficulty finding roommates, and a lack of proper communication with property owners.

RentEasy aims to solve these problems through a centralized digital platform where:

- Tenants can discover and rent properties.
- Property owners can list and manage their properties.
- Users can find suitable roommates.
- Tenants can share reviews and experiences.
- Admins can monitor activities and manage fake or suspicious reviews.

The project consists of three applications working together through a shared Firebase backend.

---

## ✨ Key Features

### 👤 Tenant Application

- Secure user registration and login.
- Google Sign-In authentication.
- Browse PGs, flats, hostels, and rental properties.
- Search and filter properties based on budget, location, and preferences.
- View detailed property information and images.
- Add properties to favorites.
- Schedule property visits.
- Submit rental requests.
- View rental agreements and rent details.
- Find potential roommates.
- Write and read property reviews.
- View property locations using Google Maps.
- Manage personal profiles.
- Contact support.

### 🏢 Owner Application

- Owner registration and login.
- Add new rental properties.
- Update and delete property listings.
- Manage property details and availability.
- View tenant visit requests.
- Accept or reject rental applications.
- Manage rental-related information.

### 🛡️ Admin Application

- Monitor overall platform activities.
- Manage tenant and owner accounts.
- Review and approve property listings.
- Monitor user reviews.
- Identify and manage fake or suspicious reviews.
- Handle user complaints and support requests.
- Maintain platform quality and reliability.

### 🤝 Roommate Finder

- Discover users looking for roommates.
- Find potential roommates based on preferences.
- Explore roommate profiles.
- Connect with people looking for shared accommodation.

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform UI development |
| Dart | Programming language |
| Firebase Authentication | User authentication |
| Cloud Firestore | Database |
| GetX | State management and navigation |
| GetStorage | Local data storage |
| Google Sign-In | Social authentication |
| Image Picker | Image selection |
| Google Maps | Property location |
| URL Launcher | Opening external links |

---

## 🏗️ System Architecture

RentEasy uses a centralized backend architecture where all three applications communicate with a shared Firebase backend.

```text
                  RENTEASY
                     |
          +----------+----------+
          |          |          |
        Tenant      Owner      Admin
         App         App        App
          |          |          |
          +----------+----------+
                     |
               FIREBASE
                     |
          +----------+----------+
          |                     |
     Authentication       Cloud Firestore
          |                     |
          +----------+----------+
                     |
             Shared Application Data
```

---

## 📂 Project Structure

The Flutter tenant application follows a feature-based architecture.

```text
lib/
│
├── main.dart
├── navigation_menu.dart
│
├── bindings/
│   └── general_bindings.dart
│
├── commons/
│   ├── style/
│   └── widgets/
│
├── data/
│   └── repositories/
│       ├── authentication/
│       ├── property/
│       ├── rental_request/
│       ├── review/
│       ├── support/
│       ├── user/
│       └── visit/
│
├── features/
│   ├── authentication/
│   │   ├── controllers/
│   │   ├── models/
│   │   └── screens/
│   │
│   └── pg/
│       ├── controllers/
│       ├── models/
│       └── screens/
│
└── utilities/
    ├── constants/
    ├── devices/
    ├── exceptions/
    ├── formatters/
    ├── helpers/
    ├── popups/
    └── validators/
```

---

## 🚀 Installation & Setup

Follow these steps to run the Tenant application locally.

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Firebase account
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/Raviraj-Dhadhal/renteasy_app_flutter.git
```

### 2. Navigate to the Project

```bash
cd renteasy_app_flutter
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Configure Firebase

Install FlutterFire CLI:

```bash
dart pub global activate flutterfire_cli
```

Configure Firebase:

```bash
flutterfire configure
```

Make sure Firebase Authentication and Cloud Firestore are enabled in your Firebase project.

### 5. Run the Application

```bash
flutter run
```

---

## 🔐 Security & Reliability

- Firebase Authentication for secure user authentication.
- Role-based access for different application users.
- Property approval workflows.
- Review monitoring and moderation.
- Input validation and error handling.
- Firebase security rules for protecting application data.

---

## 🔮 Future Enhancements

- AI-based roommate recommendations.
- Smart property recommendations.
- Integrated online payment gateway.
- Digital rental agreement signing.
- Advanced fake review detection.
- In-app chat between tenants and owners.
- Push notifications.
- Advanced property verification.

---

## 🎯 Project Goals

RentEasy aims to:

- Make rental property discovery easier.
- Reduce misleading property listings.
- Improve trust through reviews and moderation.
- Simplify property management for owners.
- Help people find compatible roommates.
- Bring tenants, owners, and administrators onto one platform.

---

## 👨‍💻 Project Details

| Detail | Information |
|---|---|
| Project Name | RentEasy |
| Project Type | College Group Project |
| Domain | Real Estate & Rental Management |
| Frontend | Flutter & Dart |
| Backend | Firebase |
| Database | Cloud Firestore |
| Repository | [GitHub](https://github.com/Raviraj-Dhadhal/renteasy_app_flutter) |

---

## ❤️ Our Vision

We believe finding a home should be simple, transparent, and stress-free.

**RentEasy – Making Renting Easier for Everyone!**

---
