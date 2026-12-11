# ----
# Name: Rina Carrillo
# BIOL 220 Lab 01


# ----
# Learning the Tools


# here you need to run all the code from the "learning the tools" section and 
# include your own comments explaining to *yourself* what the code means
# and how it works

2+2
log(42)
log(4, base = 10)


x <- 4

x + 3
x <- 32

c(78, 85, 64, 54, 102, 98.6)
temperatureF <- c(78, 85, 64, 54, 102, 98.6)

temperatureF

temperatureC <- (temperatureF - 32) * 5 / 9
temperatureC

# indexing a vector
# R uses 1-based indexing (not 0-based), therefore [2] gives the second position
temperatureC[2]

weight_before_hospital <- c(100, 102)
weight_after_hospital <- c(98, 99)

weight_change_during_hospital <- weight_before_hospital - weight_after_hospital
weight_change_during_hospital

mean(temperatureC)

#This is a comment. Running this in R will 
# have no effect.


# ----
# Questions for Lab Report

# here you need to answer the questions posed in the "questions for lab report"
# section







# 5. 
# a. Create vectors with appropriate names
feeding_o2 <- c(71.0, 77.3, 82.6, 96.1, 106.6, 112.8, 121.2, 126.4, 127.5, 143.1)
nonfeeding_o2 <- c(42.2, 51.7, 59.8, 66.5, 81.9, 82.0, 81.3, 81.3, 96.0, 104.1)

# b. Confirm both vectors have the same number of individuals
length(feeding_o2)
length(nonfeeding_o2)

# c. Difference in oxygen consumption (feeding − nonfeeding)
metabolism_difference <- feeding_o2 - nonfeeding_o2

# d. Mean difference
mean(metabolism_difference)

# e. Mean calculated using sum() and length()
sum(metabolism_difference) / length(metabolism_difference)

# f. Ratio of feeding to nonfeeding oxygen consumption
metabolism_ratio <- feeding_o2 / nonfeeding_o2

# g. Log (natural log) of the ratios and its mean
log_ratio <- log(metabolism_ratio)
mean(log_ratio)

# 6. 
# a. Read the data into a data frame
countries <- read.csv("data/countries.csv")

# b. Get a summary of the data
summary(countries)

# c. Number of countries from Africa
sum(countries$continent == "Africa")

# d. Variable types can be inferred from summary(countries)
# (categorical vs numerical based on the output)

# e. Add a column: difference in ecological footprint (2012 − 2000)
countries$eco_footprint_diff <-
  countries$ecological_footprint_2012 - countries$ecological_footprint_2000
summary(countries)

# Mean of this difference, ignoring missing data
mean(countries$eco_footprint_diff, na.rm = TRUE)

# 7. 
# Create a data frame with only African countries
africa_data <- subset(countries, continent == "Africa")

# Sum of total population in thousands (2015)
sum(africa_data$total_population_in_thousands_2015, na.rm = TRUE)


