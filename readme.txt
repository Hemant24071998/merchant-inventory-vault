<div align="center">

# Merchant Inventory Vault

A Flutter inventory management app for managing products, categories and stock in one place.

![Flutter](https://img.shields.io/badge/Flutter-3.38.8-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.10.7-0175C2?logo=dart&logoColor=white)
![Riverpod](https://img.shields.io/badge/State-Riverpod-795548)
![Hive CE](https://img.shields.io/badge/Database-Hive%20CE-orange)

</div>

## Preview

![Merchant Inventory Vault](assets/readme/merchant_inventory_vault_showcase.png)

## Features

- Dashboard with inventory value and stock summaries.
- Add, view, edit and delete products.
- Organize products into categories.
- Search and filter products by stock status.
- Track purchase price, selling price, quantity and supplier details.
- Look up products using Open Food Facts.
- Select product images from the camera or gallery.
- Choose INR, PLN or USD display formatting.

## Tech Stack

- **Flutter & Dart** — application framework
- **Riverpod** — state management
- **Hive CE** — local data storage
- **Open Food Facts** — online product lookup
- **Intl** — currency formatting
- **Flutter ScreenUtil** — responsive UI sizing

## Architecture

The code is organized into presentation, ViewModel, repository, data and shared-logic layers.

```text
Presentation → Riverpod ViewModels → Repositories → Data Sources
                                                     ├── Hive CE
                                                     └── Open Food Facts
```

## Getting Started

1. Clone this repository.
2. Open the Flutter project directory (the folder containing `pubspec.yaml`).
3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the app:

   ```bash
   flutter run
   ```

## Screenshots

<p align="center">
  <img src="assets/readme/screenshots/dashboard.png" width="18%" alt="Dashboard" />
  <img src="assets/readme/screenshots/products.png" width="18%" alt="Products" />
  <img src="assets/readme/screenshots/online_search.png" width="18%" alt="Online product search" />
  <img src="assets/readme/screenshots/add_product.png" width="18%" alt="Add product" />
  <img src="assets/readme/screenshots/settings.png" width="18%" alt="Settings" />
</p>

## Current Status

The core inventory workflow is under development. Remaining work includes Help & Support, reliable offline image storage, import/export and backup/restore, Delete All Data, and final testing.

> Currency selection changes display formatting only; it does not convert stored prices using exchange rates. Remote product images are not guaranteed to be available offline until local image caching is completed.
