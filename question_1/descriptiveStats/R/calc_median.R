#' Calculate Median
#'
#' @description
#' The middle number of a set of values when organised in order from smallest to largest, ignoring NA values.
#'  For even-length vectors, returns the average of the two middle values. Returns NA for empty vectors.
#' @inheritParams calc_mean
#' @returns A single numeric value representing the median. Returns NA for empty vectors or vector containing NA only.
#' @examples
#' calc_median(c(1, 2, 3)) # Returns 2
#' calc_median(c(3, 3, NA, 5, 8)) # Returns 4, averaging two middle values and ignoring NA
#' calc_median(c()) # Empty vector returns NA
#' @importFrom stats median
#' @export
calc_median <- function(x) {
  if (length(x) == 0) return(NA)
  if (!is.numeric(x)) stop ("x must be a numeric vector")
  median(x, na.rm = TRUE)
}
