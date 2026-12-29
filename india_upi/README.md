# India UPI transaction analysis
**AI-assisted portfolio practice — independently verify before presenting as your own.**

## Business question
How did UPI payment activity change over three completed financial years?

## Data
Official NPCI Retail Payments Statistics, September 2025, page 1, row 9 (UPI – Unified Payments Interface): https://www.npci.org.in/uploads/Retail_Payments_Statistics_Sep25_f79e09d07c.pdf#page=1
Transcribed 12 quarterly rows covering April 2022–March 2025. The source reports volume in millions and value in INR billions. No FY total or partial FY2025–26 records were included, to avoid double counting. Annual totals reconcile with the published rounded totals within 0.03 million transactions.

## Steps
1. Open upi_quarters.csv in Excel or Google Sheets; check 12 rows and numeric columns.
2. Import to BigQuery: create a dataset e.g. portfolio, upload CSV to table upi_quarters, use header auto-detection, check types (fy_start and quarter INT64, date DATE, metrics FLOAT64). Replace FROM upi_quarters in each SQL file with FROM `your-project.portfolio.upi_quarters`.
3. Run the 3 SQL files individually. Compare to results/ CSVs. These were executed locally in SQLite; BigQuery instructions are supplied but BigQuery itself was not run.
4. Tableau: open the CSV results/02_quarter_trend.csv as Text File, set quarter_start to Date (continuous quarter), drag date to Columns and transactions_billion to Rows, choose Line. Open results/01_annual_totals.csv on a second sheet and use fy_start and transactions_billion for a bar chart. Combine in a dashboard. The provided dashboard.png is a static chart produced from actual SQL results, not a Tableau screenshot.
5. Excel alternative: Insert > PivotTable, fiscal year rows, SUM of both metrics; create a line chart from quarterly data. Compare against results.

## Key results
- FY2024–25: 185.87 billion transactions and INR 260.57 trillion in value.
- Volume increased 121.9% between FY2022–23 and FY2024–25, and 41.7% over the latest year in scope.
- Average payment value was INR 1,662.15 in FY2022–23 and INR 1,401.92 in FY2024–25. This is total value / total volume, not a median.
- Recommendation: investigate transaction mix and merchant adoption using separate segment data before attributing growth to specific causes.

## Interview preparation
Q: Why divide volume by 1000? A: Convert millions to billions.
Q: Why not average quarterly average ticket sizes? A: Weighted annual average is total value divided by total volume.
Q: Why no 2025–26 number? A: This historical dataset covers complete fiscal years only.
Limitations: aggregate transaction activity, not unique user counts, market share, regional demographics or individual behavior. No forecast.

## Evidence
Source URL above, raw CSV, three SQL files, three executed result CSVs, dashboard.png. All values are traceable.
