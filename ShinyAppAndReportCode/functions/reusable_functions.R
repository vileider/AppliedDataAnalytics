# Removing file extensions from room names
#I was using it in two places (for now) so I am creating reusable funciton
load_room_datasets <- function(directory) {

  room_files <- list.files(
    directory,
    pattern = "^(room231|room233|storeroom)\\.csv$",
    full.names = TRUE
  )

  room_datasets <- room_files %>%
    map(read_csv)

  names(room_datasets) <- tools::file_path_sans_ext(
    basename(room_files)
  )

  return(room_datasets)
}


# function that summarise equipment in each room
summarise_assets <- function(dataset) {
  dataset %>%
    group_by(Location) %>%
    summarise(
      Assets = n(),
      Total_cost = sum(purchase_cost, na.rm = TRUE),
      Average_age = round(
        mean(lubridate::year(Sys.Date()) -
             lubridate::year(`Purchase Date`)), 1
      ),
      .groups = "drop"
    )
}



# forecast summary as areusable function
summarise_forecast <- function(dataset) {
  current_year <- lubridate::year(Sys.Date())
  last_year <- max(current_year, dataset$replacement_year, na.rm = TRUE)

  dataset %>%
    group_by(replacement_year) %>%
    summarise(
      assets_to_replace = n(),
      estimated_cost = sum(purchase_cost, na.rm = TRUE),
      .groups = "drop"
    ) %>%
    tidyr::complete(
      replacement_year = seq.int(current_year, last_year),
      fill = list(assets_to_replace = 0L, estimated_cost = 0)
    ) %>%
    arrange(replacement_year)
}