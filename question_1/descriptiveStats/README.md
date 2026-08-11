
<!-- README.md is generated from README.Rmd. Please edit that file -->

# descriptiveStats

<!-- badges: start -->

<!-- badges: end -->

The goal of descriptiveStats is to make it simple to calculate various
stats for data sets, including mean, median, mode and quartiles.

## Installation

You can install the development version of descriptiveStats with:

``` r
# install.packages("pak")
pak::pak("a-voitovich/coding-assessment/question_1/descriptiveStats")
```

## Functions

- `calc_mean()` - calculates the mean, ignoring NA values
- `calc_median()` - calculates the median, ignoring NA values
- `calc_mode()` - calculates the mode, handles multiple modes
- `calc_q1()` - calculates the first quartile
- `calc_q3()` - calculates the third quartile
- `calc_iqr()` - calculates the interquartile range

## Example

This is a basic example which shows each statistic in use:

``` r
library(descriptiveStats)

x <- c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)

calc_mean(x)
#> [1] 4.3
calc_median(x)
#> [1] 4.5
calc_mode(x)
#> [1] 5
calc_q1(x)
#> [1] 2.25
calc_q3(x)
#> [1] 5
calc_iqr(x)
#> [1] 2.75
```
