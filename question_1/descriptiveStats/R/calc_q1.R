#' Calculate First Quartile
#'
#' @description
#' Calculates the 25th percentile of a data set, ignoring NA values. Returns NA for empty vectors.
#' @inheritParams calc_mean
#' @returns A single numeric value representing Q1. Returns NA for empty vectors or vector containing NA only.
#' @examples
#' calc_q1(c(1, 2, 3, 4, 5)) # Returns 2
#' calc_q1(c(1, 2, 3, NA, 4, 5)) # Returns 2, ignoring NA
#' calc_q1(c()) # Empty vector returns NA
#' @importFrom stats quantile
#' @export
calc_q1 <- function(x) {
  if (length(x) == 0) return(NA)
  if (!is.numeric(x)) stop ("x must be a numeric vector")
  unname(quantile(x, 0.25, na.rm = TRUE))
}
