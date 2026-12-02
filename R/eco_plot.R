
#' Visualize Environmental Trends
#'
#' Creates a time-series plot of an environmental variable.
#'
#' @param data A data frame containing environmental data.
#' @param date A character string specifying the date column.
#' @param variable A character string specifying the numeric
#' environmental variable to visualize.
#' @param title Optional character string specifying the plot title.
#'
#' @return A ggplot object displaying the environmental variable
#' over time.
#'
#' @examples
#' example_data <- data.frame(
#'   date = as.Date("2020-01-01") + 0:9 * 30,
#'   temperature = c(70, 73, 72, 77, 76,
#'                   81, 79, 85, 83, 90)
#' )
#'
#' eco_plot(example_data, "date", "temperature")
#'
#' @export

eco_plot <- function(data, date, variable, title = NULL) {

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

  dates <- data[[date]]

  if (is.character(dates) &&
      all(grepl("^\\d{4}-\\d{2}$", dates[!is.na(dates)]))) {
    dates <- paste0(dates, "-01")
  }

  dates <- tryCatch(
    as.Date(dates),
    error = function(e) stop("Invalid date column.")
  )

  if (anyNA(dates)) {
    stop("Date column contains missing or invalid dates.")
  }

  plot_data <- data.frame(
    date = dates,
    value = data[[variable]]
  )

  plot_data <- plot_data[order(plot_data$date), ]

  if (is.null(title)) {
    title <- paste(variable, "Over Time")
  }

  ggplot2::ggplot(
    plot_data,
    ggplot2::aes(x = date, y = value)
  ) +
    ggplot2::geom_line(na.rm = TRUE) +
    ggplot2::labs(
      title = title,
      x = "Date",
      y = variable
    ) +
    ggplot2::theme_minimal()
}
