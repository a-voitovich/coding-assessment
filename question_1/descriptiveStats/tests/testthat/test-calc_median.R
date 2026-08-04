test_that("calc_median works", {
  #normal case
  expect_equal(calc_median(c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)), 4.5)

  #NA values
  expect_equal(calc_median(c(2, 3.5, NA, 5)), 3.5)

  #empty vector
  expect_equal(calc_median(c()), NA)

  #Incorrect input
  expect_error(calc_median("coding is cool"), "x must be a numeric vector")
})
