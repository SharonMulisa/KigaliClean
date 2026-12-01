# KigaliClean - Phase V - PL/SQL Development

Project: KigaliClean - tracking scanned plastic bottles by product, brand, manufacturer and country.

Tables: PRODUCT, BRAND, MANUFACTURER, COUNTRY, SCAN

## Design Questions

### Q1. Which business problem does each procedure and function solve, and why should that logic live in the database rather than in the application?

**Procedures (tasks that change data):**
1. `add_scan` - Records a new bottle scan. Solves: counting bottles correctly without duplicates or missing scans.
2. `register_product` - Adds a new product with its brand. Solves: making sure a product is not added twice and its brand exists.
3. `update_bottle_count` - Corrects the bottle_count for a scan. Solves: fixing a wrong scan without deleting the whole record.

**Functions (tasks that calculate / validate / look up):**
1. `total_bottles_by_country` - Returns total bottles scanned in one country. Solves: answering "which country recycles most?" quickly.
2. `validate_barcode` - Checks if a barcode already exists. Solves: stopping bad / duplicate data before it is saved.
3. `get_product_brand` - Returns the brand name for a product. Solves: looking up brand without repeating the JOIN everywhere.

**Why in the database, not in the app?**
Because the rules must be true for EVERY app / user that uses the data. If the rule is only in one app, another app could insert bad data. In the database, the rule is enforced once, close to the data, and it is faster because we don't move all the rows to the app just to count them.

### Q2. How will your code keep working if the data type or size of a column changes later?

I will not hard-code data types and sizes in my code. Instead I will use `%TYPE` and `%ROWTYPE` so my variables automatically follow the table definition.

Example:
- Instead of `v_label VARCHAR2(100);` I will write `v_label PRODUCT.product_label%TYPE;`
- Instead of declaring many variables for a full row, I will write `v_product PRODUCT%ROWTYPE;`

If someone later changes `product_label` from VARCHAR2(100) to VARCHAR2(200), or changes `bottle_count` from NUMBER(5) to NUMBER(10), my code will still compile and work, because it inherits the new type from the table. I will also avoid using fixed lengths in `SUBSTR`, `TO_CHAR`, and checks, and I will use named constants for limits instead of repeating numbers.

### Q3. Which values in your code might change in the future, and how will you avoid writing them directly into the code?

Values that might change: minimum bottle_count for a valid scan (e.g. 1), maximum bottle_count per scan, status values, country codes, and messages. I will avoid hard-coding them with named constants in the package specification, for example `c_min_bottles CONSTANT NUMBER := 1;` and `c_max_bottles CONSTANT NUMBER := 1000;`. If the business rule changes, I only change the constant in one place, not every procedure. I will not write numbers like `1000` or strings like `'RW'` directly inside the logic.

### Q4. Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?

- `NO_DATA_FOUND` - e.g. when `validate_barcode` or `get_product_brand` looks for a barcode that does not exist. I will catch it and raise: "Product with this barcode does not exist."
- `DUP_VAL_ON_INDEX` - e.g. when `register_product` tries to insert a product_barcode that already exists. Message: "This product already exists."
- `VALUE_ERROR` - e.g. when bottle_count is negative or too large. Message: "Bottle count must be between 1 and 1000."
- `ZERO_DIVIDE` - if I calculate an average with zero scans. Message: "No scans found, cannot calculate average."
- User-defined exceptions - e.g. `e_invalid_country` when scan_country is not in COUNTRY table. Message: "Scan country is not valid."

Every subprogram will have an `EXCEPTION` block that uses `RAISE_APPLICATION_ERROR(-20001, 'clear message')` so the user sees plain English, not an Oracle code.

### Q5. Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?

COMMIT will happen in the calling program / test script, NOT inside the small procedures, except for one standalone procedure like `add_scan` where one scan = one complete business transaction. Reason: if a bigger task calls two procedures (e.g. register_product + add_scan) and the second fails, we want to ROLLBACK both together. If each procedure did its own COMMIT, we could not undo the first one. So: procedures do the work, the caller decides to COMMIT or ROLLBACK. I will show this with SAVEPOINT in my transaction test.

### Q6. What does each window-function result tell you about your business, and what decision could someone make from it?

1. `RANK() OVER (PARTITION BY scan_country ORDER BY bottle_count DESC)` - Ranks products by bottles scanned in each country. Tells us which product is most recycled per country. Decision: focus collection campaigns on the top product in each country.
2. `LAG(bottle_count) OVER (PARTITION BY product_barcode ORDER BY scan_id)` - Compares a scan with the previous scan of the same product. Tells us if scanning is going up or down. Decision: if it is dropping, investigate why that product is being scanned less.
3. `SUM(bottle_count) OVER (PARTITION BY scan_country ORDER BY scan_id ROWS UNBOUNDED PRECEDING)` - Running total of bottles per country. Tells us cumulative progress toward a recycling target. Decision: know when a country reaches its target and celebrate / shift resources.
4. `ROW_NUMBER() OVER (PARTITION BY product_barcode ORDER BY scan_id DESC)` - Finds the latest scan for each product. Decision: check the most recent data first.

### Q7. How will you prove that every object you created compiled without errors?

I will run each script in SQL Developer / SQL*Plus connected to my PDB and take screenshots showing the PDB name and "Procedure created" / "Function created" / "Package Body created" with no errors. I will also run `SELECT object_name, object_type, status FROM user_objects WHERE status = 'INVALID';` and show it returns no rows, meaning everything is VALID. I will also run `SHOW ERRORS` after each package to prove there are no compilation errors. Screenshots will go in `screenshots/`.

### Q8. What naming convention will you use for procedures, functions, packages, cursors, exceptions, parameters and variables, and why does a convention matter?

- Procedures: `p_` + verb + noun, e.g. `p_add_scan`, `p_register_product`
- Functions: `f_` + noun, e.g. `f_total_bottles_by_country`, `f_validate_barcode`
- Package: `pkg_kigaliclean`
- Cursors: `c_` + description, e.g. `c_all_scans`
- Exceptions: `e_` + description, e.g. `e_invalid_country`
- Parameters: `p_` + name + `_in` / `_out`, e.g. `p_barcode_in`, `p_total_out`
- Variables: `v_` + name, e.g. `v_total`, `v_label`
- Constants: `c_` + name in UPPER, e.g. `c_MAX_BOTTLES`

A convention matters because anyone reading the code instantly knows what type of object it is, where it belongs, and what it does, without opening it. It also prevents name clashes and makes the code easier to maintain and grade.
