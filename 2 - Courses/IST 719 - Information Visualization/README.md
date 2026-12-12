# IST 719 - Information Visualization

### NYC Airbnb Market Analysis

This project is a 36 by 24 inch poster built from the public NYC Airbnb Open Data set (48,895 listings, 16 columns). The charts were written in R with ggplot2, dplyr, sf and the nycgeo package, then laid out in Adobe Illustrator with an orange-to-blue color palette. The poster answers where the most and least expensive Airbnbs are, the average price in each borough, and where the longest-available listings are. Manhattan has the highest average price ($196.88) and the Bronx the lowest ($87.50). Color scales are capped at $50 to $500 so a few expensive listings do not wash out the maps.

<p align="center"><img src="poster.jpg" alt="NYC Airbnb Market Analysis poster with maps of listings, a price histogram, bar charts and a boxplot" width="700"></p>

##### Files

- [poster.jpg](poster.jpg): reduced-size preview of the final poster
- [Brian_Umlang_Final_Poster.R](Brian_Umlang_Final_Poster.R): R code for the charts
- [AirBNB.xlsx](AirBNB.xlsx): data set (Kaggle: dgomonov, New York City Airbnb Open Data)
