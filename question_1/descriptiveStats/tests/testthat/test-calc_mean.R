test_that("calc_mean works", {
  #normal case
  expect_equal(calc_mean(c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)), 4.3)

  #NA values
  expect_equal(calc_mean(c(2, 3.5, NA, 5)), 3.5)

  #empty vector
  expect_equal(calc_mean(c()), NA)

  #Incorrect input
  expect_error(calc_mean("coding is cool"), "x must be a numeric vector")

})
