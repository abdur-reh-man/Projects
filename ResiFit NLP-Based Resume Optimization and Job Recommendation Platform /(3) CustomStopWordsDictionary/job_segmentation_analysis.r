### Robust Job Segmentation Analysis
# Load Required Libraries
library(readxl)
library(dplyr)
library(tidytext)
library(wordcloud)
library(tidyr)
library(ggplot2)
library(topicmodels)
library(tm)
library(scales)
library(forcats)
library(textstem)  # For lemmatization
library(textdata)   # For sentiment lexicons
library(stringr)    # For string manipulation

# Set seed for reproducibility
set.seed(123)

# Create output directory for results if it doesn't exist
if (!dir.exists("job_analysis_results")) {
  dir.create("job_analysis_results")
}

### First examine the structure of the Excel file
examine_excel_file <- function(file_path) {
  # Get sheet names
  sheet_names <- excel_sheets(file_path)
  cat("Excel file contains the following sheets:", paste(sheet_names, collapse=", "), "\n")
  
  # Read the first few rows to examine structure
  first_sheet_data <- read_excel(file_path, sheet = 1, n_max = 5)
  
  # Display column names
  cat("\nColumns in the first sheet:\n")
  column_names <- colnames(first_sheet_data)
  for(i in 1:length(column_names)) {
    cat(i, ": ", column_names[i], "\n", sep="")
  }
  
  return(list(
    sheet_names = sheet_names,
    column_names = column_names,
    sample_data = first_sheet_data
  ))
}

### Get job categories based on user-selected column
get_job_categories <- function(file_path, category_column) {
  # Read the category column
  data <- read_excel(file_path, sheet = 1)
  
  # Check if column exists
  if(!(category_column %in% colnames(data))) {
    stop("Selected column does not exist in the data")
  }
  
  # Get unique categories
  unique_categories <- unique(data[[category_column]])
  
  # Remove NA values
  unique_categories <- unique_categories[!is.na(unique_categories)]
  
  return(unique_categories)
}

### Function to analyze a specific job category
analyze_job_category <- function(file_path, job_category, category_column, description_column) {
  cat("\n\n=======================\n")
  cat(paste("ANALYZING JOB CATEGORY:", job_category))
  cat("\n=======================\n")
  
  # Create directory for this category
  # Clean job category name for file system
  safe_category_name <- gsub("[^a-zA-Z0-9]", "_", job_category)
  category_dir <- paste0("job_analysis_results/", safe_category_name)
  if (!dir.exists(category_dir)) {
    dir.create(category_dir, recursive = TRUE)
  }
  
  # Read only rows for this job category
  tryCatch({
    cat("Reading data for category:", job_category, "\n")
    
    category_data <- read_excel(file_path, sheet = 1) %>%
                      filter(!!sym(category_column) == job_category)
    
    # Print sample size
    cat(paste("Number of job descriptions analyzed:", nrow(category_data), "\n"))
    
    if(nrow(category_data) == 0) {
      cat("No data found for this category. Skipping.\n")
      return(NULL)
    }
    
    # Check if description column exists
    if(!(description_column %in% colnames(category_data))) {
      cat("Warning: Selected description column not found. Available columns:", 
          paste(colnames(category_data), collapse=", "), "\n")
      stop("Description column not found")
    }
    
    # Rename the description column to a standardized name for processing
    category_data <- category_data %>% 
      rename(job_description = !!description_column)
    
    # Custom dictionary of stopwords
    custom_stopwords <- c(
      # Legal/Compliance
      "equal", "opportunity", "employer", "employment", "disability", "veteran", "status",
      "religion", "religious", "sex", "sexual", "race", "origin", "identity", "gender", "age",
      "marital", "color", "affirmative", "accommodations", "accommodation", "federal", "law",
      
      # Generic or Boilerplate
      "including", "required", "requirements", "skills", "experience", "apply", "click",
      "load", "information", "job", "company", "position", "details", "summary", "opportunities",
      "responsibilities", "support", "join", "future", "role", "team", "teams", "provide"
    )
    
    # Combine with standard stopwords
    all_stopwords <- bind_rows(
      stop_words,
      tibble(word = custom_stopwords, lexicon = "custom")
    )
    
    # Tokenize and clean job descriptions
    cat("Tokenizing and cleaning job descriptions...\n")
    job_tokens <- category_data %>%
      mutate(doc_id = row_number()) %>%
      unnest_tokens(word, job_description) %>%
      mutate(word = lemmatize_words(word)) %>%  # Lemmatization
      anti_join(all_stopwords, by = "word") %>%
      filter(!str_detect(word, "\\d"))  # Remove numbers
    
    # Count words per document
    word_counts <- job_tokens %>%
      count(word, sort = TRUE) %>%
      rename(freq = n)  # Rename for consistency
    
    # Print top 20 most frequent words
    cat("\nTop 20 Most Frequent Words:\n")
    print(head(word_counts, 20))
    
    # Save text file with top words
    write.table(
      head(word_counts, 50), 
      file = paste0(category_dir, "/", safe_category_name, "_top_words.txt"),
      row.names = FALSE
    )
    
    ### Word Cloud Visualization
    cat("\nGenerating word cloud...\n")
    
    # Save word cloud to PNG file
    if(nrow(word_counts) > 0) {
      png(paste0(category_dir, "/", safe_category_name, "_wordcloud.png"), width = 800, height = 600)
      wordcloud(
        words = word_counts$word,
        freq = word_counts$freq, 
        max.words = 100,
        min.freq = 2,
        random.order = FALSE,
        colors = brewer.pal(8, "Dark2")
      )
      dev.off()
      cat("Word cloud saved\n")
    } else {
      cat("Not enough words for word cloud\n")
    }
    
    ### Sentiment Analysis using Multiple Lexicons
    
    ## 1. NRC Lexicon (emotions)
    cat("\nPerforming sentiment analysis with NRC lexicon...\n")
    nrc_sentiments <- job_tokens %>%
      inner_join(get_sentiments("nrc"), by = "word") %>%
      count(sentiment) %>%
      mutate(sentiment = fct_reorder(sentiment, n))
    
    # Save NRC sentiment plot
    if(nrow(nrc_sentiments) > 0) {
      p1 <- ggplot(nrc_sentiments, aes(x = sentiment, y = n, fill = sentiment)) +
        geom_col(show.legend = FALSE) +
        coord_flip() +
        labs(
          title = paste(job_category, "- NRC Sentiment Analysis"),
          x = "Sentiment",
          y = "Count"
        ) +
        theme_minimal()
      
      ggsave(paste0(category_dir, "/", safe_category_name, "_nrc_sentiment.png"), p1, width = 8, height = 6)
      cat("NRC sentiment plot saved\n")
    } else {
      cat("No NRC sentiment data found\n")
    }
    
    ## 2. AFINN Lexicon (numeric sentiment scores)
    cat("\nPerforming sentiment analysis with AFINN lexicon...\n")
    afinn_sentiments <- job_tokens %>%
      inner_join(get_sentiments("afinn"), by = "word")
    
    # Count sentiment value occurrences
    afinn_counts <- afinn_sentiments %>%
      count(value) %>%
      arrange(value)
    
    cat("\nAFINN Sentiment Value Counts:\n")
    print(afinn_counts)
    
    # Top words with their sentiment scores
    top_afinn_words <- afinn_sentiments %>%
      count(word, value) %>%
      slice_max(n, n = 30) %>%
      arrange(desc(n))
    
    cat("\nTop words with AFINN sentiment scores:\n")
    print(head(top_afinn_words, 20))
    
    # Visualize AFINN sentiments
    if(nrow(afinn_sentiments) > 0) {
      afinn_plot <- afinn_sentiments %>%
        count(word, value) %>%
        group_by(value) %>%
        slice_max(n, n = 10) %>%
        ungroup() %>%
        mutate(word = fct_reorder(word, n))
      
      p2 <- ggplot(afinn_plot, aes(x = word, y = n, fill = as.factor(value))) +
        geom_col(show.legend = TRUE) +
        facet_wrap(~ value, scales = "free") +
        coord_flip() +
        labs(
          title = paste(job_category, "- AFINN Sentiment Word Counts"),
          x = "Words",
          y = "Count",
          fill = "Sentiment Value"
        ) +
        theme_minimal()
      
      ggsave(paste0(category_dir, "/", safe_category_name, "_afinn_sentiment.png"), p2, width = 10, height = 8)
      cat("AFINN sentiment plot saved\n")
    } else {
      cat("No AFINN sentiment data found\n")
    }
    
    ### Topic Modeling
    cat("\nPerforming Topic Modeling...\n")
    
    # Create Document-Term Matrix (DTM)
    if(nrow(job_tokens) > 0) {
      dtm_jobs <- job_tokens %>%
        count(word, doc_id) %>%
        cast_dtm(doc_id, word, n)
      
      # Check if we have enough documents for topic modeling
      if(dim(dtm_jobs)[1] >= 5) {
        # Run LDA model with optimal k topics (5 in this example, adjust as needed)
        k_topics <- min(5, dim(dtm_jobs)[1] - 1)  # Ensure k is less than number of documents
        lda_model <- LDA(
          dtm_jobs,
          k = k_topics,
          method = "Gibbs",
          control = list(seed = 42, iter = 1000)
        )
        
        # Extract top terms for each topic
        top_terms <- tidy(lda_model, matrix = "beta") %>%
          group_by(topic) %>%
          slice_max(beta, n = 15) %>%
          ungroup() %>%
          arrange(topic, -beta)
        
        cat("\nTop terms for each topic:\n")
        topics_matrix <- terms(lda_model, 10)
        print(topics_matrix)
        
        # Save topic terms to file
        write.table(
          topics_matrix, 
          file = paste0(category_dir, "/", safe_category_name, "_topic_terms.txt"),
          row.names = TRUE
        )
        
        # Visualize topic-term distribution
        p3 <- top_terms %>%
          mutate(term = fct_reorder(term, beta)) %>%
          ggplot(aes(term, beta, fill = factor(topic))) +
          geom_col(show.legend = FALSE) +
          facet_wrap(~ topic, scales = "free") +
          coord_flip() +
          labs(
            title = paste(job_category, "- Top Terms per Topic"),
            x = NULL,
            y = "Term Probability (Beta)"
          ) +
          theme_minimal()
        
        ggsave(paste0(category_dir, "/", safe_category_name, "_topic_model.png"), p3, width = 10, height = 8)
        cat("Topic model visualization saved\n")
      } else {
        cat("Not enough documents for topic modeling\n")
      }
    } else {
      cat("Not enough tokens for topic modeling\n")
    }
    
    # Save summary data
    summary_data <- list(
      category = job_category,
      count = nrow(category_data),
      top_words = head(word_counts, 20),
      nrc_sentiments = nrc_sentiments,
      afinn_counts = afinn_counts
    )
    
    # Save summary as RDS for later use
    saveRDS(summary_data, paste0(category_dir, "/", safe_category_name, "_summary.rds"))
    
    cat("Analysis completed for", job_category, "\n")
    return(summary_data)
  }, error = function(e) {
    cat("ERROR analyzing", job_category, ":", e$message, "\n")
    return(NULL)
  })
}

# Main execution
cat("Enter the full path to your Excel file:\n")
file_path <- readline(prompt = "File path: ")

if (file_path == "") {
  # Use default path for testing
  file_path <- "Combined_AllRoles.xlsx"
  cat("Using default path:", file_path, "\n")
}

# Examine the Excel file structure
tryCatch({
  cat("\nExamining Excel file structure...\n")
  file_info <- examine_excel_file(file_path)
  
  # Ask user to select category column
  cat("\nWhich column contains the job categories? Enter the column number:\n")
  category_column_index <- as.integer(readline(prompt = "Column number: "))
  
  if(is.na(category_column_index) || category_column_index < 1 || category_column_index > length(file_info$column_names)) {
    stop("Invalid column number")
  }
  
  category_column <- file_info$column_names[category_column_index]
  cat("Selected category column:", category_column, "\n")
  
  # Ask user to select description column
  cat("\nWhich column contains the job descriptions? Enter the column number:\n")
  description_column_index <- as.integer(readline(prompt = "Column number: "))
  
  if(is.na(description_column_index) || description_column_index < 1 || description_column_index > length(file_info$column_names)) {
    stop("Invalid column number")
  }
  
  description_column <- file_info$column_names[description_column_index]
  cat("Selected description column:", description_column, "\n")
  
  # Get job categories
  cat("\nReading job categories from file...\n")
  job_categories <- get_job_categories(file_path, category_column)
  cat("Found", length(job_categories), "unique job categories\n")
  
  # If too many categories, ask if user wants to limit
  if(length(job_categories) > 10) {
    cat("\nThere are", length(job_categories), "job categories. Processing all may take a long time.\n")
    cat("How many categories would you like to process? (Enter a number, or 0 for all)\n")
    limit <- as.integer(readline(prompt = "Number of categories: "))
    
    if(!is.na(limit) && limit > 0 && limit < length(job_categories)) {
      job_categories <- job_categories[1:limit]
      cat("Will process the first", limit, "categories\n")
    }
  }
  
  # Display categories to be processed
  cat("\nWill process the following categories:\n")
  for(i in 1:length(job_categories)) {
    cat(i, ": ", job_categories[i], "\n", sep="")
  }
  
  # Process each job category
  results_list <- list()
  for (category in job_categories) {
    cat("\nProcessing category:", category, "\n")
    # Clear memory before processing each category
    gc()
    
    results_list[[category]] <- analyze_job_category(file_path, category, category_column, description_column)
  }
  
  # Count successful analyses
  successful_analyses <- sum(!sapply(results_list, is.null))
  cat("\nSuccessfully analyzed", successful_analyses, "out of", length(job_categories), "job categories\n")
  
  # Create comparison visualizations if multiple categories were successful
  if(successful_analyses > 1) {
    cat("\nCreating comparison visualizations...\n")
    
    # Collect sentiment data for comparison
    valid_categories <- names(results_list)[!sapply(results_list, is.null)]
    
    if(length(valid_categories) > 0) {
      # Collect NRC sentiment data
      emotion_comparison <- data.frame(
        category = character(),
        sentiment = character(),
        count = numeric(),
        stringsAsFactors = FALSE
      )
      
      for(category in valid_categories) {
        if(!is.null(results_list[[category]]$nrc_sentiments)) {
          temp_df <- results_list[[category]]$nrc_sentiments %>%
            mutate(category = category) %>%
            select(category, sentiment, n)
          
          colnames(temp_df)[3] <- "count"  # Rename n to count for consistency
          
          emotion_comparison <- rbind(emotion_comparison, temp_df)
        }
      }
      
      if(nrow(emotion_comparison) > 0) {
        # Filter for positive emotions only
        positive_emotions <- emotion_comparison %>%
          filter(sentiment %in% c("trust", "joy", "anticipation", "surprise"))
        
        if(nrow(positive_emotions) > 0) {
          p4 <- ggplot(positive_emotions, aes(x = category, y = count, fill = sentiment)) +
            geom_col(position = "dodge") +
            coord_flip() +
            theme_minimal() +
            labs(
              title = "Positive Emotional Content Across Job Categories",
              x = "Job Category",
              y = "Count",
              fill = "Emotion"
            )
          
          ggsave("job_analysis_results/positive_emotions_comparison.png", p4, width = 12, height = 8)
          cat("Positive emotions comparison saved\n")
        }
        
        # Filter for negative emotions
        negative_emotions <- emotion_comparison %>%
          filter(sentiment %in% c("fear", "anger", "disgust", "sadness"))
        
        if(nrow(negative_emotions) > 0) {
          p5 <- ggplot(negative_emotions, aes(x = category, y = count, fill = sentiment)) +
            geom_col(position = "dodge") +
            coord_flip() +
            theme_minimal() +
            labs(
              title = "Negative Emotional Content Across Job Categories",
              x = "Job Category",
              y = "Count",
              fill = "Emotion"
            )
          
          ggsave("job_analysis_results/negative_emotions_comparison.png", p5, width = 12, height = 8)
          cat("Negative emotions comparison saved\n")
        }
      }
    }
  }
  
  cat("\nAnalysis complete. All results saved in the job_analysis_results directory.\n")
}, error = function(e) {
  cat("ERROR:", e$message, "\n")
})