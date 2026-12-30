

# Supply Chain 360 – Operations Analytics

An end-to-end Supply Chain Analytics project focused on analyzing sales performance, inventory health, procurement efficiency, supplier performance, and logistics using MySQL and Power BI.

## Project Overview

Supply Chain 360 analyzes a simulated 2025 supply chain dataset to identify operational inefficiencies and support data-driven business decisions.

The project covers the complete analytics workflow, from data inspection and validation to SQL-based analysis and interactive Power BI dashboard development.

## Business Objectives

- Analyze sales trends, product performance, and sales channels.
- Identify inventory shortages and stockout risks.
- Evaluate procurement fulfilment and product-level shortfalls.
- Compare supplier performance and procurement spending.
- Analyze route-level logistics cost and lead-time patterns.

## Dataset & Data Preparation

- **Dataset:** Synthetic Supply Chain V2 – 2025 simulation.
- **Source files:** 13 CSV files.
- **Selected tables:** 10 relational tables imported into MySQL.
- **Data scope:** Sales, inventory, purchasing, products, suppliers, customers, channels, routes, and calendar.

Data preparation included:
- Missing value and duplicate checks.
- Data type and date validation.
- Primary key and foreign key validation.
- Business rule and relationship checks.
- Correction of missing shipping mode values.

## Key Business Insights

| Area | Key Finding |
|---|---|
| Sales | Total sales quantity reached **374,247 units**. |
| Inventory | Overall stockout rate was **2.83%**. |
| Procurement | Procurement expenditure was **$77.94M**. |
| Fulfilment | Overall procurement fulfilment rate was **97.09%**. |
| Shortfall | Received quantity was **10,819 units lower** than ordered quantity. |
| Supplier | Supplier 3 recorded the highest fulfilment rate at **99.32%**. |
| Logistics | Route 21 (Ningbo → Istanbul) had the longest recorded master-data lead time of **34 days**. |

*Note: Sales revenue is maintained separately by EUR, TRY, and USD to avoid invalid currency aggregation.*

## Business Recommendations

- **Inventory:** Review products with frequent stockout days and improve replenishment planning.
- **Procurement:** Investigate products with higher order-to-receipt shortfalls.
- **Supplier Management:** Monitor supplier fulfilment and compare product-level procurement costs.
- **Sales Planning:** Use monthly demand and product performance trends to support inventory allocation.
- **Logistics:** Review high-cost and long-lead-time routes for potential optimization.

## SQL Analysis

MySQL was used to perform business-focused analysis, including:

- Product-wise and monthly sales performance.
- Sales channel comparison.
- Inventory and stockout analysis.
- Procurement expenditure and fulfilment analysis.
- Supplier performance and product-level cost comparison.
- Route cost and lead-time analysis.

## Power BI Dashboard

The interactive dashboard contains two pages:

**Page 1 – Sales & Inventory Overview**
- Sales Revenue, Sales Quantity, Average Inventory, Stockout Rate.
- Monthly Sales Trend.
- Top Products by Revenue.
- Sales Channel Performance.
- Products with Highest Stockout Days.

**Page 2 – Procurement & Supplier Performance**
- Procurement Spend, Quantity Ordered, Quantity Received, Fulfilment Rate.
- Supplier Fulfilment Performance.
- Product Procurement Shortfall.
- Supplier Procurement Spend.
- Route Cost vs Lead Time.

Interactive slicers allow users to explore the data by relevant business dimensions.

## Tools & Technologies

- **Excel:** Initial data inspection.
- **Python (Pandas):** Data inspection and preparation.
- **MySQL:** Relational data management and SQL analysis.
- **Power BI:** Data modelling, DAX measures, and dashboard development.
- **Git & GitHub:** Version control and project documentation.

## Repository Structure

```text
Supply-Chain-Operations-Analytics/
│
├── Supply_Chain_BRD.pdf
├── Supply_Chain_Complete_Analysis.sql
├── Supply_Chain_Dashbaord.pbix
├── Supply_Chain_Dashbaord.pdf
├── Supply_Chain_RawData.zip
└── README.md
```

## Project Limitations

- Sales currencies are analyzed separately; no foreign exchange conversion is applied.
- Supplier on-time delivery cannot be measured because promised delivery dates are unavailable.
- Logistics cost and lead time represent route-level master data, not actual shipment performance.
- Stockout rate is calculated using daily inventory snapshots where on-hand quantity equals zero.

## Conclusion

Supply Chain 360 demonstrates an end-to-end analytics workflow combining data preparation, relational database management, SQL analysis, data modelling, and interactive visualization.

The project translates supply chain data into actionable insights to support better inventory planning, procurement decisions, supplier evaluation, and operational efficiency.

