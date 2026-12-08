# Amazon-Sales-Performance-and-Black-Friday-Analysis
Finding what products are the best and should recieve black friday promotions.

Click the dashboard to be taken to Tableau Public :
[![Dashboard Preview](Amazon_Sales_Performance_and_Black_Friday_Analysis_Dashboard.png)](https://public.tableau.com/app/profile/tyler.thomas5384/viz/AmazonSalesPerformanceBlackFridayAnalysis/AmazonSalesPerformanceBlackFridayAnalysis?publish=yes)

## Overview
  In this project I use the data given from an Amazon sales data set in order to find the products that sell the most and reccommend the top 3 the best promotions for black friday.

## Tools & Skills Used
* **Excel: Learning and Understanding the Data 
*  **SQL (MySQL): Data Exploration, Aggregation, and Creating Columns
*  **Tableau: Creating Visualizations and a Dashboard

# Methodology
* My intention is to compare all of the products and their catagories in the data set to see what performs the best.
  
Understanding

* Once I imported the data into Excel, I could already see that it wasn’t in the correct format; all of the data was shoved into a singular column, so I used Split Text to Columns in order to separate the values on their delimiter, which seemed to be semicolons.
* Now that I could understand the data, the first thing that stood out to me was the status, which tells me the orders I need to look for need to be completed, and that these orders were taken in different locations because each product's performance could vary by region.
* Using this information, I created three pivot tables with the intention of comparing product sales, which informs me that a lot of the higher-selling products are items in the tech industry, the sales per product by region, which gives me Miami as the location with the highest number of sales and the most sold products being tech once again, and finally the average sales of each product, which actually shows that home appliances actually average around the same amount as tech.

SQL Analysis

* Once taking it to SQL, I notice something I overlooked: the Date column is in a text format. The products haven’t been separated into different categories, so I take the current table and create a duplicate staging table of it so that I don’t affect the current data and then change the Date column data type to Date; then using a case statement I select the different products and group them into categories, creating the column product_category.
* Now that the data is fixed, I search each category by sales and see that tech is the highest, which supports my Excel findings; then I look for the amount of sales per product using count to compare them and to once again confirm my Excel findings and to do something I also overlooked and look at the canceled orders where tech is also the highest.
* Finally, I compare the total sales between product categories, which shows that tech has the highest amount of sales, but when averaging out, home appliances actually take it, and doing the same with just the products shows that laptops sell the most, but right beneath them are home appliances in the other top spots.

Data Visualization

* Taking my findings to Tableau, I start by making the most prevalent visualization, being the units sold per product as a scatter plot to show the difference in sales and an easy way of seeing and recognizing each product.
* Next, to show my finding on my averages, I created a bar graph that compares the average sales of each product category to show which should get the most attention and color-coded each of them to be easily perceived.
* Using a horizontal bar chart, I compare all of the customers' locations to the total amount sold in order to show what regions should be prioritized.
* Finally, I create my main KPIs (Units Sold, Sales Amount, Top Products in Sales, and Top Categories in Sales) highlighting the performance of the data which can be altered by the filters in the dashboard using the year, the product category, and the customer’s location.

Report & Findings

* **Products and Catagories: While tech is the highest selling in total, home appliances average out at a far better rate and aside from laptops which are the best selling products, if we’re looking at something that needs promotions then we need consistency.
* **Regional Sales: For our regions, Miami, Houston, and Los Angeles (in that order) should be our top priorities while the bottom three, New York, San Francisco, and Chicago should be looked at to see why they’re barely making half of the profit as the others if not less.
* Recommendations: I recommend putting the focus on Home Appliances as its performance averages out to be the highest, while still investing in tech, specifically laptops due to their performance in sales being the highest. Regionally, Miami, Houston, and Los Angeles should be our main targets for promotions as they’re most likely to buy in. For New York, San Francisco, and Chicago, we need to look into and see if there are any opportunities we could be potentially missing for improvement in our regional sales performance.

## Repository Navigation
* `Amazon_Sales_Data.csv` : The dataset used in this project.
* `Amazon_Sales_Data(Pivot Sheet).csv` : The pivot tables created in Excel.
* `Amazon_Data_Exploration_For_Black_Friday.sql` : Shows the SQL queries used for exploration and analysis.
* `Amazon_Sales_Performance_and_Black_Friday_Analysis_Dashboard.png` : The visualization created in order to show the projects findings.
