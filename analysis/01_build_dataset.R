library(tidyverse)

# -----------------------------
# Read raw datasets
# -----------------------------

nlw <- read_csv("data/raw/nlw_rates.csv")
grad <- read_csv("data/raw/grad_start_salary.csv")

# -----------------------------
# Combine datasets. 37.5 is average hours/week, 52 number of weeks
# -----------------------------

df <- nlw %>%
  left_join(grad, by = "year") %>%
  mutate(
    grad_hourly = grad_salary / (37.5 * 52),
    premium_ratio = grad_hourly / nlw
  )

df

# Save combined dataset
write_csv(df, "output/combined_wage_premium.csv")

ggplot(df, aes(x = year, y = premium_ratio)) +
  geom_line() +
  geom_point()

df_long <- df %>%
  select(year, nlw, grad_hourly) %>%
  pivot_longer(cols = c(nlw, grad_hourly),
               names_to = "series",
               values_to = "value")

ggplot(df_long, aes(x = year, y = value, colour = series)) +
  geom_line() +
  geom_point() +
  labs(
    title = "Graduate Hourly Pay vs National Living Wage",
    x = "Year",
    y = "Hourly Pay (£)"
  )

df_long <- df %>%
  select(year, nlw, grad_hourly) %>%
  pivot_longer(cols = c(nlw, grad_hourly),
               names_to = "series",
               values_to = "value")

ggplot(df_long, aes(x = year, y = value, colour = series)) +
  geom_line() +
  geom_point() +
  labs(
    title = "Graduate Hourly Pay vs National Living Wage",
    x = "Year",
    y = "Hourly Pay (£)"
  )

ggplot(df, aes(x = year, y = premium_ratio)) +
  geom_line(size = 1) +
  geom_point(size = 2) +
  labs(
    title = "Graduate Wage Premium Relative to National Living Wage (2016–2024)",
    subtitle = "Graduate hourly pay divided by NLW",
    x = "Year",
    y = "Premium Ratio"
  ) +
  theme_minimal()

df_long <- df %>%
  select(year, nlw, grad_hourly) %>%
  pivot_longer(cols = c(nlw, grad_hourly),
               names_to = "series",
               values_to = "value")

df_long <- df %>%
  select(year, nlw, grad_hourly) %>%
  pivot_longer(cols = c(nlw, grad_hourly),
               names_to = "series",
               values_to = "value")

p <- ggplot(df, aes(x = year, y = premium_ratio)) +
  geom_line(size = 1) +
  geom_point(size = 2) +
  labs(
    title = "Graduate Wage Premium Relative to NLW",
    x = "Year",
    y = "Premium Ratio"
  ) +
  theme_minimal()

ggsave("output/graduate_wage_premium.png", plot = p,
       width = 8, height = 5, dpi = 300)

ggsave(
  filename = "output/graduate_wage.png",
  plot = p,
  width = 8,
  height = 5,
  dpi = 300
)
