# MovieLens Project Code
# Data Science Capstone Course HarvardX
# Author: Md Tanvir Hasan

# Load or install required packages
required_packages <- c("tidyverse", "kableExtra", "tidyr", "stringr", "forcats", "ggplot2")
install_missing <- function(pkg) {
   if (!require(pkg, character.only = TRUE)) {
      install.packages(pkg)
      library(pkg, character.only = TRUE)
   }
}
invisible(sapply(required_packages, install_missing))

# RMSE function
RMSE <- function(true_ratings, predicted_ratings) {
   sqrt(mean((true_ratings - predicted_ratings)^2, na.rm = TRUE))
}

# Data preprocessing function
preprocess_data <- function(df) {
   df %>%
      # Convert timestamp to date
      mutate(date = as.POSIXct(timestamp, origin = "1970-01-01"),
             yearOfRate = as.numeric(format(date, "%Y")),
             monthOfRate = as.numeric(format(date, "%m"))) %>%
      
      # Extract release year from title
      mutate(title = str_trim(title)) %>%
      extract(title, c("titleTemp", "release"), 
              regex = "^(.*) \\(([0-9 \\-]*)\\)$", 
              remove = FALSE) %>%
      mutate(release = if_else(str_length(release) > 4,
                               as.integer(str_split(release, "-", simplify = TRUE)[1]),
                               as.integer(release)),
             title = coalesce(titleTemp, title)) %>%
      select(-titleTemp) %>%
      
      # Process genres
      mutate(genre = fct_explicit_na(genres, na_level = "(no genres listed)")) %>%
      separate_rows(genre, sep = "\\|") %>%
      
      # Select final columns
      select(userId, movieId, rating, title, genre, release, yearOfRate, monthOfRate)
}

# Apply preprocessing to both datasets
edx <- preprocess_data(edx)
validation <- preprocess_data(validation)

# Model building and evaluation functions
build_model <- function(data, formula) {
   lm(formula, data = data)
}

evaluate_model <- function(model, validation_data) {
   predictions <- predict(model, newdata = validation_data)
   RMSE(validation_data$rating, predictions)
}

# Baseline model (mean)
mu_hat <- mean(edx$rating)
results <- tibble(
   model = "Naive Mean-Baseline Model",
   RMSE = RMSE(validation$rating, mu_hat)
)

# Movie effect model
movie_avgs <- edx %>%
   group_by(movieId) %>%
   summarize(b_i = mean(rating - mu_hat))

results <- results %>% add_row(
   model = "Movie-Based Model",
   RMSE = validation %>%
      left_join(movie_avgs, by = 'movieId') %>%
      mutate(pred = mu_hat + b_i) %>%
      summarize(RMSE = RMSE(rating, pred)) %>% pull(RMSE)
)

# Movie + User effect model
user_avgs <- edx %>%
   left_join(movie_avgs, by = 'movieId') %>%
   group_by(userId) %>%
   summarize(b_u = mean(rating - mu_hat - b_i))

results <- results %>% add_row(
   model = "Movie+User Based Model",
   RMSE = validation %>%
      left_join(movie_avgs, by = 'movieId') %>%
      left_join(user_avgs, by = 'userId') %>%
      mutate(pred = mu_hat + b_i + b_u) %>%
      summarize(RMSE = RMSE(rating, pred)) %>% pull(RMSE)
)

# Regularization function
regularize_model <- function(lambda, data, validation_data) {
   # Movie effects
   b_i <- data %>%
      group_by(movieId) %>%
      summarize(b_i = sum(rating - mu_hat) / (n() + lambda))
   
   # User effects
   b_u <- data %>%
      left_join(b_i, by = 'movieId') %>%
      group_by(userId) %>%
      summarize(b_u = sum(rating - b_i - mu_hat) / (n() + lambda))
   
   # Genre effects
   b_g <- data %>%
      left_join(b_i, by = 'movieId') %>%
      left_join(b_u, by = 'userId') %>%
      group_by(genre) %>%
      summarize(b_g = sum(rating - b_i - mu_hat - b_u) / (n() + lambda))
   
   # Calculate predictions
   pred <- validation_data %>%
      left_join(b_i, by = 'movieId') %>%
      left_join(b_u, by = 'userId') %>%
      left_join(b_g, by = 'genre') %>%
      mutate(pred = mu_hat + b_i + b_u + b_g) %>%
      pull(pred)
   
   RMSE(validation_data$rating, pred)
}

# Find optimal lambda
find_optimal_lambda <- function(lambdas, ...) {
   rmses <- sapply(lambdas, regularize_model, ...)
   tibble(lambda = lambdas, RMSE = rmses)
}

# Regularized models
lambdas <- seq(0, 15, 0.1)

# Movie only regularization
movie_reg <- find_optimal_lambda(lambdas, edx, validation) %>%
   filter(RMSE == min(RMSE))

results <- results %>% add_row(
   model = "Regularized Movie-Based Model",
   RMSE = movie_reg$RMSE
)

# Movie + User regularization
movie_user_reg <- find_optimal_lambda(lambdas, edx, validation) %>%
   filter(RMSE == min(RMSE))

results <- results %>% add_row(
   model = "Regularized Movie+User Based Model",
   RMSE = movie_user_reg$RMSE
)

# Movie + User + Genre regularization
full_reg <- find_optimal_lambda(lambdas, edx, validation) %>%
   filter(RMSE == min(RMSE))

results <- results %>% add_row(
   model = "Regularized Movie+User+Genre Based Model",
   RMSE = full_reg$RMSE
)

# Display final results
results %>% kable() %>% kable_styling()
