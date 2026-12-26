🏠 RentEasy – Smart Property & PG Rental Management System

<p align="center">
<b>Find Your Space. Find Your People. Rent with Confidence.</b>
</p>

<p align="center">
A smart rental platform designed to simplify property discovery, property management, and roommate finding.
</p>

📌 About the Project

RentEasy is a Flutter-based Property and PG Rental Management System developed as a college group project.

Finding a suitable rental property can be difficult, especially for students and working professionals moving to a new city. People often struggle with unreliable property information, fake reviews, unorganized rental processes, difficulty finding roommates, and poor communication between tenants and property owners.

RentEasy aims to solve these problems by bringing tenants, property owners, and administrators together through a centralized rental management ecosystem.

The platform provides multiple user roles with dedicated functionality:

Tenant: Discover properties, find roommates, book visits, submit rental requests, and share reviews.
Property Owner: Manage rental properties, handle tenant requests, and manage property-related information.
Admin: Monitor platform activities, manage property approvals, oversee users, and maintain platform quality.

The different applications work with a shared Firebase backend to keep information synchronized.

🎯 Problems We Solve

RentEasy focuses on solving common problems in the rental industry:

Problem	RentEasy Solution
Difficulty finding rental properties	Centralized property and PG listings
Unreliable property information	Property approval and administrative oversight
Fake or misleading reviews	Review monitoring and moderation
Difficulty finding roommates	Dedicated roommate discovery
Manual rental management	Digital property and tenant management
Unorganized property visits	Online visit scheduling
Complicated rental requests	Digital rental request system
Poor communication	Direct owner contact and support system
✨ Key Features
👤 1. Tenant Application
Secure registration and login.
Email/password and Google authentication.
Browse available PGs, flats, hostels, and rental properties.
Search properties by location and other criteria.
Advanced property filters:
Budget
Property type
Gender preference
Room type
Amenities
View property details and image galleries.
Save favorite properties to a wishlist.
Schedule property visits.
Submit rental applications.
View approved rental agreements.
View rent details and available promo coupons.
UPI payment instructions.
Find compatible roommates.
Submit and read property reviews.
View property locations using Google Maps.
Manage profile and contact support.
🏢 2. Property Owner Application
Add and manage rental property listings.
Maintain property information and details.
Manage property availability.
View tenant visit requests.
Handle rental applications.
Approve or reject tenant requests.
Manage property-related information.
🛡️ 3. Admin Application
Monitor overall platform activities.
Manage tenant and property owner information.
Review and approve property listings.
Monitor property reviews.
Identify and handle suspicious or fake reviews.
Manage support requests.
Maintain platform quality and reliability.
🤝 4. Roommate Finder

Finding a flat is only one part of the problem. Finding the right person to share it with can be equally challenging.

RentEasy includes a roommate discovery feature that helps tenants:

Discover other users looking for accommodation.
Find potential roommates based on relevant profile information.
Filter roommate profiles.
Connect with potential roommates.
🛠️ Technology Stack
Technology	Purpose
Flutter	Cross-platform application development
Dart	Application programming language
Firebase Authentication	User authentication
Cloud Firestore	Real-time cloud database
GetX	State management, navigation, and dependency injection
GetStorage	Local key-value storage
Google Sign-In	Social authentication
Image Picker	Selecting profile images
URL Launcher	Google Maps and external communication
Connectivity Plus	Network connectivity monitoring
🏗️ Application Architecture

RentEasy follows a feature-oriented architecture with separation between UI, controllers, and repositories.

Application flow:

text
              RentEasy Ecosystem
                      |
          Shared Firebase Backend
                      |
        +-------------+-------------+
        |             |             |
      Tenant        Owner         Admin
        App           App           App
        |             |             |
        +-------------+-------------+
                      |
               Cloud Firestore
                      |
          Real-Time Data Synchronization


Tenant application data flow:

text
UI / Screens
     |
     v
GetX Controllers
     |
     v
Repository Layer
     |
     v
Firebase Services
     |
     v
Cloud Firestore

📂 Project Structure

The tenant application follows a feature-first structure.

text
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

🚀 Getting Started

Follow these steps to run the Tenant application locally.

Prerequisites
Flutter SDK
Dart SDK
Android Studio or VS Code
Firebase account
Git
1. Clone the Repository
bash
git clone https://github.com/Raviraj-Dhadhal/renteasy_app_flutter.git

2. Navigate to the Project
bash
cd renteasy_app_flutter

3. Install Dependencies
bash
flutter pub get

4. Configure Firebase

Configure Firebase for your Flutter application using FlutterFire CLI.

bash
dart pub global activate flutterfire_cli
flutterfire configure


Ensure Firebase Authentication and Cloud Firestore are enabled and configured correctly.

The generated Firebase configuration must be available to the application.

5. Run the Application
bash
flutter run

🔐 Security & Data Management
Firebase Authentication handles user authentication.
Cloud Firestore stores and synchronizes application data.
Property approval workflows help prevent unapproved listings from appearing to tenants.
Input validation helps prevent invalid submissions.
Role-based application workflows separate tenant, owner, and admin responsibilities.

Firebase security rules should enforce the appropriate permissions for each role.

🎓 Project Objectives

The primary objectives of RentEasy are:

Simplify the process of finding rental properties.
Provide property owners with an organized property management system.
Improve trust through property and review oversight.
Help students and professionals find suitable roommates.
Digitize property visits and rental requests.
Provide a centralized platform connecting tenants, owners, and administrators.
Demonstrate real-world application development using Flutter and Firebase.
🔮 Future Enhancements
AI-based roommate recommendations.
Advanced property recommendation system.
Integrated online payment gateway.
Digital rental agreement signing.
Property verification system.
Advanced fake-review detection.
In-app chat between tenants and owners.
Push notifications for rental updates.
More advanced location-based property discovery.
👨‍💻 Project Information

Project Name: RentEasy

Project Type: College Group Project

Domain: Real Estate / Property Rental Management

Frontend: Flutter & Dart

Backend: Firebase

Repository: RentEasy Flutter Application

❤️ Acknowledgement

RentEasy was developed as an academic project with the goal of solving real-world rental accommodation problems through technology.

We aim to make property discovery, rental management, and roommate finding simpler, smarter, and more reliable.

RentEasy – Making Renting Easier for Everyone!