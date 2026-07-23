# INNER JOIN USED
# import pandas as pd

# # --- 1. Load both filtered files -------------------------------------------
# desc_path   = "Filtered_DescriptionsAndRatings.xlsx"   # “job”, ratings, etc.
# resume_path = "Filtered_ResumeDataSet.xlsx"            # “Category”, resume text

# desc   = pd.read_excel(desc_path , sheet_name="Sheet1")
# resume = pd.read_excel(resume_path, sheet_name="Sheet1")

# # --- 2. Normalise the join keys (strip spaces, unify case) -----------------
# desc["job_clean"]      = desc["job"].str.strip().str.lower()
# resume["category_clean"] = resume["Category"].str.strip().str.lower()

# # --- 3. Merge on the common role using an **inner join** -------------------
# merged = desc.merge(
#     resume,
#     left_on="job_clean",
#     right_on="category_clean",
#     how="inner",
#     suffixes=("_ratings", "_resume")
# )

# # House‑keeping – drop helper columns if you prefer
# merged = merged.drop(columns=["job_clean", "category_clean"])

# # --- 4. Persist result ------------------------------------------------------
# merged.to_excel("Merged_BusinessAnalyst.xlsx", index=False)
# print(f"Merged file saved – {merged.shape[0]} rows × {merged.shape[1]} columns")

import pandas as pd

# --------------------------------------------------------------------------
# 1. Load the filtered files (only Dev Ops‑Engineer rows are present)
# --------------------------------------------------------------------------
desc_path   = "Filtered_DescriptionsAndRatings.xlsx"   # has “job” column
resume_path = "Filtered_ResumeDataSet.xlsx"            # has “Category” column

desc   = pd.read_excel(desc_path , sheet_name="Sheet1")
resume = pd.read_excel(resume_path, sheet_name="Sheet1")

# --------------------------------------------------------------------------
# 2. Clean & align the join keys
#    (strip whitespace / force lower‑case so they match exactly)
# --------------------------------------------------------------------------
desc["job_clean"]       = desc["job"].str.strip().str.lower()
resume["category_clean"] = resume["Category"].str.strip().str.lower()

# --------------------------------------------------------------------------
# 3. Inner‑join on the common Dev Ops‑Engineer key
# --------------------------------------------------------------------------
merged = desc.merge(
    resume,
    left_on="job_clean",
    right_on="category_clean",
    how="inner",
    suffixes=("_ratings", "_resume")
)

# Optional – drop helper columns if you no longer need them
merged = merged.drop(columns=["job_clean", "category_clean"])

# --------------------------------------------------------------------------
# 4. Write result to a new Excel file
# --------------------------------------------------------------------------
merged.to_excel("Merged_pmo.xlsx",index=False)
print(f"Merged file written with {merged.shape[0]} rows and {merged.shape[1]} columns.")

