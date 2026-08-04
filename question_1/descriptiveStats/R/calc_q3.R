#' Calculate Third Quartile
#'
#' @description
#' Calculates the 75th percentile of a data set, ignoring NA values. Returns NA for empty vectors.
#' @inheritParams calc_mean
#' @returns A single numeric value representing Q3. Returns NA for empty vectors or vector containing NA only.
#' @examples
#' calc_q3(c(1, 2, 3, 4, 5)) # Returns 4
#' calc_q3(c(1, 2, 3, NA, 4, 5)) # Returns 4, ignoring NA
#' calc_q3(c()) # Empty vector returns NA
#' @importFrom stats quantile
#' @export
calc_q3 <- function(x) {
  if (length(x) == 0) return(NA)
  if (!is.numeric(x)) stop ("x must be a numeric vector")
  unname(quantile(x, 0.75, na.rm = TRUE))
}
