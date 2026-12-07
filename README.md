<div align="center">

# 🛍️ Mini Shop

**A small shopping app built with Flutter and Provider.**

Browse products, add them to your cart, and change quantities with a live total.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Provider](https://img.shields.io/badge/State-Provider-7B61FF?style=for-the-badge)

</div>

---

## 📸 Screenshots

| Home | Added to Cart | Home with Cart | My Cart |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/home.png" width="190"/> | <img src="docs/screenshots/added_to_cart.png" width="190"/> | <img src="docs/screenshots/home_with_cart.png" width="190"/> | <img src="docs/screenshots/cart.png" width="190"/> |

> Screenshots are taken automatically from the web build — see [Updating the screenshots](#-updating-the-screenshots).

---

## ✨ Features

- 🛒 **Product grid** with image, title, rating, and price
- ➕ **Add to cart** with a confirmation bottom sheet (View Cart / Continue Shopping)
- 🔢 **Change quantity** with − / + buttons, on the home screen and in the cart
- 🔴 **Cart badge** that shows how many products are in the cart
- 🗑️ **Remove** a product from the cart
- 💰 **Live totals** — items total, free shipping, and final total

---

## 🛠️ Tech Stack

| Category | Tools |
|---|---|
| Framework | Flutter, Dart |
| State Management | Provider (`ChangeNotifier`) |
| Icons & Images | `flutter_svg`, PNG assets |

---

## 🏗️ Project Structure

```
lib/
├── Core/
│   ├── Helper/           # Product list (AppHelper)
│   └── Utils/            # Asset paths (AppAssets)
├── Models/
│   └── category_model.dart
├── Providers/
│   └── category_provider.dart   # Cart: add, remove, quantity, total
├── Screens/
│   ├── home_screen.dart
│   └── my_cart_screen.dart
├── Widgets/              # Product card, cart item, button
└── main.dart
Assets/                   # Product images and SVG icons
tool/
└── screenshots.dart      # Takes the README screenshots
docs/
└── screenshots/          # Generated screenshots
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK **3.9+**

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/ali4hassan9ali2022/shop.git
cd shop

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

---

## 📷 Updating the screenshots

The screenshots above are made by a script that opens the web build in headless Chrome, adds products to the cart, opens the cart, and saves each screen. Google Chrome must be installed.

```bash
flutter build web --release
dart run tool/screenshots.dart
```

The images are saved to `docs/screenshots/`.

---

## 👨‍💻 Author

**Ali Kasrawy** – Flutter Developer

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/ali-kasrawy-19bab8294/)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/ali4hassan9ali2022)

⭐ If you like this project, give it a star!
