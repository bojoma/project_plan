library(usethis)
use_git_config(user.name="majobo",user.email="margo.boucetta@proton.me")
use_git()
use_github()

library(tidyverse)
library(lubridate)
plan <- read.csv("projectplan.csv")

# Convert to Date class
plan$Start <- as.Date(plan$Start)
plan$End   <- as.Date(plan$End)

# Optional: order Project.Elements by start date
plan <- plan %>%
  arrange(Start) %>%
  mutate(Project.Element = factor(Project.Element, levels = unique(Project.Element)))
str(plan)

ggplot(plan, aes(y = Project.Element, color=Project.Element)) +
  geom_segment(aes(x = Start, xend = End, yend = Project.Element),
               size = 6) +
  theme_classic() +
  labs(x = "Date",
       y = "Project element",
       title = "Project plan") +
  theme(legend.position="none") +
  theme(plot.title = element_text(hjust = 0.4)) +
  scale_x_date(date_breaks = "1 month",
               date_labels = "%b %Y")

