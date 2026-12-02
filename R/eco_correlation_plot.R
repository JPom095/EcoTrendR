
#' Visualize Environmental Correlations
#'
#' Creates a heatmap displaying correlations between
#' selected environmental variables.
#'
#' @param data A data frame containing environmental data.
#' @param variables A character vector specifying numeric
#' variables to correlate.
#' @param method Correlation method: "pearson", "spearman",
#' or "kendall".
#' @param title Optional character string specifying the plot title.
#'
#' @return A ggplot object displaying a correlation heatmap.
#'
#' @examples
#' eco_correlation_plot(
#'   airquality,
#'   c("Temp", "Wind", "Ozone")
#' )
#'
#' @export

eco_correlation_plot <- function(data, variables,
                                 method = "pearson",
                                 title = "Environmental Correlations") {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  if (length(variables) < 2) {
    stop("At least two variables are required.")
  }

  if (!all(variables %in% names(data))) {
    stop("One or more variables were not found.")
  }

  if (!all(sapply(data[variables], is.numeric))) {
    stop("All selected variables must be numeric.")
  }

  if (!method %in% c("pearson", "spearman", "kendall")) {
    stop("Invalid correlation method.")
  }

  correlations <- stats::cor(
    data[variables],
    use = "pairwise.complete.obs",
    method = method
  )

  plot_data <- as.data.frame(as.table(correlations))

  names(plot_data) <- c(
    "Variable1", "Variable2", "Correlation"
  )

  ggplot2::ggplot(
    plot_data,
    ggplot2::aes(
      x = Variable1,
      y = Variable2,
      fill = Correlation
    )
  ) +
    ggplot2::geom_tile(color = "white") +
    ggplot2::geom_text(
      ggplot2::aes(
        label = ifelse(
          is.na(Correlation),
          "NA",
          sprintf("%.2f", Correlation)
        )
      ),
      size = 4
    ) +
    ggplot2::scale_fill_gradient2(
      low = "blue",
      mid = "white",
      high = "red",
      midpoint = 0,
      limits = c(-1, 1),
      name = "Correlation"
    ) +
    ggplot2::labs(
      title = title,
      x = NULL,
      y = NULL
    ) +
    ggplot2::coord_fixed() +
    ggplot2::theme_minimal() +
    ggplot2::theme(
      axis.text.x = ggplot2::element_text(
        angle = 45,
        hjust = 1
      ),
      panel.grid = ggplot2::element_blank()
    )
}
