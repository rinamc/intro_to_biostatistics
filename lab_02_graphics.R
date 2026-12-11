# ----
# Name: Rina Carrillo


# ----
# Learning the Tools

# An R package is a fundamental, standardized bundle of code, data, 
# documentation, and tests used to extend R's functionality. 
# You only need to install a package once.
# ggplot2 allows us to make graphics.

install.packages("ggplot2")

# Once a package is installed, it needs to be loaded into R during a session. 
# You do this with the function called library().

library(ggplot2)

# histograms are useful when the response variable is numerical
# read in the sample dataset using read.csv()

setwd("/Users/rinacarrillo/Desktop/BIOL-220/SP2026/labs")
titanic_data <- read.csv("data/titanic.csv")

# here is ggplot2 code to make a simple histogram
ggplot(titanic_data, aes(x = age)) +
  geom_histogram()

# use a bar graph when the response variable is categorical
ggplot(titanic_data, aes(x = sex)) +
  geom_bar(stat = "count")

# use a boxplot when explanatory variable is categorical / response variable is numerical
ggplot(titanic_data, aes(x = sex, y = age)) +
  geom_boxplot()

# use a scatterplot when explanatory variable is numerical / response variable is numerical
reef_fish <- read.csv("data/global-reef-fish.csv")

ggplot(reef_fish,
       aes(x = temp_C, y = spp_richness)) +
  geom_point()

# lets improve this plot by changing the x- and y-axis labels using xlab() or ylab()
# and by removing the gray background using theme_minimal()
ggplot(reef_fish,
       aes(x = temp_C, y = spp_richness)) +
  geom_point() +
  xlab("Temperature (degrees C)") +
  ylab("Species richness") +
  theme_minimal()

# color palettes using fill = ... argument in the aes() function to make the fill
# of the bars dependent on sex
ggplot(titanic_data, aes(x = age, fill = sex)) +
  geom_histogram()

# use facet_grid() to put the histograms on separate panels and not overlapping
ggplot(titanic_data, aes(x = age, fill = sex)) +
  # facet_grid() makes separate panels for each sex
  facet_grid(rows = "sex") +
  geom_histogram(alpha = 0.5, color = "black",
                 position = position_identity())

# now add viridis color pallette
ggplot(titanic_data, aes(x = age, fill = sex)) +
  facet_grid(rows = "sex") +
  geom_histogram(alpha = 0.5, color = "black",
                 position = position_identity()) +
  # This function changes the color palette
  scale_fill_viridis_d()

# getting help
help("ggplot")
?ggplot


# ----
# Questions for Lab Report

# 1 a. Read the data from the file “countries.csv” in the “data” folder.

countries_data <- read.csv("data/countries.csv")

# b. Make sure that you have run library(ggplot2). 
# Why is this necessary for the remainder of this question?

# ggplot(), geom_histogram(), geom_bar(), and geom_point()
# are all functions from the ggplot2 package.
# Without library(ggplot2), R will not recognize these functions

# c. Make a histogram to show the frequency distribution of values for 
# measles_immunization_oneyearolds a numerical variable. Describe the pattern.

ggplot(countries_data, aes(x = measles_immunization_oneyearolds)) +
  geom_histogram(binwidth = 5, fill = "steelblue", color = "black") +
  labs(
    title = "Distribution of Measles Immunization Rates",
    x = "Percent of 1-year-olds Immunized",
    y = "Frequency"
  )

# The histogram shows that many countries have high measles
# immunization rates, with fewer countries at lower percentages.
# The distribution is left-skewed, indicating high vaccination coverage worldwide.

# d. Make a bar graph to show the numbers of countries in each of the continents. 
# (The categorical variable continent indicates the continent to which countries belong.)

ggplot(countries_data, aes(x = continent)) +
  geom_bar(fill = "darkgreen") +
  labs(
    title = "Number of Countries by Continent",
    x = "Continent",
    y = "Number of Countries"
  )

# e. Draw a scatterplot that shows the relationship between the two numerical 
# variables life_expectancy_at_birth_male and life_expectancy_at_birth_female.

ggplot(countries_data,
       aes(x = life_expectancy_at_birth_male,
           y = life_expectancy_at_birth_female)) +
  geom_point(color = "purple", alpha = 0.6) +
  labs(
    title = "Male vs Female Life Expectancy at Birth",
    x = "Male Life Expectancy (years)",
    y = "Female Life Expectancy (years)"
  )


# 2. The countries data set has two variables showing the ecological footprint 
# of an average person in each country. ecological_footprint_2000 and 
# ecological_footprint_2012 show the ecological footprints for the years 2000 and 2012, respectively

# a. Plot the relationship between the ecological footprint of 2000 and of 2012.
ggplot(countries_data, aes(x = ecological_footprint_2000,
                      y = ecological_footprint_2012)) +
  geom_point(alpha = 0.7) +
  labs(
    title = "Ecological Footprint: 2000 vs 2012",
    x = "Ecological Footprint in 2000 (hectares per person)",
    y = "Ecological Footprint in 2012 (hectares per person)"
  ) +
  theme_minimal()



# b. Describe the relationship between the footprints for the two years. Does the value
# of ecological footprint of 2000 seem to predict anything about its value in 2012?
# There is a strong positive relationship between ecological footprint in 2000 and ecological footprint in 2012. 
# Countries with higher ecological footprints in 2000 generally also have higher ecological footprints in 2012, while countries with lower footprints in 2000 tend to remain lower in 2012. 
# This suggests that the ecological footprint in 2000 is a good predictor of the ecological footprint in 2012. 


# c. From this graph, does the ecological footprint tend to go up or down in the years between 2000 and 2012? 
# Did the countries with high or low ecological footprint change the most over this time? 
# (Hint: you can add a one-to-one line to your graph by adding + geom_abline(intercept = 0, slope = 1) to your ggplot() command. 
# This will make it easier to see when your points are above or below the line of equivalence.)

# Using the one-to-one (equivalence) line:
ggplot(countries_data, aes(x = ecological_footprint_2000,
                      y = ecological_footprint_2012)) +
  geom_point(alpha = 0.7) +
  geom_abline(intercept = 0, slope = 1) +
  labs(
    title = "Ecological Footprint: 2000 vs 2012",
    x = "Ecological Footprint in 2000 (hectares per person)",
    y = "Ecological Footprint in 2012 (hectares per person)"
  ) +
  theme_minimal()

# Points above the red line represent countries whose ecological footprint increased from 2000 to 2012.
# Points below the red line represent countries whose ecological footprint decreased over time.
# From the graph, most countries lie above the one-to-one line, indicating that ecological footprints generally increased between 2000 and 2012.
# Countries with higher ecological footprints tend to show larger absolute changes over time, while countries with low ecological footprints show smaller changes. 
# This suggests that high-consumption countries experienced the greatest shifts during this period.


# 3. Plot the relationship between continent and female life expectancy at birth. Describe the patterns that you see.
ggplot(countries_data, aes(x = continent, y = life_expectancy_at_birth_female)) +
  geom_boxplot(fill = "skyblue", alpha = 0.7) +
  labs(
    title = "Female Life Expectancy at Birth by Continent",
    x = "Continent",
    y = "Female Life Expectancy at Birth (years)"
  ) +
  theme_minimal()

# Based on the plot, clear differences in female life expectancy are evident across continents:
# Africa has the lowest median female life expectancy, along with a wide spread, indicating substantial variation among African countries.
# Europe shows the highest median female life expectancy and relatively little variability, suggesting consistently high life expectancy across countries.
# North America and South America fall in between, with moderately high median life expectancy and moderate variation.
# Asia also has a wide range of values, reflecting considerable differences in life expectancy across countries within the continent.
# Oceania appears to have relatively high female life expectancy, though with fewer observations and some variability.


# 4. a. Import the data and inspect it using summary(). 
bat_tongues <- read.csv("data/BatTongues.csv")
summary(bat_tongues)

# b. Draw a scatter plot to show the association between palate length and tongue length, with tongue length as the response variable. Describe the association: is it positive or negative? Is it strong or weak?
# tongue length is the response variable so it goes on the y axis
ggplot(bat_tongues, aes(x = palate_length, y = tongue_length)) +
  geom_point(size = 3) +
  labs(
    title = "Tongue Length vs. Palate Length in Nectar-Feeding Bats",
    x = "Palate Length (mm)",
    y = "Tongue Length (mm)"
  ) +
  theme_minimal()

# The association between palate length and tongue length is positive: species with longer palates tend to have longer tongues.
# The relationship is moderately strong, with most species clustering along an upward trend.
# However, there is one clear outlier with an extremely long tongue relative to its palate length.


# c. What conclusion can you draw from the outlier on the scatterplot?
# Because all data points have been double checked and verified, the outlier is not an error. Instead, it represents a biologically meaningful exception.
# This suggests that at least one species has evolved a tongue length that is far longer than expected based on mouth (palate) size alone, 
# likely due to strong selective pressure related to feeding ecology rather than general body or mouth size.

# d. Use subset to figure out the species name of this unusually long-tongued bat.
subset(bat_tongues, tongue_length > 80)





