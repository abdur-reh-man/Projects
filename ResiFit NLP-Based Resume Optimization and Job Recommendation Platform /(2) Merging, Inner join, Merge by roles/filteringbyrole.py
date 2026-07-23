# import pandas as pd

# # Load Excel files
# resume_df = pd.read_excel("ResumeDataSet.xlsx")
# desc_ratings_df = pd.read_excel("Descriptions and Ratings.xlsx")

# # Normalize and filter
# filtered_resume_df = resume_df[resume_df['Category'].str.strip().str.lower() == "business analyst"]
# filtered_desc_ratings_df = desc_ratings_df[desc_ratings_df['job'].str.strip().str.lower() == "business analyst"]

# # Save outputs if needed
# filtered_resume_df.to_excel("Filtered_ResumeDataSet.xlsx", index=False)
# filtered_desc_ratings_df.to_excel("Filtered_DescriptionsAndRatings.xlsx", index=False)

# print("Both datasets filtered and saved.")

# import pandas as pd

# # Load Excel files
# resume_df = pd.read_excel("ResumeDataSet.xlsx")
# desc_ratings_df = pd.read_excel("Descriptions and Ratings.xlsx")

# # Normalize and filter
# filtered_resume_df = resume_df[resume_df['Category'].str.strip().str.lower() == "devops engineer"]
# filtered_desc_ratings_df = desc_ratings_df[desc_ratings_df['job'].str.strip().str.lower() == "devops engineer"]

# # Save outputs if needed
# filtered_resume_df.to_excel("Filtered_ResumeDataSet.xlsx", index=False)
# filtered_desc_ratings_df.to_excel("Filtered_DescriptionsAndRatings.xlsx", index=False)

# print("Both datasets filtered and saved.")

import pandas as pd

# Load Excel files
resume_df = pd.read_excel("ResumeDataSetupdated.xlsx")
desc_ratings_df = pd.read_excel("Descriptions and Ratingsupdated.xlsx")

# Normalize and filter
filtered_resume_df = resume_df[resume_df['Category'].str.strip().str.lower() == "pmo"]
filtered_desc_ratings_df = desc_ratings_df[desc_ratings_df['job'].str.strip().str.lower() == "pmo"]

# Save outputs if needed
filtered_resume_df.to_excel("Filtered_ResumeDataSet.xlsx", index=False)
filtered_desc_ratings_df.to_excel("Filtered_DescriptionsAndRatings.xlsx", index=False)

print("Both datasets filtered and saved.")
