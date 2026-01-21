## Assignment to write a program in R to accept any amount and day from the user  and to check
#whether  the amount is greater than 5000 and the days of the discount  are as follow
# Monday = 4.5%,Tuesday = 3.5%,Wednesday = 7%,Thursday = 0%,Friday = 5.5%,
#Saturday = 4,Sunday=6
# Accept inputs from user
amount <- as.numeric(readline("Enter the Amount from the user: "))

day <- (readline("Enter the Day the user has chosen: "))
#Set the default discount 
discount <- 0

if (amount > 5000) {
  
  discount <- switch(day,
                     "Monday" = 4.5,
                     "Tuesday" = 3.5,
                     "Wednesday" = 7,
                     "Thursday" = 0,
                     "Friday" = 5.5,
                     "Saturday" = 4,
                     "Sunday" = 6,
                     0)
  
  discount_amount <- amount * discount / 100
  final_amount <- amount - discount_amount
  #Use of the Concatenation function to display the output
  cat("Discount Percentage for the days:", discount, "%\n")
  cat("Discounted Amount Calculated:", discount_amount, "\n")
  cat("Amount paid after discount:", final_amount, "\n")
  
} else {
  cat("No discount applicable on amount less than 5000.\n")
}
