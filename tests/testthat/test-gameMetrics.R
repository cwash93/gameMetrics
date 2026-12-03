test_that("example dataset works", {

  games <- example_games()

  expect_equal(nrow(games), 8)
  expect_equal(sum(games$Global_Sales), 37)

})


test_that("top games are ranked correctly", {

  games <- example_games()

  result <- top_games(games, n = 3)

  expect_equal(nrow(result), 3)
  expect_equal(result$Name[1], "Galaxy Warriors")

})


test_that("platform sales are correct", {

  result <- platform_sales(example_games())

  expect_equal(nrow(result), 4)
  expect_equal(sum(result$Global_Sales), 37)

})


test_that("game report works", {

  report <- game_report(example_games())

  expect_s3_class(report, "game_report")
  expect_equal(report$total_games, 8)
  expect_equal(report$total_sales, 37)

})


test_that("platform sales creates a chart", {

  chart <- platform_sales(
    example_games(),
    plot = TRUE
  )

  expect_s3_class(chart, "ggplot")

})
