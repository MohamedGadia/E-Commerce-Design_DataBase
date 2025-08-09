# 🛒 E‑Commerce Platform — PostgreSQL Database Schema & ERD

## 📌 Project Overview
This repository contains the **PostgreSQL schema** for a scalable, multi-tenant **E‑Commerce Platform**.  
It is designed for marketplaces where multiple sellers can register, manage products, and process orders while customers can browse, purchase, and interact with the platform.

The database is **modularized into separate schemas**:
- **`platform`** → Core platform entities (users, sellers, companies, subscriptions).
- **`catalog`** → Product catalog (categories, attributes, products, SKUs, inventory).
- **`commerce`** → Transactional layer (carts, orders, payments).
- **`insights`** → Analytics & personalization (recommendations, price adjustments).

The design supports **B2C**, **B2B**, and **multi-seller marketplace** use cases.

---

## 📊 Entity Relationship Diagram (ERD)
The ERD shows how all tables connect across schemas.

![E-Commerce ERD](https://github.com/MohamedGadia/E-Commerce-Design_DataBase/blob/main/ERD_Image/ecommerce_erd.png?raw=true)

---

## 🔹 Key Features
### 🏢 Platform Schema
- **Companies & Brands** — Stores legal and public brand information.
- **Users** — Supports multiple roles (admin, seller, customer) with verification and security.
- **Sellers** — A single user can own multiple seller stores.
- **Subscriptions** — Tracks premium/vendor subscriptions and billing.

### 🗂 Catalog Schema
- **Categories** — Supports hierarchical categories for better product organization.
- **Attributes** — Defines product attributes for filtering and variations.
- **Products** — Base product entity linked to categories & sellers.
- **Product Variants (SKUs)** — Stock-keeping units with pricing, weight, and stock levels.
- **Inventory Logs** — Tracks stock changes with reasons.

### 💰 Commerce Schema
- **Carts & Items** — Persistent carts for guests and logged-in users.
- **Orders & Items** — Post-checkout transactional records.
- **Payments** — Supports multiple payment methods with fraud scoring.

### 📈 Insights Schema
- **User Sessions** — Tracks user device, IP, and location data.
- **Recommendations** — AI-powered personalized product suggestions.
- **Price Adjustments** — Logs algorithm-based price changes.

---

## 🛠 Installation & Setup
### 1️⃣ Install PostgreSQL
Ensure PostgreSQL **v13+** is installed.

### 2️⃣ Enable Required Extensions
```sql
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS pgcrypto;
```

### 3️⃣ Run the Schema Script
```bash
psql -d my_database -f schema.sql
```

---

## 📌 Example Indexes for Optimization
```sql
CREATE INDEX idx_users_email ON platform.users(email);
CREATE INDEX idx_variants_sku ON catalog.product_variants(sku);
CREATE INDEX idx_orders_user_created ON commerce.orders(user_id, created_at);
```

---

## 🚀 Why This Schema?
- **Scalable** — Designed to handle millions of products & transactions.
- **Secure** — Email/phone verification, MFA support, and fraud scoring.
- **Extensible** — JSONB fields for flexible metadata.
- **Organized** — Modular schemas for better maintainability.

---

## 📧 Contact
For questions or suggestions, feel free to open an **issue** or submit a **pull request**.

## Programmer
**Mohamed Ahmed Gadia**  
Email: [mohamedgadia00@gmail.com]  
LinkedIn: [Mohamed Gadia](https://www.linkedin.com/in/mohamedgadia) 
