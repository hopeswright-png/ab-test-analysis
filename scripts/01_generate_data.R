# Install package
install.packages("tidyverse")

# Load libraries
library(tidyverse)

# Set seed for reproducibility
set.seed(123)

# Simulation parameters
n_control <- 5000
n_treatment <- 5000
control_rate <- 0.10  # 10% click rate
treatment_rate <- 0.15  # 15% click rate (5 percentage point lift)

# Generate data
ab_test_data <- tibble(
  user_id = 1:(n_control + n_treatment),
  group = c(rep("Control", n_control), rep("Treatment", n_treatment)),
  clicked = c(
    rbinom(n_control, 1, control_rate),
    rbinom(n_treatment, 1, treatment_rate)
  )
)

# Save data
write_csv(ab_test_data, "data/ab_test_data.csv")

# Quick preview
head(ab_test_data)
summary(ab_test_data)

