library(tidyverse)

# Graduate starting salary (UK) – manually entered from published sources
# Keep notes on the source + definition in your README.

grad_salary <- tibble(
  year = 2016:2024,
  grad_salary = c(
    30000, 30000, 30000, 30000, 30000, 30000, 32000, 33500, 35000
  )
)

grad_salary

write_csv(grad_salary, "data/raw/grad_start_salary.csv")