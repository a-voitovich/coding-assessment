library(pharmaversesdtm)
library(admiral)
library(xportr)
library(dplyr)
library(tidyr)
library(lubridate)
library(stringr)

# Read in SDTM data
dm <- pharmaversesdtm::dm
ds <- pharmaversesdtm::ds
ex <- pharmaversesdtm::ex
ae <- pharmaversesdtm::ae
vs <- pharmaversesdtm::vs

# Convert blanks to NA
dm <- convert_blanks_to_na(dm)
ds <- convert_blanks_to_na(ds)
ex <- convert_blanks_to_na(ex)
ae <- convert_blanks_to_na(ae)
vs <- convert_blanks_to_na(vs)


#dm domain used as basis for ADSL
adsl <- dm %>% select(-DOMAIN)

# Derive Age Variable
agegr9_lookup <- exprs(
  ~condition,            ~AGEGR9, ~AGEGR9N,
  is.na(AGE),          "Missing",        4,
  AGE < 18,                "<18",        1,
  between(AGE, 18, 50),  "18-50",        2,
  !is.na(AGE),             ">50",        3
)

adsl_cat <- derive_vars_cat(
  dataset = adsl,
  definition = agegr9_lookup
)

# Derive Treatment start date-time
ex_ext <- ex %>%
  # convert DTC to DTM
  derive_vars_dtm(
    dtc = EXSTDTC,
    new_vars_prefix = "EXST",
    time_imputation = "first", # impute missing to 00:00:00
    ignore_seconds_flag = TRUE # won't populate imputation flag if only secs missing
  ) %>%
  derive_vars_dtm(
    dtc = EXENDTC,
    new_vars_prefix = "EXEN",
    time_imputation = "last", # impute missing to 00:00:00
    ignore_seconds_flag = TRUE # won't populate imputation flag if only secs missing
  )

adsl_raw <- adsl_cat %>%
  derive_vars_merged(
    dataset_add = ex_ext,
    # Treatment Start: valid dose and datepart complete
    filter_add = (EXDOSE > 0 |
                    (EXDOSE == 0 &
                       str_detect(EXTRT, "PLACEBO"))) & !is.na(EXSTDTM),
    new_vars = exprs(TRTSDTM = EXSTDTM, TRTSTMF = EXSTTMF),
    order = exprs(EXSTDTM, EXSEQ),
    mode = "first", # first exposure record for each participant
    by_vars = exprs(STUDYID, USUBJID)
  ) %>%
  # Treatment End
  derive_vars_merged(
    dataset_add = ex_ext,
    # Treatment Start: valid dose and datepart complete
    filter_add = (EXDOSE > 0 |
                    (EXDOSE == 0 &
                       str_detect(EXTRT, "PLACEBO"))) & !is.na(EXENDTM),
    new_vars = exprs(TRTEDTM = EXENDTM, TRTETMF = EXENTMF),
    order = exprs(EXENDTM, EXSEQ),
    mode = "last",
    by_vars = exprs(STUDYID, USUBJID)
  )

adsl <- adsl_raw %>%
 # Where ARM is populated
  mutate(
    ITTFL = if_else(!is.na(ARM), "Y", "N")
  ) %>%
  # Participants with SSBP <100 or >=140mmHg
  derive_var_merged_exist_flag(
    dataset_add = vs,
    by_vars = exprs(STUDYID, USUBJID),
    new_var = ABNSBPFL,
    condition = VSTESTCD == "SYSBP" &
               VSSTRESU == "mmHg" &
              (VSSTRESN >= 140 | VSSTRESN < 100),
    false_value = "N",
    missing_value = "N"
  ) %>%
  # Last Alive Date
  derive_vars_extreme_event(
    by_vars = exprs(STUDYID, USUBJID),
    events = list(
      event(
        dataset_name = "vs",
        condition = !(is.na(VSSTRESN) & is.na(VSSTRESC)) &
          !is.na(convert_dtc_to_dt(VSDTC, highest_imputation = "n")),
        set_values_to = exprs(
          LSTALVDT = convert_dtc_to_dt(VSDTC, highest_imputation = "n"))
      ),
      event(
        dataset_name = "ae",
        condition = !is.na(convert_dtc_to_dt(AESTDTC, highest_imputation = "n")),
        set_values_to = exprs(
          LSTALVDT = convert_dtc_to_dt(AESTDTC, highest_imputation = "n"))
      ),
      event(
        dataset_name = "ds",
        condition = !is.na(convert_dtc_to_dt(DSSTDTC, highest_imputation = "n")),
        set_values_to = exprs(
          LSTALVDT = convert_dtc_to_dt(DSSTDTC, highest_imputation = "n"))
      ),
      event(
        dataset_name = "adsl",
        condition = !is.na(TRTEDTM),
        set_values_to = exprs(LSTALVDT = date(TRTEDTM)
        )
      )
        ),
    source_datasets = list(vs = vs, ae = ae, ds = ds, adsl = adsl_raw),
    tmp_event_nr_var = event_nr,
    order = exprs(LSTALVDT),
    mode = "last",
    check_type = "none",
    new_vars = exprs(LSTALVDT)
  ) %>%
  derive_var_merged_exist_flag(
    dataset_add = ae,
    by_vars = exprs(STUDYID, USUBJID),
    new_var = CARPOPFL,
    false_value = NA_character_,
    missing_value = NA_character_,
    condition = toupper(AESOC) == "CARDIAC DISORDERS"
      )

