install.packages("ggplot2")
# Task 5 - Visualising Helsinki City Bike data
# Author: Simon Suchovsky
# Data from: https://www.kaggle.com/datasets/downshift/city-bike-travels-dataset

# 1. Load packages ---------------------------------------------------------

library(dplyr)
library(readr)
library(ggplot2)

# 2. Load data (rovnaký dataset ako v Task 3 a 4) -------------------------

my_data <- read_csv("city_bike_travels.csv", show_col_types = FALSE)

# Rýchla kontrola štruktúry
glimpse(my_data)


# 5.1 - Base R histogram ---------------------------------------------------
# Cieľ: rýchly náhľad na rozdelenie dĺžky ciest (distance v metroch)

hist(
  my_real_data$distance,
  main = "Distribution of trip distances in Helsinki city bikes",
  xlab = "Trip distance (meters)",
  col  = "lightblue",
  border = "white"
)


# 5.2 - ggplot2 scatter plot (distance vs duration) -----------------------
# Cieľ: pozrieť sa na vzťah medzi dĺžkou cesty a trvaním jazdy

ggplot(data = my_real_data, aes(x = distance, y = duration)) +
  geom_point(alpha = 0.1) +
  geom_smooth(method = "lm", se = FALSE, colour = "red") +
  labs(
    title = "Relationship between trip distance and duration",
    x     = "Trip distance (meters)",
    y     = "Trip duration (seconds)"
  ) +
  theme_minimal()


# 5.3 - ggplot2 boxplot ----------------------------------------------------
# Cieľ: porovnať rozdelenie vzdialeností medzi niekoľkými stanicami
# Vyberieme si iba pár známych staníc, aby graf nebol preplnený

selected_stations <- c(
  "Liisanpuistikko",
  "Kaisaniemenpuisto",
  "Viiskulma",
  "Laivasillankatu"
)

my_data_subset <- my_real_data |>
  filter(departure_station_name %in% selected_stations,
         distance > 0, distance < 10000) # odfiltrujeme extrémne hodnoty

ggplot(my_data_subset,
       aes(x = departure_station_name,
           y = distance,
           fill = departure_station_name)) +
  geom_boxplot() +
  labs(
    title = "Trip distance by departure station",
    x     = "Departure station",
    y     = "Trip distance (meters)"
  ) +
  theme_light() +
  theme(legend.position = "none")


# 5.4 - Facet plot (deep dive) ---------------------------------------------
# Cieľ: rozdelenie vzdialeností podľa stanice v samostatných paneloch

ggplot(my_data_subset, aes(x = distance)) +
  geom_histogram(bins = 20, fill = "coral", color = "black") +
  facet_wrap(~ departure_station_name) +
  labs(
    title = "Distribution of trip distances for selected stations",
    x     = "Trip distance (meters)",
    y     = "Count of trips"
  ) +
  theme_minimal()


# 5.5 - Saving your favourite plot -----------------------------------------
# Predpokladáme, že posledný vykreslený graf (facet histogram) je tvoj obľúbený.
# ggsave uloží POSLEDNÝ vykreslený graf.

ggsave("helsinki_bike_distances_faceted.png",
       width = 8,
       height = 6)

