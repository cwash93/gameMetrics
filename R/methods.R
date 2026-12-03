#' Print a Video Game Report
#'
#' Displays basic video game sales statistics.
#'
#' @param x A game_report object.
#' @param ... Additional arguments.
#'
#' @return The original object, invisibly.
#' @export

print.game_report <- function(x, ...) {

  cat("Video Game Sales Report\n")
  cat("-----------------------\n")

  cat("Total games:", x$total_games, "\n")

  cat("Total sales:", x$total_sales,
      "million\n")

  cat("Average sales:", round(x$average_sales, 2),
      "million\n")

  invisible(x)
}


#' Summarize a Video Game Report
#'
#' Displays detailed sales information.
#'
#' @param object A game_report object.
#' @param ... Additional arguments.
#'
#' @return The original object, invisibly.
#' @export

summary.game_report <- function(object, ...) {

  print(object)

  cat("\nTop Selling Games:\n")
  print(object$top_games)

  cat("\nPlatform Sales:\n")
  print(object$platforms)

  invisible(object)
}


#' Plot a Video Game Report
#'
#' Creates a bar chart of platform sales.
#'
#' @param x A game_report object.
#' @param y Unused argument.
#' @param ... Additional arguments.
#'
#' @return A ggplot object, invisibly.
#' @export

plot.game_report <- function(x, y = NULL, ...) {

  chart <- platform_sales(
    x$data,
    plot = TRUE
  )

  print(chart)

  invisible(chart)
}
