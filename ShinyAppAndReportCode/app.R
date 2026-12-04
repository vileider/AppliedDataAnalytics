#I manualy added the screipt for shiny app as a frame for my app
# Shiny Library for my web app
#https://mastering-shiny.org/basic-app.html
library(shiny)
#tidyverse for cleaning(sic*), combining, visualising etc. 
library(tidyverse)

ui <- fluidPage(
  titlePanel("Computing Equipment Forecast")
)

server <- function(input, output, session) {
  
}

shinyApp(ui = ui, server = server)

