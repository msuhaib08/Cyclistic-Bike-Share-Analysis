# Cyclistic Bike-Share Analysis

## Project Overview

This project analyzes 12 months of Cyclistic bike-share trip data, covering October 2025 to September 2026. The goal is to understand how casual riders and annual members use the bike-sharing service differently and identify opportunities to convert casual riders into annual members.

## Business Task

Cyclistic aims to increase annual memberships because annual members are more profitable than casual riders.

The analysis compares rider behavior based on:
- Ride frequency and duration
- Bike types
- Days and hours of usage
- Monthly and seasonal trends
- Popular starting and ending stations

## Tools Used

- **Excel:** Initial data inspection and cleaning checks
- **MySQL:** Data preparation, validation, and analysis
- **Tableau:** Interactive visualizations and dashboard
- **GitHub:** Project documentation and portfolio hosting

## Dataset

The analysis uses 12 monthly Divvy bike-share trip data files covering October 2025 through September 2026.

The original trip files are not included in this repository. The repository contains the processed analysis results and supporting documentation.

## Key Findings

### Rider Type
- Total rides analyzed: **6,171,714**
- Annual member rides: **3,982,725 (64.53%)**
- Casual rides: **2,188,989 (35.47%)**

### Weekday vs. Weekend
- Casual riders: 37.3% of rides occurred on weekends.
- Members: 23.3% of rides occurred on weekends.
- Casual riders showed a stronger weekend-use pattern.

### Seasonal and Hourly Trends
- Ride activity was higher during warmer months and lower during winter.
- Casual rider activity showed stronger seasonal variation.
- Late afternoon was a major usage period, while members also showed stronger morning activity.

### Popular Stations
Navy Pier was the most popular starting and ending station in the station analysis. It also recorded substantially more casual than member starts.

## Business Recommendations

1. **Weekend Membership Campaigns:** Target casual riders with membership promotions and trial offers during high-use weekend periods.
2. **Location-Based Marketing:** Test membership promotions around high-volume casual-rider locations, particularly Navy Pier and nearby popular stations.
3. **Seasonal Conversion Campaigns:** Run targeted campaigns during warmer months when overall riding activity increases.

These recommendations should be tested and evaluated using membership conversion rates.

## Tableau Dashboard

[View the Interactive Cyclistic Dashboard](https://public.tableau.com/app/profile/muhammad.suhaib3215/viz/Cyclistic_Analysis_17984552508910/CyclisticDashboard_1)
[View Cyclistic Dashboard (PDF)](./Cyclistic%20Dashboard.pdf)

## Repository Contents

- `Cyclistic_SQL_Analysis.sql` — SQL analysis queries
- `01_Rider_Type_Summary.csv` — Rider type summary
- `02_Bike_Type_Summary.csv` — Bike type summary
- `03_Ride_Duration_Summary.csv` — Ride duration analysis
- `04_Weekday_Summary.csv` — Day-of-week analysis
- `05_Monthly_Summary.csv` — Monthly trends
- `06_Hourly_Summary.csv` — Hourly trends
- `07_Starting_Stations_Summary.csv` — Starting station analysis
- `08_Ending_Stations_Summary.csv` — Ending station analysis
- `09_Weekday_Weekend_Summary.csv` — Weekday and weekend comparison
- `10_Data_Cleaning_Log.xlsx` — Data cleaning documentation
- `Cyclistic_Case_Study_Final_Report.docx` — Final case study report

## Project Conclusion

The analysis identifies clear differences between casual riders and annual members, particularly in weekend usage and seasonal behavior. These findings provide a data-driven basis for developing and testing targeted membership conversion strategies.
