# Supply Chain 360 | Operations Analytics

**End-to-End Supply Chain Analytics | Python • MySQL • SQL • Power BI**

Analyzed a simulated 2025 supply chain dataset to evaluate sales, inventory, procurement, supplier performance and logistics, supporting data-driven operational decisions.

## Key Business Insights

| Metric | Result |
|---|---:|
| Total Sales Quantity | **374,247 Units** |
| Sales Revenue (EUR) | **€36.44M** |
| Sales Revenue (TRY) | **₺37.30M** |
| Sales Revenue (USD) | **$26.11M** |
| Average Inventory | **310.98 Units** |
| Stockout Rate | **2.83%** |
| Procurement Spend | **$77.94M** |
| Quantity Ordered | **371,897 Units** |
| Quantity Received | **361,078 Units** |
| Procurement Fulfilment Rate | **97.09%** |
| Procurement Shortfall | **10,819 Units** |

**Additional Findings**

- Supplier 3 achieved the highest fulfilment rate at **99.32%**.
- Supplier X recorded the lowest fulfilment rate at **95.29%**.
- Supplier 6 had the highest pending quantity of **1,290 units**.
- Route 21 (Ningbo → Istanbul) had the longest route-level lead time of **34 days**.

*Sales currencies are analyzed separately without combining values across currencies.*

## Business Recommendations

- Improve replenishment planning for products with frequent stockouts.
- Investigate procurement shortfalls and supplier fulfilment gaps.
- Compare supplier costs and fulfilment performance before procurement allocation.
- Use product demand trends to support inventory planning.
- Review high-cost and long-lead-time routes for logistics optimization.

## Power BI Dashboard

**Page 1 – Sales & Inventory Overview**
- Sales performance, monthly trends and channel comparison.
- Product revenue and inventory stockout analysis.

**Page 2 – Procurement & Supplier Performance**
- Procurement spend and fulfilment analysis.
- Supplier comparison, product shortfalls and route analysis.

**[View / Download Supply Chain 360 Dashboard (PDF)](https://github.com/theanshpandeyy/Supply-Chain-Operations-Analytics/blob/main/Supply_Chain_Dashbaord.pdf)**

## Project Outcomes

- Inspected and prepared **13 CSV source files**, selecting **10 relational tables** for analysis.
- Validated data types, dates, duplicates, missing values and table relationships.
- Built a relational MySQL database and performed business-focused SQL analysis.
- Developed Power BI data models, DAX measures and a **2-page interactive dashboard**.
- Identified inventory risks, procurement gaps and supplier performance differences.
- Translated operational data into actionable recommendations for inventory, procurement and logistics decisions.

## Tools & Technologies

**Excel | Python | Pandas | MySQL | SQL | Power BI | DAX | GitHub**

*Dataset: Synthetic Supply Chain V2 – 2025 Simulation.*

*Limitations: Supplier on-time delivery could not be measured because promised delivery dates were unavailable. Logistics cost and lead time represent route-level master data, not actual shipment performance.*
