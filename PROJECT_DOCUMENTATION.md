# MEEZAAB Shopping Mart Management System: Project Documentation

## 1. Introduction

MEEZAAB is a desktop application, written in Java with a Swing interface, that manages the daily work of
a small shopping mart. It was built for the Object-Oriented Programming Lab final project.

## 2. Problem statement

Paper or spreadsheet records make it hard to know what is in stock, to bill customers accurately and to
find past sales. Mistakes such as selling unavailable stock or silently changing an old bill are easy.

## 3. Objectives

1. Maintain products, categories, customers and stock with full validation.
2. Provide a point of sale with exact billing and receipts.
3. Keep all records after the program is closed.
4. Give reports and alerts based on actual records.
5. Apply classes, encapsulation, inheritance, polymorphism, abstraction, interfaces and exception
   handling where each one does useful work.

## 4. Scope

**Included:** one shop, one computer, two roles, local CSV storage, cash and card (type only) sales.

**Not included:** networking, databases, real card processing, accounting, suppliers, tax, returns.

## 5. Functional requirements

| ID | Requirement |
|----|-------------|
| F1 | Sign in and out as Administrator or Cashier |
| F2 | Add, view, update, delete, search and filter products |
| F3 | Manage categories and block deletion while in use, with reassignment |
| F4 | Add and adjust stock, show low and out-of-stock alerts, keep history |
| F5 | Add, view, update, delete and search customers |
| F6 | Build a multi-product cart with quantity changes, subtotals and a grand total |
| F7 | Reject sales that exceed available stock |
| F8 | Generate a unique invoice and text receipt; allow viewing and printing |
| F9 | Search sales by number and date; show daily and monthly totals; no editing |
| F10 | Produce inventory, sales and best-seller reports |
| F11 | Validate all input and show clear messages |
| F12 | Save to files and reload at start-up |

## 6. Non-functional requirements

| Area | How it is met |
|------|---------------|
| Accuracy | All money is `BigDecimal` with two decimal places |
| Reliability | Multi-file saves are all-or-nothing, with recovery after interruption |
| Data safety | Damaged rows are kept and backed up; receipts are never overwritten |
| Usability | Consistent screens, confirmations before destructive actions, "No" selected by default |
| Layout | Layout managers throughout; window limited to the usable screen area; tested at 1100 x 680 and 1280 x 760 |
| Security (basic) | Salted password hashes; roles checked in services |
| Maintainability | Layered packages; shared logic in base classes and services |
| Portability | Java 17 standard library only |

## 7. OOP implementation details

### 7.1 Classes and objects
Each real-world item is a class. Saving the product form runs `new Product(...)`; checking out creates a
`CashPayment` or `CardPayment` object and an `Invoice` object.

### 7.2 Encapsulation
`Product` keeps every field private. `setPrices` checks both prices and the rule between them before
changing anything. `removeStock` is the way a sale lowers stock, and it refuses to go below zero.
`Order.getItems()` returns a read-only copy. `Invoice` has no setters. Repositories return copies, so
editing a returned object does not change saved data.

### 7.3 Inheritance
`Person` holds ID, name, phone, email and address with their validation. `Customer` adds a registration
date. `Employee` adds username, role and password hash. Both reuse `getContactSummary()` unchanged.
`CsvRepository<T>` gives its subclasses all loading, saving and CRUD behaviour.

### 7.4 Polymorphism
* `BillingService.checkout(order, payment)` calls `payment.process(order)`. `CashPayment` checks the
  money received and calculates change. `CardPayment` records a slip number, charges the exact total
  and refuses card numbers.
* `ReportService.peopleDirectory()` returns a `List<Person>` containing employees and customers.
  `displayInformation()` runs the version of each object's real class.
* `DashboardFrame.show` calls `reload()`, which runs the chosen screen's own `refresh()`.

This is runtime (overriding) polymorphism.

### 7.5 Abstraction
`Person` and `Payment` describe what every subclass must do without saying how. `CsvRepository` leaves
`header()`, `toRow()`, `fromRow()` and `copy()` to subclasses. `CrudPanel` defines the shared screen and
leaves forms and deletion to subclasses.

### 7.6 Interfaces
| Interface | Implemented by | Used by |
|-----------|----------------|---------|
| `Searchable` | `Product`, `Category`, `Invoice`, `Person` (so `Customer`, `Employee`) | `SearchUtil.filter` |
| `Payable` | `Order` | `Payment.process` |
| `Identifiable` | stored record types | `CsvRepository` |
| `Dialogs` | `SwingDialogs`, and a scripted version in tests | every screen |

`Searchable` requires `searchableValues()` and supplies a shared default `matches()`.

### 7.7 Exception handling
All custom exceptions extend the checked `MeezaabException`.

| Exception | Raised when |
|-----------|-------------|
| `ValidationException` | input breaks a rule |
| `InvalidProductException` (a `ValidationException`) | product data is invalid |
| `InvalidPaymentException` (a `ValidationException`) | cash is short or card input is invalid |
| `DuplicateIdException` | an ID, category name or barcode is already used |
| `InsufficientStockException` | more units are requested than available |
| `RecordNotFoundException` | a record is missing or nothing is selected |
| `CategoryInUseException` | a category with products is deleted |
| `AccessDeniedException` | the role is not allowed |
| `AuthenticationException` | sign-in fails |
| `DataStorageException` | a file cannot be read or written |

* `Ui.perform` uses **try / catch / finally**: it shows the message and always restores the cursor.
* `FileManager.writeAll` rolls back in `catch` and removes temporary files in `finally`.
* `LoginFrame.signIn` wipes the typed password in `finally`.
* `FileManager` implements `AutoCloseable`, so tests use it with try-with-resources.

## 8. Class descriptions

| Class | Responsibility |
|-------|----------------|
| `Person`, `Customer`, `Employee`, `Role` | people and roles |
| `Product`, `Category` | catalogue |
| `Order`, `OrderItem` | the cart and its lines |
| `Payment`, `CashPayment`, `CardPayment`, `PaymentResult`, `PaymentMethod` | payments |
| `Invoice` | permanent record of a sale |
| `InventoryRecord`, `MovementType` | stock history |
| `CsvRepository` and subclasses | one CSV file each |
| `SalesRepository` | joins invoice headers with lines; add-only |
| `UnitOfWork` | groups file changes into one save |
| `AuthService`, `Session` | sign-in and permissions |
| `CategoryService`, `ProductService`, `CustomerService`, `InventoryService` | management rules |
| `BillingService`, `ReceiptFormatter` | checkout and receipt layout |
| `SalesService`, `ReportService`, `ReportTable`, `DashboardSummary` | read-only information |
| `FileManager`, `CsvUtil` | disk access and CSV format |
| `InputValidator`, `IDGenerator`, `DateTimeUtil`, `MoneyUtil`, `PasswordHasher`, `SearchUtil` | helpers |
| `LoginFrame`, `DashboardFrame` | windows |
| `ScreenPanel`, `CrudPanel` and the other panels | screens |
| `EditorForm`, `Dialogs`, `SwingDialogs`, `Ui`, `Theme`, `AppButton`, `Icons`, `SidebarButton`, `UiAction` | shared interface parts |
| `Main`, `AppContext` | start-up and wiring |

## 9. Class diagram

```mermaid
classDiagram
    direction LR

    class Identifiable {
        <<interface>>
        +getId() String
    }
    class Searchable {
        <<interface>>
        +searchableValues() List
        +matches(keyword) boolean
    }
    class Payable {
        <<interface>>
        +getPayableReference() String
        +getAmountPayable() BigDecimal
    }

    class Person {
        <<abstract>>
        -String id
        -String fullName
        -String phone
        -String email
        -String address
        +getContactSummary() String
        +getRoleTitle()* String
        +displayInformation()* String
    }
    class Customer {
        -LocalDate registeredOn
        +displayInformation() String
    }
    class Employee {
        -String username
        -Role role
        -String passwordHash
        +passwordMatches(password) boolean
        +displayInformation() String
    }

    class Payment {
        <<abstract>>
        +getMethod()* PaymentMethod
        +process(payable)* PaymentResult
        #requireAmountDue(payable) BigDecimal
    }
    class CashPayment {
        -BigDecimal amountTendered
        +process(payable) PaymentResult
    }
    class CardPayment {
        -String slipReference
        +process(payable) PaymentResult
    }

    class Category {
        -String id
        -String name
        -String description
    }
    class Product {
        -String id
        -String name
        -String categoryId
        -BigDecimal purchasePrice
        -BigDecimal sellingPrice
        -int quantity
        -int minimumStock
        -String barcode
        +setPrices(purchase, selling, allowBelowCost)
        +addStock(units)
        +removeStock(units)
    }
    class Order {
        -Map items
        -Customer customer
        +addProduct(product, quantity)
        +setQuantity(product, quantity)
        +removeProduct(id)
        +getTotal() BigDecimal
    }
    class OrderItem {
        -String productId
        -String productName
        -BigDecimal unitPrice
        -int quantity
        +getSubtotal() BigDecimal
    }
    class Invoice {
        -String invoiceNumber
        -LocalDateTime dateTime
        -List items
        -PaymentResult payment
        +getTotal() BigDecimal
    }

    class CsvRepository~T~ {
        <<abstract>>
        +load()
        +add(item)
        +update(item)
        +delete(id)
        #toRow(item)* List
        #fromRow(row)* T
    }
    class ProductRepository
    class CustomerRepository
    class CategoryRepository
    class SalesRepository
    class FileManager {
        +read(file) Optional
        +writeAll(contents, newFiles)
        +recover()
    }
    class BillingService {
        +checkout(order, payment) Invoice
    }

    Identifiable <|.. Person
    Searchable <|.. Person
    Person <|-- Customer
    Person <|-- Employee
    Payment <|-- CashPayment
    Payment <|-- CardPayment
    Payable <|.. Order
    Payment ..> Payable : processes
    Identifiable <|.. Product
    Searchable <|.. Product
    Identifiable <|.. Category
    Searchable <|.. Category
    Identifiable <|.. Invoice
    Searchable <|.. Invoice
    Product --> Category : categoryId
    Order "1" *-- "0..*" OrderItem
    Order --> "0..1" Customer
    Invoice "1" *-- "1..*" OrderItem
    CsvRepository <|-- ProductRepository
    CsvRepository <|-- CustomerRepository
    CsvRepository <|-- CategoryRepository
    CsvRepository --> FileManager
    SalesRepository --> Invoice
    BillingService ..> Order
    BillingService ..> Payment
    BillingService ..> SalesRepository
    BillingService ..> ProductRepository
```

## 10. System workflow

**Start-up:** lock the data folder, undo any unfinished save, load the CSV files, create missing files,
starting categories and demo accounts, then show the sign-in window.

**Checkout:**

```mermaid
sequenceDiagram
    actor Cashier
    participant POS as POSPanel
    participant Bill as BillingService
    participant Pay as Payment
    participant Disk as UnitOfWork / FileManager
    Cashier->>POS: add products, choose payment
    Cashier->>POS: Checkout, then confirm
    POS->>Bill: checkout(order, payment)
    Bill->>Bill: re-check products, prices, stock
    Bill->>Pay: process(order)
    Pay-->>Bill: PaymentResult or InvalidPaymentException
    Bill->>Disk: save sale, lines, stock, history, receipt
    alt all files saved
        Disk-->>Bill: committed
        Bill-->>POS: Invoice
        POS-->>Cashier: receipt
    else any failure
        Disk-->>Bill: restored, DataStorageException
        POS-->>Cashier: error message, cart unchanged
    end
```

Stock is deducted only as part of the save that also records the sale.

## 11. Testing summary

Final run: **42 tests, 0 failures, 0 errors, 0 skipped** (`mvn clean package`, Windows 10, JDK 26,
`--release 17`).

| Required check | Evidence |
|----------------|----------|
| Compile and package | Maven build succeeded; compiler lint on (see `pom.xml` for two documented exclusions) |
| Application runs | The packaged JAR was started twice; the sign-in window opened with no error output, and the second start left the data files unchanged |
| Every module and CRUD | `ServiceTest`, `GuiTest` |
| Seven OOP concepts | `ModelTest` (abstract classes, overriding, interfaces, encapsulation, exceptions) and all other tests |
| Persistence after restart | Tests reload all data from disk with new objects |
| Invalid input, duplicates, negative values | `ModelTest`, `ServiceTest`, `GuiTest` |
| Insufficient stock | cart level and checkout level |
| Multiple products and billing | exact totals and change asserted |
| Stock deduction and receipts | values and receipt text asserted |
| Failed saves | simulated disk failure: no stock deducted, no receipt left |
| Role permissions | protected service calls refused for a cashier; menus hidden |
| Layout | automatic cut-off check at 1100 x 680 and review of rendered screens |
| Buttons | `GuiTest` presses the screen buttons; the real pop-up classes were exercised separately for message, confirmation, choice, form (Save) and text window (Close) |

**Problems found by testing and fixed:** the point-of-sale Refresh button was hidden at the minimum window
size; the main window was taller than the usable area of a 1366 x 728 screen; and short cash or a card
number was refused only after the sale had been confirmed. Two early test failures were mistakes in the tests themselves and were corrected.

A later run of the real application, driven by a temporary program, is recorded with the checklist of
items that still need manual testing in [MEEZAAB_MANUAL_TEST_REPORT.md](MEEZAAB_MANUAL_TEST_REPORT.md).

## 12. Conclusion

MEEZAAB meets the listed functional requirements of the lab: full record management, search, validation,
file persistence and all seven OOP concepts used for real work. Layering keeps the code small enough to
explain class by class. Likely next steps are employee management, returns, tax and a database.
