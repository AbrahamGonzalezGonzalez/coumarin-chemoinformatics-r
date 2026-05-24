# =========================================
# Coumarin Chemoinformatics Project
# Data Visualization
# =========================================

# Load libraries
library(tidyverse)

# Import dataset
coumarins <- read_csv("data/coumarins.csv")

# =========================================
# Histogram of LogP
# =========================================

ggplot(coumarins, aes(x = logP)) +
  geom_histogram(
    bins = 5,
    fill = "steelblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of LogP Values",
    x = "LogP",
    y = "Frequency"
  ) +
  theme_minimal()

# =========================================
# Scatter plot:
# Molecular Weight vs Activity
# =========================================

ggplot(coumarins,
       aes(x = molecular_weight,
           y = activity_ic50)) +
  geom_point(
    size = 4,
    color = "darkred"
  ) +
  labs(
    title = "Molecular Weight vs IC50",
    x = "Molecular Weight",
    y = "IC50 Activity"
  ) +
  theme_minimal()

# =========================================
# Scatter plot with regression line
# =========================================

ggplot(coumarins,
       aes(x = molecular_weight,
           y = activity_ic50)) +
  
  geom_point(
    size = 4,
    color = "darkred"
  ) +
  
  geom_smooth(
    method = "lm",
    se = TRUE,
    color = "blue"
  ) +
  
  labs(
    title = "Molecular Weight vs IC50",
    x = "Molecular Weight",
    y = "IC50 Activity"
  ) +
  
  theme_minimal()

# =========================================
# Correlation analysis
# =========================================

correlation <- cor(
  coumarins$molecular_weight,
  coumarins$activity_ic50
)

print(correlation)
