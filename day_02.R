input <- readLines("input/day_02.txt")

program <- unlist(strsplit(input, ""))
waypoints <- c("r", "o", "y", "g", "b", "v")

calculate_distance <- function(program, waypoints, start = "r") {
  
  n <- length(waypoints)
  positions <- match(c(start, program), waypoints)
  
  distances <- diff(positions)
  distances[distances == 0] <- n
  distances[distances < 0 ] <- n + distances[distances < 0]
  
  # Same result with modulo:
  # distances <- (diff(positions) - 1L) %% n + 1L
  
  sum(distances)
}

# part 01
calculate_distance(program, waypoints) #3697

# part 02
waypoint_order <- c(waypoints[-1], waypoints[1])
ordered_program <- program[order(factor(program, levels = waypoint_order), decreasing = TRUE)]

calculate_distance(ordered_program, waypoint_order) # 6109