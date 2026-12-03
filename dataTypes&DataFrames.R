# An example of a data table of a basketball players created using R
name <- c("Lebron", "Curry", "Edwards", "Jokic", "Jordan")
age <- c(42, 38, 25, 31, 63)
height <- c(2.06, 1.88, 1.93, 2.11, 1.98)
position <- c("PF", "PG", "SG", "C", "SG")
is_active <- c(TRUE, TRUE, TRUE, TRUE, FALSE)

# using data frames
team_df <- data.frame(name, age, height, position, is_active)

str(team_df)

# changing the types of variables properly

# changing age into an integer instead of just a number
team_df$age <- as.integer(team_df$age)

# changing position into a factor or ordinal data instead of just a character
team_df$position <- as.factor(team_df$position)

# adding the SF as another position category
# changing the order of the position factor to PG, SG, SF, PF and C
levels(team_df$position) # check the levels of positions
team_df$position <- factor(team_df$position, 
  levels = c("PG", "SG", "SF", "PF", "C"))