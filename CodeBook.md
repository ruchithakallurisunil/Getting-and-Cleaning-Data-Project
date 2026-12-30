
# Code Book

## 1. Project Title
Getting and Cleaning Data Course Project

## 2. Dataset
Human Activity Recognition Using Smartphones (UCI HAR Dataset)

## 3. Data Source
UCI Machine Learning Repository

Dataset:
https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones

## 4. Description

The original dataset contains measurements collected using
the accelerometer and gyroscope sensors of a Samsung Galaxy S
smartphone worn by 30 subjects performing six activities.

The original dataset contains separate training and test sets.

The purpose of this project is to combine these datasets,
extract mean and standard deviation measurements, apply
descriptive activity names, and create a tidy dataset
containing the average of each measurement for each subject
and activity.

## 5. Variables

### subject

- Type: Integer
- Range: 1 to 30
- Description: Identifies the subject who performed the activity.
- Each subject performs six activities.

### activity

- Type: Character
- Description: Identifies the physical activity performed.

Possible values:

1. WALKING
2. WALKING_UPSTAIRS
3. WALKING_DOWNSTAIRS
4. SITTING
5. STANDING
6. LAYING

## 6. Measurement Variables

The final dataset contains 66 measurement variables selected
from the original smartphone sensor feature dataset.

These measurements represent:

- Time-domain body acceleration
- Time-domain gravity acceleration
- Body angular velocity (gyroscope)
- Body acceleration jerk
- Body angular velocity jerk
- Signal magnitude measurements
- Frequency-domain measurements
- Mean measurements
- Standard deviation measurements

Each measurement variable represents the average of the
corresponding original measurement for a given subject
performing a given activity.

The exact measurement variable names are listed in the
dataset header and are derived from the original feature
definitions in features.txt.

## 7. Units and Measurement Scale

The original acceleration measurements are expressed in
standard gravity units (g).

Gyroscope measurements are expressed in radians per second
(rad/s).

Jerk measurements represent rates of change of acceleration
or angular velocity and have derived units.

Magnitude measurements are derived from the corresponding
sensor signals.

The original smartphone feature dataset includes normalized
signal measurements. Therefore, many final feature values
are dimensionless normalized values rather than raw physical
sensor readings.

The final dataset contains averages of the original selected
measurements. Averaging does not change the measurement
units.

## 8. Data Transformations

The following transformations were performed:

1. Read the training and test datasets.
2. Read the original feature names from features.txt.
3. Read the activity labels from activity_labels.txt.
4. Added subject and activity identifiers to both datasets.
5. Combined the training and test datasets using row binding.
6. Selected measurements containing mean() and std().
7. Replaced activity IDs with descriptive activity names.
8. Renamed selected variables using descriptive terminology.
9. Grouped the dataset by subject and activity.
10. Calculated the mean of each selected measurement for
    every subject and activity combination.
11. Saved the final tidy dataset as tidydata.txt.

## 9. Final Dataset Structure

- Number of observations: 180
- Number of variables: 68
- Number of subjects: 30
- Number of activities: 6
- Measurement variables: 66
- Identifier variables: subject and activity

Each row represents one subject performing one activity.

Each measurement column contains the average of the
corresponding selected sensor measurement.

## 10. Output File

tidydata.txt

This file contains the final independent tidy dataset
prepared for further analysis.
