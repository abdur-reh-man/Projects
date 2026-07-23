import pandas as pd

# Load ResumeDataSet (optional step for inspection)
resume_df = pd.read_excel('ResumeDataSet.xlsx')

# Load both sheets from the "Descriptions and Ratings.xlsx" file
excel_file = pd.ExcelFile('Descriptions and Ratings.xlsx')
desc_df = pd.read_excel(excel_file, sheet_name='Descriptions')
ratings_df = pd.read_excel(excel_file, sheet_name='Ratings')

# Rename the column 'Job Listing Title' in Descriptions to 'job' to match with Ratings
desc_df.rename(columns={'Job Listing Title': 'job'}, inplace=True)

# Perform an inner join on 'job' — only rows with matching job titles in both datasets will be included
merged_df = pd.merge(desc_df, ratings_df, on='job', how='inner')

# Save the result to a new Excel file
merged_df.to_excel('Merged_Descriptions_Ratings.xlsx', index=False)

print("✅ Merge completed using INNER JOIN.")
print("✅ Merged file saved as 'Merged_Descriptions_Ratings.xlsx'")
