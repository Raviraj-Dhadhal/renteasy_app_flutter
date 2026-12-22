# RentEasy (Tenant App) — Complete Flutter & Firebase Project Viva Study Book

> **Authoring Note:** Every class name, file path, package, widget, controller, repository, and Firebase collection in this book is verified directly from your actual `renteasy_app` source code. Read this single file end-to-end to master your project for tomorrow's viva.

---

## Table of Contents
1. [Chapter 1: Project Introduction](#chapter-1-project-introduction)
2. [Chapter 2: Complete Folder Structure](#chapter-2-complete-folder-structure)
3. [Chapter 3: Technology Stack and Dependencies](#chapter-3-technology-stack-and-dependencies)
4. [Chapter 4: Complete Architecture](#chapter-4-complete-architecture)
5. [Chapter 5: Complete Feature-by-Feature Explanation](#chapter-5-complete-feature-by-feature-explanation)
6. [Chapter 6: Every Button and Interactive Element](#chapter-6-every-button-and-interactive-element)
7. [Chapter 7: Dart Programming Concepts Used in My Project](#chapter-7-dart-programming-concepts-used-in-my-project)
8. [Chapter 8: Flutter Concepts Used in My Project](#chapter-8-flutter-concepts-used-in-my-project)
9. [Chapter 9: State Management (GetX)](#chapter-9-state-management-getx)
10. [Chapter 10: Database, Backend and Local Storage](#chapter-10-database-backend-and-local-storage)
11. [Chapter 11: Complete Application Execution Flow](#chapter-11-complete-application-execution-flow)
12. [Chapter 12: Error Handling and Edge Cases](#chapter-12-error-handling-and-edge-cases)
13. [Chapter 13: Complete Project Viva Question Bank (105 Questions)](#chapter-13-complete-project-viva-question-bank-105-questions)
14. [Chapter 14: Tricky Questions and Defense](#chapter-14-tricky-questions-and-defense)
15. [Chapter 15: Complete Project Demonstration Script](#chapter-15-complete-project-demonstration-script)
16. [Chapter 16: Last-Minute Revision Notes (15-Minute Cheat Sheet)](#chapter-16-last-minute-revision-notes-15-minute-cheat-sheet)

---

# Chapter 1: Project Introduction

### 1.1 What My Project Does
**RentEasy** is a mobile **Property & PG Rental Management System** built with Flutter and Firebase. Our college group project has three roles sharing one Firebase backend (`nestora-app-c14d8`): **Tenant App** (this repository: `renteasy_app`), **PG Owner App**, and **Admin App**.
In the **Tenant App**, users can register/log in (Email/Password or Google Sign-In), browse approved PGs/flats/hostels in real time, search and filter by budget/type/gender/room type/amenities, save favorites to a wishlist, schedule property visits, submit rental requests, view their active rent agreement, calculate monthly rent with dynamic promo coupons and UPI payment instructions, find compatible roommates, post and read property reviews, view property locations in Google Maps, and submit support tickets.

### 1.2 Problem It Solves
Students and working professionals moving to a new city normally rely on scattered brokers, unverified phone numbers, paper agreements, and manual rent reminders. RentEasy centralizes property discovery, visit scheduling, rental applications, agreements, rent billing, roommate discovery, and support into one real-time mobile app.

### 1.3 Main Objectives
- Provide a clean, fast cross-platform mobile UI for tenants using Flutter & Dart.
- Store and synchronize users, properties, visits, rental requests, reviews, coupons, and support tickets in real time using Cloud Firestore.
- Prevent duplicate bookings and invalid inputs using client-side validation and Firestore duplicate checks.
- Keep zero paid cloud storage dependency by bundling property images as assets and storing user profile avatars locally on the device (`Image.file`).

### 1.4 Target Users
- **Tenants (Primary users of `renteasy_app`):** College students and working professionals looking for PGs, hostels, flats, studios, or roommates.
- **PG Owners & Admins (Companion apps sharing `nestora-app-c14d8`):** Owners list properties and approve visits/rental requests; Admins approve listings, resolve support tickets, and manage discount coupons.

### 1.5 Technologies Used
- **Frontend:** Flutter SDK + Dart (`sdk: ^3.13.4`)
- **State Management, Routing & DI:** GetX (`get: ^4.7.3`)
- **Local Storage:** `get_storage: ^2.1.1`
- **Backend & Auth:** `firebase_core`, `firebase_auth`, `cloud_firestore`, `google_sign_in`
- **Utilities:** `connectivity_plus`, `url_launcher`, `image_picker`, `path_provider`, `intl`, `flutter_svg`, `iconsax_flutter`, `smooth_page_indicator`, `cached_network_image`, `http`, `logger`

### 1.6 Why Flutter and Dart Were Used
- Single codebase for Android, iOS, and Web with native-like performance.
- Hot Reload / Hot Restart speeds up UI iteration.
- Dart's `async`/`await`, `Future`, and `Stream` integrate naturally with Firebase Authentication and Cloud Firestore real-time `.snapshots()`.

### 1.7 Ready-to-Speak Introductions

- **30-Second Introduction:**
  > "Good morning Sir/Ma'am. My project is **RentEasy**, a Flutter and Firebase mobile application for PG and rental property management. I built the Tenant application using Flutter, Dart, GetX state management, and Cloud Firestore. Tenants can search and filter verified PGs, save wishlists, book property visits, submit rental requests, view dynamic rent agreements and UPI rent bills with promo coupons, find roommates, and post reviews in real time."

- **1-Minute Introduction:**
  > "Good morning Sir/Ma'am. Our group project is **RentEasy – Property Rental Management System**, divided into Tenant, PG Owner, and Admin apps sharing one Firebase project. I implemented the **Tenant App** in Flutter using a feature-first MVC + Repository architecture with GetX. For authentication, it supports Email/Password login, Sign Up, Google Sign-In, Password Reset, and persistent sessions via Firebase Auth and `GetStorage`. For PG discovery, it streams approved listings from Cloud Firestore in real time, with live search, multi-criteria filtering, sorting, and Google Maps redirection via `url_launcher`. Tenants can also manage wishlists, book visits with duplicate-date prevention, submit rental requests, view owner-approved rent agreements, pay rent via UPI with dynamic Firestore coupons, find roommates, and track support tickets."

- **3-Minute Explanation:**
  > Combine the 1-minute intro with:
  > 1. **Architecture:** Explain `main.dart` → `GeneralBindings` (`NetworkManager`) → `AuthenticationRepository.screenRedirect()` → `NavigationMenu` (5 tabs).
  > 2. **Data Layer:** Explain how UI widgets (`StatelessWidget` + `Obx`) talk to `GetxController`s, which call `Repository` classes in `lib/data/repositories/` that talk to Firebase and map errors via `lib/utilities/exceptions/`.
  > 3. **Key Engineering Decisions:** Why we used `url_launcher` for Google Maps instead of a paid Maps SDK, why profile pictures use local device storage (`image_picker` + `path_provider` + `Image.file`) instead of Firebase Storage (Spark plan), and how the Owner/Admin apps unlock Rent Agreement & Pay Rent by approving `rental_requests`.

---

# Chapter 2: Complete Folder Structure

### 2.1 Feature-First vs Layer-First Architecture
- **Layer-First Architecture:** Groups all files by technical role (`screens/`, `controllers/`, `models/` at the root). As an app grows, finding files for one feature (e.g., Login) requires jumping across 4–5 distant folders.
- **Feature-First Architecture (Used in `renteasy_app`):** Groups screens, controllers, and models by **feature** (`features/authentication/`, `features/pg/`), while keeping truly shared code in `commons/`, `data/repositories/`, `bindings/`, and `utilities/`. This makes each feature modular, easy to navigate, and easy to maintain.

### 2.2 Complete Project Tree (`renteasy_app/lib/`)

```text
renteasy_app/lib/
├── main.dart                                # App entry point, Firebase + GetStorage init, RentEasyApp root
├── navigation_menu.dart                     # 5-tab bottom NavigationBar + NavigationController
├── firebase_options.dart                    # FlutterFire generated Firebase config (gitignored)
├── bindings/
│   └── general_bindings.dart                # Registers global NetworkManager at startup
├── commons/                                 # Reusable UI widgets & styles shared across features
│   ├── style/
│   │   ├── button_styles.dart               # AppButtonStyles.primaryButton
│   │   └── spacing_styles.dart              # AppSpacingStyle
│   └── widgets/
│       ├── app_bar/appbar.dart              # RAppBar (back arrow, custom title, logout action)
│       ├── chips/filter_chip_pill.dart      # RFilterChipPill
│       ├── floating_action_button/floating_action_button.dart # RFloatingActionButton -> Google Maps
│       ├── login_signup/form_divider.dart   # AppFormDivider
│       ├── login_signup/social_buttons.dart # AppSocialButtons (Google Sign-In)
│       ├── property_cards/property_card_horizontal.dart # RPropertyCardHorizontal
│       ├── property_cards/property_card_vertical.dart   # RPropertyCardVertical + Wishlist heart
│       ├── search_bar/search_container.dart # RSearchContainer
│       ├── success_screen/success_screen.dart # SuccessScreen (post-signup)
│       └── texts/section_heading.dart       # RSectionHeading
├── data/
│   └── repositories/                        # Data Access Layer (direct Firebase Auth & Firestore calls)
│       ├── authentication/authentication_repository.dart
│       ├── property/property_repository.dart
│       ├── rental_request/rental_request_repository.dart
│       ├── review/review_repository.dart
│       ├── support/support_repository.dart
│       ├── user/user_repository.dart
│       └── visit/visit_repository.dart
├── features/
│   ├── authentication/                      # Auth Feature
│   │   ├── controllers/                     # onboarding_controller, login_controller, signup_controller, forget_password_controller
│   │   ├── models/user_model.dart           # UserModel (users collection)
│   │   └── screens/                         # splash_screen, onboarding/, login/, sign_up/, pass_config/, terms_privacy/
│   └── pg/                                  # PG & Tenant Feature
│       ├── controllers/                     # property, user, wishlist, search_filter, book_visit, rental_request, pay_rent, review, roommate, contact_us
│       ├── models/                          # property_model, visit_model, rental_request_model, review_model, support_ticket_model
│       └── screens/                         # home/, search/, filter/, search_results/, featured/, nearby/, wishlist/, property_details/, gallery/, reviews/, owner_profile/, book_visit/, rental_request/, rent_agreement/, rent_pay/, roommate/, contact_us/, profile/
└── utilities/
    ├── constants/                           # colors.dart, enums.dart, image_string.dart, sizes.dart, text_strings.dart
    ├── devices/devices_utilities.dart       # Device screen/keyboard helpers
    ├── exceptions/                          # firebase_auth_exceptions, firebase_exceptions, format_exceptions, platform_exceptions
    ├── formatters/formatters.dart           # AppFormatter (date/phone formatting)
    ├── helpers/                             # network_manager.dart, map_helper.dart, helper_function.dart, pricinng_calculator.dart
    ├── popups/                              # full_screen_loader.dart, loaders.dart, contact_preview_dialog.dart, upi_payment_preview_dialog.dart
    └── validators/validation.dart             # AppValidators
```

---

# Chapter 3: Technology Stack and Dependencies

Every dependency from `renteasy_app/pubspec.yaml` verified from source code:

| Package | Version | What It Does & Why Used | Where Used in Project | If Removed |
|---|---|---|---|---|
| `firebase_core` | `^5.2.0` | Initializes Firebase SDK for the platform. | `main.dart` (`Firebase.initializeApp`) | App cannot connect to any Firebase service. |
| `firebase_auth` | `^7.1.0` | Email/Password & OAuth authentication, password reset, account deletion. | `authentication_repository.dart`, `user_controller.dart` | Login, Sign Up, Google Sign-In, Reset Password, and Logout break. |
| `cloud_firestore` | `^7.2.0` | Real-time NoSQL cloud database (`users`, `properties`, `reviews`, `visits`, `rental_requests`, `coupons`, `support_tickets`). | All 7 repositories + `PayRentController`, `RoommateController`, `RentAgreementScreen` | All live data, bookings, requests, reviews, and coupons stop working. |
| `google_sign_in` | `^7.2.0` | Native Google account sign-in (`GoogleSignIn.instance`). | `authentication_repository.dart` (`signInWithGoogle`, `logout`) | "Continue with Google" login fails. |
| `get` | `^4.7.3` | State management (`.obs`, `Obx`), routing (`Get.to`, `Get.offAll`), DI (`Get.put`, `Get.find`), dialogs/snackbars. | `main.dart` (`GetMaterialApp`), `navigation_menu.dart`, all controllers & screens | Entire navigation, reactive UI, and DI architecture breaks. |
| `get_storage` | `^2.1.1` | Fast synchronous local key-value storage on device. | `main.dart`, `onboarding_controller.dart`, `authentication_repository.dart`, `login_controller.dart`, `search_filter_controller.dart` | Onboarding shows every launch, Remember Me & recent searches fail. |
| `connectivity_plus` | `^7.3.2` | Checks & streams Wi-Fi/mobile network connectivity. | `utilities/helpers/network_manager.dart` | Offline check & auto "No Internet Connection" popup stop working. |
| `url_launcher` | `^6.3.3` | Launches external URLs (`https:`, `tel:`, `sms:`). | `map_helper.dart` (Google Maps), `contact_preview_dialog.dart` (Call/SMS/WhatsApp) | Google Maps, Call, SMS, and WhatsApp buttons stop working. |
| `image_picker` | `^1.2.4` | Picks photos from device gallery. | `user_controller.dart` (`uploadLocalProfilePicture`) | Users cannot pick a profile picture from gallery. |
| `path_provider` *(transitive in `pubspec.lock`)* | `—` | Finds persistent app documents directory on phone. | `user_controller.dart` (`getApplicationDocumentsDirectory`) | Copied profile image path cannot be saved persistently. |
| `flutter_svg` | `^2.3.0` | Renders `.svg` vector brand logo. | `splash_screen.dart` (`SvgPicture.asset`) | Brand SVG logo on splash screen fails to render. |
| `iconsax_flutter` | `^1.0.1` | Modern icon pack used in navigation bar & forms. | `navigation_menu.dart` (`Iconsax.heart`, `Iconsax.people`, `Iconsax.user_search`) | Bottom bar icons break. |
| `smooth_page_indicator` | `^3.0.0` | Animated dots indicator for onboarding slides. | `onboarding_dot_navigation.dart` | Onboarding dot indicator breaks. |
| `intl` | `^0.20.3` | Date/number formatting utilities. | `utilities/formatters/formatters.dart` | Formatted dates in `AppFormatter` break. |
| `firebase_storage` | `^14.1.0` | Declared in `pubspec.yaml`, **NOT used in Dart code** (requires Blaze billing plan). | Unused (kept only in `pubspec.yaml`) | Zero runtime impact if removed. |
| `cached_network_image`, `http`, `logger` | `^4.0.7` / `^1.6.0` / `^2.8.0` | Utility dependencies listed in `pubspec.yaml`. | Not directly required by core Firestore flows (images use `Image.asset` / `Image.file` / `Image.network`). | Minimal/no impact on current flows. |

---

# Chapter 4: Complete Architecture

### 4.1 Layered Dependency Flow
RentEasy follows **UI → Controller → Repository → Firebase / Local Storage**:
1. **UI Layer (`screens/` & `widgets/`):** Pure `StatelessWidget`s (except a couple of legacy UI widgets like `HomeCategoryChips` and `PropertyDetailsScreen` animation/tab state) wrapped in `Obx()` or `StreamBuilder`/`FutureBuilder`. They never write `FirebaseFirestore.instance` directly (except read-only helpers in `RentAgreementScreen`, `PayRentController`, and `RoommateController`).
2. **Controller Layer (`controllers/`):** `GetxController` subclasses holding `.obs` state, `TextEditingController`s, `GlobalKey<FormState>`, and user actions. They validate forms, check `NetworkManager.instance.isConnected()`, show `AppFullScreenLoader`, call Repositories, and display `AppLoaders`.
3. **Repository Layer (`lib/data/repositories/`):** Talks to `FirebaseAuth.instance` and `FirebaseFirestore.instance`, converts `DocumentSnapshot`s via `Model.fromSnapshot()`, and catches/throws friendly exception strings.

```mermaid
flowchart LR
    UI["UI Screen (StatelessWidget + Obx)"] -->|"calls action"| Ctrl["GetxController (.obs state)"]
    Ctrl -->|"checks"| Net["NetworkManager (connectivity_plus)"]
    Ctrl -->|"calls"| Repo["Repository (lib/data/repositories)"]
    Repo -->|"reads/writes"| FB["FirebaseAuth / Cloud Firestore"]
    Ctrl -->|"reads/writes"| GS["GetStorage (Local)"]
    FB -->|"Stream / Future"| Repo
    Repo -->|"Model"| Ctrl
    Ctrl -->|".obs updates"| UI
```

### 4.2 Startup Initialization (`main.dart`)
1. `WidgetsFlutterBinding.ensureInitialized()` prepares platform channels.
2. `await GetStorage.init()` opens local key-value storage.
3. `await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)` connects Firebase, then `.then((_) => Get.put(AuthenticationRepository()))` registers `AuthenticationRepository` permanently.
4. `runApp(const RentEasyApp())` boots `GetMaterialApp` with `initialBinding: GeneralBindings()` (which registers `NetworkManager`) and shows `SplashScreen()` while `AuthenticationRepository.onReady()` runs `screenRedirect()`.

---

# Chapter 5: Complete Feature-by-Feature Explanation

### Feature 1: Onboarding & Authentication (Login, Sign Up, Google Sign-In, Forgot Password)
- **5.1 Overview:** Controls first-time onboarding, persistent login sessions, new account creation, Google Sign-In, and password reset.
- **5.2 Files Involved:**
  - `lib/data/repositories/authentication/authentication_repository.dart` (`AuthenticationRepository`)
  - `lib/features/authentication/controllers/onboarding_controller.dart` (`OnBoardingController`)
  - `lib/features/authentication/controllers/login_controller.dart` (`LoginController`)
  - `lib/features/authentication/controllers/signup_controller.dart` (`SignUpController`)
  - `lib/features/authentication/controllers/forget_password_controller.dart` (`ForgetPasswordController`)
  - `lib/features/authentication/models/user_model.dart` (`UserModel`)
  - `lib/data/repositories/user/user_repository.dart` (`UserRepository`)
  - Screens: `splash_screen.dart`, `onboarding.dart`, `login.dart`, `sign_up.dart`, `forgot_pass.dart`, `reset_pass.dart`
- **5.3 Important Functions:**
  - `AuthenticationRepository.screenRedirect()` (`Future<void>`): Checks `_auth.currentUser`. If logged in → `Get.offAll(() => const NavigationMenu())`. Else reads `deviceStorage.read('isFirstTime')`: `true`/`null` → `OnBoardingScreen()`, `false` → `LoginScreen()`.
  - `SignUpController.signup()` (`Future<void>`): Starts loader → checks `NetworkManager.isConnected()` → validates `signUpFormKey` & `privacyPolicy.value` → calls `registerWithEmailAndPassword` → saves `UserModel(role: 'tenant')` via `UserRepository.saveUserRecord()` → opens `SuccessScreen` → `NavigationMenu`.
  - `LoginController.emailAndPasswordSignIn()` (`Future<void>`): Starts loader → checks internet → validates `loginFormKey` → writes/removes `REMEMBER_ME_EMAIL`/`REMEMBER_ME_PASSWORD` in `GetStorage` → calls `loginWithEmailAndPassword` → calls `screenRedirect()`.
  - `LoginController.googleSignIn()` (`Future<void>`): Calls `signInWithGoogle()` → calls `UserController.saveUserRecord(userCredentials)` (creates Firestore doc only if new user) → `screenRedirect()`.
  - `ForgetPasswordController.sendPasswordResetEmail()` (`Future<void>`): Calls `AuthenticationRepository.sendPasswordResetEmail()` → navigates to `ResetPassScreen`.
- **5.4 Code Snippet (Screen Redirect):**
  ```dart
  Future<void> screenRedirect() async {
    final user = _auth.currentUser;
    if (user != null) {
      Get.offAll(() => const NavigationMenu());
    } else {
      deviceStorage.writeIfNull('isFirstTime', true);
      deviceStorage.read('isFirstTime') != true
          ? Get.offAll(() => const LoginScreen())
          : Get.offAll(() => const OnBoardingScreen());
    }
  }
  ```
- **5.5 Viva Q&A:**
  - *Q: Why is `AuthenticationRepository` put in `main.dart`?* So `onReady()` runs immediately after `Firebase.initializeApp()` and redirects from `SplashScreen` without any hardcoded timer.

### Feature 2: Home, Featured & Nearby Properties
- **5.1 Overview:** Displays user greeting/avatar, search bar, category chips, promo banner, Featured PGs, Nearby PGs, and Map buttons.
- **5.2 Files Involved:**
  - `lib/features/pg/models/property_model.dart` (`PropertyModel`)
  - `lib/data/repositories/property/property_repository.dart` (`PropertyRepository`)
  - `lib/features/pg/controllers/property_controller.dart` (`PropertyController`)
  - `lib/features/pg/screens/home/home.dart`, `home_category_chips.dart`, `home_promo_banner.dart`, `home_featured_section.dart`, `home_nearby_section.dart`
  - `lib/features/pg/screens/featured/featured_properties.dart`, `lib/features/pg/screens/nearby/nearby_properties.dart`
- **5.3 Important Functions:**
  - `PropertyRepository.streamApprovedProperties()` (`Stream<List<PropertyModel>>`): Streams `properties` where `approvalStatus == 'approved'`.
  - `PropertyController.listenToProperties()` (`void`): Subscribes to `streamApprovedProperties()` and updates `RxList<PropertyModel> allProperties`.
  - `featuredProperties` & `nearbyProperties` getters filter `allProperties` by `isFeatured`.
- **5.4 Viva Q&A:**
  - *Q: Why filter `approvalStatus == 'approved'`?* So properties newly added by PG Owners (`pending`) do not appear to Tenants until Admin approves them.

### Feature 3: Search, Filter & Sorting
- **5.1 Overview:** Lets tenants search PGs by keyword/city, save recent searches locally, apply multi-criteria filters, and sort results.
- **5.2 Files Involved:**
  - `lib/features/pg/controllers/search_filter_controller.dart` (`SearchFilterController`)
  - `lib/features/pg/screens/search/search.dart`, `search_recent_list.dart`, `search_popular_grid.dart`
  - `lib/features/pg/screens/filter/filter.dart`, `filter_budget_slider.dart`, `filter_property_type.dart`, `filter_room_type.dart`, `filter_amenities.dart`
  - `lib/features/pg/screens/search_results/property_list.dart`
- **5.3 Key Logic (`SearchFilterController.filteredProperties`):**
  - Filters `PropertyController.instance.allProperties` in memory (0 extra Firestore reads) by `searchQuery`, `minBudget`–`maxBudget`, `selectedPropertyType`, `selectedGender`, `selectedRoomType`, and `selectedAmenities`, then sorts by `Price: Low to High`, `Price: High to Low`, or `Highest Rating`.
  - `addRecentSearch(query)` stores up to 6 recent terms in `GetStorage` (`RECENT_SEARCHES`).

### Feature 4: Wishlist
- **5.1 Overview:** Lets tenants bookmark favorite PGs synced across sessions in Firestore `users/{uid}.wishlist`.
- **5.2 Files Involved:** `lib/features/pg/controllers/wishlist_controller.dart`, `lib/features/pg/screens/wishlist/wishlist.dart`, `wishlist_card.dart`, `property_card_vertical.dart`, `property_details.dart`.
- **5.3 Working:** `WishlistController.toggleWishlist(propertyId)` adds/removes `propertyId` from `RxList<String> wishlistIds`, saves to Firestore via `UserRepository.updateSingleField({'wishlist': wishlistIds.toList()})`, and `favoriteProperties` returns matching `PropertyModel`s.

### Feature 5: Property Details, Gallery, Reviews & Owner Profile
- **5.2 Files Involved:** `property_details.dart`, `property_detail_hero.dart`, `property_detail_gallery_preview.dart`, `property_detail_location_card.dart`, `property_detail_owner_card.dart`, `property_detail_reviews_preview.dart`, `gallery.dart`, `reviews_screen.dart`, `my_reviews.dart`, `review_controller.dart`, `review_repository.dart`, `owner_profile.dart`.
- **5.3 Working:**
  - `GalleryScreen` receives the tapped property's `heroImage` and `galleryImages` from Firestore.
  - `ReviewController.listenToPropertyReviews(propertyId)` streams `properties/{id}/reviews`, computes `averageRating`, `reviewCount`, and `starProgress(1..5)`, and supports `submitReview()` & `toggleHelpful()`.
  - `MyReviewsScreen` (`Profile → Reviews`) calls `ReviewRepository.getUserReviews(uid)` to show only reviews posted by the current user.
  - `OwnerProfileScreen` filters `PropertyController.allProperties` by `ownerId` to show the owner's real listings.
  - `AppContactPreview` (`contact_preview_dialog.dart`) opens Call (`tel:`), SMS (`sms:`), WhatsApp (`https://wa.me/`), or Copy Number.

### Feature 6: Book Visit & My Booked Visits
- **5.2 Files Involved:** `visit_model.dart`, `visit_repository.dart`, `book_visit_controller.dart`, `book_visit.dart`, `book_visit_calendar.dart`, `book_visit_time_selector.dart`, `book_visit_details_form.dart`, `book_visit_purpose_chips.dart`, `my_visits.dart`.
- **5.3 Working:** Pre-fills user info, prevents past dates in `BookVisitCalendar`, checks `VisitRepository.hasVisitForPropertyOnDate()` to block same-day duplicate bookings, saves to `visits` (`status: 'pending'`), and `MyVisitsScreen` streams `visits` for `tenantId == uid` with a **Cancel Visit** button.

### Feature 7: Rental Request, My Requests & Dynamic Rent Agreement
- **5.2 Files Involved:** `rental_request_model.dart`, `rental_request_repository.dart`, `rental_request_controller.dart`, `rental_request_form.dart`, `rental_form_fields.dart`, `review_rental_request.dart`, `my_rental_requests.dart`, `rent_agreement.dart`, `agreement_sections_list.dart`.
- **5.3 Working:**
  - `RentalRequestController` validates details, prevents duplicate active requests via `RentalRequestRepository.hasActiveRentalRequest()`, and saves to `rental_requests` (`status: 'pending'`).
  - `RentAgreementScreen` queries Firestore for an `approved` `rental_requests` doc or `users/{uid}.assignedPropertyId`. If none → shows `"No Active Rent Agreement"`. If approved → loads that PG's rent, deposit, owner details, and common PG rules (no digital signature box).

### Feature 8: Pay Rent, Dynamic Coupons & UPI Preview
- **5.2 Files Involved:** `pay_rent_controller.dart`, `pay_rent.dart`, `pay_rent_bill_details.dart`, `pay_rent_methods.dart`, `pay_rent_promo_code.dart`, `upi_payment_preview_dialog.dart`.
- **5.3 Working:**
  - `PayRentController.loadApprovedProperty()` loads **only** the owner-approved PG (`No Active Rent Due` if unapproved).
  - `applyPromoCode()` checks Firestore `coupons/{CODE}`, parses `discountPercent` (supports `10` or `"10%"`), and recalculates `discountAmount`, `discountedSubtotal`, and `totalPayable` (`+ ₹5.00` fee + `₹12.50` GST).
  - Only **UPI** is shown in `PayRentMethods`; **Pay Now** opens `AppUpiPaymentPreview` showing copyable UPI ID **`abc@okpay`** and a 24-hour status notice.

### Feature 9: Find Roommate, Contact Us, Profile & Google Maps
- **Find Roommate (`roommate_controller.dart`, `find_roommate.dart`):** Streams `users` where `role == 'tenant' && uid != currentUid`, filters by city/name and gender, and opens `AppContactPreview` on **Start Chatting**.
- **Contact Us (`contact_us_controller.dart`, `support_repository.dart`, `contact_us.dart`):** Saves tickets to `support_tickets` (`status: 'open'`), clears & resets the form, and streams **My Support Requests** (`PENDING` vs `RESOLVED`).
- **Profile & Edit Profile (`user_controller.dart`, `profile.dart`, `edit_profile.dart`, `re_authenticate_user_login_form.dart`):** Updates `fullName`, `phoneNumber`, `city`, `gender` (`Male`/`Female`), `dob` (`showDatePicker`), supports local gallery photo upload (`uploadLocalProfilePicture()` using `image_picker` + `path_provider` + `FileImage`), Logout, and Delete Account (with Re-Auth fallback).
- **Google Maps (`map_helper.dart`):** `AppMapHelper.openGoogleMaps()` launches Google Maps externally via `url_launcher`.

---

# Chapter 6: Every Button and Interactive Element

| Screen | Element / Widget | Callback & Function Chain | State / DB Effect | File Reference |
|---|---|---|---|---|
| **Onboarding** | Next (`ElevatedButton`) / Skip (`TextButton`) | `OnBoardingController.nextPage()` / `skipPage()` | Writes `isFirstTime: false` to `GetStorage`; navigates to `LoginScreen` | `onboarding_elevated_button.dart`, `onboarding_skip.dart` |
| **Login** | Password Eye `IconButton` | `controller.hidePassword.value = !controller.hidePassword.value` | Updates `Obx` `obscureText` | `login_form.dart` |
| **Login** | Remember Me `Checkbox` | `controller.rememberMe.value = !controller.rememberMe.value` | Saves/removes credentials on Sign In | `login_form.dart` |
| **Login** | Sign In `ElevatedButton` | `LoginController.emailAndPasswordSignIn()` → `NetworkManager.isConnected()` → `AuthenticationRepository.loginWithEmailAndPassword()` → `screenRedirect()` | Auth check; opens `NavigationMenu` | `login_form.dart` |
| **Login** | Google Button (`AppSocialButtons`) | `LoginController.googleSignIn()` → `AuthenticationRepository.signInWithGoogle()` → `UserController.saveUserRecord()` | Google Auth + creates `users/{uid}` if new | `social_buttons.dart` |
| **Login** | Forgot Password `TextButton` | `Get.to(() => const ForgotPassScreen())` | Opens `ForgotPassScreen` | `login_form.dart` |
| **Sign Up** | Create Account `ElevatedButton` | `SignUpController.signup()` → `registerWithEmailAndPassword()` → `UserRepository.saveUserRecord()` | Creates Auth user + `users/{uid}` doc | `sign_up_form.dart` |
| **Home** | Avatar `GestureDetector` | Sets `NavigationController.selectedIndex.value = 4` | Switches to Profile tab | `home.dart` |
| **Home** | Search Bar `RSearchContainer` / Filter icon | Opens `SearchScreen` / `FilterScreen` | Navigation | `home.dart` |
| **Home** | Category Chips (`RFilterChipPill`) | Opens `PropertyListScreen(searchQuery: category)` | Filters properties by category | `home_category_chips.dart` |
| **Home** | Featured `See All` / Nearby `View Map` / FAB | Opens `FeaturedPropertiesScreen` / `AppMapHelper.openGoogleMaps()` | Navigation / external Google Maps | `home_featured_section.dart`, `home_nearby_section.dart`, `floating_action_button.dart` |
| **Property Card** | Heart `IconButton` | `WishlistController.toggleWishlist(propertyId)` → `UserRepository.updateSingleField` | Updates `users/{uid}.wishlist` & `Obx` | `property_card_vertical.dart` |
| **Property Details** | Hero Image / Gallery Preview | Opens `GalleryScreen(propertyTitle, heroImage, galleryImages)` | Shows that property's photos | `property_detail_hero.dart`, `property_detail_gallery_preview.dart` |
| **Property Details** | Location Card | `AppMapHelper.openGoogleMaps(latitude, longitude, query)` | Opens Google Maps at property | `property_detail_location_card.dart` |
| **Property Details** | Owner Card Chat / Call | `AppContactPreview.show(name, phoneNumber)` | Dialog with Call (`tel:`), SMS (`sms:`), WhatsApp, Copy | `property_detail_owner_card.dart` |
| **Property Details** | Book Visit / Request Rental | Opens `BookVisitScreen` / `RentalRequestFormScreen` | Passes `propertyId` & `ownerId` | `property_details.dart` |
| **Search** | TextField `onChanged` / `onSubmitted` | Updates `searchQuery.value`; `addRecentSearch()` saves to `GetStorage` | Live search + navigates to `PropertyListScreen` | `search.dart` |
| **Filter** | Budget `RangeSlider`, Type/Gender/Room/Amenity chips, Reset, Show Properties | Updates `.obs` fields in `SearchFilterController`; `resetFilters()`; opens `PropertyListScreen` | Live `Show N Properties` count via `Obx` | `filter.dart` + `filter/widgets/` |
| **Reviews** | Write Review `IconButton` | `ReviewController.submitReview(propertyId)` → `ReviewRepository.addReview()` | Adds doc to `properties/{id}/reviews` | `reviews_screen.dart` |
| **Book Visit** | Calendar days, Time chips, Purpose chips, `Confirm Visit` | `BookVisitController.submitVisit()` → `hasVisitForPropertyOnDate()` → `VisitRepository.createVisit()` | Saves `visits` doc (`pending`) | `book_visit.dart` |
| **My Visits** | `Cancel Visit` `OutlinedButton` | `VisitRepository.cancelVisit(visitId)` | Updates `visits/{id}.status = 'cancelled'` | `my_visits.dart` |
| **Rental Request** | Move-in Date picker, Dropdowns, Agreement checkbox, `Send Request`, `Submit Rental Request` | `RentalRequestController.submitRentalRequest()` → `hasActiveRentalRequest()` → `RentalRequestRepository.createRentalRequest()` | Saves `rental_requests` doc (`pending`) | `rental_request_form.dart`, `review_rental_request.dart` |
| **Pay Rent** | Promo `Apply` / `Remove`, `Pay Now` | `PayRentController.applyPromoCode()` (reads `coupons/{CODE}`); `AppUpiPaymentPreview.show()` | Updates discount + opens UPI `abc@okpay` dialog | `pay_rent_promo_code.dart`, `pay_rent.dart` |
| **Roommates** | City/Name search, Gender dropdown, Reset, `Start Chatting` | `RoommateController` filters `users` (`role == 'tenant'`); `AppContactPreview.show()` | Live list filter + Contact dialog | `find_roommate.dart`, `roommate_match_card.dart` |
| **Contact Us** | `Send Message` `ElevatedButton` | `ContactUsController.submitTicket()` → `SupportRepository.createTicket()` | Saves `support_tickets` doc & resets form | `contact_message_form.dart` |
| **Profile** | Avatar / Edit icon, Menu items, `Close Account`, `Logout` | Opens `EditProfileScreen`, `MyVisitsScreen`, `WishlistScreen`, `MyRentalRequestsScreen`, `RentAgreementScreen`, `PayRentScreen`, `MyReviewsScreen`, `ContactUsScreen`, `deleteAccountWarningPopup()`, `AuthenticationRepository.logout()` | Firestore reads/writes / Auth logout & delete | `profile_header_card.dart`, `profile_activity_menu.dart`, `profile_settings_menu.dart` |
| **Edit Profile** | Avatar tap, Gender dropdown, DOB tap, `Save Changes` | `UserController.uploadLocalProfilePicture()`, `showDatePicker`, `UserController.updateUserProfile()` | Saves local file + updates `users/{uid}` | `edit_profile.dart` |

*UI-Only / Non-Functional Elements Explicitly Identified:*
- On `PayRentScreen`: `PayRentScreen` displays the UPI ID `abc@okpay` preview dialog rather than integrating an automated payment gateway SDK (Razorpay/Stripe), so rent status updates are verified manually by the owner/admin within 24 hours.
- On `PropertyDetailsScreen`, nearby landmarks (`Metro Station 500m`, `Civil Hospital 1.2km`) in `PropertyDetailLocationCard` are static UI labels while the map preview itself launches real Google Maps.

---

# Chapter 7: Dart Programming Concepts Used in My Project

Every concept below is **verified in `renteasy_app/lib/`**:

1. **Variables & Data Types (`String`, `int`, `double`, `bool`, `List<String>`, `Map<String, dynamic>`):**
   - *Actual Example (`property_model.dart`):* `final double price;`, `final List<String> amenities;`, `Map<String, dynamic> toJson()`.
   - *Viva Q:* Why `Map<String, dynamic>`? Because Firestore stores JSON-like key-value pairs where keys are `String` and values can be any type (`dynamic`).
2. **Null Safety (`?`, `!`, `??`):**
   - *Actual Example (`authentication_repository.dart`):* `User? get authUser => _auth.currentUser;` (`?` means nullable), `data['title'] ?? ''` (`??` provides fallback if null).
3. **`final` vs `const` vs `late`:**
   - `final`: Assigned once at runtime (`final controller = Get.put(UserController());`).
   - `const`: Compile-time constant (`const SizedBox(height: 16.0)` — improves Flutter performance).
   - `late`: Initialized after declaration before first use (`late final TextEditingController nameController;` in `edit_profile.dart`, `late StreamSubscription ... _connectivitySubscription;` in `network_manager.dart`).
4. **Classes, Objects, Constructors, Named & Optional Parameters:**
   - *Actual Example (`PropertyModel` in `property_model.dart`):* Uses `required this.propertyId` for mandatory named fields and `this.maintenance = 500` for optional fields with defaults. Also uses `factory PropertyModel.fromSnapshot(...)` and `static PropertyModel empty()`.
5. **Inheritance (`extends`) & Method Overriding (`@override`):**
   - *Actual Example:* Every controller `extends GetxController`, every screen `extends StatelessWidget` or `StatefulWidget`, `GeneralBindings extends Bindings`, and all override `build()`, `onInit()`, `onReady()`, or `onClose()`.
6. **Encapsulation (`_` private members):**
   - *Actual Example:* `final FirebaseAuth _auth = FirebaseAuth.instance;` in `AuthenticationRepository` and `final FirebaseFirestore _db = FirebaseFirestore.instance;` in repositories keep raw Firebase instances private inside the repository layer.
7. **Static Members:**
   - *Actual Example:* `static UserController get instance => Get.find();`, `AppColors.button`, `AppValidators.validateEmail`. Accessed on the class directly without creating a new instance.
8. **Arrow Functions (`=>`), Anonymous Functions, and Callbacks (`VoidCallback`):**
   - *Actual Example:* `onPressed: () => Get.back()`, `VoidCallback? onTap` in `RPropertyCardVertical`.
9. **Generics (`<T>`):**
   - *Actual Example:* `RxList<PropertyModel>`, `Future<List<VisitModel>>`, `StreamBuilder<List<SupportTicketModel>>`, `DropdownButton<String>`. Ensures compile-time type safety.
10. **Enums (`enum`):**
    - *Actual Example (`lib/utilities/constants/enums.dart`):* `enum TextSizes { small, medium, large }`, `enum RoomAvailability { ... }`, `enum PaymentMethods { ... }`.
11. **`Future`, `Stream`, `async`, `await`, `try-catch`:**
    - *Actual Example:* `Future<void> signup() async { try { await ... } catch (e) { ... } }` in `SignupController`.
12. **Extension Methods / Mixins:** Not explicitly defined in custom `renteasy_app` source files (Flutter's built-in `SingleTickerProviderStateMixin` is not required here, and no custom `extension` blocks are used).

---

# Chapter 8: Flutter Concepts Used in My Project

- **Widget Tree & `BuildContext`:** Every UI component is a widget; `BuildContext` locates a widget's position in the tree (e.g., `Theme.of(context)` in `appbar.dart`, `showDatePicker(context: context, ...)` in `edit_profile.dart`).
- **`StatelessWidget`:** Used across almost all screens (`HomeScreen`, `LoginScreen`, `WishlistScreen`, `BookVisitScreen`, `PayRentScreen`, `FindRoommateScreen`, `ContactUsScreen`). Redrawn reactively by GetX `Obx()`.
- **`StatefulWidget` & `setState()`:** Used only where local ephemeral UI state was kept (`EditProfileScreen` text controllers, `HomeCategoryChips` selected pill index, `PropertyDetailsScreen`, `PayRentBillDetails` / `RentalRequest` / etc.).
- **Core Layout Widgets Used:**
  - `Scaffold` (page structure with `appBar`, `body`, `bottomNavigationBar`, `floatingActionButton`)
  - `Column` & `Row` with `Expanded` (prevents horizontal text overflow)
  - `Container` (cards with `BoxDecoration`, `BorderRadius`, `BoxShadow`)
  - `Stack` & `Positioned` (badges over property images, camera badge on Edit Profile avatar, Onboarding slides)
  - `ListView.separated` & `GridView.builder` (vertical property lists, 2-column photo/filter grids with `shrinkWrap: true` and `NeverScrollableScrollPhysics()`)
  - `GestureDetector` (clickable cards, chips, avatars)
  - `Form` + `TextFormField` + `GlobalKey<FormState>` (validates all inputs before Firebase calls)

---

# Chapter 9: State Management (GetX)

RentEasy uses **GetX (`get: ^4.7.3`)** — NOT Provider, Riverpod, or Bloc.

### 9.1 How GetX Works Here
1. **Create State (`.obs`):** Inside a `GetxController`, add `.obs` to make any variable reactive (`RxBool`, `RxString`, `RxDouble`, `RxList<T>`, `Rx<UserModel>`).
2. **Register Controller (`Get.put`):** `final controller = Get.put(PropertyController());` creates the instance and calls `onInit()`.
3. **Access Anywhere (`Get.find`):** `static PropertyController get instance => Get.find();` retrieves the existing instance.
4. **Listen in UI (`Obx`):** `Obx(() => ...)` wraps only the widget reading `.obs` values. When `.value` or an `RxList` updates, **only that `Obx` widget rebuilds**.

```dart
// Controller (search_filter_controller.dart)
final minBudget = 2000.0.obs;
final maxBudget = 30000.0.obs;

// UI (filter.dart)
Obx(() => Text('Show ${controller.filteredProperties.length} Properties'))
```

*(Note: `Obx` requires at least one observable read synchronously inside its builder callback; inside `FilterRoomType`, `final selectedRoom = controller.selectedRoomType.value;` is read before `GridView.builder` so GetX registers the listener cleanly.)*

---

# Chapter 10: Database, Backend and Local Storage

RentEasy does **not** use custom REST APIs (`http` is only in `pubspec.yaml`, not used for backend calls). Instead, it uses **Firebase Authentication**, **Cloud Firestore**, and **Local Storage (`GetStorage` + `path_provider`)**.

### 10.1 Cloud Firestore Collections (`nestora-app-c14d8`)

| Collection | Document ID | Read / Write in Tenant App | Key Fields |
|---|---|---|---|
| `users` | `uid` | `.set()` on Sign Up, `.get()` in `UserRepository.fetchUserDetails()`, `.update()` for Profile/Wishlist/Local Photo, `.snapshots()` in `RoommateController`, `.delete()` on Delete Account | `uid`, `fullName`, `email`, `phoneNumber`, `city`, `gender`, `dob`, `profilePicture`, `role`, `wishlist`, `assignedPropertyId`, `createdAt` |
| `properties` | `propertyId` | `.snapshots()` where `approvalStatus == 'approved'` (`PropertyRepository`) | `propertyId`, `ownerId`, `ownerName`, `ownerPhone`, `title`, `description`, `propertyType`, `roomType`, `genderPreference`, `price`, `maintenance`, `securityDeposit`, `location`, `latitude`, `longitude`, `bedrooms`, `bathrooms`, `areaSqFt`, `isFurnished`, `hasParking`, `floor`, `amenities`, `heroImage`, `galleryImages`, `rating`, `availability`, `isFeatured`, `approvalStatus` |
| `properties/{id}/reviews` | `reviewId` | `.snapshots()` in `ReviewRepository`, `.set()` on `addReview()`, `.update()` on `helpfulCount` | `reviewId`, `userId`, `userName`, `userAvatar`, `rating`, `comment`, `attachedImage`, `helpfulCount`, `createdAt` |
| `visits` | `visitId` | `.set()` in `VisitRepository.createVisit()`, `.get()` for duplicate check, `.snapshots()` in `MyVisitsScreen`, `.update()` for `cancelVisit()` | `visitId`, `propertyId`, `propertyTitle`, `propertyLocation`, `propertyImage`, `ownerId`, `tenantId`, `tenantName`, `tenantPhone`, `tenantEmail`, `visitDate`, `timeSlot`, `purpose`, `specialRequest`, `status`, `createdAt` |
| `rental_requests` | `requestId` | `.set()` in `RentalRequestRepository.createRentalRequest()`, `.get()` for duplicate check / `RentAgreement` / `PayRent`, `.snapshots()` in `MyRentalRequestsScreen` | `requestId`, `propertyId`, `propertyTitle`, `propertyLocation`, `propertyPrice`, `propertyImage`, `ownerId`, `tenantId`, `fullName`, `mobileNumber`, `email`, `moveInDate`, `rentalDuration`, `occupants`, `messageToOwner`, `status`, `createdAt` |
| `coupons` | `code` (e.g. `RENT10`) | `.get()` in `PayRentController.applyPromoCode()` | `code`, `discountPercent`, `isActive` |
| `support_tickets` | `ticketId` | `.set()` in `SupportRepository.createTicket()`, `.snapshots()` in `ContactUsScreen` | `ticketId`, `userId`, `fullName`, `email`, `subject`, `message`, `status`, `createdAt` |

### 10.2 Local Storage (`GetStorage` & `path_provider`)
- **`GetStorage`:** `isFirstTime` (`OnBoardingController`), `REMEMBER_ME_EMAIL` & `REMEMBER_ME_PASSWORD` (`LoginController`), `RECENT_SEARCHES` (`SearchFilterController`).
- **`path_provider` + `image_picker`:** Copies selected profile picture to `getApplicationDocumentsDirectory()`, saves local file path in `users/{uid}.profilePicture`, and renders with `FileImage(File(path))`.

---

# Chapter 11: Complete Application Execution Flow

```mermaid
flowchart TD
    A["App Launch: main()"] --> B["GetStorage.init() + Firebase.initializeApp()"]
    B --> C["Get.put(AuthenticationRepository) + GeneralBindings(NetworkManager)"]
    C --> D["AuthenticationRepository.screenRedirect()"]
    D -->|"_auth.currentUser != null"| E["NavigationMenu (5 Tabs)"]
    D -->|"First Launch"| F["OnBoardingScreen -> LoginScreen"]
    D -->|"Returning User"| G["LoginScreen"]
    G -->|"Sign In / Google Sign-In"| E
    E --> H["UserController.fetchUserRecord() + PropertyController.listenToProperties()"]
    H --> I["Live Home, Search, Filter, Wishlist, Book Visit, Rental Request, Pay Rent, Reviews, Roommates, Contact Us"]
```

---

# Chapter 12: Error Handling and Edge Cases

1. **Invalid / Empty Inputs:** Checked via `AppValidators` (`validatorFullName`, `validateEmail`, `validatePassword`, `validateConfirmPassword`, `validateEmptyText`) and phone digit checks (`digits.length >= 10` in `BookVisitDetailsForm` and `RentalFormFields`).
2. **Network Failures:** `NetworkManager` listens continuously (`onConnectivityChanged`) and shows orange `No Internet Connection` snackbar; `isConnected()` blocks Firebase actions when offline.
3. **Firebase Auth / Firestore Failures:** Caught in Repositories and translated via `AppFirebaseAuthException`, `AppFirebaseException`, `AppPlatformException`, and `AppFormatException`.
4. **Loading States & Double-Tap Prevention:** `AppFullScreenLoader.openLoadingDialog(...)` blocks duplicate taps while async calls run, and `stopLoading()` closes it in both `try` and `catch`.
5. **Empty Data & Null Safety:** Every model has `.empty()` and `??` fallbacks; `WishlistScreen`, `MyVisitsScreen`, `MyRentalRequestsScreen`, `RentAgreementScreen`, `PayRentScreen`, `ReviewsScreen`, `MyReviewsScreen`, `FindRoommateScreen`, and `ContactUsScreen` all render clear empty-state messages.
6. **Duplicate Bookings & Requests:** `VisitRepository.hasVisitForPropertyOnDate()` prevents duplicate same-day visits; `RentalRequestRepository.hasActiveRentalRequest()` prevents duplicate active rental requests.
7. **Account Deletion Re-Authentication:** If Firebase throws `requires-recent-login`, `UserController.deleteUserAccount()` redirects to `ReAuthLoginForm` (`re_authenticate_user_login_form.dart`).
8. **Missing / Known Limits:** Firestore security rules are configured in Firebase Console (not stored locally in repo), and `PayRentScreen` uses a manual UPI preview (`abc@okpay`) instead of an automated payment gateway webhook.

---

# Chapter 13: Complete Project Viva Question Bank (105 Questions)

### A. Basic Project Questions (1–10)
1. **What is RentEasy?** — *Short:* A Flutter and Firebase PG & rental property management app. *Detail:* Built for tenants in a 3-app ecosystem (Tenant, PG Owner, Admin) sharing `nestora-app-c14d8`.
2. **What problem does RentEasy solve?** — Replaces scattered brokers, manual phone inquiries, and paper logs with real-time digital discovery, bookings, agreements, and rent billing.
3. **Who are the target users?** — College students and working professionals (Tenants), PG Owners, and System Admins.
4. **What is your role in the group project?** — Building and connecting the entire **Tenant / User App** (`renteasy_app`) to Firebase.
5. **How do the 3 apps communicate?** — Through shared Cloud Firestore collections (`properties`, `visits`, `rental_requests`, `users`, `support_tickets`, `coupons`) in `nestora-app-c14d8`.
6. **Why did you choose Flutter?** — Single Dart codebase for Android/iOS/Web, fast UI iteration with Hot Reload, and strong Firebase plugins.
7. **What IDE and SDK version are used?** — Dart SDK `^3.13.4` (`pubspec.yaml`), Flutter Material 3 UI.
8. **What happens when the app opens?** — `main.dart` initializes `GetStorage` and Firebase, registers `AuthenticationRepository` & `NetworkManager`, and redirects via `screenRedirect()`.
9. **What are the 5 tabs in `NavigationMenu`?** — Home, Search, Wishlist, Comp (Find Roommate), and Profile (`navigation_menu.dart`).
10. **What are the main limitations of the current version?** — No paid Firebase Storage (local photos/assets used) and manual UPI verification (`abc@okpay`) instead of an online payment gateway.

### B. Flutter Questions (11–22)
11. **What is a Widget?** — The basic building block of Flutter UI (text, layout, buttons, screens).
12. **Difference between `StatelessWidget` and `StatefulWidget`?** — `StatelessWidget` has no mutable `State` (`setState`); `StatefulWidget` holds mutable state and rebuilds via `setState()`.
13. **Why does RentEasy mostly use `StatelessWidget`?** — Because GetX `Obx()` handles reactive UI updates cleanly without `setState()`.
14. **What is `BuildContext`?** — A handle to the widget's location in the widget tree (used by `Theme.of(context)` and `showDatePicker`).
15. **What is `Scaffold`?** — Material page layout providing `appBar`, `body`, `bottomNavigationBar`, and `floatingActionButton`.
16. **Difference between `GetMaterialApp` and `MaterialApp`?** — `GetMaterialApp` (`main.dart`) wraps `MaterialApp` and enables GetX routing (`Get.to`), snackbars (`Get.snackbar`), dialogs, and `initialBinding`.
17. **What is `SafeArea`?** — Keeps bottom bars/buttons clear of system notches and navigation bars (`property_details.dart`, `book_visit.dart`, `pay_rent.dart`).
18. **Why use `SingleChildScrollView` + `NeverScrollableScrollPhysics` on inner `ListView`s?** — Allows the whole screen to scroll together without nested scroll conflicts (`home_featured_section.dart`).
19. **Difference between `Image.asset`, `Image.network`, and `Image.file`?** — `asset` loads bundled app images, `network` loads URLs, `file` loads local device files (used for user profile photos).
20. **What is `GestureDetector`?** — Detects taps on custom widgets like cards, chips, and avatars.
21. **How does `Form` validation work?** — `GlobalKey<FormState>` triggers `validator:` on every `TextFormField` (`sign_up_form.dart`, `login_form.dart`).
22. **Why `const` constructors?** — Allows Flutter to reuse widget instances at compile time, improving performance.

### C. Dart Questions (23–32)
23. **What is Null Safety (`?`, `!`, `??`)?** — Prevents null crashes at compile time (`?` allows null, `!` asserts non-null, `??` gives default fallback).
24. **Difference between `final` and `const`?** — `final` is set once at runtime; `const` is fixed at compile time.
25. **What does `late` mean?** — Promises Dart a non-nullable variable will be initialized before use (`edit_profile.dart`, `network_manager.dart`).
26. **What is `async` / `await`?** — Lets asynchronous `Future` code read sequentially without blocking the UI thread.
27. **Difference between `Future` and `Stream`?** — `Future` returns one result once (`.get()`); `Stream` emits multiple events over time (`.snapshots()`).
28. **What is a `factory` constructor?** — A constructor that can return a custom/existing instance, used in `PropertyModel.fromSnapshot(doc)` and `UserModel.fromSnapshot(doc)`.
29. **What is `Map<String, dynamic>`?** — Key-value structure used for Firestore JSON serialization (`toJson()`).
30. **What is `static` in Dart?** — Belongs to the class rather than an object instance (`UserController.instance`, `AppColors.button`).
31. **What are `enum`s used for?** — Fixed sets of named constants (`TextSizes`, `RoomAvailability`, `PaymentMethods` in `enums.dart`).
32. **What are Generics (`<T>`)?** — Type parameters like `RxList<PropertyModel>` or `StreamBuilder<List<VisitModel>>` for type safety.

### D. Architecture Questions (33–42)
33. **Which architecture does RentEasy follow?** — Feature-first MVC + Repository Pattern with GetX.
34. **What is the difference between Feature-First and Layer-First?** — Feature-first groups code by feature (`features/authentication/`, `features/pg/`); layer-first groups everything globally by type.
35. **Why use the Repository Pattern?** — Separates Firebase queries from UI/controllers, making code modular and centralizing exception handling.
36. **What is the role of `bindings/general_bindings.dart`?** — Registers global dependencies (`NetworkManager`) at app startup via `GetMaterialApp(initialBinding: ...)`.
37. **Where do models live and why?** — `features/authentication/models/` and `features/pg/models/`; they convert Firestore snapshots into typed Dart objects.
38. **Where do reusable widgets live?** — `lib/commons/widgets/` (`RAppBar`, `RPropertyCardVertical`, `RFloatingActionButton`, etc.).
39. **How do `utilities/exceptions/` work?** — Map raw Firebase error codes (`user-not-found`, `permission-denied`) to readable strings.
40. **How does `utilities/popups/` help?** — Provides consistent loading overlays (`AppFullScreenLoader`), snackbars (`AppLoaders`), and preview dialogs (`AppContactPreview`, `AppUpiPaymentPreview`).
41. **Why is `firebase_options.dart` gitignored?** — To avoid exposing project API configuration on public GitHub repositories.
42. **What is `.env.example`?** — A safe template showing required environment keys without exposing real values.

### E. State Management (GetX) Questions (43–52)
43. **What state management does RentEasy use?** — GetX (`get: ^4.7.3`).
44. **What is `.obs`?** — Makes a variable reactive (`RxBool`, `RxString`, `RxList`, `Rx<UserModel>`).
45. **What is `Obx()`?** — Observer widget that rebuilds **only** itself whenever an `.obs` variable read inside it changes.
46. **Difference between `Get.put()` and `Get.find()`?** — `Get.put()` creates & registers a controller; `Get.find()` retrieves an already-registered controller.
47. **What is `onInit()` vs `onReady()` vs `onClose()`?** — `onInit` runs on creation, `onReady` runs after first frame (`AuthenticationRepository`), `onClose` cleans up subscriptions/controllers.
48. **Why `Get.offAll()` on Login/Logout?** — Clears the navigation stack so pressing Back cannot return to Login/Home illegally.
49. **Why did `FilterRoomType` throw `"improper use of a GetX"` earlier?** — Because `GridView.builder` accessed `.obs` lazily inside `itemBuilder` instead of synchronously inside `Obx()`.
50. **Why were `dispose()` calls removed from `LoginController.onClose()`?** — Because `Get.offAll` route transitions could trigger a rebuild for 1 frame after `onClose()` disposed the `TextEditingController`.
51. **What is `GetStorage`?** — Synchronous local key-value storage used for onboarding flag, Remember Me, and recent searches.
52. **How does `UserController` avoid extra Firestore reads after Edit Profile?** — It updates Firestore via `updateSingleField` and updates local `user.update(...)` immediately.

### F. Database & Firebase Questions (53–64)
53. **Which Firebase services are used?** — Firebase Authentication and Cloud Firestore (`nestora-app-c14d8`).
54. **Why is Firebase Storage not used?** — It requires the paid Blaze plan; property images use bundled assets and profile photos use local device files.
55. **How does `AuthenticationRepository` persist login?** — Firebase Auth persists the session token; `screenRedirect()` checks `_auth.currentUser != null`.
56. **Why does Forgot Password succeed even for an unknown email?** — Firebase's Email Enumeration Protection prevents attackers from probing registered emails.
57. **Difference between `.set()`, `.update()`, and `.delete()`?** — `.set()` creates/overwrites a doc, `.update()` modifies specific fields, `.delete()` removes a doc.
58. **Difference between `.get()` and `.snapshots()`?** — `.get()` fetches once; `.snapshots()` opens a real-time listener stream.
59. **How are reviews structured in Firestore?** — As a subcollection `properties/{propertyId}/reviews`.
60. **Why is `visitId` / `requestId` / `ticketId` set after `.doc()`?** — Calling `_db.collection(...).doc()` generates a unique auto-ID first, which is stored inside the document's JSON too.
61. **How does `UserModel` store wishlist items?** — As `wishlist: List<String>` of `propertyId`s on `users/{uid}`.
62. **How does `RentAgreementScreen` know a user is assigned to a PG?** — Checks `rental_requests` (`status == 'approved'`) or `users/{uid}.assignedPropertyId`.
63. **How do coupons work in Firestore?** — Stored in `coupons/{CODE}` with `code`, `discountPercent` (e.g. `"10%"` or `10`), and `isActive`.
64. **What happens in Firebase when a user deletes their account?** — `UserRepository.removeUserRecord(uid)` deletes `users/{uid}` and `_auth.currentUser?.delete()` deletes the Auth user.

### G. Feature-Specific & Button/Callback Questions (65–90)
65. **How does Sign Up save data to two places?** — `SignUpController.signup()` creates the Auth user (`registerWithEmailAndPassword`) and then writes `users/{uid}` (`saveUserRecord`).
66. **How does Google Sign-In avoid overwriting existing profiles?** — `UserController.saveUserRecord()` calls `fetchUserRecord()` first and only writes a new doc if `user.value.uid.isEmpty`.
67. **How does the Home greeting update?** — `HomeScreen` wraps `RAppBar` in `Obx()` reading `UserController.instance.user.value.fullName`.
68. **How does the Search Bar filter properties?** — `SearchFilterController.filteredProperties` matches `searchQuery` against `title`, `location`, `propertyType`, and `roomType`.
69. **How are Recent Searches stored?** — `SearchFilterController.addRecentSearch()` saves up to 6 queries in `GetStorage('RECENT_SEARCHES')`.
70. **How does `FilterScreen` show live property count?** — `Obx(() => Text('Show ${controller.filteredProperties.length} Properties'))`.
71. **What happens when you tap the heart icon?** — `WishlistController.toggleWishlist(id)` updates `wishlistIds`, calls `updateSingleField`, and shows a snackbar.
72. **How does `GalleryScreen` show property-specific photos?** — `PropertyDetailHero` & `PropertyDetailGalleryPreview` pass `propertyTitle`, `heroImage`, and `galleryImages` to `GalleryScreen`.
73. **How does `ReviewRatingSummary` compute percentages?** — `ReviewController.starProgress(star)` divides count of reviews with that star rating by total `reviews.length`.
74. **How does `MyReviewsScreen` differ from `ReviewsScreen`?** — `ReviewsScreen` streams all reviews of one property; `MyReviewsScreen` calls `getUserReviews(uid)` for only the logged-in user's reviews.
75. **How does `OwnerProfileScreen` know an owner's properties?** — Filters `PropertyController.allProperties` where `p.ownerId == ownerId`.
76. **How does `AppContactPreview` work?** — Uses `url_launcher` with `tel:`, `sms:`, and `https://wa.me/` plus `Clipboard.setData` for Copy.
77. **How does `BookVisitCalendar` block past dates?** — Compares each cell's `DateTime` with `today`; if `isBefore(today)`, `onTap` is `null`.
78. **How are duplicate visits prevented?** — `VisitRepository.hasVisitForPropertyOnDate()` checks `visits` for the same `tenantId`, `propertyId`, and `visitDate` (excluding `cancelled`).
79. **How can a tenant cancel a visit?** — Tapping **Cancel Visit** in `MyVisitsScreen` calls `VisitRepository.cancelVisit(visitId)` to set `status: 'cancelled'`.
80. **How are duplicate rental requests prevented?** — `RentalRequestRepository.hasActiveRentalRequest()` blocks new requests if a `pending` or `approved` one exists.
81. **How does `ReviewRentalRequestScreen` show live form details?** — `RentalRequestApplicantCard` uses `Obx()` reading `RentalRequestController` fields.
82. **Why is there no digital signature on `RentAgreementScreen`?** — Removed to keep agreements simple and dynamic based on owner approval (`status: 'approved'`).
83. **Why can't a user pick any property on `PayRentScreen`?** — `PayRentController.loadApprovedProperty()` restricts billing strictly to the owner-approved PG.
84. **How does `Apply` coupon handle `"10%"` vs `10`?** — Strips `'%'` and calls `double.tryParse()`, supporting both strings and numbers.
85. **What happens when tapping `Pay Now`?** — `AppUpiPaymentPreview.show(amount)` opens the UPI dialog (`abc@okpay`) with copy and 24-hour status notice.
86. **How does `FindRoommateScreen` load roommates?** — `RoommateController` streams `users` where `role == 'tenant'` and excludes `currentUid`.
87. **What happens after tapping `Send Message` in Contact Us?** — Saves to `support_tickets`, clears `subject`/`message`, resets form validation, and shows in **My Support Requests**.
88. **How does `PENDING` turn into `RESOLVED` in Contact Us?** — Admin/Firebase updates `support_tickets/{id}.status` to `'resolved'`, and `.snapshots()` updates the UI live.
89. **How does `EditProfileScreen` handle Gender and DOB?** — Gender is a `DropdownButton` (`Male`/`Female`); DOB opens `showDatePicker`.
90. **How does `View Map` open Google Maps?** — `AppMapHelper.openGoogleMaps()` builds a `https://www.google.com/maps/search/?api=1&query=...` `Uri` and calls `launchUrl(..., mode: LaunchMode.externalApplication)`.

### H. Code-Level & Tricky Questions (91–105)
91. **What happens if `NetworkManager.isConnected()` is false during Login?** — Loader closes (`stopLoading()`), method returns early, and Firebase is not called.
92. **Why does `NetworkManager` use `Connectivity().onConnectivityChanged`?** — To alert the user immediately anywhere in the app if connectivity drops.
93. **Why use `Get.isRegistered<T>() ? T.instance : Get.put(T())`?** — Safely reuses an existing controller or creates one if not yet registered.
94. **Why does `ReviewRepository.getUserReviews` query `properties` instead of `collectionGroup`?** — Avoids needing a manual Firestore composite index setup while also getting each property's title and location.
95. **Why does `PropertyDetailReviewsPreview` pass `PropertyModel?`?** — So it can listen to `property.propertyId` reviews and display the live rating instead of static numbers.
96. **What does `SetOptions(merge: true)` do?** — Updates/adds specified fields without deleting other fields on the Firestore document.
97. **Why do phone validators strip `\D` (`replaceAll(RegExp(r'\D'), '')`)?** — So formatted numbers like `+91 98765 43210` pass 10+ digit validation cleanly.
98. **What happens if a local profile photo file is deleted from the phone?** — `File(pic).existsSync()` returns `false`, so `ProfileHeaderCard` safely falls back to `Icons.person_outline` without crashing.
99. **Why use `StreamSubscription?.cancel()` in `onClose()`?** — Prevents memory leaks when controllers (`PropertyController`, `ReviewController`, `RoommateController`, `NetworkManager`) are disposed.
100. **What does `shrinkWrap: true` do on `ListView.separated`?** — Sizes the `ListView` to its children so it can live inside a `SingleChildScrollView`.
101. **How does `PropertyModel.formattedPrice` format ₹15000?** — Inserts a comma before the last 3 digits (`₹15,000`).
102. **What is `FieldValue.serverTimestamp()`?** — Tells Firestore to stamp the document with the server's clock instead of the phone's local time.
103. **How does `BookVisitController` pre-fill tenant info?** — Reads `UserController.instance.user.value` inside `_prefillUserDetails()` in `onInit()`.
104. **What happens if you try to book a visit when not logged in?** — `AuthenticationRepository.instance.authUser?.uid` is empty, so it shows `'Sign in required'`.
105. **What does `flutter analyze` check?** — Static Dart analysis for syntax errors, missing imports, type mismatches, and lint warnings across `renteasy_app`.

---

# Chapter 14: Tricky Questions and Defense

1. **Why GetX instead of Provider/Bloc?** — GetX gives state management, routing, and dependency injection in one lightweight package with minimal boilerplate, ideal for rapid feature-first development.
2. **Why `url_launcher` for Maps instead of `google_maps_flutter`?** — `google_maps_flutter` requires a Google Cloud billing-linked Maps API key and heavy native map rendering; `url_launcher` opens the user's native Google Maps app reliably for directions and exploration at zero cost.
3. **Why local `Image.file` instead of Firebase Storage?** — Firebase Storage requires upgrading to the Blaze billing plan. Local `path_provider` storage + Firestore path keeps profile picture upload functional for free on that device.
4. **How do you handle offline users?** — `NetworkManager` warns immediately via `onConnectivityChanged` and blocks writes cleanly via `isConnected()`.
5. **What if Firebase Auth deletes a user? What about their old visits/tickets?** — `deleteAccount()` deletes `users/{uid}` and the Firebase Auth user; historical `visits`/`reviews`/`support_tickets` remain for owner/admin audit unless deleted separately.
6. **What would you improve next?** — Add Razorpay/Stripe payment gateway webhooks, Firebase Cloud Messaging (FCM) push notifications, and Firebase Storage for cross-device profile/property photos.

---

# Chapter 15: Complete Project Demonstration Script

1. **Startup & Auth:** Open the app → explain `SplashScreen` → `AuthenticationRepository.screenRedirect()` (if logged out, show `OnBoardingScreen` or `LoginScreen` with Remember Me & Google Sign-In; if logged in, explain persistent session opening `NavigationMenu`).
2. **Home Tab:** Point out `"Good Morning, <Name>"` (`Obx` + `UserController`), Featured & Nearby properties streaming live from Firestore, and tap **Nearby You → View Map** or the Map FAB to show Google Maps launching via `url_launcher`.
3. **Search & Filter:** Open **Search** → type a city or tap **Ahmedabad** → open **Filter** → adjust Budget slider & Room Type, show the live **`Show N Properties`** count updating via `Obx()`, then sort results.
4. **Wishlist:** Tap the heart icon on a property card → switch to **Wishlist** tab → show it synced in `users/{uid}.wishlist`.
5. **Property Details, Gallery, Reviews & Owner:** Open a property → tap Hero image to show property-specific `GalleryScreen` → scroll to **Reviews** → post a live review → tap Owner card to show `OwnerProfileScreen` & **Call/SMS/WhatsApp** preview dialog.
6. **Book Visit & Rental Request:** Tap **Book Visit** → pick date/time/purpose → confirm (mention duplicate same-day check) → show it in **Profile → Book Visit (`MyVisitsScreen`)**. Then show **Profile → Rental Request (`MyRentalRequestsScreen`)**.
7. **Rent Agreement & Pay Rent:** Open **Profile → Rent Agreement** (explain dynamic loading on owner approval, no digital signature) → open **Pay Rent** → apply coupon `RENT10` (10% off from Firestore `coupons`) → tap **Pay Now** to show UPI `abc@okpay` dialog.
8. **Roommates, Contact Us & Edit Profile:** Open **Comp (Find Roommate)** tab (live tenant list from `users`) → open **Profile → Contact Us** (send a ticket and show **My Support Requests** `PENDING`/`RESOLVED`) → open **Edit Profile** (Male/Female, DOB picker, local gallery photo).

---

# Chapter 16: Last-Minute Revision Notes (15-Minute Cheat Sheet)

- **Firebase Project:** `nestora-app-c14d8` (Shared by Tenant, PG Owner, and Admin apps).
- **Entry Point:** `lib/main.dart` → `GetStorage.init()` → `Firebase.initializeApp()` → `Get.put(AuthenticationRepository())` → `GeneralBindings()` (`NetworkManager`).
- **State Management:** GetX (`.obs`, `Obx()`, `Get.put()`, `Get.find()`, `Get.to()`, `Get.offAll()`).
- **7 Repositories (`lib/data/repositories/`):** `AuthenticationRepository`, `UserRepository`, `PropertyRepository`, `VisitRepository`, `RentalRequestRepository`, `ReviewRepository`, `SupportRepository`.
- **10 PG Controllers (`lib/features/pg/controllers/`):** `UserController`, `PropertyController`, `WishlistController`, `SearchFilterController`, `BookVisitController`, `RentalRequestController`, `PayRentController`, `ReviewController`, `RoommateController`, `ContactUsController`.
- **7 Firestore Collections:** `users`, `properties`, `properties/{id}/reviews`, `visits`, `rental_requests`, `coupons`, `support_tickets`.
- **Key Tricks to Remember:**
  - `.get()` = fetch once; `.snapshots()` = live stream.
  - No Firebase Storage (Spark plan) → bundled `assets/` for PGs, `Image.file` (`path_provider`) for profile photo.
  - Forgot Password succeeds on unknown emails because of Firebase **Email Enumeration Protection**.
  - Duplicate same-day visits & duplicate rental requests are blocked before writing to Firestore.
  - `RentAgreementScreen` and `PayRentScreen` unlock only for owner-approved PGs (`status == 'approved'` or `assignedPropertyId`).
