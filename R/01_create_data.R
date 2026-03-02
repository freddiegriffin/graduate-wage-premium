library(tidyverse)

# -----------------------------
# National Living Wage data
# Source: GOV.UK historical NLW rates
# -----------------------------

nlw_data <- tibble(
  year = 2016:2024,
  nlw = c(
    7.20,
    7.50,
    7.83,
    8.21,
    8.72,
    8.91,
    9.50,
    10.42,
    11.44
  )
)

nlw_data
