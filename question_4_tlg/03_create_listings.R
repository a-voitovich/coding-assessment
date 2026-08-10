# Load libraries & data
library(dplyr)
library(gtsummary)
library(pharmaverseadam)
library(gtreg)

adae <- pharmaverseadam::adae

adae %>%
  filter(TRTEMFL == "Y") %>%
  select(USUBJID, ACTARM, AETERM, AESEV, AEREL, AESTDTC, AEENDTC) %>%
  arrange(USUBJID, AESTDTC) %>%
  tbl_listing() %>%
  as_gt() %>%
  gt::tab_header(
    title    = "Listing of Treatment-Emergent Adverse Events by Subject",
    subtitle = "Excluding Screen Failure Patients"
  )
