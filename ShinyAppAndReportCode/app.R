#I manualy added the screipt for shiny app as a frame for my app
# Shiny Library for my web app
#https://mastering-shiny.org/basic-app.html
library(shiny)
#tidyverse for cleaning(sic*), combining, visualizing etc. 
library(tidyverse)
#adding plot funciton(just 1 fo now)
source("functions/plot_functions.R")
# using forecas function
source("functions/forecast_functions.R")
source("functions/reusable_functions.R")
#Starting the same approach as in week 9
#(edit no longer need it, replaced with reusable funciton)
# I want to load all my room datasets automatically
# room_files <- list.files(
#   "data",
#   pattern = "^(room231|room233|storeroom)\\.csv$",
#   full.names = TRUE
# )
# 
# room_datasets <- room_files %>%
#   map(read_csv)

room_datasets <- load_room_datasets("data")
#print(names(room_datasets))
# all good [1] "room231.csv"   "room233.csv"   "storeroom.csv"

ui <- fluidPage(
  titlePanel("UHI Computing Equipment Forecast"),
  fluidRow(
    column(
      width = 5,
  # I want the user to decide how long we should keep our equipment
  sliderInput(
    inputId = "lifespan",
    label = "Equipment lifespan (years):",
    min = 3,
    max = 15,
    value = 5,
    step = 1
  ),
  
  # I want to be able to select more than one room
  checkboxGroupInput(
    inputId = "rooms",
    label = "Pick rooms:",
    choices = names(room_datasets),
    selected = names(room_datasets)
  ),
  #creating report
  downloadButton("download_report", "Generate Report"),
    ),
  tableOutput("asset_summary"),
  ),
  #plotOutput("purchase_history"),
  # tableOutput("forecast_summary"),
  # plotOutput("replacement_forecast")
  #(edit: enchacing UI)
  
  tabsetPanel(
    tabPanel(
      "Replacement budget",
      h3(textOutput("current_budget", inline = TRUE)),
      plotOutput("replacement_forecast"),
      h4("Annual replacement costs"),
      tableOutput("forecast_summary")
    ),
    tabPanel(
      "Purchase history",
      plotOutput("purchase_history")
    )
  )
)
server <- function(input, output, session) {
  # using my function with selected dataset
  output$purchase_history <- renderPlot({
    create_purchase_plot(selected_assets())
  })
  
# I want to combine only the selected data sets
  selected_assets <- reactive({
    req(input$rooms)
    
    room_datasets[input$rooms] %>%
      #after cleaning loaction based on file name
      bind_rows(.id = "Location")
  })
  
  # lets see how many assets are in the selected rooms..
  # output$asset_summary <- renderTable({
  #   selected_assets() %>%
  #     count(Location, name = "Assets")
  # })
  output$asset_summary <- renderTable({
    summarise_assets(selected_assets())
  })
  # Now my forecast should react to selected rooms and lifespan
  forecast_data <- reactive({
    
    calculate_replacement(
      selected_assets(),
      input$lifespan
    )
    
  })
 # 
  # observe({
  #   print(input$lifespan)
  #   print(unique(forecast_data()$replacement_year))
  # })
  
  # forecast changes when I move the slider
  output$replacement_forecast <- renderPlot({
    create_forecast_plot(forecast_data())
  })
  
  # I also want to see the actual numbers behind my forecast
  # output$forecast_summary <- renderTable({
  #   
  #   forecast_data() %>%
  #     group_by(replacement_year) %>%
  #     summarise(
  #       assets_to_replace = n(),
  #       estimated_cost = sum(purchase_cost, na.rm = TRUE)
  #     ) %>%
  #     arrange(replacement_year)
  #   
  # })
 #(edit:obsolete using reusable function)
  
#I am showing table 2026 without the decimal places...
# so I convert the year to text just for display.  
  output$forecast_summary <- renderTable({
    summarise_forecast(forecast_data()) %>%
      mutate(replacement_year = as.character(replacement_year))
  })
  
  #Passing my selected assets and lifespan to Rmd
  # https://shiny.posit.co/r/articles/build/generating-reports/
  output$download_report <- downloadHandler(
    
    filename = function() {
      paste0("asset_report_", Sys.Date(), ".html")
    },
    
    content = function(file) {
      
      rmarkdown::render(
        input = "reports/asset_report.Rmd",
        output_file = I(file),
        params = list(
          asset_data = selected_assets(),
          lifespan = input$lifespan
        ),
        envir = new.env(parent = globalenv())
      )
    }
  )
}

shinyApp(ui = ui, server = server)

