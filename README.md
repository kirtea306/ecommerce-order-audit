# E-Commerce Order & Customer Data Audit

SQL queries and Excel summary I put together to practice finding data issues in a sample retail dataset (~10k rows).

### What I checked
- Missing `customer_id`, `order_date`, or `order_status` values
- Duplicate `order_id` rows and repeat customer emails across different IDs
- Mismatches between calculated order totals and `billed_amount`
- Orders placed from inactive accounts
- Discounts above the 30% policy cap

### Files
- `audit_checks.sql` - SQL queries used to pull the bad records
- `audit_summary.xlsx` - Pivot table breakdown of error counts by type

### Tools
- SQLite / PostgreSQL
- MS Excel
