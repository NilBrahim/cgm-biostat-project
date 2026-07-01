## Overview\
This project analyzes continuous glucose monitoring (CGM) data to quantify postprandial glucose responses using biostatistical methods. The goal is to derive clinically meaningful glucose excursion endpoints from high-frequency time-series data and investigate nutritional and physiological determinants of glycemic response.\
\
## Research Question\
What nutritional and physiological factors are associated with postprandial glucose excursions?\
\
## Dataset\
The dataset includes:\
- Continuous glucose monitoring (Libre GL and Dexcom GL)\
- Meal-level nutritional information (carbohydrates, fat, protein, fiber)\
- Physical activity data (HR, METs, steps)\
- 45 participants with longitudinal minute-level measurements\
\
## Methods\
- Data preprocessing and cleaning in R\
- Sliding-window approach for defining postprandial periods\
- Feature engineering for clinical endpoints:\
  - Baseline glucose (pre-meal)\
  - Peak glucose (post-meal)\
  - Glucose excursion (delta)\
- Time-series alignment and event-based structuring\
\
## Key Endpoint\
Postprandial glucose excursion (\uc0\u916  glucose = peak \u8722  baseline)\
\
## Tools\
- R (tidyverse)\
- Data wrangling and time-series processing\
- Biostatistical feature engineering\
\
## Project Status\
Initial data preprocessing and endpoint construction completed. Statistical modeling (mixed-effects models) in progress.\
\
## Author\
Biostatistics portfolio project for clinical data science roles.}