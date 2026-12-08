# Startup Profitability & Spending Analysis

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black)
![Scikit-learn](https://img.shields.io/badge/Scikit--learn-F7931E)
![Status](https://img.shields.io/badge/Project-Completed-success)
**Project Report:** [Download Detailed Analysis Report](PRDA01_Startup_Profit_Analysis_Report.docx)
## Project Overview

This end-to-end data analytics project analyzes the financial performance of 50 startups across California, Florida and New York.

The objective is to understand how R&D, administration and marketing expenditure relate to profitability, predict startup profits and provide actionable business recommendations.

## Power BI Dashboard

![Startup Profitability Dashboard](Dashboard%20SC.png)

The interactive dashboard provides financial KPIs, regional performance, expenditure distribution, spending efficiency, correlation analysis and profit predictions.

## Business Objectives

- Identify the key factors associated with startup profitability.
- Analyze expenditure patterns and spending efficiency.
- Compare financial performance across states.
- Identify underperforming startups.
- Predict profits using Multiple Linear Regression.
- Support data-driven budget allocation decisions.

## Tools & Technologies

| Tool | Application |
|------|-------------|
| Python | Data cleaning and analysis |
| Pandas & NumPy | Data manipulation |
| MySQL | Database management and SQL analysis |
| SQLAlchemy | Database connectivity |
| Matplotlib & Seaborn | Data visualization |
| Scikit-learn | Regression modelling |
| Statsmodels | Statistical analysis |
| Power BI & DAX | Interactive dashboard and KPIs |
| Jupyter Notebook | Project development |

## Dataset

The dataset contains 50 startups and five original features:

- R&D Spend
- Administration
- Marketing Spend
- State
- Profit

The dataset was sourced from CSV, cleaned using Python and imported into MySQL for business analysis.

## Project Workflow

1. Data collection and validation
2. Data cleaning and feature engineering
3. MySQL database integration
4. SQL business analysis
5. Exploratory data analysis
6. Multiple Linear Regression
7. Statistical significance analysis
8. Cross-validation and model evaluation
9. Residual and outlier analysis
10. Profit prediction
11. Power BI dashboard development
12. Business recommendations

## Key Financial KPIs

| KPI | Result |
|-----|-------:|
| Total Startups | 50 |
| Total Profit | 5.60M |
| Total Expenditure | 20.30M |
| Average Profit | 112.01K |
| Profit-to-Spend Ratio | 27.58% |
| Highest Profit | 192.26K |

## Exploratory Data Analysis

### Correlation Heatmap

![Correlation Heatmap](correlation_heatmap.png)

| Spending Category | Correlation with Profit |
|-------------------|------------------------:|
| R&D | 0.973 |
| Marketing | 0.748 |
| Administration | 0.201 |

R&D spending demonstrated the strongest positive relationship with profitability.

Marketing accounted for approximately 52% of total recorded expenditure.

Florida recorded the highest average profit among the sampled startups.

### R&D Spending vs Profit

![R&D vs Profit](rd_vs_profit.png)

## Multiple Linear Regression

A Multiple Linear Regression model was developed using R&D, administration and marketing expenditure as independent variables and profit as the dependent variable.

An 80:20 train-test split and five-fold cross-validation were used for model evaluation.

### Model Performance

| Evaluation Metric | Result |
|-------------------|-------:|
| Test R-squared | 0.9001 |
| Full Dataset R-squared | 0.951 |
| Adjusted R-squared | 0.948 |

Detailed MAE, RMSE and cross-validation results are available in [model_metrics.csv](model_metrics.csv).

### Regression Coefficients

| Feature | Coefficient | P-value |
|---------|------------:|--------:|
| R&D Spend | 0.8057 | < 0.001 |
| Administration | -0.0268 | 0.602 |
| Marketing Spend | 0.0272 | 0.105 |

R&D was the only spending variable that was statistically significant at the 5% significance level.

### Actual vs Predicted Profit

![Actual vs Predicted Profit](actual_vs_predicted.png)

### Residual Analysis

![Residual Analysis](residual_analysis.png)

The residual analysis identified an underperforming startup in California:

- Actual Profit: 14,681.40
- Predicted Profit: 48,215.13
- Residual: -33,533.73

The observation was retained for business investigation rather than automatically removed.

## Profit Prediction

| Input Feature | Scenario 1 | Scenario 2 |
|---------------|-----------:|-----------:|
| R&D Spend | 21,892.92 | 23,940.93 |
| Administration | 81,910.77 | 96,489.63 |
| Marketing Spend | 164,270.70 | 137,001.10 |
| Predicted Profit | 70,037.90 | 70,554.57 |

Scenario 2 provides a slightly higher estimated profit with lower recorded expenditure. However, the difference is small relative to the model's prediction error.

## Business Recommendations

- Evaluate R&D investments based on measurable business outcomes.
- Monitor marketing campaign effectiveness.
- Optimize administrative expenses without compromising operations.
- Investigate startups performing below model expectations.
- Evaluate regional spending efficiency alongside profitability.
- Use regression-based predictions to support budget planning.

## Project Files

- [Python Notebook](Profit%20analysis.ipynb)
- [Cleaned Dataset](cleaned_startups.csv)
- [Correlation Results](correlation_results.csv)
- [Model Performance](model_metrics.csv)
- [Profit Predictions](profit_predictions.csv)
- [Regression Coefficients](regression_coefficients.csv)
- [Statistical Regression Summary](regression_summary.txt)

The repository also contains the Power BI report, SQL queries, visualization images and project presentation.

## Project Limitations

- The dataset contains only 50 startup observations.
- Revenue, company size and industry information are unavailable.
- Historical time-series data is unavailable.
- Correlation does not establish causation.
- Residual diagnostics indicate potential model limitations.
- Predicted profits should be treated as estimates rather than guaranteed outcomes.

## Conclusion

This project demonstrates the complete data analytics lifecycle by combining database management, statistical analysis, predictive modelling and interactive business intelligence.

The findings highlight the importance of spending efficiency and data-driven decision-making in improving business performance.

## Author

Jagajit Das

Data Analytics | Business Analytics | SQL | Python | Power BI
