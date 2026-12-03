#' Example Video Game Data
#'
#' Creates a sample dataset of fictional video games.
#'
#' @return A data frame containing video game sales data.
#' @export
#'
#' @examples
#' example_games()

example_games <- function() {

  games <- data.frame(
    Name = c(
      "Star Frontier",
      "Mystic Kingdom",
      "Turbo Circuit",
      "Shadow Quest",
      "Pixel Adventure",
      "Galaxy Warriors",
      "Crystal Odyssey",
      "Dragon Realm"
    ),

    Platform = c(
      "PC", "Switch", "PS5", "Xbox",
      "Switch", "PC", "Switch", "PS5"
    ),

    Genre = c(
      "Action", "RPG", "Racing", "Action",
      "Platform", "Action", "RPG", "RPG"
    ),

    Year = c(
      2020, 2020, 2021, 2021,
      2022, 2022, 2023, 2023
    ),

    Global_Sales = c(
      4, 4.5, 5, 3, 4, 6, 5.5, 5
    )
  )

  return(games)
}
