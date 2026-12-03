#' Top Selling Video Games
#'
#' Ranks video games based on global sales.
#'
#' @param data A data frame containing video game sales.
#' @param n Number of games to display.
#'
#' @return A data frame of the top selling games.
#' @export
#'
#' @examples
#' top_games(example_games(), n = 3)

top_games <- function(data, n = 5) {

  result <- data[
    order(data$Global_Sales, decreasing = TRUE),
  ]

  result <- result[, c(
    "Name", "Platform", "Global_Sales"
  )]

  result <- utils::head(result, n)

  rownames(result) <- NULL

  return(result)
}
