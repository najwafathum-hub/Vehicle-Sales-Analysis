# Vehicle-Sales-Analysis
This project analyzes vehicle sales transaction data to evaluate overall business performance, brand contribution, pricing strategy, and customer behavior.  Using SQL, I performed structured revenue analysis, ranking, segmentation, and pricing gap evaluation to simulate real-world business reporting scenarios.

### Business Intelligence
- Measure total revenue and sales volume  
- Identify top-performing brands and models  
- Analyze brand contribution using Pareto principles  
- Evaluate pricing strategy vs market benchmark (MMR)  
- Understand customer preference (transmission & mileage)  
- Detect geographic sales distribution patterns  
- Identify monthly sales trends

### Analytical Highlights
- Aggregation analysis (SUM, AVG, COUNT)
- Common Table Expressions (CTE)
- Window Functions (RANK)
- Price Gap Analysis (Selling Price vs MMR)
- Customer Segmentation (CASE WHEN)
- Date Parsing & Monthly Trend Analysis

---

## Project Description

In the automotive resale industry, understanding revenue drivers, pricing strategy, and market positioning is critical for profitability.

This project simulates the role of a Data Analyst working with vehicle transaction data to answer strategic business questions such as:

- Which brands generate the highest revenue?
- Are certain brands overpriced or underpriced compared to market value?
- Which models dominate sales volume?
- What states contribute the most to total sales?
- How does mileage impact pricing?
- Is there a clear monthly sales pattern?

---
##  Dataset Overview
The dataset (`vehicle_data`) contains transaction-level records with the following attributes:

- **make** → Vehicle brand  
- **model** → Vehicle model  
- **sellingprice** → Actual selling price  
- **mmr** → Market reference value  
- **state** → Sales location  
- **saledate** → Transaction date  
- **transmission** → Transmission type  
- **odometer** → Vehicle mileage  

Source: https://www.kaggle.com/datasets/syedanwarafridi/vehicle-sales-data/data 

---
## Tools Used

-MySQL
-Microsoft Excel (Data Cleaning and Preparation)

---
Author @NajwaFathum
