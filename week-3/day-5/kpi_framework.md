# Online Retail II — KPI Framework

## 1. Purpose & Scope

This document defines a 10-KPI performance framework for the UCI Online Retail II business (covering transactions from December 2009 to December 2011 across two worksheets: Year 2009-2010 and Year 2010-2011).

### Methodological & Data Handling Rules

- **Revenue Calculation:** Revenue = Quantity × Price
- **Completed-Sales KPIs:** Exclude cancelled invoices (invoices beginning with 'C') and invalid records (Quantity <= 0 or Price <= 0).
- **Missing Customer IDs:** 236,000 valid completed transaction rows (22.92%) lack a Customer ID. These are **retained** in transaction-level KPIs (Total Revenue, Total Orders, AOV, Total Quantity Sold, Average Selling Price, Revenue Growth Rate) as unidentified/guest transactions, and **excluded** from customer-level KPIs (Total Unique Customers, Repeat Customer Rate, Customer Purchase Frequency).
- **Repeat Customers:** Defined using customer-level transaction history as identified customers (Customer ID present) with **more than 1 unique completed invoice** (COUNT_DISTINCT(Invoice) > 1).
- **Revenue Growth Rate:** Calculated using comparable 12-month periods (Year 2009-2010 vs. Year 2010-2011).
- **Illustrative Targets:** All proposed targets below are **illustrative** for planning and tracking purposes rather than actual industry benchmarks.

## 2. Core KPI Definitions (10 KPIs)

### 1. Total Revenue

- **Business Definition:** Total gross monetary value generated from all valid, completed (non-cancelled) sales transactions.
- **Formula:**
  $$\text{Total Revenue} = \sum (\text{Quantity} \times \text{Price}) \quad \text{where } \text{IsCancelled} = \text{False}, \text{Quantity} > 0, \text{Price} > 0$$
- **Business Owner:** Chief Revenue Officer / Head of E-Commerce
- **Measurement Frequency:** Daily, Monthly, Quarterly
- **Proposed Target (Illustrative):** £11,000,000 per year (~£916,667/month)
- **Indicator Type:** Lagging
- **Business Significance:** Primary top-line measure of commercial scale and overall sales performance.

### 2. Total Orders

- **Business Definition:** Total count of unique, completed (non-cancelled) customer invoices.
- **Formula:**
  $$\text{Total Orders} = \text{COUNT\_DISTINCT}(\text{Invoice}) \quad \text{where } \text{IsCancelled} = \text{False}, \text{Quantity} > 0, \text{Price} > 0$$
- **Business Owner:** E-Commerce Operations Manager
- **Measurement Frequency:** Daily, Weekly, Monthly
- **Proposed Target (Illustrative):** 21,000 orders per year (~1,750/month)
- **Indicator Type:** Lagging
- **Business Significance:** Measures transaction volume and operational throughput independent of basket size.

### 3. Average Order Value (AOV)

- **Business Definition:** Average monetary value generated per completed order.
- **Formula:**
  $$\text{AOV} = \frac{\text{Total Revenue}}{\text{Total Orders}}$$
- **Business Owner:** Merchandising & Pricing Lead
- **Measurement Frequency:** Weekly, Monthly
- **Proposed Target (Illustrative):** £550.00 per order
- **Indicator Type:** Leading (for future revenue) / Coincident
- **Business Significance:** Indicates basket size and upsell/cross-sell effectiveness; higher AOV drives revenue growth without increasing acquisition costs.

### 4. Total Quantity Sold

- **Business Definition:** Total number of individual product units sold across all completed transactions.
- **Formula:**
  $$\text{Total Quantity Sold} = \sum \text{Quantity} \quad \text{where } \text{IsCancelled} = \text{False}, \text{Quantity} > 0, \text{Price} > 0$$
- **Business Owner:** Supply Chain & Inventory Manager
- **Measurement Frequency:** Weekly, Monthly
- **Proposed Target (Illustrative):** 6,000,000 units per year
- **Indicator Type:** Lagging
- **Business Significance:** Reflects physical demand volume, warehouse fulfillment load, and wholesale/bulk purchasing activity.

### 5. Average Selling Price (ASP)

- **Business Definition:** Weighted average price per unit sold across all completed transactions.
- **Formula:**
  $$\text{ASP} = \frac{\text{Total Revenue}}{\text{Total Quantity Sold}}$$
- **Business Owner:** Pricing & Category Manager
- **Measurement Frequency:** Monthly
- **Proposed Target (Illustrative):** £2.00 per unit
- **Indicator Type:** Leading
- **Business Significance:** Tracks product-mix shifts and pricing power; a declining ASP may signal heavy discounting or a shift toward lower-value items.

### 6. Total Unique Customers

- **Business Definition:** Count of distinct, identified customers (Customer ID not null) who completed at least one valid purchase.
- **Formula:**
  $$\text{Total Unique Customers} = \text{COUNT\_DISTINCT}(\text{Customer ID}) \quad \text{where } \text{Customer ID} \neq \text{NULL}, \text{IsCancelled} = \text{False}$$
- **Business Owner:** Head of Marketing / CRM Lead
- **Measurement Frequency:** Monthly, Quarterly
- **Proposed Target (Illustrative):** 6,500 unique identified customers across the 2-year window
- **Indicator Type:** Leading
- **Business Significance:** Measures active customer base reach and acquisition/retention footprint.

### 7. Repeat Customer Rate

- **Business Definition:** Percentage of identified customers who placed more than one completed order during the analysis period.
- **Formula:**
  $$\text{Repeat Customer Rate (\%)} = \left( \frac{\text{Customers with } \text{COUNT\_DISTINCT}(\text{Invoice}) > 1}{\text{Total Unique Customers}} \right) \times 100$$
- **Business Owner:** CRM & Retention Manager
- **Measurement Frequency:** Monthly, Quarterly
- **Proposed Target (Illustrative):** 75.00%
- **Indicator Type:** Leading
- **Business Significance:** Strongest indicator of customer loyalty, product-market fit, and predictable recurring revenue.

### 8. Customer Purchase Frequency

- **Business Definition:** Average number of completed orders placed per identified customer.
- **Formula:**
  $$\text{Customer Purchase Frequency} = \frac{\text{Total Orders (Identified Customers)}}{\text{Total Unique Customers}}$$
- **Business Owner:** CRM & Retention Manager
- **Measurement Frequency:** Monthly, Quarterly
- **Proposed Target (Illustrative):** 6.50 orders per customer
- **Indicator Type:** Leading
- **Business Significance:** Quantifies engagement depth and reorder cadence, especially critical for B2B/wholesale buyers.

### 9. Cancellation Rate

- **Business Definition:** Percentage of all unique deduplicated invoices (completed + cancelled) that were cancelled (invoice number starting with 'C').
- **Formula:**
  $$\text{Cancellation Rate (\%)} = \left( \frac{\text{COUNT\_DISTINCT}(\text{Invoice where } \text{IsCancelled} = \text{True})}{\text{COUNT\_DISTINCT}(\text{All Deduplicated Invoices})} \right) \times 100$$
- **Business Owner:** Customer Service & Fulfillment Lead
- **Measurement Frequency:** Weekly, Monthly
- **Proposed Target (Illustrative):** ≤ 10.00%
- **Indicator Type:** Leading (early warning of churn/operational friction)
- **Business Significance:** High cancellation rates erode realized revenue, increase reverse-logistics overhead, and signal fulfillment, stockout, or billing issues.

### 10. Revenue Growth Rate

- **Business Definition:** Percentage change in Total Revenue between two comparable periods (Year 2009-2010 vs. Year 2010-2011).
- **Formula:**
  $$\text{Revenue Growth Rate (\%)} = \left( \frac{\text{Revenue}_{\text{2010-2011}} - \text{Revenue}_{\text{2009-2010}}}{\text{Revenue}_{\text{2009-2010}}} \right) \times 100$$
- **Business Owner:** Chief Executive Officer / Chief Financial Officer
- **Measurement Frequency:** Monthly (MoM), Yearly (YoY)
- **Proposed Target (Illustrative):** +8.00% YoY
- **Indicator Type:** Lagging
- **Business Significance:** Evaluates business momentum and year-over-year expansion.

## 3. Leading vs. Lagging Indicators

### Conceptual Difference

- **Lagging Indicators** measure **historical outcomes**—they confirm what has already happened in a completed period (e.g., _Total Revenue_, _Total Orders_, _Revenue Growth Rate_). Because the UCI Online Retail II dataset is a historical transaction log (without forward-looking funnel, traffic, or survey data), **all 10 KPIs are fundamentally lagging indicators** of past performance.
- **Leading Indicators** measure **inputs or early behavioural signals** that predict future performance before it materializes in top-line revenue. While all 10 KPIs below are lagging in terms of historical measurement, certain behavioural/operational metrics (such as _Cancellation Rate_, _Repeat Customer Rate_, _Customer Purchase Frequency_, and _AOV_) can act as **predictive signals** for _future_ periods.

_Retail Example:_ A rise in **Cancellation Rate** (measured from historical invoices) is a lagging measure of past fulfillment failures, yet it serves as an early-warning signal that predicts future customer churn and lower **Total Revenue** next quarter.

### Classification Summary

| #   | KPI                             | Classification                                | Reasoning                                                                                           |
| --- | ------------------------------- | --------------------------------------------- | --------------------------------------------------------------------------------------------------- |
| 1   | **Total Revenue**               | Lagging                                       | Captures realized monetary output after transactions are completed.                                 |
| 2   | **Total Orders**                | Lagging                                       | Counts completed historical transactions; reflects past demand.                                     |
| 3   | **Average Order Value (AOV)**   | Lagging                                       | Historical ratio of realized revenue to completed orders in the period.                             |
| 4   | **Total Quantity Sold**         | Lagging                                       | Measures historical unit volume already shipped/sold.                                               |
| 5   | **Average Selling Price (ASP)** | Lagging                                       | Historical weighted average price of units already sold.                                            |
| 6   | **Total Unique Customers**      | Lagging                                       | Counts distinct customers who already completed a purchase in the period.                           |
| 7   | **Repeat Customer Rate**        | Lagging (Predictive of future retention)      | Measures historical repeat-buying behaviour; predicts future revenue stability.                     |
| 8   | **Customer Purchase Frequency** | Lagging (Predictive of future reorder volume) | Measures historical order cadence per customer; signals future reorder momentum.                    |
| 9   | **Cancellation Rate**           | Lagging (Early-warning signal)                | Measures historical cancelled invoices; warns of operational friction that can hurt future revenue. |
| 10  | **Revenue Growth Rate**         | Lagging                                       | Backward-looking comparison of realized revenue across two completed periods.                       |

## 4. Dataset Limitations

1. **No Cost, Profit, or Margin Data:** The dataset contains Quantity and Price only; it does not include COGS, shipping costs, or discounts. Therefore, gross margin and net profit cannot be calculated.
2. **No Inventory or Stock-Level Data:** Stockouts and inventory turnover cannot be measured directly.
3. **Missing Customer IDs (22.92% of valid rows):** Nearly a quarter of valid completed rows lack Customer ID, which limits customer-level attribution (e.g., Repeat Customer Rate and Purchase Frequency apply only to identified customers).
4. **UK-Centric & Wholesale Skew:** The business is heavily concentrated in the United Kingdom and includes bulk/wholesale buyers, which inflates AOV (£521.84) relative to typical B2C e-commerce.
