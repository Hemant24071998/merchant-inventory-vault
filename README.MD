<div align="center">

# Merchant Inventory Vault

A Flutter inventory management app for managing products, categories and stock in one place.

![Flutter](https://img.shields.io/badge/Flutter-3.38.8-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.10.7-0175C2?logo=dart&logoColor=white)
![Riverpod](https://img.shields.io/badge/State-Riverpod-795548)
![Hive CE](https://img.shields.io/badge/Database-Hive%20CE-orange)

</div>

## Preview

![Merchant Inventory Vault](merchant_inventory_vault_showcase.png)

## Features

- Dashboard with total inventory valuation and low-stock/out-of-stock summaries.
- Add, view, edit and delete products with unit selection.
- Organize and filter products by categories and stock status.
- Track purchase price, selling price, quantity and supplier details.
- Look up products online using the Open Food Facts REST API.
- Select product images from camera or gallery.
- Display prices in INR, PLN or USD formatting.

## Tech Stack

- **Flutter & Dart** — application framework
- **Riverpod** — reactive state management
- **Hive CE** — offline-first local storage
- **Open Food Facts** — external product lookup API
- **Intl** — locale-aware currency formatting
- **Flutter ScreenUtil** — responsive UI sizing

## Architecture

The codebase separates UI, state, persistence, and shared business logic:

```text
Presentation → Riverpod ViewModels → Repositories → Data Sources
                                                     ├── Hive CE
                                                     └── Open Food Facts
