# MEEZAAB: Test Report

## Read this first

**No person has tested this application by hand for this report.** The file name follows the request,
but the results below are **automated**. Section 5 is the checklist for real manual testing.

| Evidence level | What it means |
|---|---|
| **Live run** (section 3) | The real application ran with its real windows and pop-ups. A temporary driver, in the same Java process, filled fields and triggered the application's own buttons, then checked what the app showed. Closing from the title bar was done by sending Windows' close message to the window. **No mouse or keyboard input was used.** |
| **Automated tests** (section 4) | The project's JUnit tests. Its GUI tests do not show the main windows and replace pop-ups with scripted answers. |
| **Not tested** (section 5) | Nothing is claimed about these. |

A live-run PASS shows that the logic behind a control worked. It does **not** show that a person can
reach, read or click that control comfortably.

## 1. Summary

| | Result |
|---|---|
| Live-run checks | **91 checks: 91 passed, 0 failed** |
| Automated tests (`mvn clean package`, after the fixes) | **42 run, 0 failures, 0 errors, 0 skipped** |
| Screenshots | 32, in `MEEZAAB_UI_REVIEW.pdf` (33 pages including the cover) |
| Manual testing by a person | **Not done** |

## 2. Test setup

* Windows 10 Pro; JDK 26.0.1 (the build targets Java 17); usable screen area 1366 x 728.
* Application: `target/meezaab-shopping-mart-1.0.0.jar`, rebuilt after fixing the two failures found
  by the first review (F1 and F2). All results and screenshots here come from the rebuilt application.
* A new, empty data folder outside the project was used. All records in the screenshots are made up.
  The project's `data` folder was in separate use during the session; none of the driver's sample names
  were found in it.
* Date shown by the test computer: 28 November 2026.
* The run had two starts: the first entered all records and ended with the **Exit** button; the second
  checked the saved records and ended through the title-bar close path. Both ended with exit code 0 and
  no error output.
* Retries after the fixes: in one run the main window was minimised part way through, so four report
  pictures showed only a title bar, although all 91 checks passed. The driver was changed to restore a
  minimised window and reject undersized pictures. The next run stopped at once because the driver could
  not handle an untitled internal window (fixed). The one after ended before its first check with exit
  code 0 and no error output; the cause was not determined. Logging of window-close and minimise events
  was added. The final run, reported here, finished completely and logged only the close requests the
  driver sent.
* The first review of the earlier build recorded 87 passes and 2 failures (F1 and F2).
* Records created by "add" steps used only as setup are not listed as separate checks.

## 3. Live-run results

### Sign-in, roles and navigation

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| A01 | wrong password is rejected | PASS | message: Incorrect username or password. |
| A02 | administrator can sign in and sees 8 menu entries | PASS | menu checked |
| A03 | default main window fits inside the usable screen area | PASS | window 1280x728 at y=0, usable area 1366x728 |
| A03b | the Exit button is completely inside the usable screen area | PASS | Exit button bottom y=706, usable bottom y=728 |
| A04 | My Profile | PASS | window 'My Profile' |
| A05 | answering No to Logout stays signed in | PASS | main window still open |
| A06 | cashier menu hides management screens | PASS | 5 hidden, POS and Sales shown |
| A07 | cashier cannot see the administrator's sales | PASS | 0 rows |

### Categories

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| C01 | ten starting categories are listed | PASS | 10 rows |
| C02 | duplicate category name (different case) is rejected | PASS | message: A category named "bakery" already exists. |
| C03 | add category | PASS | Category "Stationery" was added. |
| C03b | new category appears in table | PASS | 11 rows |
| C04 | update category | PASS | Category "Stationery" was updated. |
| C05 | category search ignores case | PASS | 1 row |
| C06 | answering No keeps the category | PASS | 11 rows |
| C07 | delete unused category | PASS | The category was deleted. |
| C08 | category with products is not deleted when cancelled | PASS | 10 rows |
| C09 | move products to another category, then delete | PASS | The products were moved and the category was deleted. |

### Products

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| P01 | negative price is rejected | PASS | message: Purchase price cannot be negative. |
| P02 | selling price below purchase price is rejected | PASS | message: Selling price is lower than purchase price. Tick "Allow selling below cost" if this is intended. |
| P03 | negative quantity is rejected | PASS | message: Quantity cannot be negative. |
| P04 | empty product name is rejected | PASS | message: Product name is required. |
| P05 | add product | PASS | Product "Basmati Rice 5kg" was added. |
| P06 | duplicate product ID is rejected | PASS | message: ID P0001 is already in use. |
| P07 | seven products listed before delete | PASS | 7 rows |
| P08 | delete product | PASS | The product was deleted. |
| P09 | stock and ID cannot be edited in the update form | PASS | both read-only |
| P10 | update product | PASS | Product "Fresh Milk 1L" was updated. |
| P11 | product search ignores case | PASS | 1 row |
| P12 | category filter shows only that category | PASS | 1 row for Beverages |
| P13 | clear restores all products | PASS | 6 rows |
| P14 | view product details | PASS | window 'Product Details' |

### Customers

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| U01 | invalid phone number is rejected | PASS | message: Phone number must have 7 to 15 digits. Only digits, spaces, hyphens and a leading + are allowed. |
| U02 | invalid email is rejected | PASS | message: Email address is not valid (example: name@example.com). |
| U03 | add customer | PASS | Customer "Ayesha Khan" was added. |
| U04 | delete customer | PASS | The customer was deleted. |
| U05 | update customer | PASS | Customer "Bilal Ahmed" was updated. |
| U06 | customer search ignores case | PASS | 1 row |
| U07 | view customer details | PASS | window 'Customer Details' |

### Inventory

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| I01 | negative stock addition is rejected | PASS | message: Quantity must be greater than zero. |
| I02 | add stock | PASS | 2 unit(s) added to Mango Juice 1L. |
| I02b | quantity rose from 6 to 8 | PASS | qty 8 |
| I03 | negative adjusted quantity is rejected | PASS | message: Quantity cannot be negative. |
| I04 | adjust stock with a reason | PASS | The stock of Dishwash Liquid 500ml was adjusted. |
| I05 | out-of-stock view shows the empty product | PASS | 1 row |
| I06 | low-stock view shows the two low products | PASS | 2 rows |
| I07 | stock history is recorded | PASS | 8 history rows |

### Point of sale, cart and billing

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| S01 | checkout with an empty cart is blocked | PASS | message: The cart is empty. Add at least one product. |
| S02 | quantity above stock is blocked | PASS | message: Not enough stock for "Mango Juice 1L". Requested: 999, available: 8. |
| S03 | several products total correctly | PASS | Rs. 4,440.00 (2x1750 + 3x260 + 1x160 = 4440) |
| S04 | +1 raises quantity and total | PASS | Rs. 4,700.00 |
| S05 | -1 lowers quantity and total | PASS | Rs. 4,440.00 |
| S06 | Set Qty updates total | PASS | Rs. 4,700.00 |
| S07 | Remove takes the line out | PASS | Rs. 4,540.00 |
| S08 | Clear Cart empties the cart | PASS | Rs. 0.00 |
| S09b | insufficient cash is flagged before the app asks to confirm the sale | PASS | error appeared first |
| S09 | insufficient cash is rejected | PASS | message: Cash received (Rs. 1,000.00) is less than the total (Rs. 5,020.00). |
| S09c | rejected cash sale deducts no stock and keeps the cart | PASS | 4 cart lines kept, 0 receipts, rice stock 40 |
| S10 | grand total before checkout | PASS | Rs. 5,020.00 (expected 3500+780+580+160) |
| S11 | answering No cancels checkout and keeps the cart | PASS | 4 lines, 0 receipts |
| S12 | cash sale completes and shows receipt | PASS | INV-20261128-0001 contains all expected lines |
| S13 | receipt file saved in receipts folder | PASS | INV-20261128-0001.txt |
| S14 | stock deducted after sale | PASS | rice 40>38, milk 30>27, juice 8>6, bread 15>14 |
| S15b | a card number is refused before the app asks to confirm the sale | PASS | error appeared first |
| S15 | a full card number is refused | PASS | message: Do not enter card numbers. Enter the slip number only. |
| S16 | card sale for walk-in customer | PASS | INV-20261128-0002 contains all expected lines |
| S17 | invoice numbers are unique | PASS | INV-20261128-0001 and INV-20261128-0002 |

### Sales history

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| H01 | both sales listed | PASS | 2 rows |
| H02 | daily and monthly totals | PASS | Today: Rs. 5,350.00 This month: Rs. 5,350.00 All transactions: 2 |
| H03 | search by invoice number | PASS | 1 row |
| H04 | date range with no sales shows none | PASS | 0 rows |
| H05 | wrong date format is rejected | PASS | message: From date must be a real date in the form YYYY-MM-DD. |
| H06 | Today button | PASS | 2 rows |
| H07 | This Month button | PASS | 2 rows |
| H08 | view a past invoice | PASS | window 'Invoice INV-20261128-0001' |

### Dashboard

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| D01 | dashboard figures match the entered records | PASS | 6, 9, 2, 87, Rs. 5,350.00, 2, 2, 1 |

### Reports

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| R01 | report: total-products | PASS | 9 rows; Total products: 6; Total units in stock: 87 |
| R02 | report: valuation | PASS | 6 rows; Stock value at cost: Rs. 64,350.00; Stock value at selling price: Rs. 78,160.00; Potential margin: Rs. 13,810.00 |
| R03 | report: low-stock | PASS | 2 rows; Products low on stock: 2 |
| R04 | report: out-of-stock | PASS | 1 rows; Products out of stock: 1 |
| R05 | report: daily | PASS | 2 rows; Transactions: 2; Total sales: Rs. 5,350.00 |
| R06 | report: monthly | PASS | 1 rows; Transactions: 2; Monthly total: Rs. 5,350.00 |
| R07 | report: best-sellers | PASS | 5 rows; Different products sold: 5 |
| R08 | report: history | PASS | 2 rows; Transactions: 2; Total sales: Rs. 5,350.00 |
| R09 | report: people | PASS | 4 rows; People listed: 4 (double-click a row to read its details) |
| R10 | report preview window opens (printing itself not triggered) | PASS | window 'People Directory' |

### Restart and second copy

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| T01 | records are still there after a real restart | PASS | 6, 9, 2, 87, 2 |
| T02 | sales history survives restart | PASS | 2 rows |
| T03 | stock history survives restart | PASS | 13 history rows |
| T04 | a second copy on the same data shows the 'already running' message | PASS | dialog captured: true |

### Closing the program

| ID | Check | Result | Evidence recorded during the run |
|---|---|---|---|
| X02 | title-bar close asks first; No keeps the program open | PASS | main window still open |

### Closing the program (from the process result)

| Action | Result | Evidence |
|---|---|---|
| Sidebar **Exit**, then Yes | PASS | The first process ended by itself with exit code 0 |
| Title-bar close, then Yes | PASS | The second process ended by itself with exit code 0 |

## 4. Covered only by automated tests (not repeated in the live run)

These passed in `mvn test`, but were **not** exercised in the live run:

| Behaviour | Test class |
|---|---|
| CSV commas, quotes and line breaks; broken rows kept and backed up; wrong header refused | `StorageTest` |
| Rollback when a save fails; recovery of an unfinished save; receipts never overwritten | `StorageTest`, `ServiceTest` |
| No stock deducted when saving a sale fails | `ServiceTest` |
| Price changed, or stock reduced, after an item was put in the cart | `ServiceTest` |
| A cashier completing a sale and seeing only that sale | `ServiceTest` |
| Services refusing protected actions for a cashier | `ServiceTest` |
| Duplicate barcode; reuse of a deleted product's ID | `ServiceTest` |
| Past invoices unchanged after a product or customer is deleted | `ServiceTest` |
| Allowing a selling price below cost (model rule only, not the checkbox) | `ModelTest` |
| Form **Clear** button; **Product History**; point-of-sale search, **Clear** and **Refresh**; **Refresh** on category, product, customer and inventory screens | `GuiTest` |
| Automatic cut-off check of controls at 1100 x 680 (hidden windows) | `GuiTest` |

## 5. Still needs testing (manual checklist)

Fill in the Result column while using the program.

| # | Test | Result |
|---|---|---|
| M1 | Complete one whole sale using only the mouse | |
| M2 | Keyboard use: Tab order, Enter to sign in and save, focus visibility | |
| M3 | Double-click a table row (and press Enter on it) to open it | |
| M4 | Print a receipt on a real printer or Microsoft Print to PDF | |
| M5 | Print a report from **Print / Preview** | |
| M6 | **Open File** on a receipt | |
| M7 | **Exit** button on the sign-in window, and its title-bar close button | |
| M8 | Maximise, minimise, restore and drag-resize each screen; drag the point-of-sale divider | |
| M9 | Double-click `run.bat` and watch it start (see note below) | |
| M10 | Display scaling at 125% and 150% (smaller usable area: check that nothing is cut off) | |
| M11 | Very long names, and enough records to need scrolling | |
| M12 | Search by barcode, typed and with a scanner | |
| M13 | Start with a deliberately damaged copy of a data file and read the warning (use a copy of the folder) | |
| M14 | Double-click a People Directory row to read its details | |
| M15 | Run on an installed JDK 17 | |
| M16 | Open, build and run in IntelliJ IDEA, NetBeans and VS Code | |

Note on M9: a MEEZAAB process seen on this computer had been started with `javaw -cp out
com.meezaab.Main`, the command `run.bat` uses. That suggests the script works, but it was not observed.

## 6. Findings

F1 and F2 were fixed after the first review. F3 to F6 remain.

| ID | Severity | Finding |
|---|---|---|
| F1 | **Fixed** (A03, A03b now pass) | The main window opened at 1280 x 760 on a 1366 x 728 usable area, leaving part of **Exit** outside it. The window size and minimum size are now limited to the usable area. It opens at 1280 x 728, with the bottom of **Exit** at y=706. On screens whose usable area is smaller than 1100 x 680 the window also fits, but the layout has not been checked at those sizes. |
| F2 | **Fixed** (S09b, S15b now pass) | With too little cash, the app asked "Complete this sale?" before showing the error. The point of sale now runs the payment check before asking, for cash and card. The billing service still checks again when saving. |
| F3 | Low | The receipt window is slightly too short: the line "Please visit us again." needs scrolling. |
| F4 | Low, cosmetic | Numbers in report tables are left aligned, while other tables align them to the right. |
| F5 | Low, cosmetic | Long text is cut off with "..." in the People Directory (Details and Contact) and for "Walk-in Customer" in the dashboard's recent list. |
| F6 | Low, cosmetic | Drop-down lists, message pop-ups, scroll bars and the point-of-sale divider keep the standard Java look, which is plainer than the themed parts. |

Not a defect: in several screenshots **Brown Bread** is listed under **Beverages**. The test moved it
there when it deleted the Bakery category. A pale highlight on **Dashboard** in the menu is most likely
leftover focus, because the driver's button presses do not move focus; confirm this during M1.

## 7. Verdict

In the live run, the record management, validation, cart totals, checkout, stock deduction, receipts,
sales search, reports, role menus and restart persistence that were checked behaved as expected, and the
two earlier failures no longer occur. Minor display issues F3 to F6 remain. The application is **not
yet manually verified**.
