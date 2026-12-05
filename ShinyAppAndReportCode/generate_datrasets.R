#this was cut and paste her from app.R after cxreating datasets

#reading assets
asset_data <- read_csv("data/Computing_Rooms_Asset_Report.csv")
#Divide into 3 diferent datasets to match task description
room231 <- asset_data %>%
  filter(Location == "IN-231")

room233 <- asset_data %>%
  filter(Location == "IN-233")

storeroom <- asset_data %>%
  filter(Location == "IN-231 (Store)")
#Lets check if all is looking good
#glimpse(
#asset_data
#storeroom
#room233
#room231
#)
#ok
#and saving sets to a file
write_csv(room231, "data/room231.csv")
write_csv(room233, "data/room233.csv")
write_csv(storeroom, "data/storeroom.csv")
