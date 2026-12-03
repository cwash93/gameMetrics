#' Video Game Platform Sales
#'
#' Calculates total video game sales by platform.
#'
#' @param data A data frame containing video game sales.
#' @param plot If TRUE, creates a bar chart.
#'
#' @return A summary data frame or a ggplot object.
#' @export
#'
#' @examples
#' platform_sales(example_games())
#' platform_sales(example_games(), plot = TRUE)

platform_sales <- function(data, plot = FALSE) {

  result <- stats::aggregate(
    Global_Sales ~ Platform,
    data = data,
    FUN = sum
  )

  result <- result[
    order(result$Global_Sales, decreasing = TRUE),
  ]

  rownames(result) <- NULL

  if (plot == TRUE) {

    Platform <- Global_Sales <- NULL

    chart <- ggplot2::ggplot(
      result,
      ggplot2::aes(
        x = Platform,
        y = Global_Sales
      )
    ) +
      ggplot2::geom_col(fill = "darkcyan") +
      ggplot2::labs(
        title = "Video Game Sales by Platform",
        x = "Gaming Platform",
        y = "Sales (Millions)"
      ) +
      ggplot2::theme_minimal()

    return(chart)
  }

  return(result)
}
