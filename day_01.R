input <- read.table("input/day_01.txt")

sorted_input <- sort(table(input), decreasing = TRUE)
sorted_input<- as.numeric(names(sorted_input))

# Part 1
common_ids <- sorted_input[1:3]
prod(common_ids) # 41573070

# Part 2
rare_ids <- tail(sorted_input, 3)
prod(rare_ids) # 171338496
