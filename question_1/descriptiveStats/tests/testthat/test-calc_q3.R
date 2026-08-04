test_that("calc_q3 works", {
  #normal case
  expect_equal(calc_q3(c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)), 5)

  #NA values
  expect_equal(calc_q3(c(1, 2, NA, 5, 3, 4)), 4)

  #empty vector
  expect_equal(calc_q3(c()), NA)

  #Incorrect input
  expect_error(calc_q3("coding is cool"), "x must be a numeric vector")
})
