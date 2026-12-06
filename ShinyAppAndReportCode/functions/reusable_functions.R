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