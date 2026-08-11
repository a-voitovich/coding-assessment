import json
import pandas as pd
from clinical_data_assistant import ClinicalTrialDataAgent

# Load ADAE dataset
ae_df = pd.read_csv("adae.csv")

# Create agent
agent = ClinicalTrialDataAgent(ae_df)

# 3 example queries
queries = [
    "Give me the subjects who had Adverse events of Moderate severity",
    "Which subjects experienced Headache?",
    "Show me subjects with adverse events in the Cardiac system"
]

for q in queries:
    print("\n==============================")
    output = agent.ask(q)
    print(json.dumps(output, indent=2))