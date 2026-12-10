# Summarise the last-follow-up effect for each level of a grouping column.
# In: a data frame and a grouping column. Out: n, mean, SD, median, IQR.
summarise_effect <- function(data, group_var) {
  data |>
    group_by(group = as.character({{ group_var }})) |>
    summarise(
      n = n(),
      mean_effect = mean(effect_last),
      sd_effect = sd(effect_last),
      median_effect = median(effect_last),
      iqr_effect = IQR(effect_last)
    )
}

# Turn a p-value into text. In: a number. Out: "< 0.001" or "= 0.123".
format_p <- function(p) {
  if (p < 0.001) "< 0.001" else paste("=", sprintf("%.3f", p))
}

# Round a number and keep trailing zeros. In: a number and digits.
# Out: text such as "0.70".
round_text <- function(x, digits = 2) {
  sprintf(paste0("%.", digits, "f"), x)
}
