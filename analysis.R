library(dplyr)
library(ggplot2)

cities <- read.csv("cities.csv")

cities %>%
  ggplot(aes(x = city, y = average_daily_cost)) +
  geom_col() +
  labs(
    title = "Average Daily Travel Cost",
    x = "City",
    y = "Cost (JPY)"
  )

# Rank cities by average daily travel cost
cities %>%
  arrange(desc(average_daily_cost))

  # Compare population across cities
cities %>%
  arrange(desc(population)) %>%
  ggplot(aes(x = reorder(city, population), y = population)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Population by City",
    x = "City",
    y = "Population"
  )