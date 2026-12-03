# small script that combines a list of product details
# with 2D array of weekly sales.

# a list of products containing items
product_list <- list("laptop", "mouse", "keyboard")

# a 2D array with dimensions containing numbers.
# This array is formed with 3 rows and 2 columns using dim.
sales_array <- array(c(5, 12, 8, 7, 15, 10), dim = c(3, 2))

# for loop that iterates from 1 to length of product_list
# and to calculate the total sales for the product and print it
for (i in seq_along(product_list)) {
  label <- product_list[[i]]
  total <- sales_array[i, 1] + sales_array[i, 2]
  cat(label, "total sold:", total, "\n")
}
