import pandas as pd

# List of Excel file paths (update the paths as per your local setup)
file_paths = [
    "Merged_BusinessAnalyst.xlsx",
    "Merged_DevOpsEngineer.xlsx",
    "Merged_HRexecutive.xlsx",
    "Merged_operationsmanager.xlsx",
    "Merged_pmo.xlsx",
    "Merged_salesassociate.xlsx",
    "Merged_softwaredeveloper.xlsx",
    "Merged_webdesigner.xlsx"
]

# Read and combine all data
all_data = []
for path in file_paths:
    try:
        df = pd.read_excel(path)
        all_data.append(df)
    except Exception as e:
        print(f"Error reading {path}: {e}")

# Concatenate all into one DataFrame
combined_df = pd.concat(all_data, ignore_index=True)

# Write to a single Excel file
combined_df.to_excel("Combined_AllRoles.xlsx", index=False)
