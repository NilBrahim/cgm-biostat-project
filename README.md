{\rtf1\ansi\ansicpg1252\cocoartf2870
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 # CGM Biostatistics Project \'97 Postprandial Glucose Analysis\
\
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