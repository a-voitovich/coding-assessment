# Load libraries & data
library(dplyr)
library(gtsummary)
library(pharmaverseadam)
library(gtreg)

adae <- pharmaverseadam::adae

# Create listing
ae_listing <- adae %>%
  filter(TRTEMFL == "Y") %>% #filtered for treatment-emergent events
  select(USUBJID, ACTARM, AETERM, AESEV, AEREL, AESTDTC, AEENDTC) %>%
  arrange(USUBJID, AESTDTC) %>% #sorted by subject and event date
  tbl_listing() %>%
  as_gt() %>%
  gt::tab_header(
    title    = "Listing of Treatment-Emergent Adverse Events by Subject",
    subtitle = "Excluding Screen Failure Patients"
  )

ae_listing %>% gt::gtsave(filename = "ae_listings.html")
