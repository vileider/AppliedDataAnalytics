# I want to see how much my department spent on equipment each year
create_purchase_plot <- function(dataset) {

  dataset %>%
    mutate(year = lubridate::year(`Purchase Date`)) %>%
    group_by(year, Location) %>%
    summarise(
      total_cost = sum(purchase_cost, na.rm = TRUE),
      .groups = "drop"
    ) %>%
    ggplot(aes(x = factor(year), y = total_cost, fill = Location)) +
    geom_col(position = "dodge") +
    labs(
      title = "Equipment purchase history",
      x = "Year",
      y = "Total cost (£)"
    ) +
    theme_minimal()
}
# Shows when my equipment needs replacing
create_forecast_plot <- function(dataset, max_lifespan = 15) {

  # I need a dynamic range based on my purchase dates
  min_year <- min(dataset$purchase_year, na.rm = TRUE)
  max_year <- max(dataset$purchase_year, na.rm = TRUE) + max_lifespan

  dataset %>%
    group_by(replacement_year, Location) %>%
    summarise(
      total_cost = sum(purchase_cost, na.rm = TRUE),
      .groups = "drop"
    ) %>%
    ggplot(aes(x = replacement_year,
               y = total_cost, fill = Location)) +
    geom_col() +
    scale_x_continuous(breaks = seq(min_year, max_year, 2)) +
    coord_cartesian(xlim = c(min_year, max_year)) +
    labs(
      title = "Equipment replacement forecast",
      x = "Replacement year",
      y = "Estimated replacement cost (£)"
    ) +
    theme_minimal()
}

# I need a function see how old our equipment is,
# I am trying to make it more generic to avoid hardcoding dates
create_age_plot <- function(dataset) {
  dataset %>%
    mutate(
      age = lubridate::year(Sys.Date()) -
        lubridate::year(`Purchase Date`)
    ) %>%
    ggplot( aes(x = age)) +
    geom_histogram(binwidth = 1, boundary = -0.5) +
    facet_wrap(vars(Location) )+
    labs(
      title = "Equipment age distributions ",
      x = "Equipment age (years)",
      y = "Number  of assets"
    ) +
    theme_minimal()
}