# Clinical Data API

This project provides a small FastAPI service for querying adverse event (AE) data and calculating subject-level safety risk.

## Setup

1. Open a terminal in the project folder containing the API script
2. Create and activate a virtual environment.

### Windows (PowerShell)

```bash
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

### macOS/Linux

```bash
python -m venv .venv
source .venv/bin/activate
```

3. Install dependencies:

```bash
pip install fastapi uvicorn pandas
```

## Run the API locally

Use the command below from the project folder:

```bash
uvicorn main:app --reload
```

If `uvicorn` is not found, use:

```bash
python -m uvicorn main:app --reload
```

Then open Swagger docs at:

- http://127.0.0.1:8000/docs

## Available endpoints

- `GET /`  
  Basic health/root endpoint.

- `POST /ae-query`  
  Filters AE records using optional JSON filters (e.g., `severity`, `treatment_arm`).

- `GET /subject-risk/{subject_id}`  
  Calculates a safety risk score for one subject using AE severity weights:
  - `MILD = 1`
  - `MODERATE = 3`
  - `SEVERE = 5`

  Risk category:
  - `Low`: score `< 5`
  - `Medium`: `5 <= score < 15`
  - `High`: score `>= 15`

  Returns `404` if `subject_id` does not exist.