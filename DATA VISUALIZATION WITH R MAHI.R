 Install packages if needed
 install.packages("ggplot2")
 install.packages("dplyr")

library(ggplot2)
library(dplyr)

# Load dataset
data(mtcars)

# Convert variables to factors
mtcars$cyl <- factor(mtcars$cyl)
mtcars$gear <- factor(mtcars$gear)

# Check dataset
head(mtcars)
str(mtcars)
library(ggplot2)

ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point(size = 3, color = "#3B9DD8") +
  geom_smooth(method = "lm",
              color = "#E8743B",
              se = FALSE) +
  labs(
    title = "MPG vs Weight",
    x = "Weight (1000 lbs)",
    y = "Miles per Gallon"
  ) +
  theme_minimal()






library(dplyr)
library(ggplot2)

mpg_by_cyl <- mtcars %>%
  group_by(cyl) %>%
  summarise(avg_mpg = mean(mpg))

ggplot(mpg_by_cyl,
       aes(x = cyl,
           y = avg_mpg,
           fill = cyl)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = round(avg_mpg, 1)),
            vjust = -0.5,
            size = 4) +
  labs(
    title = "Average MPG by Cylinder Count",
    x = "Number of Cylinders",
    y = "Average MPG"
  ) +
  theme_minimal()





library(ggplot2)

ggplot(mtcars, aes(x = hp)) +
  geom_histogram(
    bins = 10,
    fill = "#3B9DD8",
    color = "white"
  ) +
  geom_vline(
    xintercept = mean(mtcars$hp),
    color = "#D55E00",
    linetype = "dashed",
    linewidth = 1
  ) +
  geom_vline(
    xintercept = median(mtcars$hp),
    color = "#00BA38",
    linetype = "dashed",
    linewidth = 1
  ) +
  labs(
    title = "Distribution of Horsepower",
    x = "Horsepower (hp)",
    y = "Frequency"
  ) +
  theme_minimal()






library(ggplot2)

ggplot(mtcars,
       aes(x = factor(gear),
           y = mpg,
           fill = factor(gear))) +
  geom_boxplot(
    width = 0.5,
    outlier.color = "#E8743B"
  ) +
  geom_jitter(
    width = 0.12,
    alpha = 0.5,
    color = "#222222"
  ) +
  labs(
    title = "MPG Distribution by Number of Gears",
    x = "Number of Gears",
    y = "Miles per Gallon (MPG)"
  ) +
  theme_minimal() +
  theme(legend.position = "none")



library(ggplot2)

mtcars_sorted <- mtcars[order(mtcars$mpg), ]
mtcars_sorted$rank <- 1:nrow(mtcars_sorted)

ggplot(mtcars_sorted,
       aes(x = rank,
           y = mpg)) +
  geom_line(
    color = "#3B9DD8",
    linewidth = 1.1
  ) +
  geom_point(
    color = "#E8743B",
    size = 2.5
  ) +
  geom_area(
    fill = "#3B9DD8",
    alpha = 0.15
  ) +
  labs(
    title = "MPG Trend Across 32 Cars (Sorted Ascending)",
    x = "Car Index (Sorted by MPG)",
    y = "Miles per Gallon (MPG)"
  ) +
  theme_minimal()
