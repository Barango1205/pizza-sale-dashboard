# Pizza Sales Dashboard | Power BI

I built this interactive Power BI report to analyse pizza sales from January
to December 2015. It answers two questions: when do customers place the most
orders, and which pizzas perform best by revenue, units sold, and order count?

## Dashboard pages

### 1. Home — Sales overview

The Home page shows total revenue, average order value, total pizzas sold,
total orders, and average pizzas per order. It also shows order trends by
weekday and month, and breaks down sales by pizza category and size.

![Home page showing sales KPIs, order trends, and sales by category and size](./home.png)

### 2. Best/Worst Sellers — Product performance

The Best/Worst Sellers page ranks the top and bottom five pizzas by revenue,
units sold, and number of orders. The three measures let you compare which
pizzas bring in the most revenue and which customers order most often.

![Best/Worst Sellers page showing pizza rankings by revenue, units sold, and order count](./best-worst-sellers.png)

## SQL analysis

I used SQL to analyse the pizza sales data alongside the Power BI report.
The queries cover order trends and product performance.

[View the pizza sales SQL script](./pizza-sales-analysis.sql)

## Key findings

- Customers placed **21,350 orders** and bought **49,574 pizzas**, averaging
  **2.32 pizzas per order**.
- **Friday** had the most orders of any weekday, and **July** had the most
  orders of any month.
- **Large pizzas** accounted for **45.89% of sales revenue**, the largest
  share of any size.
- **Thai Chicken Pizza** generated the most revenue, while **Classic Deluxe
  Pizza** led by units sold and number of orders.

## How to explore the report

1. [Download the Power BI report](./Pizza_Sales_Dashboard.pbix).
2. Open the `.pbix` file in **Power BI Desktop**.
3. Use the date range and pizza category filters to explore different
   periods and product groups.
