### Week 3 – Day 2: DAX Basics

**Objective**
To understand and implement DAX expressions in Power BI using calculated columns and measures for dynamic business reporting.

**Dataset**

Table: orders
Important columns: Order Date, Sales, Profit, Category, Region, Order ID

## 1. Technology Sales Using CALCULATE()

**Expression type:** Measure

```dax
Technology Sales = CALCULATE([Total Sales],orders[Category] = "Technology")
```

**Explanation:**

CALCULATE() evaluates an expression in a modified filter context.
[Total Sales] is the existing measure that calculates total sales.
orders[Category] = "Technology" applies a filter to include only Technology category records.
Other report filters, such as Region, can still affect the result.

**Purpose:** Calculates Technology category sales while allowing other report filters to interact with the measure.

## 2. Year-to-Date Sales Using DATESYTD()

**Expression type:** Measure

```dax
YTD Sales = CALCULATE([Total Sales],DATESYTD(orders[Order Date]))
```

**Explanation:**

DATESYTD() returns dates from the beginning of the year up to the current date in the filter context.
CALCULATE() evaluates [Total Sales] using the date range returned by DATESYTD().
The result is cumulative sales from the start of the year.

**Purpose:** Tracks sales performance throughout the year and supports year-to-date reporting.

## 3. Running Total Sales

**Expression type:** Measure

```dax
Running Total Sales = CALCULATE([Total Sales],
    FILTER(
        ALL(orders[Order Date]),
        orders[Order Date] <= MAX(orders[Order Date])
    )
)
```

**Explanation:**

ALL() removes the existing filter from the Order Date column.
MAX() identifies the latest date in the current filter context.
FILTER() selects dates less than or equal to that date.
CALCULATE() evaluates total sales over the selected date range.

**Purpose:** Calculates cumulative sales up to each date and can be displayed in a line chart.

## 4. Running Total Using EARLIER()

**Expression type:** Calculated Column

```dax
Running Total Column = CALCULATE(SUM(orders[Sales]),
    FILTER(
        orders,
        orders[Order Date] <= EARLIER(orders[Order Date])
    )
)
```

**Explanation:**

FILTER() iterates through the rows of the orders table.
EARLIER() retrieves the Order Date from the outer row context.
The condition selects records whose Order Date is less than or equal to the current row's date.
CALCULATE() evaluates the sum of Sales for the selected records.

**Purpose:** Creates a running total for each row based on its Order Date.

**Note:** EARLIER() is generally used with nested row contexts in calculated columns. It is not a replacement for a dynamic running total measure. The expression above demonstrates its use in a calculated column.

Rows with the same Order Date can have the same running total.

## 5. Profit Margin Percentage

**Expression type:** Calculated Column

```dax
Profit Margin % Column = DIVIDE(orders[Profit],orders[Sales],0)
```

**Explanation:**

DIVIDE() divides Profit by Sales.
orders[Profit] represents the profit for the current row.
orders[Sales] represents the sales value for the current row.
0 is the alternate result when the denominator is zero.

**Purpose:** Calculates the profit margin percentage for each transaction.

**Formatting:** The calculated column is formatted as Percentage with two decimal places.

## DAX Concepts

### Measure vs Calculated Column

| Measure                                             | Calculated Column                                             |
| --------------------------------------------------- | ------------------------------------------------------------- |
| Evaluated when a visual or query requests a result. | Calculated for each row during data refresh or recalculation. |
| Responds dynamically to filter context.             | Stores a value for each row in the model.                     |
| Results are not stored as individual row values.    | Values are stored in the data model.                          |
| Commonly used for aggregations and KPIs.            | Commonly used for row-level calculations and categorization.  |

**Measure example:**

```dax
Total Sales = SUM(orders[Sales])
```

**Calculated column example:**

```dax
Profit Margin % Column = DIVIDE(orders[Profit], orders[Sales], 0)
```

### Row Context

Row context refers to the current row being evaluated in a calculated column or during row iteration.

For example:

```dax
Profit Margin % Column = DIVIDE(orders[Profit], orders[Sales], 0)
```

The expression uses the Profit and Sales values from the current row.

### Filter Context

Filter context refers to the set of filters applied to a calculation by slicers, visual fields, page filters, report filters, or DAX expressions.

For example:

```dax
Technology Sales =CALCULATE([Total Sales],orders[Category] = "Technology")
```

The calculation is evaluated with the Technology category filter applied.

### Context Transition

Context transition occurs when CALCULATE() or CALCULATETABLE() converts an existing row context into an equivalent filter context.

For example, when CALCULATE() is evaluated inside a calculated column, the current row context can be converted into filter context.

This allows an expression to perform calculations using the current row's values as filters.

## Conclusion

In this practical, I implemented DAX expressions using CALCULATE(), DATESYTD(), FILTER(), ALL(), MAX(), EARLIER(), and DIVIDE().

I also explored the differences between measures and calculated columns, along with row context, filter context, and context transition.

These concepts are important for building dynamic reports and performing business calculations in Power BI.
