library(readxl)
BA<-read_excel("Merged_BusinessAnalyst.xlsx")
View(BA)

library(dplyr)
library(tidytext)
library(wordcloud)
library(tidyr)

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

#stopwords combined
all_stopwords<-bind_rows(
  stop_words,
  tibble(word=custom_stopwords,lexicon="custom"))

#Creating word counts
tokenised <- BA %>% 
  mutate(id=row_number()) %>% 
  unnest_tokens(word, `Job Description`) %>% 
  anti_join(all_stopwords, by="word")

word_counts <- tokenised %>% 
  count(word, sort=TRUE)

print(word_counts, n=663)

#creating wordclouds
wordcloud(words = word_counts$word,
          freq = word_counts$n,
          max.words = 100,
          colors = brewer.pal(8, "Dark2"))

#bigram generating
bigrams <- BA %>%
  mutate(id = row_number()) %>%
  unnest_tokens(bigram, `Job Description`, token = "ngrams", n = 2) %>%
  separate(bigram, into = c("word1", "word2")) %>%
  # Remove numeric-only tokens and stop words
  filter(!word1 %in% all_stopwords$word,
         !word2 %in% all_stopwords$word,
         !grepl("^\\d+$", word1),  # remove tokens like "75"
         !grepl("^\\d+$", word2)) %>%  # remove tokens like "000"
  unite(bigram, word1, word2, sep = " ") %>%
  count(bigram, sort = TRUE)


print(bigrams, n = 50)
# Generate word cloud for bigrams 
wordcloud(words = bigrams$bigram,
          freq = bigrams$n,
          max.words = 100,
          scale = c(3, 0.5),
          colors = brewer.pal(8, "Dark2"))



# Step 2: Generate trigrams
trigrams <- BA %>%
  mutate(id = row_number()) %>%
  unnest_tokens(trigram, `Job Description`, token = "ngrams", n = 3) %>%
  separate(trigram, into = c("word1", "word2", "word3")) %>%
  filter(
    !word1 %in% all_stopwords$word,
    !word2 %in% all_stopwords$word,
    !word3 %in% all_stopwords$word,
    !str_detect(word1, "\\d"),  # remove numbers
    !str_detect(word2, "\\d"),
    !str_detect(word3, "\\d")
  ) %>%
  unite(trigram, word1, word2, word3, sep = " ") %>%
  count(trigram, sort = TRUE)

# Step 3: Print top trigrams
print(trigrams, n = 30)
#trigram cloud
wordcloud(words = trigrams$trigram,
          freq = trigrams$n,
          max.words = 200,
          scale = c(1, 0.25),
          colors = brewer.pal(8, "Dark2"))
