# This script calls a csv file and manipulates it

# load dplyr for case_when()
library(dplyr)

# This line lets me choose a file to use.
# In this case, I'm using the csvTest.csv
d1 <- read.csv(file.choose())

# This prints the entire content of that file.
d1

# manipulating the data

# This line gets the average of the column grades and prints it.
mean(d1$grades)

# add 2 extra credit in each grade and create a new column
d1$adjusted_grades <- d1$grades + 2

# a case_when() block that assigns letter grades from the adjusted_grades column
d1$grade_letter <- case_when(
  d1$adjusted_grades >= 90 ~ "A",
  d1$adjusted_grades >= 80 ~ "B",
  d1$adjusted_grades >= 70 ~ "C",
  .default = "Below C"
)

# creating another column named "status" that labels the students
# an "Homor Roll" if the adjusted grade is 90 or above
d1$honor_roll <- ifelse(d1$adjusted_grades >= 90, "Honor Roll", "Passing")

# creating a subset contatining only the "Honor Roll" students and prints.
honor_roll_students <- subset(d1, honor_roll == "Honor Roll")
honor_roll_students

# exporting to a new csv file
write.csv(d1, "new_d1.csv", row.names = FALSE)