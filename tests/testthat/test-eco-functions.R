
# Test dataset used by all six tests

test_data <- data.frame(
  DATE = as.Date("2020-01-01") + 0:9 * 30,
  TMAX = c(70, 72, 74, 76, 78, 80, 82, 84, 86, 88),
  TMIN = c(50, 52, 54, 56, 58, 60, 62, 64, 66, 68),
  AWND = c(5, 6, 5, 7, 6, 8, 7, 9, 8, 10),
  PRCP = c(0, 1, 0, 2, 0, 1, 0, 3, 0, 2)
)

# Test 1: Summary statistics

test_that("eco_summary returns descriptive statistics", {

  result <- eco_summary(test_data, c("TMAX", "TMIN"))

  expect_equal(nrow(result), 2)
  expect_true(all(c("mean", "median", "sd", "min", "max")
                  %in% names(result)))
})

# Test 2: Monthly aggregation

test_that("eco_monthly aggregates environmental data", {

  result <- eco_monthly(
    test_data, "DATE",
    c("TMAX", "PRCP"),
    totals = "PRCP"
  )

  expect_true("month" %in% names(result))
  expect_true("TMAX" %in% names(result))
  expect_true("PRCP" %in% names(result))
})

# Test 3: Trend analysis and S3 class

test_that("eco_trend returns an S3 object", {

  result <- eco_trend(test_data, "DATE", "TMAX")

  expect_s3_class(result, "eco_trend")
  expect_true(is.numeric(result$annual_trend))
  expect_true(is.numeric(result$r_squared))
})

# Test 4: Correlation matrix

test_that("eco_correlations returns a correlation matrix", {

  result <- eco_correlations(
    test_data,
    c("TMAX", "TMIN", "AWND")
  )

  expect_equal(dim(result), c(3, 3))
  expect_equal(result["TMAX", "TMIN"], 1)
})

# Test 5: Time-series visualization

test_that("eco_plot returns a ggplot object", {

  result <- eco_plot(test_data, "DATE", "TMAX")

  expect_s3_class(result, "ggplot")
})

# Test 6: Correlation heatmap

test_that("eco_correlation_plot returns a ggplot object", {

  result <- eco_correlation_plot(
    test_data,
    c("TMAX", "TMIN", "AWND")
  )

  expect_s3_class(result, "ggplot")
})
