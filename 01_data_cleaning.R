#Packages & libraries 
install.packages("tidyverse")
library(tidyverse)

                                                                        #phase 1
#Read Data
getwd()
df <- read.csv("cgm_project_combined_dataset.csv")
head(df)
str(df)
dim(df) #687,580 rows × 21 columns => huge longitudinal dataset

#data cleaning  
  df$Timestamp <- as.POSIXct(df$Timestamp, format = "%Y-%m-%d %H:%M:%S")
      df <- df %>%
        select(-Unnamed..0, -Amount.Consumed.1)

#event extraction
    table(df$Meal.Type, useNA = "ifany")
      df$Meal.Type <- tolower(df$Meal.Type)
       meals <- df %>%
        filter(Meal.Type != "")
          nrow(meals)
           length(unique(meals$Timestamp))
      
#meal-level dataset construction
      
      meal_events <- meals %>%
        distinct(Timestamp, .keep_all = TRUE)
          head(meal_events)      
          
                                                                        #phase 2
          
#baseline window 
        df <- df %>% arrange(Person_ID, Timestamp)
          summary(df$Libre.GL) #less NA's so Choose this 
           summary(df$Dexcom.GL)          
            length(unique(df$Person_ID))      

#window logic     window 30-min pre-meal
            df <- df %>% arrange(Person_ID, Timestamp)  
            get_baseline <- function(pid, time){
              
              window <- df %>%
                filter(Person_ID == pid,
                       Timestamp < time,
                       Timestamp >= time - 30*60) %>%
                summarise(mean_glucose = mean(Libre.GL, na.rm = TRUE))
              
              return(window$mean_glucose)
            }          
               get_baseline(meal_events$Person_ID[1],
                            meal_events$Timestamp[1])    

#Postprandial Response (core endpoint)  Peak glucose (0–120 min after each meal)
#peak function 
               get_peak <- function(pid, time){
                 
                 window <- df %>%
                   filter(Person_ID == pid,
                          Timestamp >= time,
                          Timestamp <= time + 120*60) %>%
                   summarise(peak_glucose = max(Libre.GL, na.rm = TRUE))
                 
                 return(window$peak_glucose)
               }                

               
               get_peak(meal_events$Person_ID[1],
                        meal_events$Timestamp[1])               
# Dataset 
               meal_test <- meal_events[1, ]
               
               meal_test$baseline <- get_baseline(meal_test$Person_ID, meal_test$Timestamp)
               meal_test$peak <- get_peak(meal_test$Person_ID, meal_test$Timestamp)
               meal_test$delta <- meal_test$peak - meal_test$baseline
               
               meal_test
               