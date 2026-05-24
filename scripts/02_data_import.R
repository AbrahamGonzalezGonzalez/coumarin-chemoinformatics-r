# =========================================
# Coumarin Chemoinformatics Project
# Data Import and Exploration
# =========================================

# Load libraries
library(tidyverse)
library(skimr)
library(janitor)

# Import dataset
coumarins <- read_csv("data/coumarins.csv")

# View dataset
print(coumarins)

# Show structure
glimpse(coumarins)

# Clean column names
coumarins <- clean_names(coumarins)

# Statistical summary
skim(coumarins)
