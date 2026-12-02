
#' Analyze Environmental Trends
#'
#' Fits a linear regression model to evaluate changes
#' in an environmental variable over time.
#'
#' @param data A data frame containing environmental data.
#' @param date A character string specifying the date column.
#' @param variable A character string specifying the numeric
#' environmental variable to analyze.
#'
#' @return An object of class eco_trend containing the
#' regression model, estimated annual trend, R-squared,
#' p-value, and observation count.
#'
#' @examples
#' example_data <- data.frame(
#'   date = as.Date("2000-01-01") + 0:9 * 365,
#'   temperature = c(70, 71, 72, 73, 74, 75, 76, 77, 78, 79)
#' )
#' eco_trend(example_data, "date", "temperature")
#'
#' @export

eco_trend <- function(data, date, variable) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  if (!date %in% names(data)) {
    stop("Date column not found.")
  }

  if (!variable %in% names(data)) {
    stop("Environmental variable not found.")
  }

  if (!is.numeric(data[[variable]])) {
    stop("Environmental variable must be numeric.")
  }

  dates <- as.Date(data[[date]])
  values <- data[[variable]]

  valid <- !is.na(dates) & is.finite(values)

  dates <- dates[valid]
  values <- values[valid]

  if (length(values) < 3) {
    stop("At least three valid observations are required.")
  }

  time <- as.numeric(
    dates - min(dates)
  ) / 365.25

  model <- stats::lm(values ~ time)

  model_summary <- summary(model)

  result <- list(
    variable = variable,
    model = model,
    observations = length(values),
    start_date = min(dates),
    end_date = max(dates),
    annual_trend = unname(stats::coef(model)[2]),
    r_squared = model_summary$r.squared,
    p_value = model_summary$coefficients[2, 4]
  )

  class(result) <- "eco_trend"

  return(result)
}


#' Print Environmental Trend Results
#'
#' Displays the results of an environmental trend analysis.
#'
#' @param x An object of class eco_trend.
#' @param ... Additional arguments.
#'
#' @return The original object, invisibly.
#'
#' @export

print.eco_trend <- function(x, ...) {

  cat("\nEnvironmental Trend Analysis\n")
  cat("----------------------------\n")

  cat("Variable:", x$variable, "\n")
  cat("Observations:", x$observations, "\n")

  cat("Period:", as.character(x$start_date),
      "to", as.character(x$end_date), "\n")

  cat("\nAnnual Trend:", round(x$annual_trend, 4), "\n")
  cat("R-squared:", round(x$r_squared, 4), "\n")
  cat("P-value:", signif(x$p_value, 4), "\n")

  if (x$p_value < 0.05) {
    cat("Result: Statistically significant trend\n")
  } else {
    cat("Result: No statistically significant trend\n")
  }

  invisible(x)
}
