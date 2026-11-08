
library(dplyr)
library(ggplot2)

survey_data <- read.csv("../data/post_pandemic_remote_work_health_impact_2025.csv")

head(survey_data)
str(survey_data)

# TABLE 1: Burnout by Work Arrangement

burnout_table <- survey_data %>%
  filter(!is.na(Work_Arrangement), !is.na(Burnout_Level)) %>%
  group_by(Work_Arrangement, Burnout_Level) %>%
  summarise(Number = n(), .groups = "drop") %>%
  group_by(Work_Arrangement) %>%
  mutate(Percentage = round(Number / sum(Number) * 100, 1)) %>%
  ungroup()

print(burnout_table)

# FIGURE 1: Work-Life Balance by Burnout

burnout_plot <- ggplot(
  survey_data,
  aes(x = Burnout_Level, y = Work_Life_Balance_Score)
) +
  geom_boxplot() +
  labs(
    title = "Work-Life Balance Scores by Burnout Level",
    x = "Burnout Level",
    y = "Work-Life Balance Score"
  ) +
  theme_minimal()

print(burnout_plot)
