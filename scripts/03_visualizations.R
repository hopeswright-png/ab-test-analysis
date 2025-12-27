library(tidyverse)

# Load data
ab_data <- read_csv("data/ab_test_data.csv")

# Calculate stats for plotting
plot_data <- ab_data %>%
  group_by(group) %>%
  summarise(
    click_rate = mean(clicked),
    se = sqrt(click_rate * (1 - click_rate) / n()),
    ci_lower = click_rate - 1.96 * se,
    ci_upper = click_rate + 1.96 * se
  )

# Bar chart with error bars
p1 <- ggplot(plot_data, aes(x = group, y = click_rate, fill = group)) +
  geom_col() +
  geom_errorbar(aes(ymin = ci_lower, ymax = ci_upper), width = 0.2) +
  scale_y_continuous(labels = scales::percent) +
  labs(
    title = "Email Click-Through Rate by Group",
    subtitle = "Error bars show 95% confidence intervals",
    x = "Group",
    y = "Click-Through Rate"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

ggsave("outputs/click_rate_comparison.png", p1, width = 8, height = 6)

# Distribution comparison
p2 <- ab_data %>%
  group_by(group, clicked) %>%
  summarise(count = n(), .groups = "drop") %>%
  group_by(group) %>%
  mutate(pct = count / sum(count)) %>%
  ggplot(aes(x = factor(clicked), y = pct, fill = group)) +
  geom_col(position = "dodge") +
  scale_y_continuous(labels = scales::percent) +
  labs(
    title = "Click vs No Click Distribution",
    x = "Clicked (0 = No, 1 = Yes)",
    y = "Percentage",
    fill = "Group"
  ) +
  theme_minimal()

ggsave("outputs/distribution_comparison.png", p2, width = 8, height = 6)

print("Visualizations saved to outputs folder!")