# Load libraries & data
library(dplyr)
library(gtsummary)
library(pharmaverseadam)

adae <- pharmaverseadam::adae
adsl <- pharmaverseadam::adsl

# Filtering
adae <- adae %>% filter(TRTEMFL == "Y")

# Table

table <- adae %>% tbl_hierarchical(
  variables = c(AESOC, AETERM),
  by = ACTARM,
  id = USUBJID,
  denominator = adsl,
  overall_row = TRUE,
  label = "..ard_hierarchical_overall.." ~ "Treatment Emergent AEs"
) %>%
  sort_hierarchical(sort = "descending")

table %>% as_gt() %>% gt::gtsave(filename = "ae_summary_table.html")

