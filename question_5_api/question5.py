import pandas as pd
from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
from fastapi import HTTPException

app = FastAPI(
    title ="Clinical Data API",
    description = "API for querying clinical trial data",
    version = "1.0.0",
)

data = pd.read_csv("adae.csv")

class AEQuery(BaseModel):
    severity: Optional[list[str]] = None
    treatment_arm: Optional[str] = None

    # GET /
@app.get("/")
def read_root():
    return {"message": "Clinical Trial Data API is running"}

# POST /ae-query
@app.post("/ae-query")
def ae_query(filters: AEQuery):
    """
    Dynamically filter the adverse-event dataset
    """
    filtered_data = data.copy()

    # Filter by severity if provided
    if filters.severity is not None:
        sev_values = [
            s.strip().upper()
            for s in filters.severity
            if s is not None and s.strip() != ""
        ]
        if sev_values:
            filtered_data = filtered_data[filtered_data["AESEV"].isin(sev_values)]

    # Filter by treatment arm if provided
    if filters.treatment_arm is not None and filters.treatment_arm.strip() != "":
        filtered_data = filtered_data[filtered_data["ACTARM"] == filters.treatment_arm.strip()]

    unique_subjects = sorted(filtered_data["USUBJID"].dropna().unique().tolist())

    return {
        "count": int(len(filtered_data)),
        "unique_usubjid": unique_subjects
    }

# GET /subject-risk/{subject_id}
@app.get("/subject-risk/{subject_id}")
def subject_risk(subject_id: str):
    """
    Calculate Safety Risk Score for one subject based on adverse events severity
    """
    # Subject ID
    subject_df = data[data["USUBJID"] == subject_id].copy()

    #Error handling
    if subject_df.empty:
        raise HTTPException(
            status_code=404,
            detail=f"Subject '{subject_id}' not found."
        )

    # Severity weights
    severity_weight = {
        "MILD": 1,
        "MODERATE": 3,
        "SEVERE": 5
    }

    # Map severity to points
    points = subject_df["AESEV"].map(severity_weight).fillna(0)

    # Total score
    risk_score = int(points.sum())

    # Category logic
    if risk_score < 5:
        risk_category = "Low"
    elif risk_score < 15:
        risk_category = "Medium"
    else:
        risk_category = "High"

    return {
        "subject_id": subject_id,
        "risk_score": risk_score,
        "risk_category": risk_category
    }