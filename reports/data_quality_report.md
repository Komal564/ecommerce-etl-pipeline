# Data Quality Report

Dataset: Superstore Dataset (Kaggle), file `Sample - Superstore.csv`, 2,287,806 bytes.
All numbers below come from the profiling notebook (`01_data_profiling.ipynb`),
the pipeline log and MySQL queries.

## 1. Summary

| Measure | Result |
|---|---|
| Rows read | 9,994 |
| Columns | 21 |
| Rows removed by the pipeline | 0 |
| Rows loaded into MySQL (table `sales`) | 9,994 |
| Order date range | 2014-01-03 to 2017-12-30 |
| Pipeline runs on 2026-12-06 | 5 (all finished OK) |
| `SELECT COUNT(*) FROM sales` after the runs | 9,994 |
| Tables in database `ecommerce_etl` | 1 (`sales`) |

## 2. Checks and results

| Dimension | Check | Result |
|---|---|---|
| Completeness | Missing values in any column | 0 |
| Uniqueness | Fully duplicate rows | 0 |
| Uniqueness | Row ID repeated | 0 |
| Validity | Order Date / Ship Date that failed to convert (month/day/year) | 0 |
| Validity | Quantity 0 or less | 0 |
| Validity | Negative sales | 0 |
| Consistency | Orders shipped before they were ordered | 0 |
| Consistency | Orders with more than one customer | 0 |
| Consistency | Customer IDs with more than one name | 0 |
| Consistency | Products with more than one category or sub-category | 0 |

## 3. Problems found and what was done

| Problem | Count | Action |
|---|---|---|
| File not readable as UTF-8 | whole file | Read with latin1 encoding |
| Postal codes with 4 digits (leading zero lost) | 449 rows | Padded to 5 characters |
| Product names with extra spaces | 16 rows | Trimmed |
| Product IDs with more than one product name | 32 IDs | Not changed; product analysis uses Product Name |
| Same product repeated in the same order | 8 rows | Kept (different Row IDs; one pair has identical quantity and sales, possible double entry) |
| City names used in more than one state | 57 | Not changed; city analysis uses city and state together |
| Rows with negative profit | 1,871 | Kept (real losses, not errors) |

## 4. Not available in this dataset

- No order status (cancelled, returned, refunded), so these could not be analysed.
- No currency column (dollars assumed because it is a US store).
- No cost column; profit is the profit column given in the file.

## 5. Not tested

- Behaviour when the input file is missing.
- Behaviour when the MySQL connection fails.
