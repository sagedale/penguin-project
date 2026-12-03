# body mass of penguins by species
library(readr)
library(ggplot2)

# read the data
penguins <- read_csv("data/penguins.csv")

# mean body mass for each species
aggregate(body_mass_g ~ species, data = penguins, FUN = mean)

# boxplot of body mass
p <- ggplot(penguins, aes(x = species, y = body_mass_g)) +
  geom_boxplot() +
  labs(x = "Penguins", y = "Body mass (g)")

pingu <- plot(x = penguins$bill_length_mm, y = penguins$bill_depth_mm)

ggsave("output/pingu.png", pingu)

# save the plot
ggsave("output/body_mass.png", p)

# git_status
git_status()

# stage the data and the script
git_add(c("data/penguins.csv", "R/analysis.R"))

# mean body mass by species and sex
aggregate(body_mass_g ~ species + sex, data = penguins, FUN = mean)

git_status()

# show what changed in the script
cat(git_diff()$patch)
