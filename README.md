# trade_assignment

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


# 📈 Stock Watchlist App (Flutter + BLoC)

A modern **Stock Market Watchlist Application** built using **Flutter** and **BLoC State Management**.  
This project provides a clean UI and core trading-app features like **multiple watchlists**, **search instruments**, and **reorderable watchlist stocks** using drag & drop.

---

## 🚀 Features

### ✅ Watchlist Module
- Multiple watchlists displayed using **TabBar**
- Switch watchlists with smooth tab navigation
- Watchlist stock list UI with overflow-safe layout

### ✅ Edit Watchlist (Drag & Drop)
- Reorder stocks inside watchlist using **ReorderableListView**
- Updated order reflects instantly in UI
- Save watchlist order functionality

### ✅ Search Instruments
- Search bar with modern UI
- iOS-style search bar shadow
- Clear icon appears when text is entered
- Auto reset search when watchlist tab changes

### ✅ UI/UX Improvements
- Custom TabBar indicator (black curved underline)
- Removed ripple effects from TabBar
- Text overflow handling for long stock names
- Responsive bottom navigation UI
- Custom theme support (global colors, grey shades, font sizes)

### ✅ State Management
- Fully managed with **flutter_bloc**
- Organized events and states for better scalability

---

## 🛠 Tech Stack

- **Flutter** (Dart)
- **flutter_bloc** for state management
- Custom UI Widgets
- Mock Data / Static Data (can be replaced with API)

---

## 📱 Screens Included

- Watchlist Screen
- Edit Watchlist Screen (Reorder Stocks)
- Search Instruments UI
- Market Header (Indices display)
- Bottom Navigation Screens:
  - Watchlist
  - Orders
  - GTT+
  - Portfolio
  - Funds
  - Profile

---

## 📂 Folder Structure

```bash
lib/
 ├── blocs/
 │    ├── watchlist/
 │    ├── market/
 │    └── stocks/
 │
 ├── data/
 │    └── sample_data.dart
 │ 
 ├── models/
 │    ├── stock_model.dart
 │    └── market_model.dart
 │
 ├── screens/
 │    ├── home_screen.dart
 │    ├── edit_watchlist_screen.dart
 │    ├── placeholder_screen.dart
 │    └── watchlist_screen.dart
 │
 ├── widgets/
 │    ├── search_bar_widget.dart
 │    ├── watchlist_tab_bar.dart
 │    ├── market_header.dart
 │    ├── sort_bar.dart
 │    ├── stock_tile.dart
 │    └── bottom_nav_bar.dart
 │
 ├── utils/
 │    ├── app_colors.dart
 │    ├── app_fontsize.dart
 │    └── constant.dart
 │
 └── main.dart