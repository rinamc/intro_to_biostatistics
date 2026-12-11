# ----
# Name: Rina Carrillo


# ----
# Learning the Tools


# install dplyr package, for data manipulation
install.packages("dplyr")
library(dplyr)
# call palmerpenguins package to use penguins dataset
install.packages("palmerpenguins")
library(palmerpenguins)

# create a random sample of rows from a dataset
# sample 5 rows at random from the penguins dataset
samp <- slice_sample(penguins, n = 5)
samp

# increase sample size to 10 rows
samp10 <- slice_sample(penguins, n = 10)
samp10

# Repeated sampling: simulate a sampling distribution
# randomly sample the population (penguins), install infer package
install.packages("infer")
library(infer)

# let's look at just the species setosa, so we'll need to subset our data
just_adelie <- subset(penguins, species == "Adelie")
just_adelie
View(just_adelie)

# rep_slice_sample() takes n=5 penguins, 4 different times
many_adelie_samp <- rep_slice_sample(just_adelie, n = 5, reps = 4)
head(many_adelie_samp)


# now take 1000 samples of size 10 from each species

# let's use `set.seed` so we can compare answers
set.seed(123)
just_adelie <- subset(penguins, species == "Adelie")
many_adelie_samp10 <- rep_slice_sample(just_adelie, n = 10, reps = 1000)
many_adelie_samp10

set.seed(123)
just_chinstrap <- subset(penguins, species == "Chinstrap")
many_chinstrap_samp10 <- rep_slice_sample(just_chinstrap, n = 10, reps = 1000)
many_chinstrap_samp10

set.seed(123)
just_gentoo <- subset(penguins, species == "Gentoo")
many_gentoo_samp10 <- rep_slice_sample(just_gentoo, n = 10, reps = 1000)
many_gentoo_samp10

# only need to use set.seed in situations where you're comparing output from random sampling
# delete set.seed after comparing outputs

just_adelie <- subset(penguins, species == "Adelie")
many_adelie_samp10 <- rep_slice_sample(just_adelie, n = 10, reps = 1000)

just_chinstrap <- subset(penguins, species == "Chinstrap")
many_chinstrap_samp10 <- rep_slice_sample(just_chinstrap, n = 10, reps = 1000)

just_gentoo <- subset(penguins, species == "Gentoo")
many_gentoo_samp10 <- rep_slice_sample(just_gentoo, n = 10, reps = 1000)

many_adelie_samp10
many_chinstrap_samp10
many_gentoo_samp10


# use rbind to combine all three sampling distributions into a single tibble

penguins_sample_dists <- rbind(many_adelie_samp10, 
                               many_chinstrap_samp10, 
                               many_gentoo_samp10)
penguins_sample_dists


# Sample mean Ybar
# now we look at the distribution of the sample mean

# first calculate sample mean for all 1000 replicates per species using group() function
# group penguins_sample_dists data.frame by species and replicate, first using bill length
bill_length_sample_dists <- group_by(penguins_sample_dists, species, replicate)

# calculate the mean for each species with summarize() function
bill_length_sample_dists <- summarize(bill_length_sample_dists, 
                                      Y_bar = mean(bill_length_mm, na.rm = TRUE))
bill_length_sample_dists


# now repeat for flipper_length_mm
flipper_length_sample_dists <- group_by(penguins_sample_dists, species, replicate)

flipper_length_sample_dists <- summarize(flipper_length_sample_dists, 
                                      Y_bar = mean(flipper_length_mm, na.rm = TRUE))
flipper_length_sample_dists


# plot the sampling distribution Ybar

# apply ggplot() to plot a multiple histogram and compare sampling distributions in each species
library(ggplot2)

ggplot(bill_length_sample_dists, aes(Y_bar, fill = species)) +
  geom_histogram(alpha = 0.5, position = "identity", bins = 30) +
  scale_fill_viridis_d()


# facet the histograms to improve resolution
ggplot(bill_length_sample_dists, aes(Y_bar, fill = species)) +
  geom_histogram(alpha = 0.5, position = "identity", bins = 30) +
  scale_fill_viridis_d() +
  facet_grid(species ~ .) # Creates a separate panel for each species, create a row for each species




-------- # 2/12/26
  
# standard error of the mean
# calculate standard error of the mean for sample size 10:

s <- penguins %>%
  group_by(species) %>%
  summarise(
    sd_bill = sd(bill_length_mm, na.rm = TRUE), # remove NAs 
    hypothetical_n = 10,
    sem = sd_bill / sqrt(hypothetical_n)
  )

s

# compare this hypothetical SEM to what we obtain from our simulations
# remember SEM = sd of sampling distribution!
bill_length_se <- group_by(bill_length_sample_dists, species) # group by species 
bill_length_se <- summarize(bill_length_se, SE_Ybar = sd(Y_bar)) # then summarize by taking sd of all sample means
bill_length_se

# are population SEMs close to what was calculated from the simulations?
# are the SEs what is expected fiven multiple histograms from above?

# sample standard error of the mean
# there is no function in R to calculate sample SEM (Ybar)

# calculate the sample SEM for following numbers: 2.16 -0.79 -0.18 1.62 -0.98 -1.15 -0.15 1.34 1.96 1.74
# create a vector
data <- c(2.16, -0.79, -0.18, 1.62, -0.98, -1.15, -0.15, 1.34, 1.96, 1.74)
data

# calculate SEM using sd() function
sem_data <- sd(data) / sqrt(length(data))
sem_data


# 95% confidence intervals
# 95% confidence intervals will include the true population parameter 95% of the time
# Today, we’ll use the “2 SE” rule to approximate 95% confidence intervals for the sample mean

# use the mean() function and SEM to calculate CIs for the data vector created above
mean_data <- mean(data)

lower_ci <- mean_data - (2 * sem_data)

upper_ci <- mean_data + (2 * sem_data)

lower_ci
upper_ci



# ----
# Questions for Lab Report

# 1. import dataset from Wright et al 2017
# Read-in the dataset 
library(tidyverse) # in case students encounter errors using %>% or other functions below
leafsize <- read.csv("/Users/rinacarrillo/Desktop/BIOL-220/SP2026/labs/data/wright_etal_2017.csv")
leafsize

leafsize <- leafsize %>% # Assign to the name 'leafsize'
  select(lat = latitude, leaf_size_cm2 = leafsize_cm2) %>% # Make a data.frame with only 'lat' and 'leaf_size_cm2' columns
  filter(!is.na(leaf_size_cm2)) %>% # Remove rows with missing values (NA) from leaf_size_cm2
  filter(lat >= -23.43655 & lat <= 23.43655) # Subset to tropical latitudes (-23.43655 to 23.43655)
leafsize

# confirm the same value for population mean is 65.97642
mean(leafsize$leaf_size_cm2)


# another way to write the above code
leafsize <- read.csv("/Users/rinacarrillo/Desktop/BIOL-220/SP2026/labs/data/wright_etal_2017.csv")
leafsize

# check to see if there are missing values using is.na(). If missing, will return TRUE
# this code returns TRUE if there is at least one NA, FALSE if the column is clean
any(is.na(leafsize$leafsize_cm2))
any(is.na(leafsize$latitude))

# extract columns of interest using $ operator
leafsize <- subset(leafsize, latitude >= -23.43655 & latitude <= 23.43655)
leafsize

# confirm the same value for population mean is 65.97642
# remove missing values using na.rm = TRUE 
mean(leafsize$leafsize_cm2, na.rm = TRUE)


#2. Create 1000 replicates each of sample sizes of 64, 256, and 1024 from the data.frame you generated in a. 

# create replicate samples
sample_dist64 <- rep_slice_sample(leafsize, n = 64, reps = 1e3)
# add a column recording the sample size
sample_dist64$sample_size <- 64
# create replicate samples for n = 256
sample_dist256 <- rep_slice_sample(leafsize, n = 256, reps = 1e3)
# add a column recording the sample size
sample_dist256$sample_size <- 256
# create replicate samples for n = 1024
sample_dist1024 <- rep_slice_sample(leafsize, n = 1024, reps = 1e3)
# add a column recording the sample size
sample_dist1024$sample_size <- 1024
# combine using `rbind`
sample_dists <- rbind(sample_dist64, sample_dist256, sample_dist1024)

# 3. Use the group_by() and summarize() functions to calculate the sample mean for each level of sample size (64, 256, or 1024) and replicate. 
# Make sure you assign the output a name so you can use it to make a plot in the next part.

# Group by sample_size and replicate, then calculate the mean
sampling_means <- sample_dists %>%
  group_by(sample_size, replicate) %>%
  summarize(mean_leaf_size = mean(leafsize_cm2, na.rm = TRUE), .groups = "drop")

head(sampling_means)

# 4. Make a multi-panel histogram with separate panels for each sample size.

ggplot(sampling_means, aes(x = mean_leaf_size)) +
  geom_histogram(bins = 30) +
  facet_grid(sample_size ~ .) +
  labs(x = "Y_bar",
       y = "count")


# 5. How does the location and width of the sampling distribution for Y ̄ change as n increases?