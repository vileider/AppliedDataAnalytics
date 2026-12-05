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
