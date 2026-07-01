# =========================
# CGM Biostatistics Project
# Clean Analysis Script
# =========================


# -------------------------
# 0. Libraries
# -------------------------
library(tidyverse)


# -------------------------
# 1. Load Data
# -------------------------
df <- read.csv("cgm_project_combined_dataset.csv")

df$Timestamp <- as.POSIXct(df$Timestamp,
                           format = "%Y-%m-%d %H:%M:%S")


# -------------------------
# 2. Data Cleaning
# -------------------------
df <- df %>%
  select(-Unnamed..0, -Amount.Consumed.1) %>%
  mutate(Meal.Type = tolower(Meal.Type))


# -------------------------
# 3. Meal Events Extraction
# -------------------------
meals <- df %>%
  filter(Meal.Type != "")

meal_events <- meals %>%
  distinct(Person_ID, Timestamp, .keep_all = TRUE)


# -------------------------
# 4. Baseline Function (30 min pre-meal)
# -------------------------
get_baseline <- function(data, pid, time) {
  
  window <- data %>%
    filter(Person_ID == pid,
           Timestamp < time,
           Timestamp >= time - 30 * 60) %>%
    summarise(mean_glucose = mean(Libre.GL, na.rm = TRUE))
  
  return(window$mean_glucose)
}


# -------------------------
# 5. Peak Function (0–120 min post-meal)
# -------------------------
get_peak <- function(data, pid, time) {
  
  window <- data %>%
    filter(Person_ID == pid,
           Timestamp >= time,
           Timestamp <= time + 120 * 60)
  
  if (all(is.na(window$Libre.GL))) {
    return(NA)
  }
  
  return(max(window$Libre.GL, na.rm = TRUE))
}


# -------------------------
# 6. Test on One Meal
# -------------------------
meal_test <- meal_events[1, ]

meal_test$baseline <- get_baseline(df,
                                   meal_test$Person_ID,
                                   meal_test$Timestamp)

meal_test$peak <- get_peak(df,
                           meal_test$Person_ID,
                           meal_test$Timestamp)

meal_test$delta <- ifelse(
  is.na(meal_test$peak) | is.na(meal_test$baseline),
  NA,
  meal_test$peak - meal_test$baseline
)


# -------------------------
# 7. Output Check
# -------------------------
print(meal_test)