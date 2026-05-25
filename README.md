# 🏠 Regression Diagnostics: Modelling Residential Sale Prices
### *Using the Ames Housing Dataset · Multiple Linear Regression in R*

---


> **Author:** Nikita Mishra · Northeastern University  


---

## 🔍 Overview

This project applies **multiple linear regression** to the Ames Housing dataset — a benchmark dataset of **2,930 residential property sales** in Ames, Iowa — to identify and quantify the key physical attributes that influence residential sale prices.

The analysis follows a rigorous **14-step regression diagnostics workflow** covering exploratory data analysis, missing value imputation, correlation analysis, model construction, regression diagnostics, outlier detection, model correction, and best-subset model selection. All statistical computations, diagnostic testing, and visualizations were implemented in **R**.

### 🎯 Central Research Question
> *Which physical attributes of a residential property best predict its sale price, and how reliably can a linear regression model capture this relationship?*

---

## 🗂️ Repository Structure

```text
📁 project-root/
├── 📄 Mishra_R_Script.R                    # Full 14-step R analysis script
├── 📄 Mishra_Regression_Report.docx        # Written report with tables & figures
└── 📊 AmesHousing.csv                      # Source dataset (2,930 obs × 82 vars)
```

---

## 📊 Dataset

The **Ames Housing Dataset** (De Cock, 2011) contains residential property sales data collected from the Ames, Iowa Assessor's Office between **2006–2010**.

| Attribute | Detail |
|-----------|--------|
| Observations | 2,930 residential transactions |
| Variables | 82 total variables |
| Variable Types | 23 nominal, 23 ordinal, 14 discrete, 20 continuous |
| Target Variable | `SalePrice` (USD) |
| Price Range | $12,789 — $755,000 |
| Mean Sale Price | $180,796 |
| Median Sale Price | $160,000 |

> ⚠️ The sale price distribution is right-skewed due to a small number of luxury properties.

---

## 🔬 Analysis Workflow

| Step | Description |
|------|-------------|
| **1** | Load dataset and confirm structure (`str()`, `dim()`) |
| **2** | Exploratory Data Analysis (EDA) and missing value audit |
| **3** | Mean imputation for numeric variables with missing values |
| **4** | Correlation analysis using Pearson correlation coefficients |
| **5** | Correlation heatmap visualization using `corrplot` |
| **6** | Scatter plot analysis of strong, weak, and moderate relationships |
| **7–8** | Initial multiple linear regression model construction |
| **9** | Regression diagnostic plots and assumption checking |
| **10** | Multicollinearity assessment using Variance Inflation Factor (VIF) |
| **11** | Influential observation detection using Cook’s Distance |
| **12** | Outlier removal and corrected regression model estimation |
| **13** | All-subsets regression using `regsubsets()` |
| **14** | Model comparison using R² and Adjusted R² |

---

## 📌 Key Results

### 📈 Strongest Predictors of Sale Price

| Rank | Variable | Pearson Correlation (r) |
|------|----------|-------------------------|
| 1 | `Overall.Qual` | **0.799** |
| 2 | `Gr.Liv.Area` | 0.707 |
| 3 | `Garage.Cars` | 0.648 |
| 4 | `Garage.Area` | 0.640 |
| 5 | `Total.Bsmt.SF` | 0.632 |
| 6 | `X1st.Flr.SF` | 0.622 |
| 7 | `Year.Built` | 0.558 |
| — | `Enclosed.Porch` *(lowest)* | −0.129 |

---

## 📊 Model Comparison

| Metric | Model 1 *(Full Dataset)* | Model 2 *(Clean Dataset)* | Preferred Best-Subset Model |
|--------|--------------------------|---------------------------|-----------------------------|
| Observations | 2,930 | 2,762 | 2,762 |
| Predictors | 5 | 5 | 6 |
| R² | 0.7884 | 0.8620 | — |
| Adjusted R² | 0.7880 | 0.8618 | Highest |
| Residual Std. Error | $36,780 | $23,930 | Lower |
| Influential Observations Removed | ❌ | ✅ 168 removed | ✅ 168 removed |

---

## 🏆 Preferred Model

### Six-Predictor Best-Subset Regression Model

```text
SalePrice = β₀ + β₁(Gr.Liv.Area) + β₂(Overall.Qual)
          + β₃(Total.Bsmt.SF) + β₄(Garage.Area)
          + β₅(Year.Built) + β₆(Lot.Area)
```

### ✔ Why This Model Was Selected
- Strong explanatory performance with Adjusted R² ≈ 0.862
- All predictors are theoretically meaningful
- Estimated after removing influential observations
- Balanced model complexity and interpretability
- Additional predictors provided only marginal improvements in Adjusted R²

---

## 📌 Interpretation of Key Predictors

| Predictor | Estimated Effect on Sale Price |
|-----------|-------------------------------|
| `Gr.Liv.Area` | +$53.01 per additional sq ft |
| `Overall.Qual` | +$17,130 per quality rating increase |
| `Total.Bsmt.SF` | +$34.08 per additional sq ft |
| `Garage.Area` | +$45.96 per additional sq ft |
| `Year.Built` | +$317.50 per newer construction year |

---

## 📉 Regression Diagnostics

### Diagnostic Findings
- Residual plots indicated heteroscedasticity
- Q-Q plots revealed heavy-tailed residuals
- VIF values below 5 confirmed no severe multicollinearity
- Cook’s Distance identified 168 influential observations

### Statistical Interpretation
- Model 1 explained approximately 79% of variance in sale prices
- Model 2 improved explanatory performance to approximately 86%
- Outlier removal substantially reduced residual error
- Regression assumptions improved after model correction

---

## 🛠️ Technologies & Packages

### Languages & Tools
- **R Programming**
- Multiple Linear Regression
- Regression Diagnostics
- Correlation Analysis
- Best-Subset Selection

### R Packages
- `tidyverse`
- `corrplot`
- `car`
- `leaps`

### Key Functions
- `lm()`
- `vif()`
- `cooks.distance()`
- `corrplot()`
- `regsubsets()`

---

## 🚀 How to Run

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/your-username/ames-regression-analysis.git
cd ames-regression-analysis
```

### 2️⃣ Install Required Packages

```r
install.packages(c("tidyverse", "corrplot", "car", "leaps"))
```

### 3️⃣ Place Dataset in Working Directory

Ensure:
```text
AmesHousing.csv
```

is present in your working directory.

### 4️⃣ Run the Analysis

```r
source("Mishra_R_Script.R")
```

---

## ⚠️ Limitations & Future Improvements

- Heteroscedasticity was observed in residual diagnostics
- Mean imputation may reduce variance in affected variables
- Removing influential observations may reduce generalizability
- Additional effect-size metrics could strengthen interpretation

### Future Enhancements
- Log-transformed regression modeling
- Ridge and Lasso regression
- Robust regression techniques
- Non-linear machine learning approaches
- Multiple imputation methods

---

## 📚 References

- De Cock, D. (2011). *Ames, Iowa: Alternative to the Boston housing data as an end-of-semester regression project*. *Journal of Statistics Education, 19*(3).  
- Fox, J., & Weisberg, S. (2019). *An R Companion to Applied Regression* (3rd ed.). SAGE Publications.  
- Hair, J. F., Black, W. C., Babin, B. J., & Anderson, R. E. (2019). *Multivariate Data Analysis* (8th ed.). Cengage Learning.  
- Kutner, M. H., Nachtsheim, C. J., Neter, J., & Li, W. (2005). *Applied Linear Statistical Models* (5th ed.). McGraw-Hill/Irwin.  
- R Core Team. (2026). *R: A Language and Environment for Statistical Computing*.  
- Wei, T., & Simko, V. (2021). *corrplot: Visualization of a Correlation Matrix*.  

---

## 👩‍💻 Author

**Nikita Mishra**  
Master’s in Data Analytics  
Northeastern University

---

<div align="center">

### ⭐ End-to-End Regression Diagnostics & Predictive Analytics Project

*Made with ❤️ using R and Statistical Modeling*
