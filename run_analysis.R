features <- read.table("UCI HAR Dataset/features.txt")
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")

X_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

X_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

colnames(X_train) <- features$V2
colnames(X_test) <- features$V2

colnames(y_train) <- "activity"
colnames(y_test) <- "activity"

colnames(subject_train) <- "subject"
colnames(subject_test) <- "subject"

train_data <- cbind(subject_train, y_train, X_train)
test_data <- cbind(subject_test, y_test, X_test)

merged_data <- rbind(train_data, test_data)

selected_features <- grep("mean\\(\\)|std\\(\\)", features$V2, value = TRUE)

selected_data <- merged_data[, c("subject", "activity", selected_features)]

selected_data$activity <- activity_labels$V2[
  match(selected_data$activity, activity_labels$V1)
]
