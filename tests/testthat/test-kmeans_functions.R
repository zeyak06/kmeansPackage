test_that("multiplication works", {
  expect_equal(2 * 2, 4)
})
test_that("run_kmeans gives a kmeans object", {
  set.seed(1)
  data <- matrix(rnorm(100), ncol = 2)
  km <- run_kmeans(data, centers = 3)

  expect_s3_class(km, "kmeans")
  expect_equal(length(km$cluster), nrow(data))
})

test_that("plot_kmeans gives a ggplot object", {
  set.seed(1)
  data <- matrix(rnorm(100), ncol = 2)
  km <- run_kmeans(data, centers = 3)

  p <- plot_kmeans(data, km)
  expect_s3_class(p, "ggplot")
})
