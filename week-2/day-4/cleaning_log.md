# Data Cleaning Log — Titanic Dataset

**Project:** Cynaris Internship — Week 2, Day 4  
**Dataset:** Titanic train.csv  
**Original file:** data/train.csv

## 1. Initial Data Quality Assessment

| Metric         | Initial Result |
| -------------- | -------------: |
| Rows           |            891 |
| Columns        |             12 |
| Missing values |            866 |
| Duplicate rows |              0 |

### Missing-value details

| Column   | Missing Count | Missing Percentage |
| -------- | ------------: | -----------------: |
| Cabin    |           687 |             77.10% |
| Age      |           177 |             19.87% |
| Embarked |             2 |              0.22% |

## 2. Cleaning Operations

| Column / Issue        | Cleaning Method            | Decision                                                  |
| --------------------- | -------------------------- | --------------------------------------------------------- |
| Age                   | Median imputation          | Replaced 177 missing values with 28.0                     |
| Embarked              | Mode imputation            | Replaced 2 missing values with the most frequent category |
| Cabin                 | Column removal             | Removed because 77.10% of its values were missing         |
| Duplicate rows        | Duplicate detection        | No duplicates found; no rows removed                      |
| Name                  | Whitespace standardisation | Removed leading/trailing whitespace from 2 values         |
| Sex, Ticket, Embarked | Whitespace validation      | No further corrections required                           |

## 3. Outlier Analysis

The Interquartile Range (IQR) method was used to identify potential outliers.

| Column | Lower Bound | Upper Bound | Outlier Count |
| ------ | ----------: | ----------: | ------------: |
| Age    |         2.5 |        54.5 |            66 |
| Fare   |     -26.724 |     65.6344 |           116 |

After inspecting extreme values, the identified outliers were retained because they appeared plausible in the context of passenger ages and fares. No capping or removal was performed.

## 4. Before-and-After Comparison

| Metric         | Before Cleaning | After Cleaning |
| -------------- | --------------: | -------------: |
| Rows           |             891 |            891 |
| Columns        |              12 |             11 |
| Missing values |             866 |              0 |
| Duplicate rows |               0 |              0 |

## 5. Final Observations

All missing values in the retained columns were handled.
No duplicate rows were found.
Two whitespace inconsistencies in the Name column were corrected.
Potential outliers were retained after contextual evaluation.
All 891 passenger records were preserved.
The Cabin column was removed due to its high percentage of missing values.

## 6. Deliverable

**Output file:** cleaned_dataset.csv

The original dataset was preserved, and all cleaning operations were performed on a separate DataFrame copy to maintain reproducibility.
