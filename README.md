# Data Scientist Coding Assessment

## Overview

This repository contains answers to questions 1-6 from the data scientist coding assessment for the role of Senior ADS Programmer.

### Authors

Anastasia Voitovich

## Repo Structure

```         
coding-assessment/
├── README.md
├── question_1/
│   └── descriptiveStats/  #R package standard folder structure
├── question_2_sdtm/
│   ├── 02_create_ds_domain.R
│   └── sdtm_ct.csv
├── question_3_adam/
│   └── create_adsl.R
├── question_4_tlg/
│   ├── 01_create_ae_summary_table.R
│   ├── 02_create_visualizations.R
│   ├── 03_create_listings.R
│   ├── ae_summary_table.html
│   ├── ae_listings.html
│   ├── plot1.png
│   └── plot2.png
├── question_5_api/
│   ├── README.md
│   ├── main.py
│   └── adae.csv
└── question_6_genai/
    ├── clinical_data_assistant.py
    ├── test_script.py
    └── adae.csv
```

## Contents

### `question_1/descriptiveStats/`

An R package providing descriptive statistics functions. Follows standard R package structure (`R/`, `man/`, `tests/`, `DESCRIPTION`, `NAMESPACE`, `README.Rmd`). Install with `pak::pak("a-voitovich/coding-assessment/question_1/descriptiveStats")`.

### `question_2_sdtm/` — SDTM DS Domain Creation

Creates an SDTM domain from raw data using {sdtm.oak}. - `02_create_ds_domain.R` — builds the DS (Disposition) domain - `sdtm_ct.csv`.

### `question_3_adam/` — ADaM ADSL Dataset

Derives an ADaM analysis dataset. - `create_adsl.R` — with requested variables.

### `question_4_tlg/` — Tables, Listings & Graphs

Generates the TLG outputs. - `01_create_ae_summary_table.R` — AE summary table → `ae_summary_table.html` - `02_create_visualizations.R` — figures → `plot1.png`, `plot2.png` - `03_create_listings.R` — AE listing → `ae_listings.html`

### `question_5_api/` — API

A RESTful API for clinical trial data. - `main.py` — API entry point - `adae.csv` — input data - `README.md` — intructions for running API locally

### `question_6_genai/` — GenAI Clinical Data Assistant

A Generative AI assistant for querying the clinical trial dataset. - `clinical_data_assistant.py` — main application - `test_script.py` — tests - `adae.csv` — input data
