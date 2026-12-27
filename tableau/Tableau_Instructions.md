# Tableau Instructions — Little Lemon Orders

Data source: Little_Lemon_Orders.csv

## Sheet 1 — Sales by Cuisine (Bar)
- CuisineName -> Columns; SUM(Sales) -> Rows; CuisineName -> Color

## Sheet 2 — Orders by Country (Map)
- Double-click Country; SUM(Sales) -> Color + Label
- Tooltip: Country, SUM(Sales), SUM(Quantity)

## Sheet 3 — Sales Trend (Line)
- YEAR(OrderDate) -> Columns; SUM(Sales) -> Rows; CuisineName -> Color

## Sheet 4 — Top Customers (Bubble)
- Marks: Circle; CustomerName -> Detail + Color; SUM(Sales) -> Size
- Tooltip: Customer, SUM(Sales), SUM(Quantity), COUNT(OrderID)

## Dashboard — Little Lemon Analytics
1. New Dashboard (1200x800)
2. Map top; Bar bottom-left; Line bottom-right; Bubble bottom
3. Dashboard -> Actions -> Filter
   Source: Map; Targets: Bar, Line, Bubble; Run on: Select
4. Click China -> other charts filter to China
5. Save as 'Little Lemon Analytics.twbx'
