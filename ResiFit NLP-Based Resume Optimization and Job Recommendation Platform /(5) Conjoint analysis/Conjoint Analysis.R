library(readxl)
library(dplyr)
library(stringr)
library(broom)
library(ggplot2)
survey<-read_excel("Combined_AllRoles.xlsx",sheet=1)
View(survey)


survey$`Leadership Quality` <- factor(survey$`Leadership Quality`, 
                                      levels = c("Low", "Medium", "High"))

survey$`Team Collaboration` <- factor(survey$`Team Collaboration`, 
                                      levels = c("Difficult", "Neutral", "Supportive"))

survey$`Work Environment` <- factor(survey$`Work Environment`, 
                                    levels = c("Rigid", "Hybrid", "Comfortable"))

survey$`Organizational Support` <- factor(survey$`Organizational Support`, 
                                          levels = c("Weak", "Moderate", "Strong"))

survey$`Compensation & Perks` <- factor(survey$`Compensation & Perks`, 
                                      levels = c("Poor", "Average", "Competitive"))

survey$`Career Advancement` <- factor(survey$`Career Advancement`, 
                                      levels = c("Stagnant", "Moderate", "Fast-Track"))

survey$`Company Culture Fit` <- factor(survey$`Company Culture Fit`, 
                               levels = c("Misaligned", "Neutral", "Inclusive"))

survey$`Work Autonomy` <- factor(survey$`Work Autonomy`, 
                                 levels = c("Micromanaged", "Moderate Direction", "High Freedom"))



#Running conjoint
conjoint_model <- lm(overall_rating ~ 
                       `Leadership Quality` +
                       `Team Collaboration` +
                       `Work Environment` +
                       `Organizational Support` +
                       `Compensation & Perks` +
                       `Career Advancement` +
                       `Company Culture Fit` +
                       `Work Autonomy`, 
                     data = survey)
summary(conjoint_model)

#Relative Importance
# Get coefficients (excluding intercept)
coef_df <- broom::tidy(conjoint_model) %>%
  filter(term != "(Intercept)")

# Manually define which terms belong to which attribute
coef_df <- coef_df %>%
  mutate(attribute = case_when(
    grepl("Leadership Quality", term) ~ "Leadership Quality",
    grepl("Team Collaboration", term) ~ "Team Collaboration",
    grepl("Work Environment", term) ~ "Work Environment",
    grepl("Organizational Support", term) ~ "Organizational Support",
    grepl("Compensation & Perks", term) ~ "Compensation & Perks",
    grepl("Career Advancement", term) ~ "Career Advancement",
    grepl("Company Culture Fit", term) ~ "Company Culture Fit",
    grepl("Work Autonomy", term) ~ "Work Autonomy",
    TRUE ~ NA_character_
  ))

# Calculate range and relative importance
importance_df <- coef_df %>%
  group_by(attribute) %>%
  summarise(range = max(estimate) - min(estimate)) %>%
  mutate(importance = round(range / sum(range) * 100, 2)) %>%
  arrange(desc(importance))

print(importance_df)


#Plot importances
ggplot(importance_df, aes(x = reorder(attribute, importance), y = importance)) +
  geom_col(fill = "#99BC85") +
  coord_flip() +
  labs(
    title = "Relative Importance of Job Attributes",
    x = "Attribute",
    y = "Importance (%)"
  ) +
  theme_minimal(base_size = 14)


#Segment Conjoint by job title
# Get unique job titles
job_titles <- unique(survey$job)

# Loop over each job title and fit a model
models_by_job <- lapply(job_titles, function(title) {
  subset_data <- filter(survey, job == title)
  
  model <- lm(overall_rating ~ 
                `Leadership Quality` +
                `Team Collaboration` +
                `Work Environment` +
                `Organizational Support` +
                `Compensation & Perks` +
                `Career Advancement` +
                `Company Culture Fit` +
                `Work Autonomy`, 
              data = subset_data)
  
  return(summary(model))
})

# Name the list for clarity
names(models_by_job) <- job_titles

# Example: print summary for Business Analyst
print(models_by_job[["DevOps Engineer"]])   #Adjust job title here (DevOps Engineer and HR executive)

survey$job <- as.factor(survey$job)

interaction_model <- lm(overall_rating ~ job *
                          (`Leadership Quality` +
                             `Team Collaboration` +
                             `Work Environment` +
                             `Organizational Support` +
                             `Compensation & Perks` +
                             `Career Advancement` +
                             `Company Culture Fit` +
                             `Work Autonomy`), 
                        data = survey)

summary(interaction_model)

#partworths for each job
plot_partworths <- function(model, job_title) {
  tidy(model) %>%
    filter(term != "(Intercept)") %>%
    mutate(term = str_replace(term, ".*\\)", "")) %>%
    ggplot(aes(x = reorder(term, estimate), y = estimate)) +
    geom_col(fill = "#99BC85") +
    coord_flip() +
    labs(title = paste("Part-Worth Utilities for", job_title),
         x = "Attribute Level",
         y = "Utility Estimate") +
    theme_minimal()
}

plot_partworths(models_by_job[["DevOps Engineer"]], "DevOps Engineer")   #Adjust job title here too
plot_partworths(models_by_job[["HR executive"]], "HR executive")   #Adjust job title here too
plot_partworths(models_by_job[["Business Analyst"]], "Business Analyst")   #Adjust job title here too
plot_partworths(models_by_job[["Operations Manager"]], "Operations Manager")   #Adjust job title here too
plot_partworths(models_by_job[["PMO"]], "PMO")   #Adjust job title here too
plot_partworths(models_by_job[["Sales Associate"]], "Sales Associate")   #Adjust job title here too
plot_partworths(models_by_job[["Software Developer"]], "Software Developer")   #Adjust job title here too
plot_partworths(models_by_job[["Web Designer"]], "Web Designer")   #Adjust job title here too
