#' Calculate Mode
#'
#' @description
#' The value that appears most often in a data set, ignoring NA values.
#'  Returns NA if all values are unique. In the case of multiple modes, all modal values are returned. Returns NA for empty vectors.
#' @inheritParams calc_mean
#' @returns A single numeric value representing the mode. Returns NA for empty vectors or vector containing NA only.
#' @examples
#' calc_mode(c(1, 2, 3)) # Returns NA as all are unique
#' calc_mode(c(3, 3, NA, NA, 8)) # Returns 3, ignoring NA
#' calc_mode(c(3, 3, 5, 5, 8)) # Returns both 3 and 5
#' calc_mode(c()) # Empty vector returns NA
#' @export
calc_mode <- function(x) {
  if (length(x) == 0) return(NA)
  if (!is.numeric(x)) stop ("x must be a numeric vector")
  x <- x[!is.na(x)]
  if (length(x) == 0) return(NA)
  u <- unique(x)
  freq <- tabulate(match(x, u))
  max_freq <- max(freq)
  if (max_freq == 1) {
    return(NA)
  }
  u[freq == max_freq]
}
