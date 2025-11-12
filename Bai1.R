# Load library
library(tidyverse)

# Load data
data(iris)

# 1. Thống kê tổng thể cho Sepal Length
cat("=== Thống Kê Tổng Thể ===
")
cat(sprintf("Mean: %.2f cm
", mean(iris$Sepal.Length)))
cat(sprintf("Median: %.2f cm
", median(iris$Sepal.Length)))
cat(sprintf("SD: %.2f cm
", sd(iris$Sepal.Length)))
cat(sprintf("Min: %.2f cm
", min(iris$Sepal.Length)))
cat(sprintf("Max: %.2f cm
", max(iris$Sepal.Length)))

# 2. Thống kê theo loài
cat("
=== Thống Kê Theo Loài ===
")
stats_by_species <- iris %>%
  group_by(Species) %>%
  summarise(
    mean = mean(Sepal.Length),
    median = median(Sepal.Length),
    sd = sd(Sepal.Length),
    min = min(Sepal.Length),
    max = max(Sepal.Length)
  )
print(stats_by_species)

# 3. Vẽ violin plot
library(ggplot2)
ggplot(iris, aes(x=Species, y=Sepal.Length, fill=Species)) +
  geom_violin(trim=FALSE) +
  geom_boxplot(width=0.1, fill="white") +
  labs(title="Phân Phối Sepal Length Theo Loài",
       y="Sepal Length (cm)") +
  theme_minimal()