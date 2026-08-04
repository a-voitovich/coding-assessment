test_that("calc_mode works", {
  #normal case
  expect_equal(calc_mode(c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)), 5)

  #NA values
  expect_equal(calc_mode(c(2, 2, 3.5, NA, NA)), 2)

  #no mode
  expect_equal(calc_mode(c(1, 2, 3)), NA)

  #tie
  expect_equal(calc_mode(c(2, 2, 3.5, 3.5)), c(2, 3.5))

  #empty vector
  expect_equal(calc_mode(c()), NA)

  #Incorrect input
  expect_error(calc_mode("coding is cool"), "x must be a numeric vector")
})
