# Load required libraries
library(readxl)
library(dplyr)
library(tidytext)
library(wordcloud)
library(tidyr)
library(stringr)
library(tm)
library(reshape2)
library(RColorBrewer)

# File paths for each role
roles_files <- list(
  "Business Analyst" = "Merged_BusinessAnalyst.xlsx",
  "DevOps Engineer" = "Merged_DevOpsEngineer.xlsx",
  "HR Executive" = "Merged_HRexecutive.xlsx",
  "Operations Manager" = "Merged_operationsmanager.xlsx",
  "PMO" = "Merged_pmo.xlsx",
  "Sales Associate" = "Merged_salesassociate.xlsx",
  "Software Developer" = "Merged_softwaredeveloper.xlsx",
  "Web Designer" = "Merged_webdesigner.xlsx"
)

# Initialize empty data frame
combined_data <- data.frame()

# Load each Excel file one at a time to avoid memory overflow
for (role in names(roles_files)) {
  message("Reading: ", role)
  # Read only necessary columns (read full then filter in case headers vary)
  temp <- read_excel(roles_files[[role]], .name_repair = "minimal")
  
  # Make sure column names are consistent
  if (!"Job Description" %in% colnames(temp)) {
    stop(paste("Missing 'Job Description' in:", roles_files[[role]]))
  }
  
  temp <- temp %>% select(`Job Description`)
  temp$role <- role
  
  combined_data <- bind_rows(combined_data, temp)
  gc()  # free memory
}

# Custom stopwords
custom_stopwords <- c(
  "job", "description", "skills", "apply", "requirements", "role", "support",
  "team", "company", "position", "experience", "including", "business", "services",
  "products", "tools", "click", "technology", "join", "summary", "details"
)

# Combine with default stopwords
all_stopwords <- bind_rows(stop_words, tibble(word = custom_stopwords, lexicon = "custom"))

# Tokenize, clean, and filter
tokens <- combined_data %>%
  filter(!is.na(`Job Description`)) %>%
  unnest_tokens(word, `Job Description`) %>%
  filter(!str_detect(word, "\\d")) %>%
  anti_join(all_stopwords, by = "word") %>%
  filter(str_length(word) > 2)

# Word frequency per role
word_counts <- tokens %>%
  count(role, word, sort = TRUE)

# Top 50 words per role
top_words <- word_counts %>%
  group_by(role) %>%
  top_n(50, n) %>%
  ungroup()

# Restrict vocabulary to top 500 total
top_vocab <- top_words %>%
  group_by(word) %>%
  summarise(total = sum(n)) %>%
  arrange(desc(total)) %>%
  slice_head(n = 500)

# Filter again based on shared vocabulary
top_words_limited <- top_words %>%
  semi_join(top_vocab, by = "word")

# Create efficient word matrix
word_matrix <- acast(top_words_limited, word ~ role, value.var = "n", fill = 0)

# Comparison cloud
comparison.cloud(word_matrix,
                 max.words = 200,
                 random.order = FALSE,
                 colors = brewer.pal(ncol(word_matrix), "Dark2"),
                 title.size = 1.5)
