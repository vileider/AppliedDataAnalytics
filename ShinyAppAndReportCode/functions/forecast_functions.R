
# It calculates when each asset should be replaced
calculate_replacement <- function(dataset, lifespan) {
  current_year <- lubridate::year(Sys.Date())

  dataset %>%
    mutate(
      purchase_year = lubridate::year(`Purchase Date`),
      replacement_year = pmax(purchase_year + lifespan, current_year)
    )
}