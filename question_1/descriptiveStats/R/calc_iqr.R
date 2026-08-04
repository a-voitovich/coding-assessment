#' Calculate Interquartile Range
#'
#' @description
#' Calculates the difference between the 75th percentile and the 25th percentile of a data set, ignoring NA values. Returns NA for empty vectors.
#' @inheritParams calc_mean
#' @returns A single numeric value representing the IQR. Returns NA for empty vectors or vector containing NA only.
#' @examples
#' calc_iqr(c(1, 2, 3, 4, 5)) # Returns 2
#' calc_iqr(c(1, 2, 3, NA, 4, 5)) #Returns 2, ignoring NA
#' calc_iqr(c()) # Empty vector returns NA
#' @export
calc_iqr <- function(x) {
  if (length(x) == 0) return(NA)
  if (!is.numeric(x)) stop ("x must be a numeric vector")
  calc_q3(x) - calc_q1(x)
}
