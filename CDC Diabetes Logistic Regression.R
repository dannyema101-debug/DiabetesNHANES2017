# ==============================================================================
# Biostatistics Portfolio Project: Diabetes Risk Factors
# Dataset: CDC Behavioral Risk Factor Surveillance System (BRFSS / Kaggle subset)
# Method: Multivariable Logistic Regression
# By Daniel Martinez
# ==============================================================================

# 1. Load Required Libraries
library(tidyverse)
library(haven) # For .XPT files
library(gtsummary) # For model summary tables

# 2. Read directly from CDC URLs
diabetes_raw <- read_xpt("https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles/DIQ_J.xpt")
demo_raw     <- read_xpt("https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles/DEMO_J.xpt")
bmx_raw      <- read_xpt("https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles/BMX_J.xpt")

df_merged <- diabetes_raw %>%
  inner_join(demo_raw, by = "SEQN") %>%
  inner_join(bmx_raw, by = "SEQN")

# 3. Quick Data Inspection
cat("\n--- Data Structure ---\n")
glimpse(df_merged)

cat("\n--- Summary Statistics ---\n")
summary(df_merged)

# 4. Data Preprocessing & Recoding Factors
df_clean <- df_merged %>%
  filter(DIQ010 %in% c(1, 2)) %>% # Keep explicit Yes / No
  mutate(
    Diabetes = factor(
      case_when(
        DIQ010 == 1 ~ "Yes",
        DIQ010 == 2 ~ "No",
        TRUE ~ NA_character_
      ),
      levels = c("No", "Yes")),
    Age = RIDAGEYR,
    BMI = BMXBMI,
    Gender = factor(ifelse(RIAGENDR == 1, "Male", "Female"))
  ) %>%
  select(SEQN, Diabetes, Age, BMI, Gender) %>%  # Select ONLY key columns first
  drop_na()   

# 5. Create Epidemiological "Table 1" (Descriptive Stats by Outcome)
table1 <- df_clean %>%
  select(Diabetes, Gender, BMI, Age) %>%
  tbl_summary(
    by = Diabetes,
    statistic = list(all_continuous() ~ "{mean} ({sd})", all_categorical() ~ "{n} ({p}%)"),
    digits = all_continuous() ~ 1
  ) %>%
  add_p() %>%
  bold_labels()


print(table1)

# 6. Multivariable Logistic Regression Model
model <- glm(
  Diabetes ~ Age + Gender + BMI + Age,
  data = df_clean,
  family = binomial(link = "logit")
)

cat("\n--- Logistic Regression Model Output ---\n")
summary(model)

# 7. Convert Coefficients to Adjusted Odds Ratios (aOR) with 95% CIs
cat("\n--- Adjusted Odds Ratios (95% CI) ---\n")
model_aor <- tbl_regression(model, exponentiate = TRUE)
print(model_aor)
