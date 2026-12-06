UHI Computing Equipment Forecast

Why I built this app

I built this Shiny app to help the Computing Department plan its equipment
replacement budget. It helps me explain a budget request by showing how many
items will need replacing in a given year, which rooms they are in and how
much we expect to spend.

Where the data came from

I requested the department's computing asset inventory as a CSV file. The
inventory came from an Excel export of the ICT asset system. To meet the
assessment requirement to work with multiple datasets, I split the inventory
by location into three files: room231.csv, room233.csv and storeroom.csv.

How to run the app

1. Extract the project and open ShinyAppAndReportCode/app.R in RStudio.
   Keep the data, functions and reports folders alongside app.R.
2. If you need to install the R packages, run this once in the R console:
   install.packages(c("shiny", "tidyverse", "lubridate", "rmarkdown", "knitr"))
3. In the app.R editor, click Run App.

How to use the forecast

Select one or more rooms and use the slider to set the equipment lifespan
in years. The table and chart update when you change either setting. The
table shows how many items need replacing each year and their estimated cost.
The chart shows how much each selected room contributes to the yearly budget.

The app adds the selected lifespan to each item's purchase year. Equipment
that has already reached that age goes into this year's budget. Each item
appears once in the forecast, and I use its original purchase price to
estimate the cost of replacing it.

How to generate a report

Click Generate Report to download an HTML report for the rooms and lifespan
you selected. It has four tabs:

- Overview summarises the equipment in each selected room.
- Purchase History shows how much was spent each year by room.
- Replacement Forecast shows the annual budget as a chart and a table.
- The equipment age tab shows the age distribution in each room.