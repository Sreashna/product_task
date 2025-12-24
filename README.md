# 🛍️ Mini E-commerce Flutter App

A simple and clean mini e-commerce application built using **Flutter** and **Riverpod** as part of a machine test.

---

## ✨ Features

- 📦 Product listing from **FakeStore API**
- 🔍 Product search functionality
- 📄 Product detail screen
- 🛒 Add to cart with quantity management
- ❤️ Wishlist (add / remove products)
- 💰 Total price calculation
- 🛍️ Buy Now button (UI flow)
- 🔔 User feedback using SnackBar (toast-like)
- 🎨 Clean UI with Red–White–Black–Green theme

---

## 🧠 Architecture & State Management

- **State Management:** Riverpod
- **Providers Used:**
  - `FutureProvider` – Fetch products from API
  - `StateNotifierProvider` – Cart state
  - `StateNotifierProvider` – Wishlist state
- **Clean separation** of UI, state, models, and services

---
lib/
├── model/
│ └── product_model.dart
├── providers/
│ ├── product_provider.dart
│ ├── cart_provider.dart
│ └── wishlist_provider.dart
├── screens/
│ ├── product_list_screen.dart
│ ├── product_detail_screen.dart
│ ├── cart_screen.dart
│ └── wishlist_screen.dart
├── services/
│ └── api_service.dart
└── main.dart

---

## 🌐 API Used

- FakeStore API  
  https://fakestoreapi.com/products

---

## 🚀 How to Run the Project

1. Clone the repository
```bash
git clone https://github.com/Sreashna/product_task.git


## 📂 Folder Structure

