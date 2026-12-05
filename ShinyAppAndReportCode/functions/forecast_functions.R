
# It calculates when each asset should be replaced
calculate_replacement <- function(dataset, lifespan) {

  dataset %>%
    mutate(
      purchase_year = lubridate::year(`Purchase Date`),
      replacement_year = purchase_year + lifespan
    )
}