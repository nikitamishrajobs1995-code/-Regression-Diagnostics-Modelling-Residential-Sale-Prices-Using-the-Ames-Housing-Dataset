################################################################################
# Student Name: Nikita Mishra
# Date: 18-04-2026
# Course:Intermidiate Analytics
# Section: 31
# ALY6015 - Module 1: Regression Diagnostics Assignment
################################################################################



################################################################################
#Load Required Libraries
################################################################################

required_packages <- c("tidyverse", "corrplot", "car", "leaps")

install_if_missing <- function(pkg) {
  if (!require(pkg, character.only = TRUE)) {
    install.packages(pkg, dependencies = TRUE)
  }
  library(pkg, character.only = TRUE)
}

lapply(required_packages, install_if_missing)


#-------------------------------------------------------------------------------
# STEP 1: Load the Ames Housing Dataset
#-------------------------------------------------------------------------------

Ames <- read.csv("AmesHousing.csv", header = TRUE, stringsAsFactors = FALSE)
cat("Dataset loaded successfully.\n")

cat("Dimensions:", nrow(Ames), "rows x", ncol(Ames), "columns\n")


#Explanation:
#Load Dataset: Reads the Ames Housing dataset into R and checks its size and structure.


#-------------------------------------------------------------------------------
# STEP 2: Exploratory Data Analysis (EDA)
#-------------------------------------------------------------------------------


# Overview
str(Ames)
summary(Ames)
dim(Ames)

# Check for missing values
missing_summary <- colSums(is.na(Ames))
cat("\nVariables with missing values:\n")
print(missing_summary[missing_summary > 0])

# Descriptive statistics for key numeric variables
numeric_vars <- Ames[, sapply(Ames, is.numeric)]
cat("\nDescriptive Statistics:\n")
summary(numeric_vars[, c("SalePrice", "Gr.Liv.Area", "Overall.Qual", 
                         "Total.Bsmt.SF", "Garage.Area", "Year.Built")])

# Distribution of SalePrice
hist(Ames$SalePrice, 
     main = "Distribution of Sale Price",
     xlab = "Sale Price (USD)",
     col = "steelblue",
     border = "white",
     breaks = 50)

cat("\nEDA INTERPRETATION:\n")
cat("SalePrice distribution is slightly skewed.\n")
cat("Some variables have missing values.\n")


#Explanation:
#EDA (Exploratory Data Analysis)
#Examines data structure, summary statistics, missing values, and distribution of key variables.


#-------------------------------------------------------------------------------
# STEP 3: Impute Missing Values with Mean
#-------------------------------------------------------------------------------

# Fix column names (R replaces spaces with dots)
# Impute numeric missing values with column mean

for (col in names(Ames)) {
  if (is.numeric(Ames[[col]])) {
    Ames[[col]][is.na(Ames[[col]])] <- mean(Ames[[col]], na.rm = TRUE)
  }
}

cat("\nMissing values replaced using mean imputation.\n")


#Explanation:
#Missing Value Imputation: Replaces missing numeric values with their respective column means.


#-------------------------------------------------------------------------------
# STEP 4: Correlation Matrix
#-------------------------------------------------------------------------------

# Select numeric columns only
numeric_data <- Ames[, sapply(Ames, is.numeric)]

# Remove Order and PID (non-meaningful IDs)
numeric_data <- numeric_data[, !names(numeric_data) %in% c("Order", "PID")]

# Compute correlation matrix
cor_matrix <- cor(numeric_data, use = "complete.obs")

# Correlation with SalePrice specifically
sale_corr <- sort(cor_matrix[, "SalePrice"], decreasing = TRUE)
cat("\nTop 10 correlations with SalePrice:\n")
print(head(sale_corr, 11))

cat("\nCorrelation shows how strongly variables relate to SalePrice.\n")
print(tail(sale_corr, 5))


#Explanation:
#Correlation Matrix: Calculates correlations between numeric variables to identify relationships with SalePrice.


#-------------------------------------------------------------------------------
# STEP 5: Plot the Correlation Matrix
#-------------------------------------------------------------------------------

# Select top 15 variables by correlation with SalePrice for clarity

top_vars <- names(head(sale_corr[-1], 10))
cor_subset <- cor_matrix[top_vars, top_vars]

# Adjust plot settings inside R

corrplot(cor_subset,
         method = "color",
         type = "upper",
         order = "hclust",
         addCoef.col = "black",
         tl.col = "black",
         tl.cex = 0.6,
         tl.srt = 45,
         number.cex = 0.5,
         mar = c(2, 2, 3, 2),
         title = "Correlation Matrix - Top Variables vs SalePrice")

cat("\nBlue = positive correlation, Red = negative.\n")


#Explanation:
#Correlation Plot: Visualizes correlations among top variables to easily interpret relationships.


#-------------------------------------------------------------------------------
# STEP 6: Scatter Plots
#-------------------------------------------------------------------------------


# --- Highest correlation: Overall.Qual (r = 0.799) ---
plot(Ames$Overall.Qual, Ames$SalePrice,
     main = "Overall Quality vs Sale Price (r = 0.799)",
     xlab = "Overall Quality",
     ylab = "Sale Price (USD)",
     col = "steelblue",
     pch = 16,
     cex = 0.6)
abline(lm(SalePrice ~ Overall.Qual, data = Ames), col = "red", lwd = 2)

# --- Lowest correlation: Enclosed.Porch (r = -0.129) ---
plot(Ames$Enclosed.Porch, Ames$SalePrice,
     main = "Enclosed Porch vs Sale Price (r = -0.129)",
     xlab = "Enclosed Porch (sq ft)",
     ylab = "Sale Price (USD)",
     col = "tomato",
     pch = 16,
     cex = 0.6)
abline(lm(SalePrice ~ Enclosed.Porch, data = Ames), col = "darkred", lwd = 2)

# --- Closest to 0.5: TotRms.AbvGrd (r = 0.496) ---
plot(Ames$TotRms.AbvGrd, Ames$SalePrice,
     main = "Total Rooms Above Grade vs Sale Price (r = 0.496)",
     xlab = "Total Rooms Above Grade",
     ylab = "Sale Price (USD)",
     col = "darkgreen",
     pch = 16,
     cex = 0.6)
abline(lm(SalePrice ~ TotRms.AbvGrd, data = Ames), col = "black", lwd = 2)

cat("\nOverall.Qual → strong relationship\n")
cat("Enclosed.Porch → weak relationship\n")
cat("TotRms.AbvGrd → moderate relationship\n")


#Explanation:
#Scatter Plots: Shows relationships between SalePrice and selected variables (strong, weak, moderate).


#-------------------------------------------------------------------------------
# STEP 7: Fit Initial Regression Model (3+ continuous variables)
#-------------------------------------------------------------------------------

# Selected variables: Gr.Liv.Area, Overall.Qual, Total.Bsmt.SF, Garage.Area, Year.Built

model1 <- lm(SalePrice ~ Gr.Liv.Area + Overall.Qual + Total.Bsmt.SF + 
               Garage.Area + Year.Built, data = Ames)

cat("\n=== Model 1 Summary ===\n")
summary(model1)


#Explanation:
#Initial Regression Model: Builds a linear regression model using key predictors to estimate SalePrice.


#-------------------------------------------------------------------------------
# STEP 8: Model Equation and Coefficient Interpretation
#-------------------------------------------------------------------------------

cat("\nModel Coefficients:\n")
coef(model1)

cat("SalePrice = -736128 + 51.45*Gr.Liv.Area + 21087*Overall.Qual + 30.66*Total.Bsmt.SF + 48.35*Garage.Area + 332.84*Year.Built\n")
# Equation:
# SalePrice = b0 + b1*Gr.Liv.Area + b2*Overall.Qual + b3*Total.Bsmt.SF 
#           + b4*Garage.Area + b5*Year.Built


#Explanation:
#Model Equation & Coefficients: Displays regression equation and explains how predictors impact SalePrice.


#-------------------------------------------------------------------------------
# STEP 9: Plot the Regression Model (Diagnostic Plots)
#-------------------------------------------------------------------------------

par(mfrow = c(2, 2))
plot(model1, main = "Model 1 Diagnostic Plots")
par(mfrow = c(1, 1))


#Explanation:
#Diagnostic Plots: Evaluates model assumptions like linearity, normality, and homoscedasticity.


#-------------------------------------------------------------------------------
# STEP 10: Check for Multicollinearity (VIF)
#-------------------------------------------------------------------------------

vif_values = vif(model1)
print(vif_values)


#Explanation:
#Multicollinearity (VIF): Checks if predictor variables are highly correlated with each other.


#-------------------------------------------------------------------------------
# STEP 11: Check for Outliers
#-------------------------------------------------------------------------------

# Calculate Cook's Distance
cooks_d <- cooks.distance(model1)

# Plot Cook's Distance
plot(cooks_d,
     type = "h",
     main = "Cook's Distance - Outlier Detection",
     ylab = "Cook's Distance",
     xlab = "Observation Index",
     col = "steelblue")
abline(h = 4/nrow(Ames), col = "red", lty = 2)

# Identify influential observations
influential <- which(cooks_d > 4/nrow(Ames))
cat("\nNumber of influential observations:", length(influential), "\n")
cat("Observation indices:", head(influential, 20), "\n")

# Standardized residuals
std_resid <- rstandard(model1)
outliers_std <- which(abs(std_resid) > 3)
cat("\nObservations with |std residuals| > 3:", length(outliers_std), "\n")

# Remove influential observations
Ames_clean <- Ames[-influential, ]
cat("\nObservations after removing outliers:", nrow(Ames_clean), "\n")


#Explanation:
#Outlier Detection: Identifies influential observations using Cook’s Distance and standardized residuals.


#-------------------------------------------------------------------------------
# STEP 12: Correct Issues - Remove Outliers and Refit
#-------------------------------------------------------------------------------

model2 <- lm(SalePrice ~ Gr.Liv.Area + Overall.Qual +
               Total.Bsmt.SF + Garage.Area + Year.Built,
             data = Ames_clean)

summary(model2)


#Explanation:
#Refit Model: Removes outliers and rebuilds the regression model for improved accuracy.


#-------------------------------------------------------------------------------
# STEP 13: All Subsets Regression - Best Model
#-------------------------------------------------------------------------------

# Run all subsets on clean data with candidate variables

best_subsets <- regsubsets(SalePrice ~ Gr.Liv.Area + Overall.Qual + Total.Bsmt.SF + 
                             Garage.Area + Year.Built + Full.Bath + TotRms.AbvGrd + 
                             Garage.Cars + X1st.Flr.SF + Lot.Area,
                           data = Ames_clean,
                           nbest = 1,
                           nvmax = 10)

# Print summary of best subsets
summary(best_subsets)


# Store summary for plotting
best_summary <- summary(best_subsets)



# Plot Adjusted R-Squared vs Number of Predictors
plot(best_summary$adjr2, 
     type = "b", 
     xlab = "Number of Predictors", 
     ylab = "Adjusted R-Squared",
     main = "Adjusted R-Squared vs Number of Predictors",
     pch = 19, 
     col = "steelblue")

abline(v = 6, col = "red", lty = 2)

#Explanation:
#Best Subset Selection: Finds the best combination of predictors using all possible subsets regression.


#-------------------------------------------------------------------------------
# STEP 14: Compare model performance
#-------------------------------------------------------------------------------
  
cat("Model 1 R2:", summary(model1)$r.squared, "\n")
cat("Model 2 R2:", summary(model2)$r.squared, "\n")

cat("Model 1 Adj R2:", summary(model1)$adj.r.squared, "\n")
cat("Model 2 Adj R2:", summary(model2)$adj.r.squared, "\n")


cat("\nModel 2 is better if Adjusted R² is higher.\n")


#Explanation:
#Model Comparison: Compares Model 1 and Model 2 using R² and Adjusted R² to select the better model.

