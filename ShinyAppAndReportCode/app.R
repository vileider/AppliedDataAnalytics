#I manualy added the screipt for shiny app as a frame for my app
# Shiny Library for my web app
#https://mastering-shiny.org/basic-app.html
library(shiny)
#tidyverse for cleaning(sic*), combining, visualizing etc. 
library(tidyverse)
#Starting the same approach as in week 9
# I want to load all my room datasets automatically
room_files <- list.files(
  "data",
  pattern = "^(room231|room233|storeroom)\\.csv$",
  full.names = TRUE
)

room_datasets <- room_files %>%
  map(read_csv)

names(room_datasets) <- basename(room_files)
print(names(room_datasets))
# all good [1] "room231.csv"   "room233.csv"   "storeroom.csv"

ui <- fluidPage(
  titlePanel("UHI Computing Equipment Forecast"),
  
  # I want to be able to select more than one room
  selectInput(
    inputId = "rooms",
    label = "Pick a room:",
    choices = names(room_datasets),
    checkboxGroupInput(
      inputId = "rooms",
      label = "Pick rooms:",
      choices = names(room_datasets),
      selected = names(room_datasets)
    ),
    multiple = TRUE
  ),
  
  tableOutput("asset_summary")
)

server <- function(input, output, session) {
  
# I want to combine only the selected data sets
  selected_assets <- reactive({
    req(input$rooms)
    
    room_datasets[input$rooms] %>%
      bind_rows()
  })
  
  # lets see how many assets are in the selected rooms..
  output$asset_summary <- renderTable({
    selected_assets() %>%
      count(Location, name = "Assets")
  })
}

shinyApp(ui = ui, server = server)

