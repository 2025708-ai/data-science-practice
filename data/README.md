# Data

Small teaching datasets are included so those notebooks re-run as-is. Large files are omitted and must be placed in this folder to re-run the corresponding notebook.

## Included
| File | Used by | Notes |
|---|---|---|
| `student_performance_dataset.csv` | student-performance | 100 rows: Hours_Studied, Hours_Sleep, Caffeine_Intake, Stress, Exam_Score |
| `Iris.csv` | kmeans-clustering | Classic Iris measurements with species label |
| `MallCustomers.csv` | kmeans-clustering | CustomerID, Age, Annual Income (k$), Spending Score (1-100), Gender |
| `Mall_Customers.csv` | optics-dbscan-clustering | Same Mall Customers data under the filename that notebook expects |
| `wine.csv` | pca-wine-classification | Wine chemistry, no header row; the notebook supplies column names |
| `insurance_data.csv` | anova-insurance-regions | age, bmi, charges, gender, region |
| `age_group_streaming.csv` | chi-square-test | Person, Age Group, Favorite Platform |

## Omitted (large)
| Expected file | Used by | Source described in notebook |
|---|---|---|
| `bank.csv` | smote-imbalanced-data | UCI Bank Marketing dataset (semicolon-separated) |
| `credit-card-default.csv` | random-forest-gridsearch-credit-default | Credit-card default dataset, 30,000 rows |
| `reviews.csv` | sentiment-analysis | Film reviews with Text and Sentiment columns (~50k rows) |

The hypothesis-testing and text-cleaning notebooks use worked examples and need no data file.

These are public teaching datasets; no personal data is included.
