-- Data Science Practice
-- Example analytical SQL equivalents of core aggregations in the notebooks.
-- Assumes the small CSVs in ../data are loaded as tables named
-- student_performance, insurance_data and mall_customers.

-- 1. Exam score by stress group (student-performance notebook)
SELECT "Stress" AS stress,
       COUNT(*) AS students,
       ROUND(AVG("Exam_Score"), 1) AS avg_exam_score,
       ROUND(AVG("Hours_Studied"), 1) AS avg_hours_studied,
       ROUND(AVG("Hours_Sleep"), 1) AS avg_hours_sleep
FROM student_performance
GROUP BY "Stress"
ORDER BY stress;

-- 2. Study-hours band vs exam score
SELECT CASE
           WHEN "Hours_Studied" < 15 THEN '<15h'
           WHEN "Hours_Studied" < 20 THEN '15-20h'
           WHEN "Hours_Studied" < 25 THEN '20-25h'
           ELSE '25h+'
       END AS study_band,
       COUNT(*) AS students,
       ROUND(AVG("Exam_Score"), 1) AS avg_exam_score
FROM student_performance
GROUP BY study_band
ORDER BY study_band;

-- 3. Insurance charges by region (ANOVA notebook group means)
SELECT region,
       COUNT(*) AS policyholders,
       ROUND(AVG(charges)) AS avg_charges,
       ROUND(MIN(charges)) AS min_charges,
       ROUND(MAX(charges)) AS max_charges
FROM insurance_data
GROUP BY region
ORDER BY avg_charges DESC;

-- 4. Mall customer segmentation bands (clustering notebooks, rule-based view)
SELECT CASE
           WHEN "Annual Income (k$)" >= 70 AND "Spending Score (1-100)" >= 60 THEN 'high income, high spend'
           WHEN "Annual Income (k$)" >= 70 THEN 'high income, low spend'
           WHEN "Spending Score (1-100)" >= 60 THEN 'low income, high spend'
           ELSE 'low income, low spend'
       END AS segment,
       COUNT(*) AS customers,
       ROUND(AVG("Age"), 1) AS avg_age
FROM mall_customers
GROUP BY segment
ORDER BY customers DESC;
