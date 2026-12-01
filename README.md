# MEEZAAB: Shopping Mart Management System

A Java Swing desktop application for running a small shopping mart: products, categories, stock,
customers, point of sale, receipts, sales history and reports.

Object-Oriented Programming Lab, Final Semester Project.

![Dashboard](docs/screenshots/dashboard.png)

*(The screenshots show sample records created by the automated tests. A new installation starts with no
products, customers or sales.)*

## Problem statement

Small marts often track stock and sales on paper or in loose spreadsheets. Totals are added by hand,
stock runs out without warning, items can be sold that are not on the shelf, and old sales are hard to
find or can be changed without anyone noticing.

## Objectives

* Keep accurate records of products, categories, customers and stock that survive a restart.
* Bill sales correctly and never sell more than is in stock.
* Produce a numbered receipt for every sale and keep completed sales read-only.
* Show low-stock alerts and reports calculated from real data.
* Demonstrate all seven required OOP concepts in working code.

## Technologies

| Area | Choice |
|------|--------|
| Language | Java 17 or newer |
| GUI | Java Swing (custom theme; icons drawn with Java2D) |
| Storage | CSV files, no database |
| Money | `BigDecimal` |
| Build | Maven |
| Tests | JUnit 5 (test scope only) |

The application itself uses only the Java standard library.

## Features

* **Sign-in** with Administrator and Cashier roles, checked again inside the services.
* **Dashboard:** products, categories, customers, units in stock, today's sales, transaction count,
  low and out-of-stock counts, products needing attention and recent sales.
* **Products:** add, view, update, delete, search, filter by category.
* **Categories:** add, view, update, delete, search. A category in use can only be deleted after its
  products are moved.
* **Inventory:** stock additions, adjustments with a reason, alerts and permanent history.
* **Customers:** add, view, update, delete, search.
* **Point of sale:** search, multi-product cart, change quantities, remove, clear, walk-in or registered
  customer, cash or card, confirmation before checkout.
* **Receipts:** unique invoice number, saved in `receipts/`, with view, print and open.
* **Sales:** history, search by invoice number, customer or date range, daily and monthly totals.
* **Reports:** total products, inventory valuation, low stock, out of stock, daily sales, monthly sales,
  best sellers, transaction history and a people directory.

| Point of sale | Products |
|---|---|
| ![Point of sale](docs/screenshots/point-of-sale.png) | ![Products](docs/screenshots/products.png) |

## OOP concepts

| Concept | Where to look |
|---------|---------------|
| Classes and objects | `Product`, `Category`, `Customer`, `Employee`, `Order`, `OrderItem`, `Invoice`, `Payment`. `ProductPanel.openForm` creates a `Product` from the form |
| Encapsulation | Private fields in `Product` and `Person`; `Product.setPrices`, `setQuantity`, `removeStock`; read-only list from `Order.getItems`; `Invoice` has no setters |
| Inheritance | `Customer` and `Employee` extend `Person`; `CashPayment` and `CardPayment` extend `Payment`; `ProductPanel`, `CategoryPanel`, `CustomerPanel` extend `CrudPanel`, which extends `ScreenPanel` |
| Polymorphism | `Payment.process` called in `BillingService.checkout`; `Person.displayInformation` over a `List<Person>` in `ReportService.peopleReport`; `ScreenPanel.refresh` called by `DashboardFrame` |
| Abstraction | Abstract classes `Person`, `Payment`, `CsvRepository`, `ScreenPanel`, `CrudPanel` |
| Interfaces | `Searchable` (used by `SearchUtil.filter`), `Payable` (implemented by `Order`, accepted by `Payment.process`), `Identifiable` (used by `CsvRepository`), `Dialogs` |
| Exception handling | `exceptions` package; `Ui.perform` (try, catch, finally); `FileManager.writeAll` (rollback and cleanup) |

Details and a class diagram are in [PROJECT_DOCUMENTATION.md](PROJECT_DOCUMENTATION.md).

## Architecture

```
gui  ->  services  ->  repositories  ->  utils.FileManager  ->  data/*.csv, receipts/*.txt
              models, interfaces and exceptions are shared by all layers
```

* **gui** shows data and collects input. It does not touch files.
* **services** apply business rules and role checks.
* **repositories** convert objects to and from CSV rows.
* **models** protect their own data.

## Folder structure

```
MEEZAAB/
├── pom.xml
├── run.bat
├── README.md
├── PROJECT_DOCUMENTATION.md
├── docs/                      requirements checklist, viva guide, screenshots
├── src/main/java/com/meezaab/
│   ├── Main.java              start-up
│   ├── AppContext.java        creates and connects repositories and services
│   ├── models/
│   ├── interfaces/
│   ├── exceptions/
│   ├── repositories/
│   ├── services/
│   ├── gui/
│   └── utils/
├── src/test/java/com/meezaab/ unit, storage and GUI tests
├── data/                      created on first run (not committed)
└── receipts/                  created on first run (not committed)
```

## Installation

1. Install a **JDK 17 or newer** and check it with `javac -version`.
2. Download or clone this repository.
3. Maven is needed only to run the tests or build a JAR. IntelliJ IDEA and NetBeans include it. For a
   terminal, install Apache Maven and check it with `mvn -version`.

## Compile and run

**Easiest on Windows (no Maven needed):** double-click `run.bat`.

**With Maven**, from the project folder:

```powershell
mvn clean package
```

```powershell
java -jar target/meezaab-shopping-mart-1.0.0.jar
```

**In an IDE:** open the folder as a Maven project and run `com.meezaab.Main`.
In VS Code, install the Java extension pack first.

Data is stored in the folder the program is **started from**, so start it from the project folder.
Another location can be chosen with `-Dmeezaab.home=C:\some\folder` placed before `-jar`.

## Demo login credentials

| Role | Username | Password |
|------|----------|----------|
| Administrator | `admin` | `Admin@123` |
| Cashier | `cashier` | `Cashier@123` |

These are public demonstration accounts. `data/employees.csv` stores only a salted PBKDF2 hash, never
the password. This is a simple local login, **not** enterprise-grade authentication: anyone who can edit
the data folder can bypass it.

| Screen | Administrator | Cashier |
|--------|:---:|:---:|
| Dashboard | all figures | sales figures for own sales only |
| Point of sale | yes | yes |
| Sales and receipts | all | own only |
| Products, categories, inventory, customers, reports | yes | no |

## Quick demonstration

1. Sign in as `admin`. Add a few products (**Products > Add**).
2. Add a customer.
3. In **Point of Sale**, add two products, pick the customer, enter the cash and press **Checkout**.
4. Check the receipt, the reduced stock, the dashboard and **Reports**.
5. Try a negative price, a duplicate ID, or more units than are in stock, to see the error messages.
6. Close the program and open it again: everything is still there.

## Data storage

| File | Contents |
|------|----------|
| `categories.csv`, `products.csv`, `customers.csv`, `employees.csv` | master records |
| `sales.csv`, `order_items.csv` | invoice headers and lines |
| `inventory_history.csv` | every stock change |
| `receipts/INV-yyyyMMdd-0001.txt` | one receipt for each sale |

* Missing files are created. A new `categories.csv` receives ten standard categories.
* Values containing commas, quotes or line breaks are quoted using standard CSV rules.
* An unreadable row is reported at start-up, a backup is placed in `data/quarantine/`, and the row is
  **kept** in the file. A file with a wrong header line is left untouched and the program does not start.
* Related files are saved together. If any write fails, all are restored. If the computer stops during a
  save, the unfinished change is undone at the next start.
* A lock file prevents two copies of the program from using the same data.
* To start again with empty data, close the program and move the `data` and `receipts` folders elsewhere.

Do not edit the files in Excel while using the program. Excel can change dates and long numbers.

## Testing

```powershell
mvn clean test
```

| Test class | Tests | Covers |
|------------|------:|--------|
| `ModelTest` | 10 | validation, exact billing, stock limits, payments, OOP behaviour |
| `StorageTest` | 12 | CSV escaping, damaged files, rollback, recovery, locking |
| `ServiceTest` | 17 | CRUD, checkout, persistence, roles, reports |
| `GuiTest` | 3 | presses the real buttons of both roles, checks layout at the minimum window size and window fitting |

All 42 passed on Windows 10 with JDK 26, compiling for Java 17. Tests use temporary folders and never
touch your data. `GuiTest` is skipped on a computer without a display. It does not show the main windows
and replaces pop-ups with scripted answers. To save a picture of each screen:

```powershell
mvn clean test "-Dmeezaab.screenshots=target/screenshots"
```

## Limitations

* One computer and one running copy at a time; no network or multi-till support.
* Every save rewrites the affected files. This suits a small shop, not millions of records.
* Two fixed demo accounts; no screen for managing employees or changing passwords.
* Card payment only records the payment type. No bank is contacted.
* No tax, discounts, returns or refunds. A completed sale cannot be edited or cancelled.
* Whole units only (no weighed goods). Currency is fixed to `Rs.`.
* A sale with a total of zero cannot be checked out.
* A barcode can be searched or typed (scanners that act as keyboards should work, but none was tested).
* Printing uses the operating system's print window; results depend on the installed printer.
* The CSV files are plain text and are not encrypted.
