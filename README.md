Overview
This repository contains a comprehensive Sales Performance Analytics Project built using SQL and Power BI. The project transforms raw sales data into actionable insights through structured SQL queries and interactive Power BI dashboards. It includes the creation of SQL views and tables to aggregate sales data, followed by a visually rich dashboard to analyze trends, regional performance, and growth metrics. The solution enhances data exploration, strategic allocation, and business planning efficiency.
Features

SQL Development: Engineered SQL joins across vw_SalesData, SalesSummary, and vw_GrowthMetrics tables to integrate diverse sales datasets.
Power BI Visualization: Built dynamic dashboards with table relationships, hierarchies (Region > Country > City), and slicers, featuring line charts for QoQ growth and pie charts for category breakdowns.
Trend Analysis: Optimized sales trend forecasting with SQL aggregations and hierarchical visuals to support data-driven decision-making.

Files

SalesDB_Schema.sql: Contains SQL scripts for creating views (vw_SalesData, vw_GrowthMetrics) and the SalesSummary table.
SalesDashboard.pbix: Power BI file with the interactive dashboard (note: may require Power BI Desktop to open).
README.md: This file, providing project documentation.

Setup

Prerequisites:

Install SQL Server Management Studio (SSMS) or any SQL client.
Install Power BI Desktop.
Access to a SQL Server instance with a SalesDB database.


Database Setup:

Execute SalesDB_Schema.sql in your SQL environment to create the necessary tables and views.
Ensure sample sales data is loaded into the SalesData table (data not included; populate with your dataset).


Power BI Setup:

Open SalesDashboard.pbix in Power BI Desktop.
Connect to your SQL Server instance via "Get Data" > "SQL Server" and link to the SalesDB database.
Refresh the dataset to load the latest data.



Usage

Explore the Power BI dashboard to analyze sales performance by region, product category, and time trends.
Use slicers to filter data (e.g., by Region or Quarter) and drill down hierarchies (Region > Country > City).
Leverage QoQ growth visuals to identify sales patterns and inform strategic decisions.

Contributing
Feel free to fork this repository, submit issues, or propose enhancements. Contributions to optimize SQL queries or enhance Power BI visuals are welcome!
