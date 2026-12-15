test_that("the imported readings cover the 30 plotting positions", {
  readings <- read.csv(system.file("extdata", "ai-read-0520.csv",
                                   package = "bst260quad", mustWork = TRUE))
  expect_identical(names(readings), c("x", "y"))
  expect_equal(nrow(readings), 30L)
  expect_false(anyDuplicated(readings$x) > 0L)
  expect_equal(sort(readings$x), seq(-7.5, 7, by = 0.5))
  expect_true(all(is.finite(readings$y)))
})
