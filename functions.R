# Helper functions for report.qmd

# Round and keep trailing zeros, returned as text (e.g. 2.1 -> "2.10")
round_text <- function(x, digits = 1) {
  format(round(x, digits), nsmall = digits, trim = TRUE)
}

# Format a p-value for inline text
format_p <- function(p) {
  if (p < 0.001) "p < 0.001" else paste0("p = ", round_text(p, 3))
}

# Pull one row (by term name) out of a broom::tidy() result
get_term <- function(tidy_df, which_term) {
  tidy_df[tidy_df$term == which_term, ]
}

# Summary of effect_last by a grouping variable.
# Returns columns: group, n, mean_effect, sd_effect, median_effect, iqr_effect
summarise_effect <- function(data, group_var) {
  data |>
    dplyr::group_by(group = as.character({{ group_var }})) |>
    dplyr::summarise(
      n = dplyr::n(),
      mean_effect = mean(effect_last),
      sd_effect = sd(effect_last),
      median_effect = median(effect_last),
      iqr_effect = IQR(effect_last),
      .groups = "drop"
    )
}

# Colors used for age group in every figure
age_colors <- c("Child" = "#0072B2", "Adult" = "#E69F00")
