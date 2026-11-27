# E-Commerce Order & Customer Data Audit

### Why I built this
In day-to-day operations and reporting, raw order data often contains small errors—like missing customer IDs, duplicate entries, or incorrect billing totals—that skew revenue numbers and cause customer support issues. I created this project to practice writing SQL validation checks that catch these data quality issues early before the data is used for reporting.

### Dataset Overview
The project uses two sample tables modeled after a standard retail system:
- **`customers.csv`**: Contains customer profile details (`customer_id`, `full_name`, `email`, `phone`, `account_status`, `signup_date`).
- **`retail_orders.csv`**: Contains order transactions (`order_id`, `customer_id`, `order_date`, `quantity`, `unit_price`, `discount_amount`, `billed_amount`, `order_status`).

### Data Quality Checks Explained
In `audit_checks.sql`, I wrote 6 queries to test the data against basic integrity and business rules:

1. **Missing Critical Fields (Completeness)**
   - **What it checks:** Scans `retail_orders` for blank or `NULL` values in `customer_id` and `order_date`.
   - **Why it matters:** Orders without a customer ID cannot be traced back to an account, and missing dates break daily/monthly sales tracking.
   - **Caught in sample data:** `ORD-5005` (missing customer ID) and `ORD-5008` (missing order date).

2. **Duplicate Order IDs (Uniqueness)**
   - **What it checks:** Groups records by `order_id` and flags any ID appearing more than once.
   - **Why it matters:** Duplicate order rows inflate total revenue and cause double-shipping or double-billing.
   - **Caught in sample data:** `ORD-5002` appears twice with identical details.

3. **Duplicate Customer Profiles**
   - **What it checks:** Looks for the same email address linked to multiple `customer_id` values in the `customers` table.
   - **Why it matters:** Split customer accounts fragment order history and make customer retention metrics inaccurate.
   - **Caught in sample data:** `priya.nair@yahoo.com` is registered under both `CUST-102` and `CUST-107`.

4. **Billing Calculation Mismatch (Accuracy)**
   - **What it checks:** Recalculates the expected order total using `(quantity * unit_price) - discount_amount` and compares it against the recorded `billed_amount`.
   - **Why it matters:** Catches system rounding bugs, manual entry errors, or payment gateway discrepancies.
   - **Caught in sample data:** `ORD-5006` (expected ₹2,160, billed ₹2,500) and `ORD-5011` (expected ₹1,620, billed ₹1,500).

5. **Orders on Inactive or Suspended Accounts (Business Rule)**
   - **What it checks:** Joins `retail_orders` with `customers` to flag orders placed by users whose `account_status` is not `Active`.
   - **Why it matters:** Helps identify unauthorized transactions, policy bypasses, or delayed account-sync issues.
   - **Caught in sample data:** `ORD-5003` (`CUST-103` - Inactive), `ORD-5007` (`CUST-105` - Suspended), and `ORD-5012` (`CUST-110` - Inactive).

6. **Excessive Discount Check (Policy Rule)**
   - **What it checks:** Flags any order where `discount_amount` exceeds 30% of the gross item total (`quantity * unit_price`).
   - **Why it matters:** Ensures promotional codes or manual overrides do not violate company pricing rules.
   - **Caught in sample data:** `ORD-5004` (40% discount) and `ORD-5010` (37.5% discount).

### How to Run It
1. Import `customers.csv` and `retail_orders.csv` into any SQL environment (SQLite, PostgreSQL, or MySQL).
2. Execute the queries in `audit_checks.sql` one by one to view the flagged records for each rule.

### Tools Used
- **SQL:** `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `JOIN`, `ROUND`
- **MS Excel:** Used to summarize flagged counts by error category
