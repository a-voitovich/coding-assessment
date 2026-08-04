#' Calculate arithmetic mean
#'
#' @description
#' Sums a set of numbers and divides total by how many numbers there are, ignoring NA values. Returns NA for empty vectors.
#' @param x A numeric vector
#' @returns A single numeric value representing the mean. Returns NA for empty vectors or vector containing NA only.
#' @examples
#' calc_mean(c(1, 2, 3)) # Returns 2
#' calc_mean(c(3, 3, NA, 5, 8)) # Returns 4.75
#' calc_mean(c()) # Empty vector returns NA
#' @export
calc_mean <- function(x) {
  if (length(x) == 0) return(NA)
  if (!is.numeric(x)) stop ("x must be a numeric vector")
  mean(x, na.rm = TRUE)
}
