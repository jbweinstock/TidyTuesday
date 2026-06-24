# Using R
# Option 1: tidytuesdayR R package 
## install.packages("tidytuesdayR")

library(ggplot2)

tort_tuesdata <- tidytuesdayR::tt_load('2026-03-03')

clutch_size_cleaned <- tort_tuesdata$clutch_size_cleaned
tortoise_body_condition_cleaned <- tort_tuesdata$tortoise_body_condition_cleaned

tortoise_body_condition_cleaned = as.data.frame(tortoise_body_condition_cleaned,
                                                group = individual)

recaptures = subset(tortoise_body_condition_cleaned,
                    tortoise_body_condition_cleaned$year_recode > 1)

ggplot(recaptures, aes(x=locality,y=body_mass_grams,col=sex)) + geom_boxplot()

sapply(tortoise_body_condition_cleaned,class)

ggplot(subset(tortoise_body_condition_cleaned,
              tortoise_body_condition_cleaned$individual == "100")) + 
  geom_line(aes(x=as.numeric(year_recode),y=body_mass_grams)) + 
  geom_point(aes(x=as.numeric(year_recode),y=body_mass_grams,col=season))


ggplot(tortoise_body_condition_cleaned)
