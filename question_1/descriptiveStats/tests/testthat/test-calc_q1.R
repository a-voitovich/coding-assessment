test_that("calc_q1 works", {
  #normal case
  expect_equal(calc_q1(c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)), 2.25)

  #NA values
  expect_equal(calc_q1(c(1, 2, NA, 5, 3, 4)), 2)

  #empty vector
  expect_equal(calc_q1(c()), NA)

  #Incorrect input
  expect_error(calc_q1("coding is cool"), "x must be a numeric vector")
})
