library(pharmaverseraw)
library(pharmaversesdtm)
library(sdtm.oak)
library(dplyr)

#read in required data
ds_raw <- pharmaverseraw::ds_raw
dm <- pharmaversesdtm::dm
study_ct <- read.csv("sdtm_ct.csv")

#generate oak id variables
ds_raw <- ds_raw %>% generate_oak_id_vars(
  pat_var = "PATNUM",
  raw_src = "ds_raw"
)

#map topic variables
ds <-
  # Map DSTERM using assign_no_ct, raw_var=IT.DSTERM, tgt_var=DSTERM
  assign_no_ct(
    raw_dat = ds_raw,
    raw_var = "IT.DSTERM",
    tgt_var = "DSTERM",
    id_vars = oak_id_vars()
  )

#map remaining variables - qualifiers, identifiers, timings
ds <- ds %>%
  # Map VISITNUM using assign_ct, raw_var=INSTANCE, tgt_var=VISITNUM
  assign_ct(
    raw_dat = ds_raw,
    raw_var = "INSTANCE",
    tgt_var = "VISITNUM",
    ct_spec = study_ct,
    ct_clst = "VISITNUM",
    id_vars = oak_id_vars()
  ) %>%
  # Map VISIT using assign_ct, raw_var=INSTANCE, tgt_var=VISIT
  assign_ct(
    raw_dat = ds_raw,
    raw_var = "INSTANCE",
    tgt_var = "VISIT",
    ct_spec = study_ct,
    ct_clst = "VISIT",
    id_vars = oak_id_vars()
  ) %>%
  # Map DSDECOD using assign_ct if OTHERSP is null,
  # raw_var=IT.DSDECOD, tgt_var=DSDECOD
  assign_ct(
    raw_dat = condition_add(ds_raw, is.na(OTHERSP)),
    raw_var = "IT.DSDECOD",
    tgt_var = "DSDECOD",
    ct_spec = study_ct,
    ct_clst = "C66727",
    id_vars = oak_id_vars()
  ) %>%
  # Map DSCAT using hardcode_ct,
  # if IT.DSDECOD == "Randomized" then DSCAT = 'PROTOCOL MILESTONE',
  # raw_var=IT.DSDECOD, tgt_var=DSCAT
    hardcode_ct(
      raw_dat = condition_add(ds_raw, IT.DSDECOD == "Randomized"),
      raw_var = "IT.DSDECOD",
      tgt_var = "DSCAT",
      tgt_val = "PROTOCOL MILESTONE",
      ct_spec = study_ct,
      ct_clst = "C74558",
      id_vars = oak_id_vars()
    ) %>%
  # Map DSCAT using hardcode_ct,
  # if IT.DSDECOD != "Randomized" then DSCAT = 'DISPOSITION EVENT',
  # raw_var=IT.DSDECOD, tgt_var=DSCAT
    hardcode_ct(
      raw_dat = condition_add(ds_raw, IT.DSDECOD != "Randomized"),
      raw_var = "IT.DSDECOD",
      tgt_var = "DSCAT",
      tgt_val = "DISPOSITION EVENT",
      ct_spec = study_ct,
      ct_clst = "C74558",
      id_vars = oak_id_vars()
    ) %>%
  # Map OTHERSP using assign_no_ct if OTHERSP is not null,
  # raw_var=OTHERSP, tgt_var=DSDECOD
    assign_no_ct(
      raw_dat = condition_add(ds_raw, !is.na(OTHERSP)),
      raw_var = "OTHERSP",
      tgt_var = "DSDECOD",
      id_vars = oak_id_vars()
    ) %>%
  # Map OTHERSP using assign_no_ct if OTHERSP is not null,
  # raw_var=OTHERSP, tgt_var=DSTERM
    assign_no_ct(
      raw_dat = condition_add(ds_raw, !is.na(OTHERSP)),
      raw_var = "OTHERSP",
      tgt_var = "DSTERM",
      id_vars = oak_id_vars()
    ) %>%
  # Map OTHERSP using hardcode_ct,
  # if OTHERSP is not null then DSCAT = 'OTHER EVENT',
  # raw_var=OTHERSP, tgt_var=DSCAT
    hardcode_ct(
      raw_dat = condition_add(ds_raw, !is.na(OTHERSP)),
      raw_var = "OTHERSP",
      tgt_var = "DSCAT",
      tgt_val = "OTHER EVENT",
      ct_spec = study_ct,
      ct_clst = "C74558",
      id_vars = oak_id_vars()
    ) %>%
  # Map DSTERM using assign_no_ct if OTHERSP is null,
  # raw_var=IT.DSTERM, tgt_var=DSTERM
    assign_no_ct(
      raw_dat = condition_add(ds_raw, is.na(OTHERSP)),
      raw_var = "IT.DSTERM",
      tgt_var = "DSTERM",
      id_vars = oak_id_vars()
    ) %>%
  # Map DSDTC using assign_datetime,
  # raw_var=DSDTCOL, DSTMCOL, tgt_var=DSDTC
  assign_datetime(
    raw_dat = ds_raw,
    raw_var = c("DSDTCOL", "DSTMCOL"),
    tgt_var = "DSDTC",
    raw_fmt = c(list("mm-dd-yyyy", "H:M")),
    raw_unk = c("UN", "UNK"),
    id_vars = oak_id_vars()
  ) %>%
  # Map DSSTDTC using assign_datetime,
  # raw_var=IT.DSSTDAT, tgt_var=DSSTDTC
    assign_datetime(
      raw_dat = ds_raw,
      raw_var = "IT.DSSTDAT",
      tgt_var = "DSSTDTC",
      raw_fmt = c("mm-dd-yyyy"),
      raw_unk = c("UN", "UNK"),
      id_vars = oak_id_vars()
    )


  #Create SDTM derived variables
  ds <- ds %>%
  dplyr::mutate(
    STUDYID = ds_raw$STUDY,
    DOMAIN = "DS",
    USUBJID = paste0("01-", ds_raw$PATNUM),
  ) %>%
  derive_seq(
    tgt_var = "DSSEQ",
    rec_vars = c("USUBJID", "DSTERM")
  )  %>%
    derive_study_day(
      sdtm_in = .,
      dm_domain = dm,
      tgdt = "DSSTDTC",
      refdt = "RFSTDTC",
      study_day_var = "DSSTDY"
    ) %>%
    select("STUDYID", "DOMAIN", "USUBJID", "DSSEQ", "DSTERM",
           "DSDECOD", "DSCAT", "VISITNUM", "VISIT", "DSDTC",
           "DSSTDTC", "DSSTDY")
