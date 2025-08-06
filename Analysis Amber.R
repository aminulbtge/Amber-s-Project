# Load necessary libraries
library(dplyr)
library(readr)
library(haven)
NSDUH_2021 <- read_sav("~/Documents/From Apu_PC/Public Health Research/Dr. Yockey Works/Amber/Data/NSDUH_2021.SAV")
View(NSDUH_2021)
library(haven)
NSDUH_2022 <- read_sav("~/Documents/From Apu_PC/Public Health Research/Dr. Yockey Works/Amber/Data/NSDUH_2022.sav")
View(NSDUH_2022)
library(haven)
NSDUH_2023 <- read_sav("~/Documents/From Apu_PC/Public Health Research/Dr. Yockey Works/Amber/Data/NSDUH_2023.sav")
View(NSDUH_2023)


# Add a 'year' column to each dataset
NSDUH_2021 <- NSDUH_2021 %>% mutate(year = 2021)
NSDUH_2022 <- NSDUH_2022 %>% mutate(year = 2022)
NSDUH_2023 <- NSDUH_2023 %>% mutate(year = 2023)

# Combine all years
nsduh_all <- bind_rows(NSDUH_2021, NSDUH_2022, NSDUH_2023)

# Frequency table
table(nsduh_all$CATAGE)
table(nsduh_all$NEWRACE2)

nsduh_black_lgbt_12_17 <- nsduh_all %>%
  filter(
    CATAGE == 1,
    NEWRACE2 == 2,
    SEXIDENT22 %in% c(1,2, 3,4,5)
  )

View(nsduh_black_lgbt_12_17)




















