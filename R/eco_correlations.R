
#' Calculate Environmental Correlations
#'
#' Calculates correlations between selected environmental
#' variables.
#'
#' @param data A data frame containing environmental data.
#' @param variables A character vector specifying numeric
#' variables to correlate.
#' @param method Correlation method: "pearson", "spearman",
#' or "kendall".
#'
#' @return A correlation matrix.
#'
#' @examples
#' eco_correlations(
#'   airquality,
#'   c("Temp", "Wind", "Ozone")
#' )
#'
#' @export

eco_correlations <- function(data, variables,
                             method = "pearson") {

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

  result <- stats::cor(
    data[variables],
    use = "pairwise.complete.obs",
    method = method
  )

  return(result)
}
