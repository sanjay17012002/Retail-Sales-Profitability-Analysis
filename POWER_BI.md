# Dashboard build
Import data.csv in Power BI Desktop; rename table sales; set date type Date and monetary fields Whole Number.

DAX measures (create separately):
```dax
Records = COUNTROWS(sales)
Revenue = SUM(sales[revenue])
Profit = SUM(sales[revenue])-SUM(sales[cost])
Margin = DIVIDE([Profit],[Revenue])
Average Order Value = DIVIDE([Revenue],[Records])
```
Add KPI cards, category bar chart, monthly trend line and category slicer. Compare totals to RESULTS.md. In Excel import CSV, add profit = revenue-cost, then create category PivotTable. Save PBIX locally. Native dashboard not yet built.