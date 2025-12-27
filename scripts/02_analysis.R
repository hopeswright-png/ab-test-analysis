# Load libraries
library(tidyverse)

# Load data
ab_data <- read_csv("data/ab_test_data.csv")

# Calculate summary statistics
summary_stats <- ab_data %>%
  group_by(group) %>%
  summarise(
    n = n(),
    clicks = sum(clicked),
    click_rate = mean(clicked),
    se = sqrt(click_rate * (1 - click_rate) / n)
  )

print(summary_stats)

# Proportion test
prop_test <- prop.test(
  x = summary_stats$clicks,
  n = summary_stats$n
)

print(prop_test)

# Calculate effect size (percentage point difference)
effect_size <- summary_stats$click_rate[2] - summary_stats$click_rate[1]
print(paste("Effect size:", round(effect_size * 100, 2), "percentage points"))