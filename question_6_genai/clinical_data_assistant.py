import json
import pandas as pd


class ClinicalTrialDataAgent:
    def __init__(self, ae_df):
        self.ae_df = ae_df

        # 1) Schema definition (shown to LLM)
        self.schema = """
Columns:
- USUBJID: subject ID
- AESEV: severity/intensity (MILD, MODERATE, SEVERE)
- AETERM: adverse event term/condition (e.g., Headache)
- AESOC: body system (e.g., Cardiac, Skin)
"""

    def mock_llm_parse(self, question):
        """
        2) Mock LLM output:
        returns JSON with target_column and filter_value
        """
        q = question.lower()

        # severity -> AESEV (mock LLM response)
        if any(word in q for word in ["severity", "intensity", "mild", "moderate", "severe"]):
            if "moderate" in q:
                value = "MODERATE"
            elif "severe" in q:
                value = "SEVERE"
            elif "mild" in q:
                value = "MILD"
            else:
                value = "MODERATE"
            return json.dumps({"target_column": "AESEV", "filter_value": value})

        # body system -> AESOC
        if "cardiac" in q:
            return json.dumps({"target_column": "AESOC", "filter_value": "Cardiac"})
        if "skin" in q:
            return json.dumps({"target_column": "AESOC", "filter_value": "Skin"})

        # otherwise treat as event term -> AETERM
        if "headache" in q:
            return json.dumps({"target_column": "AETERM", "filter_value": "Headache"})
        if "nausea" in q:
            return json.dumps({"target_column": "AETERM", "filter_value": "Nausea"})

        # default fallback
        return json.dumps({"target_column": "AETERM", "filter_value": "Headache"})

    def parse_question(self, question):
        # Prompt -> Parse
        prompt = f"{self.schema}\nQuestion: {question}"
        llm_json = self.mock_llm_parse(question)  # mock LLM
        parsed = json.loads(llm_json)
        return parsed

    def execute_query(self, parsed):
        # 3) Execute Pandas filter
        col = parsed["target_column"]
        val = parsed["filter_value"]

        mask = self.ae_df[col].astype(str).str.contains(val, case=False, na=False)
        filtered = self.ae_df[mask]

        ids = sorted(filtered["USUBJID"].dropna().astype(str).unique().tolist())

        return {
            "target_column": col,
            "filter_value": val,
            "unique_subject_count": len(ids),
            "subject_ids": ids
        }

    def ask(self, question):
        query = self.parse_question(question)
        result = self.execute_query(query)
        return {
            "question": question,
            "parsed_output": query,
            "result": result
        }