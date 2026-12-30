
# Getting and Cleaning Data - Course Project

## Introduction

This project processes smartphone sensor data
collected from 30 subjects performing six activities.

The purpose is to clean the raw data and create
a tidy dataset suitable for further analysis.

## Dataset

Human Activity Recognition Using Smartphones

Source:
https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones

## Files

### run_analysis.R
The R script performs all data cleaning and analysis.

### tidydata.txt
The final tidy dataset containing average measurements
for each subject and activity.

### cleaned_data.txt
The combined dataset containing the selected measurements
before calculating the subject-activity averages.

### CodeBook.md
Describes the variables, measurements, units,
and data transformations.

## How to Run

1. Download the original UCI HAR Dataset.
2. Extract the dataset into the project folder.
3. Install the dplyr package if necessary.
4. Open run_analysis.R in RStudio.
5. Run the script using the Source button.

The script generates tidydata.txt and cleaned_data.txt.

## Analysis Steps

1. Merge training and test datasets.
2. Extract mean and standard deviation measurements.
3. Replace activity IDs with descriptive names.
4. Rename variables using descriptive names.
5. Calculate averages by subject and activity.

## Output

The final tidy dataset contains 180 rows and 68 columns.
Each row represents one subject performing one activity.
Each measurement column contains the corresponding average.
