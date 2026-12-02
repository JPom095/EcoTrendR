
#' Summarize Environmental Variables
#'
#' Calculates descriptive statistics for selected
#' environmental variables in a dataset.
#'
#' @param data A data frame containing environmental data.
#' @param variables A character vector specifying
#' numeric variables to summarize.
#'
#' @return A data frame containing the mean, median,
#' standard deviation, minimum, and maximum.
#'
#' @examples
#' eco_summary(airquality, c("Temp", "Wind"))
#'
#' @export

eco_summary <- function(data, variables) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  if (!all(variables %in% names(data))) {
    stop("One or more variables were not found.")
  }

  if (!all(sapply(data[variables], is.numeric))) {
    stop("All selected variables must be numeric.")
  }

  results <- data.frame(
    variable = variables,
    mean = sapply(data[variables], mean, na.rm = TRUE),
    median = sapply(data[variables], stats::median, na.rm = TRUE),
    sd = sapply(data[variables], stats::sd, na.rm = TRUE),
    min = sapply(data[variables], min, na.rm = TRUE),
    max = sapply(data[variables], max, na.rm = TRUE)
  )

  return(results)
}
