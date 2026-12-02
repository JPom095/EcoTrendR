
#' Calculate Monthly Environmental Statistics
#'
#' Aggregates daily environmental observations into
#' monthly averages or totals.
#'
#' @param data A data frame containing environmental data.
#' @param date A character string specifying the date column.
#' @param variables A character vector of numeric variables
#' to aggregate.
#' @param totals Optional character vector identifying variables
#' that should be summed rather than averaged.
#'
#' @return A data frame containing monthly environmental
#' statistics.
#'
#' @examples
#' example_data <- data.frame(
#'   date = as.Date("2020-01-01") + 0:9 * 30,
#'   temperature = c(70, 73, 72, 77, 76,
#'                   81, 79, 85, 83, 90)
#' )
#'
#' eco_monthly(
#'   example_data,
#'   "date",
#'   "temperature"
#' )
#'
#' @export

eco_monthly <- function(data, date, variables, totals = NULL) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  if (!date %in% names(data)) {
    stop("Date column not found.")
  }

  if (!all(variables %in% names(data))) {
    stop("One or more variables were not found.")
  }

  if (!all(sapply(data[variables], is.numeric))) {
    stop("All selected variables must be numeric.")
  }

  if (!all(totals %in% variables)) {
    stop("All totals must be included in variables.")
  }

  dates <- as.Date(data[[date]])

  if (anyNA(dates)) {
    stop("Date column contains missing or invalid dates.")
  }

  months <- format(dates, "%Y-%m")

  monthly_data <- data.frame(
    month = sort(unique(months))
  )

  for (variable in variables) {

    monthly_data[[variable]] <- vapply(
      monthly_data$month,
      function(m) {

        values <- data[[variable]][months == m]

        if (all(is.na(values))) {
          return(NA_real_)
        }

        if (variable %in% totals) {
          sum(values, na.rm = TRUE)
        } else {
          mean(values, na.rm = TRUE)
        }
      },
      numeric(1)
    )
  }

  return(monthly_data)
}
