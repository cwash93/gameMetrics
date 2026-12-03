#' Create a Video Game Report
#'
#' Creates a summary of video game sales data.
#'
#' @param data A data frame containing video game sales.
#'
#' @return An object of class game_report.
#' @export
#'
#' @examples
#' game_report(example_games())

game_report <- function(data) {

  report <- list(
    total_games = nrow(data),

    total_sales = sum(
      data$Global_Sales,
      na.rm = TRUE
    ),

    average_sales = mean(
      data$Global_Sales,
      na.rm = TRUE
    ),

    top_games = top_games(data),

    platforms = platform_sales(data),

    data = data
  )

  class(report) <- "game_report"

  return(report)
}
