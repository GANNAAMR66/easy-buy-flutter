# 🛍️ KOVA — Modern Flutter E-Commerce App

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![REST API](https://img.shields.io/badge/REST_API-Integrated-FF6C37?style=for-the-badge&logo=postman&logoColor=white)
![Creativa](https://img.shields.io/badge/Creativa-Final_Project-2EA44F?style=for-the-badge&logo=github&logoColor=white)


**KOVA (Easy Buy Flutter)** is a full-featured, modern e-commerce mobile application built with **Flutter** as a collaborative team final project at **Creativa**. The app delivers a sleek, intuitive shopping experience for curated accessories, jewelry, bags, and daily essentials, featuring seamless product discovery, category filtering, product management, customer reviews, and persistent user sessions.

---

<h2 align="center">📱 App Preview</h2>

<p align="center">
  <a href="https://drive.google.com/file/d/1yWQPYg3LAxw1j6FoQi5ZG3GU5-4OrIt7/view?pli=1">
    👉 <b>Click here to see the full demo for the entire app</b>
  </a>
</p>

---

## ✨ Key Features

* **🚀 Splash & Interactive Onboarding:** Custom branded splash screen with smooth progress indicator, followed by a multi-page onboarding experience persisted via `shared_preferences`.
* **🔐 User Authentication:** Complete Sign In and Sign Up flows integrated with REST APIs (`dio`) and secure local token storage.
* **🏠 Dynamic Home & Discovery:** Promotional offers banner, interactive category chips for instant filtering, and a responsive product grid.
* **🔍 Rich Product Details & Reviews:** High-resolution image carousel, color variant selector, quantity controls, star rating breakdown, and customer reviews section.
* **➕ Product Management:** Dedicated screen to add new products with image picking (`image_picker`), category selection, and validation.
* **🛒 Shopping Cart & User Profile:** Real-time cart item management, dynamic total calculation, Light/Dark theme support, and informational pages (*About Us*, *Contact Us*, *Cache/Settings*).

---

## 📱 App Screenshots & Demo

> *Note: Add your final app screenshots inside `assets/screens/` and update the links below before final submission.*

| Splash & Onboarding | Sign In & Sign Up | Home & Categories |
| :---: | :---: | :---: |
| ![Onboarding](assets/images/on%20board%201.png) | * ![Sign In & Sign Up](assets/images/Auth.jpg)* | ![Banner](assets/images/banner.jpg) |

| Product Details & Reviews | Add Product | Cart & Profile |
| :---: | :---: | :---: |
| ![Product](assets/images/Amber%20Claw%20Clip.jpg) | * ![Add Product](assets/images/Add_Product.jpg)* | ![Cart](assets/images/cart.jpg)|

---

## 🏗️ Project Architecture (Feature-Based Structure)

The codebase is organized into clean, modular feature directories so every team member can work independently without merge conflicts:

```text
lib/
├── core/
│   ├── constants/          # App colors (KOVA palette) & API endpoints
│   ├── theme/              # Light & Dark theme configurations
│   ├── utils/              # SharedPreferences helpers
│   └── widgets/            # Shared BottomNavigationBar (MainNavScreen)
│
├── features/
│   ├── onboarding/         # Splash screen & Onboarding flow
│   ├── auth/               # Sign In, Sign Up, Dio client & Token storage
│   ├── home/               # Home screen, offers banner, categories & product cards
│   ├── product_details/    # Product details, color/qty selector & customer reviews
│   ├── product_management/ # Add & manage products
│   └── cart_profile/       # Shopping cart, user profile, About Us & Contact Us
│
└── main.dart               # Application entry point
```

---

## 🛠️ Tech Stack & Packages

* **Framework:** Flutter & Dart
* **Networking:** `dio` & `http` (REST API integration)
* **Local Persistence:** `shared_preferences` (Onboarding & session state)
* **UI & Utilities:** `google_fonts`, `image_picker`, `dotted_border`, `cupertino_icons`

---

## 🚀 Getting Started

Follow these steps to run the project locally:

1. **Clone the repository:**
   ```bash
   git clone https://github.com/GANNAAMR66/easy-buy-flutter.git
   ```
2. **Navigate to the project directory:**
   ```bash
   cd easy-buy-flutter
   ```
3. **Install dependencies:**
   ```bash
   flutter pub get
   ```
4. **Run the application:**
   ```bash
   flutter run
   ```

---

## 👥 Team Contributors (Creativa Flutter Track)

* **Ganna Amr** ([@GANNAAMR66](https://github.com/GANNAAMR66)) — *Project Architecture & Home Screen*
* **Mostafa Farouk** ([@MostafaFarouk793](https://github.com)) — *Splash Screen, Onboarding, Theme &Presentation*
* **Youssef Alaa** ([@youssefalaa9435-creator](https://github.com)) — *Authentication (Sign In / Sign Up), API Client ,Final Testing&App Demo*
* **Salma Ali** ([@salma-li](https://github.com)) — *Product Details & Customer Reviews*
* **Khaled Shaban** ([@khaledshaban0](https://github.com/khaledshaban0)) — *Product Management (Add Product)*
* **Youssef Taha** ([@Yousseftaha7](https://github.com)) — *Shopping Cart, Profile & Info Screens*
---

<p align="center">
  Built with ❤️ by the <b>KOVA Team</b> at <b>Creativa</b>
</p>

