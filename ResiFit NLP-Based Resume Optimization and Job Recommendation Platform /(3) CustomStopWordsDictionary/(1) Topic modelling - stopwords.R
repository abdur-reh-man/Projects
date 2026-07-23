library(readxl)
BA_topic<-read_excel("Merged_BusinessAnalyst.xlsx")
View(BA_topic)

library(dplyr)
library(tidytext)
library(wordcloud)
library(tidyr)

# Required Libraries
library(dplyr)
library(tidytext)
library(wordcloud)
library(tidyr)
library(topicmodels)
library(ggplot2)
library(tm)
library(scales)
library(forcats)
library(textstem)  # <-- NEW for lemmatization

#custom dictionary
custom_stopwords <- c(
  # Legal/Compliance
  "equal", "opportunity", "employer", "employment", "disability", "veteran", "status",
  "religion", "religious", "sex", "sexual", "race", "origin", "identity", "gender", "age",
  "marital", "color", "affirmative", "accommodations", "accommodation", "federal", "law",
  "compliance", "authorization", "disclose", "disclosed", "disclosure", "consideration",
  "sponsorship", "confidential", "privacy", "legal", "rights", "applicants",
  
  # Generic or Boilerplate
  "including", "required", "requirements", "skills", "experience", "apply", "click",
  "load", "information", "job", "company", "position", "details", "summary", "opportunities",
  "responsibilities", "support", "join", "future", "role", "team", "teams", "provide",
  "provided", "related", "description", "ensure", "ensuring", "environment", "employees",
  "functions", "function", "work", "working", "individuals", "individual", "level", "offered",
  "basis", "limited", "motivated", "offers", "offer", "serve", "serving", "supporting",
  
  # Locations & Organizations
  "california", "maryland", "illinois", "colorado", "columbia", "washington", "york",
  "united", "states", "district", "angeles", "minnesota", "nation", "national", "u.s",
  
  # Numeric/Token-like
  "75,000", "97,000", "162,700", "13,000", "1916", "2002", "2", "5", "26", "85,200",
  "401", "500", "365", "o365", "162700",
  
  # Redundant Terms
  "owners", "owner", "hired", "hiring", "employed", "employees", "entry", "application",
  "applications", "applicant", "candidates", "candidate", "button", "click", "site", "location",
  "locations", "submit", "submitter", "manuals", "manual", "note", "notes",
  
  # Generic Adjectives
  "excellent", "strong", "preferred", "competitive", "additional", "additionally", "successful",
  "exceptional", "related", "multiple", "wide", "diverse", "diversity", "equal", "available",
  "current", "new", "positive", "ongoing", "appropriate", "qualified", "applicable",
  
  # Generic Nouns
  "business", "services", "service", "product", "products", "clients", "customer", "customers",
  "support", "solutions", "tools", "technology", "technologies", "vision", "strategy", "strategic",
  
  # Other redundant/legal tokens
  "access", "button", "act", "laws", "civilian", "mission", "purpose", "documents", "document",
  "regarding", "resume", "veterans", "veteran", "share", "sharepoint", "contribute", "committed",
  "click", "link", "pdf", "guidelines", "posting", "attachments", "statement", "statements"
)

# Step 1: Combine stopwords
all_stopwords <- bind_rows(
  stop_words,
  tibble(word = custom_stopwords, lexicon = "custom")
)

# Step 2: Tokenize, Lemmatize, Clean
job_tokens <- BA %>%
  mutate(doc_id = row_number()) %>%
  unnest_tokens(word, `Job Description`) %>%
  mutate(word = lemmatize_words(word)) %>%  # <-- LEMMATIZATION
  anti_join(all_stopwords, by = "word") %>%
  filter(!str_detect(word, "\\d"))  # Remove numbers

# Step 3: Word count per document
word_counts <- job_tokens %>%
  count(doc_id, word, sort = TRUE)

# Step 4: Create Document-Term Matrix
dtm <- word_counts %>%
  cast_dtm(document = doc_id, term = word, value = n)

# Step 5: Fit LDA model
k <- 6
lda_model <- LDA(dtm, k = k, control = list(seed = 1234))

# Step 6: Extract Top Terms
topics <- tidy(lda_model, matrix = "beta")

top_terms <- topics %>%
  group_by(topic) %>%
  slice_max(beta, n = 8) %>%
  ungroup() %>%
  arrange(topic, -beta)

# Step 7: Visualize Topics
top_terms %>%
  mutate(term = fct_reorder(term, beta)) %>%
  ggplot(aes(term, beta, fill = factor(topic))) +
  geom_col(show.legend = FALSE) +
  facet_wrap(~ topic, scales = "free") +
  coord_flip() +
  labs(title = "Top Terms per Topic in Job Descriptions",
       x = NULL, y = "Importance (Beta)")


