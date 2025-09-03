European Bike Sales Analysis — SQL & Visualization Project
📌 Project Overview
This project delivers a comprehensive exploratory data analysis (EDA) of bike sales across Europe using SQL. The goal is to uncover actionable business insights from transactional data, including customer demographics, product details, sales figures, and geographic distribution. The analysis is complemented by visualizations that highlight key performance indicators (KPIs) and sales trends.

🎯 Objectives
- Clean and transform raw sales data for accurate analysis
- Identify revenue, profit, and sales trends across countries and time
- Segment customer behavior by age, gender, and location
- Highlight top-performing products and categories
- Visualize KPIs to support strategic decision-making

🛠️ Data Preparation & Cleaning
Before diving into analysis, the dataset required some transformation:
- Date Conversion
The Date column was stored as text. To enable time-based analysis:
- Converted text to DATE format using STR_TO_DATE()
- Updated the column values
- Altered the column type to DATE
- Feature Engineering
- Extracted year, month, and dayname from the Date column
- Added a dayname column to identify weekend orders


