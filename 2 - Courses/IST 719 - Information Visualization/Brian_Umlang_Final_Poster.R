##
## Author: Brian Umlang
## Purpose: Final Poster
##

## Installing necessary packages
library(ggplot2)
library(dplyr)
library(readr)
library(sf)
library(viridis)
library(tidyr)

## Installed a package called "remotes" that let me access a github account
## that created a package called "nycgeo" and was then able to install the "nycgeo" package into R.
## The "nycgeo" package allowed me to access the geographical coordinates for each individual Borough in NYC.
install.packages("remotes")
remotes::install_github("mfherman/nycgeo")
library(nycgeo)
nyc_boundaries(geography = "tract")


## Reading in the AirBNB dataset
my.dir <- "path/to/your/dataset/folder/"
airBNB <- read.csv(file=paste0(my.dir, "AirBNB.csv")
                   , header=TRUE
                   , stringsAsFactors = FALSE)


## Creating a variable that includes all 5 Boroughs in NYC
nyc_boroughs <- nyc_boundaries(
  geography = "tract",
  filter_by = "borough",
  region = c("manhattan", "brooklyn", "the bronx", "staten island", "queens")
)


## Ensuring the coordinate system matches
boroughs <- st_transform(nyc_boroughs, crs = 4326)


## Creating a variable called airBNB_filtered that includes all data points that are assigned to one of the 5 Boroughs
airBNB_filtered <- airBNB %>% filter(neighbourhood_group %in% c("Manhattan", "Brooklyn", "The Bronx", "Staten Island", "Queens"))


## Mapping the Price of each AirBNB with a Syracuse theme color gradient
ggplot(boroughs) + 
  geom_sf(data = boroughs, fill = NA, color = "black", linewidth = 0.5) + 
  geom_point(data = airBNB_filtered, aes(x = longitude, y = latitude, color = price), alpha = 0.5) + 
  scale_color_gradientn(colors = c("#e69138", "#4DB4D7", "#16537e"), limits = c(50, 500), oob = scales::squish) +
  coord_sf(expand = FALSE) + 
  labs(title = "NYC Airbnb Listings by Price", color = "Price ($)") + 
  theme_void() + 
  theme(
    plot.title = element_text(hjust = 0.5, size = 14, face = "bold"),
    legend.position = "left",
    legend.justification = "center",
    legend.title = element_text(size = 11),
    legend.text = element_text(size = 9)
  )

## Mapping the Number of Days Available AirBNBs with a Syracuse theme color gradient
ggplot(boroughs) + 
  geom_sf(data = boroughs, fill = NA, color = "black", linewidth = 0.5) + 
  geom_point(data = airBNB_filtered, aes(x = longitude, y = latitude, color = availability_365), alpha = 0.5) + 
  scale_color_gradientn(colors = c("#e69138", "#4DB4D7", "#16537e"), limits = c(1, 365), oob = scales::squish) +
  coord_sf(expand = FALSE) + 
  labs(title = "NYC Airbnb Listings by Availability", color = "Days") + 
  theme_void() + 
  theme(
    plot.title = element_text(hjust = 0.5, size = 14, face = "bold"),
    legend.position = "left",
    legend.justification = "center",
    legend.title = element_text(size = 11),
    legend.text = element_text(size = 9)
  )


## Created a bar graph to compare the average prices by Borough
avg_price_borough <- airBNB %>%
  group_by(neighbourhood_group) %>%
  summarise(avg_price = mean(price, na.rm = TRUE))

ggplot(avg_price_borough, 
       aes(x = neighbourhood_group, 
           y = avg_price,
           fill = neighbourhood_group)) +
  geom_col() +
  geom_text(aes(label = round(avg_price, 2)), vjust = -0.5) +
  labs(title = "Average Airbnb Price by Borough",
       x = "Borough",
       y = "Average Price ($)") +
  theme_minimal() +
  theme(legend.position = "none")

## Summarized Price by Borough and room type, then created a bar chart
avg_price_summary <- airBNB %>%
  group_by(neighbourhood_group, room_type) %>%
  summarise(avg_price = mean(price, na.rm = TRUE), .groups = "drop")

ggplot(avg_price_summary, aes(x = neighbourhood_group,
                              y = avg_price,
                              fill = room_type)) +
  geom_col(position = "dodge") +
  labs(title = "Average Price per Airbnb Listing\nby Borough and Room Type",
       x = "Borough",
       y = "Average Price ($)",
       fill = "Room Type") +
  theme_minimal()


## Calculate and visualize average price by room type
avg_price_room <- airBNB %>%
  group_by(room_type) %>%
  summarise(avg_price = mean(price, na.rm = TRUE), .groups = "drop")

ggplot(avg_price_room, aes(x = room_type, y = avg_price, fill = room_type)) +
  geom_col() +
  geom_text(aes(label = round(avg_price, 2)), vjust = -0.5) +
  labs(title = "Average Price by Room Type",
       x = "Room Type",
       y = "Average Price ($)") +
  theme_minimal() +
  theme(legend.position = "none")


## Histogram of the AirBNB prices
hist(airBNB$price
     , main = "Histogram of AirBNB Prices in New York City"
     , xlab = "Price of AirBNB ($)"
     , breaks = 500
     , xlim = c(0,1000)
     , ylim = c(0,8000))


## Comparing the boxplots for the prices of all AirBNBs for each Borough
ggplot(airBNB, aes(x = neighbourhood_group, y = price, fill = neighbourhood_group)) +
  geom_boxplot() +
  coord_cartesian(ylim = c(0, 450)) +
  labs(title = "Airbnb Prices by Borough",
       x = "Borough",
       y = "Price ($)") +
  theme_minimal() +
  theme(legend.position = "none")
