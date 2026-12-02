#' Summarize a Climate Variable
#'
#' Calculates descriptive statistics for a selected
#' climate variable in a dataset.
#'
#' @param data A data frame containing climate data.
#' @param variable A character string specifying the
#' name of the variable to summarize.
#'
#' @return A summary containing the minimum, first
#' quartile, median, mean, third quartile, and maximum.
#'
#' @examples
#' climate_summary(airquality, "Temp")
#'
#' @export

climate_summary <- function(data, variable) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  if (!variable %in% names(data)) {
    stop("Variable not found in dataset.")
  }

  if (!is.numeric(data[[variable]])) {
    stop("Variable must be numeric.")
  }

  summary(data[[variable]])
}
