# Data Science Practice

**Steven Caballero — Junior Data Analyst, Dublin, Ireland**

A curated selection of coursework practice notebooks from my Higher Diploma in Data Analytics for Business at CCT College Dublin, grouped by topic. This repository is deliberately labelled **practice**: it shows breadth across classification, clustering, dimensionality reduction, text analytics and statistics. My end-to-end portfolio projects live in their own repositories.

## Business problem

Each notebook tackles a small, well-defined analytical question of the kind that recurs in analyst work: predicting an outcome from customer or student attributes, segmenting customers when there are no labels, classifying text, and testing whether an observed difference is real or noise. The recurring lesson across topics is evaluation discipline — accuracy alone misleads on imbalanced data, cluster counts need a criterion, and a p-value needs its assumptions checked first.

## Contents

### Classification
| Notebook | Data | Method |
|---|---|---|
| [`student-performance.ipynb`](notebooks/classification/student-performance.ipynb) | 100 students: study hours, sleep, caffeine, stress, exam score | Group tests, chi-square, linear regression |
| [`smote-imbalanced-data.ipynb`](notebooks/classification/smote-imbalanced-data.ipynb) | Bank marketing (4,521 rows) | SMOTE oversampling vs Near-Miss undersampling |
| [`random-forest-gridsearch-credit-default.ipynb`](notebooks/classification/random-forest-gridsearch-credit-default.ipynb) | Credit-card default (30,000 rows) | Random Forest, GridSearchCV, model comparison |

### Clustering and PCA
| Notebook | Data | Method |
|---|---|---|
| [`kmeans-clustering.ipynb`](notebooks/clustering-pca/kmeans-clustering.ipynb) | Iris; Mall Customers | K-Means, elbow method, silhouette score |
| [`optics-dbscan-clustering.ipynb`](notebooks/clustering-pca/optics-dbscan-clustering.ipynb) | Mall Customers | OPTICS with DBSCAN epsilon cuts |
| [`pca-wine-classification.ipynb`](notebooks/clustering-pca/pca-wine-classification.ipynb) | Wine (178 rows) | PCA to 4 components, classifier comparison |

### Text
| Notebook | Data | Method |
|---|---|---|
| [`sentiment-analysis.ipynb`](notebooks/text/sentiment-analysis.ipynb) | 49,581 film reviews after de-duplication | Bag of Words vs TF-IDF + logistic regression |
| [`text-cleaning-nlp.ipynb`](notebooks/text/text-cleaning-nlp.ipynb) | Worked examples | Cleaning, tokenising, stemming, POS tagging, BoW/TF-IDF |

### Statistics
| Notebook | Data | Method |
|---|---|---|
| [`anova-insurance-regions.ipynb`](notebooks/statistics/anova-insurance-regions.ipynb) | Insurance charges, 3 regions | Shapiro–Wilk, Levene, one-way ANOVA |
| [`hypothesis-testing.ipynb`](notebooks/statistics/hypothesis-testing.ipynb) | Worked examples | Z-test and t-test |
| [`chi-square-test.ipynb`](notebooks/statistics/chi-square-test.ipynb) | Age group vs streaming platform | Chi-square test of independence |

Example analytical SQL versions of core aggregations (student score summaries, regional insurance charges, customer segmentation bands) are in [`sql/analysis_queries.sql`](sql/analysis_queries.sql). Data sources and which files are included are documented in [`data/README.md`](data/README.md); large datasets are omitted.

## Key findings

Results below are taken directly from the executed notebook outputs.

**Classification**
- **Student performance:** stressed (n = 32) and non-stressed (n = 68) students' exam scores differ significantly (Mann–Whitney U p = 0.0019, chosen after Shapiro–Wilk rejected normality in both groups). A linear regression on study hours, sleep and caffeine reached R² = 0.60 (MSE 31.5) on the test split; hours studied is the strongest predictor (correlation 0.71 with exam score), while stress (−0.28) and caffeine (−0.26) correlate negatively.
- **Imbalanced data:** on bank-marketing data (498 positives vs 3,813 negatives after cleaning), a plain model scored 89.1% accuracy but only **22.4% recall** on the minority class. SMOTE raised recall to **77.6%** (accuracy 79.0%); Near-Miss undersampling reached 92.8% recall at 51.7% accuracy. Accuracy alone would have hidden the problem completely.
- **Credit default:** a default Random Forest scored 82.0% accuracy but only 0.37 recall on defaulters. GridSearchCV (best CV accuracy 0.819) and a final tuned model reached 83% test accuracy, with defaulter recall still low at 0.36 — the same imbalance lesson. In a head-to-head, Decision Tree (0.826) and Random Forest (0.827) accuracy were near-identical and both beat kNN (0.761).

**Clustering and PCA**
- **K-Means:** on Iris, silhouette score favours k = 2 (0.681) over the "true" k = 3 (0.551) — a reminder that internal metrics measure separation, not ground truth. On Mall Customers, k = 4 gave the best silhouette (0.434) among k = 2–9.
- **OPTICS/DBSCAN:** density-based clustering of scaled Mall Customer age/income/spending, comparing OPTICS automatic extraction against DBSCAN cuts at epsilon 0.5 and 2.0. This notebook is visual; no numeric cluster-quality metric was computed.
- **PCA wine:** reducing wine chemistry to 4 principal components, cross-validated accuracy was 0.879 for logistic regression and LDA, 0.807 for a decision tree and only 0.407 for SVM; the selected model scored 0.943 on the held-out split (35 samples, so treat as indicative).

**Text**
- **Sentiment:** logistic regression on 49,581 reviews scored **88% accuracy with Bag of Words and 89% with TF-IDF** (14,875 test reviews, balanced classes), a small but consistent gain from weighting word importance.
- **Text cleaning:** worked examples of whitespace/punctuation/HTML cleaning, tokenisation, stop-word removal, stemming, part-of-speech tagging and BoW/TF-IDF encoding.

**Statistics**
- **ANOVA:** insurance charges do not differ significantly across East, Southwest and Northwest regions (F = 1.33, p = 0.267), after checking normality per region (Shapiro–Wilk p = 0.45 / 0.10 / 0.11) and equal variances (Levene p = 0.406).
- **Hypothesis testing:** screw-length claim not rejected (z = −1.37, p = 0.171); diet calorie claim rejected (t = 2.08, p = 0.022).
- **Chi-square:** no significant relationship between age group and favourite streaming platform (χ² = 2.637, df = 4, p = 0.620).

## So what?

For analyst work, three habits transfer directly: (1) on imbalanced outcomes — churn, default, fraud, conversion — optimise and report recall/precision for the minority class, not headline accuracy; (2) check test assumptions (normality, equal variance) before quoting a p-value, and use the non-parametric alternative when they fail; (3) choose cluster counts and text representations with a stated criterion (silhouette, held-out accuracy), not by eye.

## Limitations

- These are coursework exercises on teaching datasets (Iris, Wine, Mall Customers, bank marketing, film reviews), not production analyses; sample sizes are sometimes tiny (100 students, 35 wine test rows).
- Some notebooks' written conclusions are imperfect — for example, the student-performance notebook's chi-square section (p = 1.0) is worded inconsistently with its own result, and the credit-default notebook's final model uses max_depth = 10 although GridSearchCV selected 4. Findings above follow the executed outputs, not those sentences.
- The OPTICS and text-cleaning notebooks are demonstrations without quantitative evaluation.
- Large datasets (credit-card default, bank marketing, film reviews) are not included, so those notebooks need the data placed in `data/` to re-run; see `data/README.md`.
- Notebooks were cleaned for presentation: personal paths, environment-setup and drive-mount cells removed, outputs kept as executed.

## How to run

```bash
pip install -r requirements.txt
jupyter notebook notebooks/classification/student-performance.ipynb
```

Small datasets are in `data/` and notebooks reference them by relative path.

## Tools and skills demonstrated

Python · pandas · NumPy · scikit-learn · imbalanced-learn (SMOTE) · SciPy · statsmodels · NLTK · matplotlib · seaborn · SQL · classification · clustering · PCA · text classification · hypothesis testing · ANOVA · model evaluation

## About this project

Coursework practice from my Higher Diploma in Data Analytics for Business at CCT College Dublin, curated and cleaned as a portfolio repository. It is a selection (11 notebooks), not a dump of all coursework.
