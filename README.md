<div align="center">

# 🍽️ Zomato Restaurant Data Analysis

**From raw data to business insights across 9,551 restaurants in 15 countries**

<img width="1590" height="805" alt="Screenshot 2026-12-23 104044" src="https://github.com/user-attachments/assets/524bed0a-56f4-403b-bd3c-7e94cec6493f" />

[Workflow](#-workflow) • [Dashboards](#-power-bi-dashboard) • [Highlights](#-key-highlights) • [Future scope](#-future-scope-with-python)

</div>

| 🏪 Restaurants | 🌍 Countries | 🏙️ Cities | ⭐ Avg. rating | 🇮🇳 India share |
|:---:|:---:|:---:|:---:|:---:|
| **9,551** | **15** | **141** | **3.44** | **91%** |

**Team (Group 3):** Mohammed Zakiuddin, Sheikh Arif Sheikh Jafar, Kiran G Nair, Bhagyashri Sanjay Khadase, Aditya Pradhan, Divya Sree Papineni, Kandula Shashi Preetham, B V Sree Surya Prabha

## 📁 Project files

| File | Purpose |
|---|---|
| `Zomato_Final_Dashboard.xlsx` | Cleaned data, lookup tables, pivot analysis and Excel dashboard |
| `FINAL_DASHBOARD.twbx` | Tableau dashboard (1st dashboard) |
| `Zomato_Anaytics.sql` | MySQL queries to cross-check insights |
| `Zomato_Dashboard.pbix` | Power BI dashboard (2nd dashboard) |
| `Zomato PPT.pptx` | Project presentation |

## 🔄 Workflow

```mermaid
flowchart LR
    A[📗 Excel<br/>Data cleaning] --> B[📊 Tableau<br/>1st dashboard]
    B --> C[🗄️ SQL<br/>Cross-check]
    C --> D[📈 Power BI<br/>2nd dashboard]
    D --> E[💡 Insights]
```

### 1. Excel: data cleaning and preparation
- Replaced 9 missing cuisine values with `Unknown`.
- Fixed text encoding in restaurant, city and locality names (for example, `Brasí_lia` to `Brasília`).
- Converted `Datekey_Opening` (`2013_9_21`) to a proper `Opening_Date`.
- Removed `Switch_to_order_menu` (the same value in every row) and the old date column.
- Standardised data types and added rating groups and country names.
- Added currency codes, INR exchange rates (dated 23-11-2026) and cost for two in INR.
- Built a calendar table (2010–2018) with calendar and financial periods.
- Linked the calendar, country and currency tables to the main `zomatoData` table.
- Kept cuisines in a separate analysis table (19,714 rows), so cuisine rows are not counted as restaurants.

### 2. Tableau: first dashboard
Six views: Overview, Cuisine, Pricing, Serving & Delivery, Restaurant Performance, and Growth & Trend Analysis.

### 3. SQL: insight cross-check
1. Create the database `Zomato_Analytics`.
2. Import the cleaned data as the table `zomato_data` (the script does not load it).
3. Run `Zomato_Anaytics.sql` query by query.

The queries cover market distribution, pricing, service features, delivery opportunities, segments and cuisines. Growth over time is not covered in SQL.

### 4. Power BI: second dashboard
Six interactive pages with navigation and slicers: Overview, Cuisine Analysis, Pricing Analysis, Serving & Delivery Opportunities, Restaurant Performance, and Growth & Trend Analysis.

## 📈 Power BI dashboard

> The Overview page is shown at the top. Click a page name to view the others. Rating averages here include unrated restaurants.

<details>
<summary><b>Cuisine Analysis</b></summary>
<br>

![Cuisine Analysis dashboard](assets/powerbi_cuisine.png)

</details>

<details>
<summary><b>Pricing Analysis</b></summary>
<br>

![Pricing Analysis dashboard](assets/powerbi_pricing.png)

</details>

<details>
<summary><b>Serving & Delivery</b></summary>
<br>

![Serving & Delivery dashboard](assets/powerbi_delivery.png)

</details>

<details>
<summary><b>Restaurant Performance</b></summary>
<br>

![Restaurant Performance dashboard](assets/powerbi_performance.png)

</details>

<details>
<summary><b>Growth & Trend</b></summary>
<br>

![Growth & Trend dashboard](assets/powerbi_growth.png)

</details>

## 💡 Key highlights

- 🇮🇳 India accounts for most listings (91%).
- 🍛 North Indian is the most common cuisine.
- 💰 Higher price ranges tend to rate higher, but not by much at the top.
- 🛵 Some well-rated areas still have low online delivery.

<sub>Rating comparisons exclude unrated restaurants.</sub>

## 🐍 Future scope with Python

We plan to extend this project with Python:

- **Automate cleaning** with `pandas`, so the Excel steps can be rerun on new data.
- **Explore the data** further using `matplotlib` and `seaborn`.
- **Predict ratings** with `scikit-learn`, using location, cuisine, price and services.
- **Group similar restaurants** using clustering and compare the groups with our segments.
