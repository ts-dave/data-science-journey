if(!require(pacman)) install.packages("pacman")
pacman::p_load(
  tidyverse
)


#### Ungraded Lab: Advanced Data Transformation Practice ----

# ================================================
# Activity 1: Load and Examine the Data
# ================================================

# Load the retail dataset (retail_set3.csv)
item_data <- read_csv("data/raw/retail_set3.csv")  # read_csv() from the readr package reads the CSV file into a data frame.

# Examine the data structure
print(head(item_data)) # head() shows the first few rows of data.

print(str(item_data))  # str() shows the structure of the data frame, including column names and data types. This helps understand the data's organization.

# ================================================
# Activity 2: Creating New Calculated Fields
# ================================================
# Create a new field named composite_score by combining existing fields. This example weights ratings and customer reviews.

# Example:
# item_data <- item_data %>%
#   mutate(composite_score = (Rating * 0.7 + Customer_Reviews * 0.3))

#Add a new binary variable, fast_shipping, to indicate whether the item has a shipping speed of "Fast".

#Example:
item_data <- item_data %>%
  mutate(fast_shipping = if_else(Shipping_Speed == "Fast", TRUE, FALSE))

#Additionally, create a new field called revenue by multiplying the Price by the Customer_Reviews to estimate the total revenue for each item. 

item_data <- item_data %>%
  mutate(revenue = Price * Customer_Reviews)

#output
head(item_data)


# Try it Out #1 : Create the new variable using mutate().

# <YOUR CODE HERE>


# ================================================
# Activity 3: Summarizing Data
# ================================================
# Calculate the average rating for all items.

# Example
avg_rating <- item_data %>%
  summarize(avg_rating = mean(Rating, na.rm = TRUE))
print(avg_rating)

#Calculate the total revenue for each category.

#Example
category_revenue_summary <- item_data %>%
  group_by(Category) %>%
  summarize(total_revenue = sum(revenue, na.rm = TRUE))
print(category_revenue_summary)

#Calculate the total revenue for items that have "Fast" shipping speed. Use the filter() to select them before summarizing.

#Example
fast_shipping_summary <- item_data %>%
  filter(Shipping_Speed == "Fast") %>%
  group_by(Category) %>%
  summarize(total_revenue = sum(revenue, na.rm = TRUE))
print(fast_shipping_summary)

#Find the overall count of items in each category to understand product distribution.

#Example
category_item_count <- item_data %>%
  group_by(Category) %>%
  summarize(item_count = n())
print(category_item_count)


# Try it Out #1 : Summarize the count of fast shipping items for each category using summarize().

item_data |> 
  filter(fast_shipping == TRUE) |> 
  group_by(Category) |> 
  summarize(count = n())

# ================================================
# Activity 4: Performing Grouped Analysis
# ================================================
# Compare average customer reviews and total revenue within each shipping speed to understand how shipping speed impacts sales and satisfaction.

# Example
shipping_analysis <- item_data %>%
  group_by(Shipping_Speed) %>%
  summarize(
    avg_rating = mean(Rating, na.rm = TRUE),
    revenue = sum(revenue, na.rm = TRUE)
  )
print(shipping_analysis)

# Analyze and compare category rating performance based on total revenue.

# Example
# category_performance_analysis <- item_data %>%
#   group_by(Category) %>%
#   summarize(
#     avg_rating = mean(Rating, na.rm = TRUE),
#     revenue = sum(total_revenue, na.rm = TRUE)
#   )
# print(category_performance_analysis)

#Combine category and shipping speed for a more detailed analysis to identify trends within specific segments.

# Example
combined_analysis <- item_data %>%
  group_by(Category, Shipping_Speed) %>%
  summarize(
    avg_rating = mean(Rating, na.rm = TRUE),
    revenue = sum(revenue, na.rm = TRUE)
  )
print(combined_analysis)


# Try it Out #1 : Summarize the total revenue for standard shipping items by category using group_by() and summarize(). Save in a variable called "revenue".
revenue <- item_data |> 
  filter(Shipping_Speed == "Standard") |> 
  group_by(Category) |> 
  summarize(total_revenue = sum(revenue))
print(revenue)

# ================================================
# Bringing it all Together
# ================================================
# Fill in the blanks with the appropriate code below:

# Problem #1 : Create a report that highlights average rating and total revenue.

# Step 1: Calculate average rating for each category
avg_rating_by_category <- item_data %>%
  group_by(Category) %>%
  summarize(avg_rating = mean(Rating, na.rm = TRUE))
    # Group by Category, then calculate the average rating (excluding missing values)

print(avg_rating_by_category)

# Step 2: Calculate total revenue for each category
total_revenue_by_category <- item_data %>%
  group_by(Category) %>%
  summarize(total_revenue = sum(revenue, na.rm = TRUE))
  # Group by Category, then sum up the revenue (ignoring NA values)

print(total_revenue_by_category)




########################################################
##### Reshaping data using tidyr ----
########################################################
# Reshaping from wide to long, vice versa.

# Data Format Transformation Practice

# Install necessary packages (if not already installed)
# install.packages("tidyverse")  # This line installs the tidyverse package, which includes dplyr and readr.

# ================================================
# Activity 1: Importing and Understanding Your Data
# ================================================

# Load the retail dataset (retail_set4.csv)
data4 <- read_csv("data/raw/retail_set4.csv")  # read_csv() from the readr package reads the CSV file into a data frame.

# Examine the data structure
str(data4)  # str() shows the structure of the data frame, including column names and data types. This helps understand the data's organization.

# ================================================
# Activity 2: Converting Wide Data into Long Format
# ================================================
# Use pivot_longer() to transform from wide to long, creating columns "Product" and "Sales".

# Example:
# sales_long <- sales_data %>%
# pivot_longer(cols = starts_with("Product"), 
#               names_to = "Product", 
#               values_to = "Sales")

# head(sales_long)


# sales_long <- sales_data %>%
# pivot_longer(cols = c(Product_A_Sales, Product_B_Sales),
#               names_to = "Product",
#               values_to = "Sales")



# Try it Out #1 : Use pivot_longer() to transform the dataset, including only "Product_A_Sales" and "Product_B_Sales" columns.

data4 |> 
  select(-Product_C_Sales) |> 
  pivot_longer(
    cols = starts_with("Product"),
    names_to = "Product",
    values_to = "Sales"
  )

# Try it Out #2 : Use pivot_longer() to transform the dataset, including only "Product_C_Sales" and "Product_B_Sales" columns.

# Check with all.equal(original_totals$Product_A_Sales_Total , reshaped_totals$Product_A_Sales_Total)
data4 |> 
  select(-Product_A_Sales) |> 
  pivot_longer(
    cols = starts_with("Product"),
    names_to = "Product",
    values_to = "Sales"
  )


# ================================================
# Activity 3: Transforming Data from Long to Wide Format
# ================================================
# Use pivot_wider() to turn your long format back into wide, creating separate columns for each product.
# Example

# sales_wide <- sales_long %>%
# pivot_wider(names_from = Product, values_from = Sales)

# print(head(sales_wide))

# Try it Out #1 : Use pivot_wider() to transform the dataset, creating separate columns for each product.

# <YOUR CODE HERE>

# ================================================
# Activity 4: Checking Data Accuracy after Reshaping
# ================================================
# Compare the summary statistics of your original data against the reshaped version. Checking these numbers quickly ensures accuracy.
# Example

# Calculate original total sales per product (wide data)
original_totals <- sales_data %>% 
 summarize(across(starts_with("Product"), sum))

# Calculate total sales per product after reshaping (long to wide)
# reshaped_totals <- sales_wide %>% 
#  summarize(across(starts_with("Product"), sum))

# Check if totals match
# print(original_totals)
# print(reshaped_totals)

# Try it Out #1 : Compare the summary statistics of the original data against the reshaped version to confirm that the totals match.

# <YOUR CODE HERE>

# ================================================
# Bringing it all Together
# ================================================

# Problem #1: Fill in the missing key parts

# Step 1: Convert the data from wide to long format
# In wide format, each product has its own column. We want to reshape this so we can 
# analyze all products using a single column for product names and another for sales.
# Use starts_with() to select all columns that represent product sales
# Choose a name for the column that will store the original column names (like "Product")
# Choose a name for the column that will store the actual sales values (like "Sales")

data4_long <- data4 %>%
  pivot_longer(cols = starts_with("_____"),      # Think: what prefix do all the product columns share?
               names_to = "_____",               # What do you want to call the column for product names?
               values_to = "_____")              # What should the new sales values column be called?

# Step 2: Summarize total sales for each product in long format
# Now that each row includes a product name and its sales:
# Use group_by() to group the data based on the product name column you just created
# Use summarize() to total the sales for each product

total_sales_long <- sales_long %>% 
  group_by(_____) %>%                    # Use the same name you used in `names_to`
  summarize(total_sales = sum(_____))     # Use the same name you used in`values_to`

# Step 3: Convert the data back to wide format
# To return to wide format:
# Use pivot_wider()
# The column with product names will become the new headers
# The column with sales values will be spread across the new product columns

sales_wide <- sales_long %>%
  pivot_wider(names_from = _____,                # This should match your `names_to` from Step 1
              values_from = _____)               # This should match your `values_to` from Step 1

# Step 4: Summarize sales again from the wide format
# In wide format again, each product has its own column. To total each product:
# Use summarize()
# Use across() with starts_with() to apply sum() to every product column at once
total_sales_wide <- sales_wide %>% 
  summarize(across(starts_with("_____"), sum)) # Match the same prefix you used in Step 1

# Step 5: Convert wide totals to long format for fair comparison
#  Convert wide totals to long format for fair comparison
total_sales_wide_long <- _____ %>%
  pivot_longer(cols = starts_with("____"), names_to = "Product", values_to = "total_sales")


# Step 6: Check if both summaries match

# Use all.equal() to compare your total sales in long vs. wide formats.
# If the result is TRUE, then your transformation logic is solid.
all_equal <- all.equal(_____, _____)  # Compare total_sales_long and total_sales_wide

print(all_equal)



# Column operations practice ----------------------------------------------

# Ungraded Lab: Column Operations Practice

# Install necessary packages (if not already installed)
# install.packages("tidyverse")  # This line installs the tidyverse package, which includes dplyr and readr.

# Load the tidyverse library
library(tidyverse)  # This loads the tidyverse package, making its functions available.

# ================================================
# Activity 1: Load and Examine the Data
# ================================================

# Load the retail dataset (retail_set5.csv)
customer_data <- read_csv("data/raw/retail_test5.csv")  # read_csv() from the readr package reads the CSV file into a data frame.

# Examine the data structure
str(customer_data)  # str() shows the structure of the data frame, including column names and data types. This helps understand the data's organization.

# ================================================
# Activity 2: Separating Combined Address Data
# ================================================
# Separate the address column into street, city, state, and ZIP code.

# Example:
# Separate the combined 'address' column

# customer_data_clean <- customer_data %>%
#  separate(Address, into = c("street", "city", "state_zip"), sep = ", ")


# Try it Out #1 : For customers in the Phoenix and Seattle regions, separate the address column into street, city, and state_ZIP code.

customer_data |> 
  separate(Address, into = c("street", "city", "state_ZIP"), sep = "," )

# ================================================
# Activity 3: Uniting Customer Name Columns
# ================================================
# Let's say an example dataset includes first_name and last_name fields and you wanted to convert these into a single, formatted "full_name" column. You could use code similar to the following:
# Example
# Unite names into a single column
# names_united <- customer_data %>%
#  unite(full_name, first_name, last_name, sep = " ")


# Try it Out #1 : Combine FullName and CustomerID fields into a single, formatted "FullName_ID" column. Save to variable called names_united.

names_unites <- customer_data |> 
  unite(fullname_id, FullName, CustomerID)

# ================================================
# Activity 4: Manage Addresses with Custom Separators
# ================================================
# Separate combined address data using ";" as a custom separator.

# Example dataset
# address_data <- data.frame(
#  customer_id = c(101, 102, 103),
#  address = c("10 Elm Street;Boston;MA;02101", 
#              "42 Oak Road;Austin;TX;73301", 
#              "425 Vine St.;Seattle;WA;98101"))

# Separate columns using ";" as the separator
# address_data_clean <- address_data %>%
#  separate(address, into = c("street", "city", "state", "zip"), sep = ";")

# Try it Out #1 : For older customer records using semicolons, separate the 'address' column into street, city, state, and zip.

# <YOUR CODE HERE>


# ================================================
# Bringing it all Together
# ================================================

# Step 1: Unite FullName and CustomerID into a single column
customer_data <- customer_data %>%
  ________(FullName_ID, FullName, CustomerID, sep = " ")

# Step 2: Separate the 'Address' column into street, city, and state_zip
customer_data_clean <- customer_data %>%
  ________(__________,
           into = c("________", "________", "________"),
           sep = ", ")

# Step 3: Preview the cleaned data
________(customer_data_clean)



# String functions --------------------------------------------------------

# Ungraded Lab: String Functions in Action

# Install necessary packages (if not already installed)
# install.packages("tidyverse")  # This line installs the tidyverse package, which includes dplyr and readr.

# Load the tidyverse library
library(tidyverse)  # This loads the tidyverse package, making its functions available.

# ================================================
# Activity 1: Detecting Patterns with str_detect()
# ================================================
# Check for "iPhone" or "Galaxy" in the ProductDescription column:
# Example:

# Add stringr library
library(stringr)

# Load survey dataset
example_retail_data <- read.csv("data/raw/retail_set6.csv")

# Detect products with "iPhone" or "Galaxy"
iphone_galaxy_products <- str_detect(example_retail_data$ProductDescription, "iPhone|Galaxy")

# Display the matching rows
print(example_retail_data[iphone_galaxy_products, ])


# Try it Out #1 : Load the datast. Then, detect products with "Pixel" in the ProductDescription column using str_detect().

data6 <- read.csv("data/raw/retail_set6.csv")

data6 |> 
  filter(str_detect(ProductDescription, "Pixel"))

# Try it Out #2 : Detect products with "Motorola" in the ProductDescription column using str_detect().

data6 |> 
  filter(str_detect(ProductDescription, "Motorola"))


# ================================================
# Activity 2: Pinpointing Patterns with str_which()
# ================================================
# Check for "Unlocked"

# Example:
# Locate indices of products with "Unlocked"
# unlocked_indices <- str_which(example_retail_data$ProductDescription, "Unlocked")

# Show the rows at these specific locations
# print(example_retail_data[unlocked_indices, ])


# Try it Out #1 : Locate the row indices of products with "Prepaid" in the ProductDescription column using str_which().

ind <- str_which(data6$ProductDescription, "Prepaid") #pick the index first
print(data6[ind,]) #then print data at index from dataset OR...

data6 |> 
  slice(str_which(ProductDescription, "Prepaid")) #use tidyverse slice to do everything at once

# Try it Out #2 : Locate the row indices of products with " Protector" in the ProductDescription column using str_which().

index <- str_which(data6$ProductDescription, "Protector")
print(data6[index,])

data6 |> 
  slice(str_which(ProductDescription, "Protector"))


# ================================================
# Activity 3: Extracting Key Details with str_extract() and str_extract_all()
# ================================================
# Extract storage sizes:

# Example
# Extract storage sizes from product descriptions
storage_sizes <- str_extract(data6$ProductDescription, "[0-9]+GB")
print(storage_sizes)


# Try it Out #1 : Extract colors using str_extract() from the ProductDescription column.

colors <- str_extract(data6$ProductDescription, "Blue|Purble|White|Black|Gray")
print(colors)


# ================================================
# Bringing it all Together
# ================================================

# Problem #1 : Identify the necessary function(s) and code the solution.

# Goal: Find all products that mention BOTH "128GB" and "Blue" in their descriptions.
# HINT:
# Use str_detect() to check if text contains a specific word or number.
# Use & to require that BOTH conditions must be true.

blue_128gb_products <- data6[
  str_detect(data6$ProductDescription, "128GB") &   # Look for "128GB"
    str_detect(data6$ProductDescription, "Blue"),    # Look for "Blue"
]
print(blue_128gb_products)


# Problem #2 : Identify the necessary function(s) and code the solution.

# Goal: Find all "Unlocked" products that are either Blue, White, or Gray.
# HINT:
# Use | inside a string to mean OR (e.g., "Blue|White|Gray")
# Combine with & to require both "Unlocked" AND one of the colors

unlocked_color_products <- data6[
  str_detect(data6$ProductDescription, "Unlocked") & 
    str_detect(data6$ProductDescription, "Blue|White|Gray"),
]
print(unlocked_color_products)


# advanced_string_stater --------------------------------------------------

# Install necessary packages (if not already installed)

# ================================================
# Activity 1: Fixing Common Typos in Order Details
# ================================================

# Use str_replace_all() to fix “clothing” typos in the OrderDetails column.
# Example:

library(readr)
library(stringr)
library(dplyr)

# Load dataset
retail_set8 <- read_csv("data/raw/retail_set8.csv")

# Fix common typos in item descriptions
# retail_set8 <- retail_set8 %>%
#   mutate(OrderDetails = str_replace_all(OrderDetails, c("Clothig" = "Clothing")))


# Try it Out #1 : Use str_replace_all() to replace "Large" with "Lrg" in the OrderDetails column.

retail_set8 <- retail_set8 |> 
  mutate(OrderDetails = str_replace_all(OrderDetails, c("Large" = "Lrg")))

# Try it Out #2 : Use str_replace_all() to replace "Color" with "Col" in the OrderDetails column.

retail_set8 <- retail_set8 |> 
  mutate(OrderDetails = str_replace_all(OrderDetails, c("Color" = "Col")))


# ================================================
# Activity 2: Splitting Product Codes Using str_split()
# ================================================
# Assume OrderDetails contains product codes separated by colons and split them into components.

# Example:

# Assuming OrderDetails contains product codes separated by colons
# Split Product Codes to separate components using str_split()
# product_components <- str_split(retail_set8$OrderDetails, ": ")

# retail_set8 <- retail_set8 %>%
#   mutate(ProductCodePart1 = sapply(product_components, `[`, 1),
#          ProductCodePart2 = sapply(product_components, `[`, 2),
#          ProductCodePart3 = sapply(product_components, `[`, 3))


# Try it Out #1 : Use str_split() to split the product name and color information into separate components.

order_components <- str_split(retail_set8$OrderDetails, "-")
print(order_components)

# retail_set8 <- retail_set8 |> 
#   mutate(ProductName = sapply(order_components,`[`,1)) |> 
#   mutate(ProductSize = sapply(order_components,`[`,2)) |>
#   mutate(ProductColor = sapply(order_components,`[`,3))
# 
# retail_set8


retail_set8 |>
  separate(
    OrderDetails,
    into = c("ProductName", "Size", "Color"),
    sep = "-"
  ) 
  
# ================================================
# Activity 3: Breaking Down Address Fields Using str_split_fixed()
# ================================================

# Example:

# Split OrderDetails into separate components: Type and Name using str_split_fixed()
# split_info <- str_split_fixed(retail_set8$OrderDetails, " ", 2)
# str_split_fixed() function splits the 'OrderDetails' string by the specified delimiter (\n) into 2 fixed columns.

# retail_set8 <- retail_set8 %>%
#  mutate(Type = split_info[, 1],    # Extract Type information from the first column
#         Name = split_info[, 2])     # Extract Name information from the second column

# head(retail_set8)  # Display the first few rows of the transformed data to confirm changes

# Try it Out #1 : Use str_split_fixed() to split the ShippingAddress column to State and Zip parts.

# <YOUR CODE HERE>

# ================================================
# Activity 4: Combining stringr with dplyr
# ================================================
# Clean and standardize text within mutate().
# Filter orders based on text patterns.
# Create new columns from parsed text.

# Example:

# Clean and standardize text columns
# retail_set8 <- retail_set8 %>%
#   mutate(Info = str_replace_all(Info, " - ", ": ") %>%
#   mutate(Info = str_squish(Info)))

# Filter based on specific patterns in OrderDetails
# large_orders <- retail_set8 %>%
#   filter(str_detect(OrderDetails, "Lg"))

# Create new columns from split text using str_split_fixed()
# split_details <- str_split_fixed(retail_set8$OrderDetails, ": ", 4)

# retail_set8 <- retail_set8 %>%
#   mutate(Product = split_details[, 1],
#          Size = split_details[, 4],
#          Color = split_details[, 5])


# Try it Out #1 : Use str_replace_all() within a dplyr mutate() to clean up the product names and then filter orders based on the pattern "Lg".

# <YOUR CODE HERE>

# ================================================
# Bringing it all Together
# ================================================

# Problem #1: Identify the necessary function(s) and code the solution.

# Task:
# Replace “Size:” with “Size> ” and “Color:” with “Color> ” to standardize the labels.
# Then split OrderDetails into Product, Size, and Color columns.

# Step 1: Standardize label formatting in OrderDetails
# HINT: Use str_replace_all() to change how “Size:” and “Color:” are written so they’re easier to split later.
retail_set8 <- retail_set8 %>%
  mutate(OrderDetails = __________(OrderDetails, "Size:", "_____")) %>%
  mutate(OrderDetails = __________(OrderDetails, "Color:", "_____"))  

# Step 2: Split OrderDetails into pieces
# HINT: Use str_split_fixed() to break the string at ": " — this separates labels from values.
split_details_final <- __________(retail_set8$OrderDetails, ": ", ___)  

# Step 3: Extract and clean up the values
# HINT: Use str_trim() to remove any extra spaces from the pieces you just split.
retail_set8 <- retail_set8 %>%
  mutate(Product = __________(split_details_final[, 2], side = "both"),  
         Size    = __________(split_details_final[, 4], side = "both"),    
         Color   = __________(split_details_final[, 5], side = "both"))    

# Step 4: Preview the cleaned dataset
print(__________)




# String Manipulation Advanced --------------------------------------------

# Ungraded Lab: String Manipulation Practice

# Install necessary packages (if not already installed)
# install.packages("tidyverse")  # This line installs the tidyverse package, which includes dplyr and readr.

# Load the tidyverse library & others needed for this activity
library(tidyverse)  # This loads the tidyverse package, making its functions available.
library(dplyr)
library(stringr)

# Load the retail dataset (retail_set7.csv)
retail_data <- read_csv("data/raw/retail_set7.csv")  # read_csv() from the readr package reads the CSV file into a data frame.

# Examine the data structure
str(retail_data)  # str() shows the structure of the data frame, including column names and data types. This helps understand the data's organization.

# ================================================
# Activity 1: Replace and Standardize Text Patterns
# ================================================
# Use str_replace() for single replacements and str_replace_all() to handle multiple replacements in one go.
# Example:

# Load survey dataset
example_retail_data <- read.csv("retail_set7.csv")

# Use str_replace Assuming retail_data is your dataframe loaded from 'retail_set7.csv'
# example_retail_data <- example_retail_data %>%
#  mutate(OrderDetails = str_replace_all(OrderDetails, "-", " "))

# print(head(retail_data))  # Display the first few rows of the transformed data to confirm changes


# Try it Out #1 : Use str_replace_all() to standardize the size notations to single letters (e.g., "L" instead of "Large").

retail_data <- retail_data |> 
  mutate(OrderDetails = str_replace_all(OrderDetails, "Large", "L"))

# Try it Out #2 : Use str_replace_all() to replace the abbreviations with the full color names (e.g., "Blk" instead of "Black").

retail_data <- retail_data |> 
  mutate(OrderDetails = str_replace_all(OrderDetails, "Blk", "Black"))


# ================================================
# Activity 2: Splitting Text Details
# ================================================
# Split OrderDetails by a delimiter into separate parts.

# Example:

# Split OrderDetails by a delimiter into separate columns: Product, Size, and Color
# split_details <- str_split_fixed(retail_data$OrderDetails, " - ", 3)

# retail_data <- retail_data %>%
#   mutate(Product = str_replace(split_details[, 1], "Product: ", ""),
#        Size = str_replace(split_details[, 2], "Size: ", ""),
#        Color = str_replace(split_details[, 3], "Color: ", ""))

# print(head(retail_data))  # Display the first few rows of the transformed data to confirm changes


# Try it Out #1 : Split the OrderDetails column by a delimiter to extract the color information into a new column.
retail_data <- retail_data |> 
  mutate(OrderDetails = str_replace_all(OrderDetails, "T-Shirt", "Tshirt")) #rmoving - from T-shirt

split_details <- str_split_fixed(retail_data$OrderDetails, "-", 3) #spliting coloumn on -

retail_data_separated <- retail_data |> 
  mutate(
    Product = str_replace(split_details[,1], "Product: ", ""), #assing split values and rmove extras
    Size = str_replace(split_details[,2], "Size: ", ""),
    Color = str_replace(split_details[,3], "Color: ", ""),
  )

# Another way of spliting data
# retail_data |> 
#   mutate(OrderDetails = str_replace_all(OrderDetails, "T-Shirt", "Tshirt")) |> 
#   separate(
#     OrderDetails,
#     into = c("Product", "Size", "Color"),
#     sep = "-"
  # ) |> 
  # mutate(
  #   Product = str_replace_all(Product, "Product: ", ""),
  #   Size = str_replace_all(Size, "Size: ", ""),
  #   Color = str_replace_all(Color, "Color: ", "")
  # )

# Try it Out #2 : Split the OrderDetails column to extract the size information into a new column.

# <YOUR CODE HERE>


# ================================================
# Activity 3: Extract and Organize Data Clearly with dplyr
# ================================================
# Use str_split_fixed() within a mutate() function to create a new column for size.

# Example
# retail_data <- retail_data %>%
#   mutate(Size = str_replace(str_split_fixed(OrderDetails, " - ", 3)[, 2], "Size: ", ""))  # #Extract size information properly

# print(head(retail_data))  # Display the first few rows of the new 'Size' column data

# Try it Out #1 : Use str_split_fixed() to create a new column for the product names.

retail_data |> 
  mutate(Product = str_replace(str_split_fixed(OrderDetails, "-", 3)[,1], "Product: ", "")) 

# Try it Out #2 : Extract the first part of the ShippingAddress column using str_split_fixed().

retail_data |> 
  mutate(Zip = str_split_fixed(ShippingAddress, " ", 6)[,1])


# ================================================
# Activity 4: Final Polishing and Formatting Check
# ================================================
# Use str_trim() to clean up spaces.

# Example
# retail_data <- retail_data %>%
#   mutate(CustomerID = str_trim(CustomerID, side = "both"),
#         OrderDetails = str_trim(OrderDetails, side = "both"),
#         ShippingAddress = str_trim(ShippingAddress, side = "both"))

# print(head(retail_data))


# Try it Out #1 : Use str_replace_all() and regex to remove trailing punctuation.

# <YOUR CODE HERE>

# ================================================
# Bringing it all Together
# ================================================

# Problem #1: Identify the necessary function(s) and code the solution.

# Step 1: Split OrderDetails into separate columns: Product, Size, and Color
# HINT: Use str_split_fixed to split by " - " into exactly 3 columns
split_details_final <- str_split_fixed(retail_data$OrderDetails, "-", 3)

# Step 2: Add new columns by cleaning each split piece
# HINT: Use str_replace to remove "Product: ", "Size: ", and "Color: "
retail_data <- retail_data %>%
  mutate(Product = str_replace(split_details_final[, 1], "Product: ", ""),
         Size = str_replace(split_details_final[, 2], "Size: ", ""),
         Color = str_replace(split_details_final[, 3], "Color: ", ""))

# Step 3: Standardize and clean the original OrderDetails column
# HINT: Use str_replace_all to fix abbreviations and remove labels
retail_data <- retail_data %>%
  mutate(OrderDetails = str_replace_all(OrderDetails, "Blk", "Black")) %>%
  mutate(OrderDetails = str_replace_all(OrderDetails, "-", " ")) %>%
  mutate(OrderDetails = str_replace_all(OrderDetails, "Size: ", "")) %>%
  mutate(OrderDetails = str_replace_all(OrderDetails, "Color: ", ""))  

# Step 4: Preview the result to confirm your changes
print(retail_data)



# Ungraded Lab: Missing Value Practice ------------------------------------

# Ungraded Lab: Missing Value Practice

# Install necessary packages (if not already installed)
# install.packages("tidyverse")  # This line installs the tidyverse package, which includes dplyr and readr.

# Load the tidyverse library
library(tidyverse)  # This loads the tidyverse package, making its functions available.

# Load the retail dataset (retail_set9.csv)
retail_data <- read_csv("data/raw/retail_set9.csv")  # read_csv() from the readr package reads the CSV file into a data frame.

# Examine the data structure
str(retail_data)  # str() shows the structure of the data frame, including column names and data types. This helps understand the data's organization.

# ================================================
# Activity 1: Identifying Missing Values with is.na()
# ================================================

# Use is.na() to check for missing values in the entire dataset and specific columns.
# Example:

# Check for missing values in the entire dataset
# missing_values <- is.na(retail_data)
# print(missing_values[1:10, ]) # Print the first 10 rows for readability

# Check for missing values in specific columns
# missing_quantity <- is.na(retail_data$Quantity)
# missing_unit_price <- is.na(retail_data$UnitPrice)
# print(missing_quantity)
# print(missing_unit_price)

# Calculate total number of missing values in ProductName
# missing_product_name <- is.na(retail_data$ProductName)
# total_missing_product_name <- sum(missing_product_name)
# print(total_missing_product_name)

# Try it Out #1 : Use is.na() to check for missing values in the OrderDate column of the dataset.

sum(is.na(retail_data$OrderDate))

# Try it Out #2 : Use is.na() to check for missing values in the ShippingAddress column.

sum(is.na(retail_data$ShippingAddress))

# ================================================
# Activity 2: Filtering Data based on Missing Values
# ================================================
# Remove rows with any missing values.
# Filter the dataset to keep only rows where Quantity or UnitPrice is missing.

# Example:

# Remove rows with any missing values
# complete_cases <- retail_data[complete.cases(retail_data), ]
# print(nrow(complete_cases)) # Print the number of complete cases

# Filter to keep only rows with missing values in 'Quantity'
# missing_quantity_rows <- retail_data[is.na(retail_data$Quantity), ]
# print(nrow(missing_quantity_rows)) # Print the number of rows with missing Quantity

# Filter rows where either Quantity or UnitPrice is missing
# either_missing <- retail_data[is.na(retail_data$Quantity) | is.na(retail_data$UnitPrice), ]
# print(nrow(either_missing)) # Print the number of rows with either Quantity or UnitPrice 
# missing

# Try it Out #1 : Use complete.cases() to filter the dataset to keep only rows with no missing values in either Quantity or UnitPrice.

complete_cases <- retail_data[!is.na(retail_data$Quantity) | !is.na(retail_data$UnitPrice),]
complete_cases

# Try it Out #2 : Use is.na() to filter the dataset to keep only rows where 'OrderDate' is missing.

retail_data[is.na(retail_data$OrderDate),]


# ================================================
# Activity 3: Basic Missing Value Handling
# ================================================
# Calculate summary statistics excluding missing values.
# Calculate the sum of Quantity for complete cases.

# Example

# Calculate the mean of 'Price', ignoring missing values
# mean_price <- mean(retail_data$Price, na.rm = TRUE)
# print(mean_price)

# Calculate the median of 'Products', ignoring missing values
# median_product <- median(retail_data$Products, na.rm = TRUE)
# print(median_products)

# Calculate the sum of Quantity for complete cases
# sum_cases_complete <- sum(retail_data$Cases, na.rm = TRUE)
# print(sum_cases_complete)


# Try it Out #1 : Calculate the mean of UnitPrice, excluding missing values.

mean_price <- mean(retail_data$UnitPrice, na.rm = TRUE)
mean_price

# Try it Out #2 : Calculate the sum of Quantity, excluding missing values.

sum_of_quantity <- sum(retail_data$Quantity, na.rm = TRUE)
sum_of_quantity

# ================================================
# Bringing it all Together
# ================================================

# Problem #1: Identify the necessary function(s) and code the solution.

# Goal: Keep only rows where the OrderDate column is *not missing*
# HINT: Use complete.cases() to check for non-missing values in a specific column

# Step 1: Filter for rows where OrderDate is complete (not NA)
complete_orderdate_cases <- retail_data[complete.cases(retail_data$OrderDate), ]  

# Step 2: Print how many rows were kept
# HINT: nrow() counts the number of rows in a dataset
print(nrow(complete_cases))


# Outlier, duplicate, and anomaly detection --------------------------------------------


# Install necessary packages (if not already installed)
# install.packages("tidyverse")  # This line installs the tidyverse package, which includes dplyr and readr.

# Load the tidyverse library
library(tidyverse) # This loads the tidyverse package, making its functions available.

# Load the retail dataset (retail_set10.csv)
retail_data <- read_csv("data/raw/retail_set10.csv")  # read_csv() from the readr package reads the CSV file into a data frame.

# Examine the data structure
str(retail_data)  # str() shows the structure of the data frame, including column names and data types. This helps understand the data's organization.

# ================================================
# Activity 1: Identifying Outliers in Unit Prices
# ================================================
# Identify outliers by inspecting the minimum and maximum of unit prices using min(), max() and summary():
# Example:

# Basic statistics for UnitPrice
# summary(retail_data$UnitPrice)

# Check extremes explicitly
# min(retail_data$UnitPrice)
# max(retail_data$UnitPrice)


# Try it Out #1 : Find the minimum and maximum unit prices for the Smartphone category and compare them to other products to spot any outliers.

retail_data %>%
  filter(Product == "Smartphone") |> 
  summarize(min_price = min(UnitPrice, na.rm = TRUE),
            max_price = max(UnitPrice, na.rm = TRUE))

retail_data

# Try it Out #2 : Find the minimum and maximum unit prices for the Bluetooth Speaker category and compare them to other products to spot any outliers.

retail_data |> 
  filter(Product == "Bluetooth Speaker") |> 
  summarize(min_price = min(UnitPrice, na.rm = TRUE),
            max_price = max(UnitPrice, na.rm = TRUE))


# ================================================
# Activity 2: Detecting Duplicate Transactions
# ================================================
# Identify duplicate rows clearly using duplicated():
# Example:
# Find duplicate rows
# duplicates <- retail_data[duplicated(retail_data), ]

# See duplicates clearly
# print(duplicates)

# Replace 'CustomerID' with the relevant column name

# table(data$CustomerID)  

# Output:  #C001 and C002 have more than 1 entries meaning they have duplicates.
# C001 C002 C003 C004
#   2    3    1    1 

# Try it Out #1 : Identify how many duplicates exist for the Product "Laptop". Use table() to count duplicates by CustomerID and Product combination within this category.

retail_data %>%
  filter(Product == "Laptop") %>%
  group_by(CustomerID, Product) %>%
  table()

# Try it Out #2 : Identify how many duplicates exist for the Product "Winter Coat". Use table() to count duplicates by CustomerID and Product combination within this category.

retail_data %>%
  filter(Product == "Winter Coat") %>%
  group_by(CustomerID, Product) %>%
  summarise(count = n())

# ================================================
# Activity 3: Removing Duplicate Transactions
# ================================================
# Remove duplicate transactions using unique():
# Example

# Remove duplicates
# clean_health_data <- unique(health_data)

# Verify removal
# nrow(health_data) - nrow(clean_health_data)


# Try it Out #1 : Remove duplicates for the Product "Laptop" and save the cleaned dataframe into a new dataframe.
retail_data %>%
  filter(Product == "Laptop") |> 
  distinct()

# Try it Out #2 :Remove duplicates for the Product "Winter Coat" and save the cleaned dataframe into a new dataframe.

retail_data %>%
  filter(Product == "Winter Coat") |> 
  distinct()

# ================================================
# Bringing it all Together
# ================================================

# Problem #1 : Identify the necessary function(s) and code the solution.

# Goal: Find the lowest and highest UnitPrice across all products
# HINT: Use min() and max() on a single column of a data frame

# Step 1: Identify min and max values in the UnitPrice column
min_unitprice <- min(retail_data$UnitPrice, na.rm = TRUE)
max_unitprice <- max(retail_data$UnitPrice, na.rm = TRUE)

# Step 2: Print results to check your work
min_unitprice
max_unitprice


# Problem #2 : Identify the necessary function(s) and code the solution.

# Goal: Remove duplicate rows from the dataset
# HINT: Use unique() to keep only distinct rows

# Step 1: Drop duplicates
clean_retail_data <- unique(retail_data)

# Step 2: Check how many duplicates were removed
# HINT: Subtract the number of rows in the cleaned data from the original
nrow(retail_data) - nrow(clean_retail_data)  # This will give you the count of duplicates removed



#==========================================================================

# PRACTICE SET ------------------------------------------------------------

#==========================================================================

# Load the tidyverse library
if(!require(pacman)) install.packages("pacman")
pacman::p_load(
  tidyverse,
  janitor
) 

# Load the  dataset (Practice_set12_P1.csv) into healthcare_data
healthcare_data <- read_csv("data/raw/Practice_set12_P1.csv")

# Examine the data structure
healthcare_data
str(healthcare_data)  # str() shows the structure of the data frame, including column names and data types. This helps understand the data's organization.

# ================================================
# Activity 1: Standardize Date and Time Fields (using tidyr, stringr, and dplyr)
# ================================================
# First, use tidyr::separate() to split AdmissionDate and DischargeDate columns into parts (day, month, year).
# Next, use tidyr::unite() to recombine these parts into a standard YYYY-Month-DD format.
# You might also need to use stringr::str_extract() if certain formats require additional extraction.
healthcare_data <- healthcare_data |> 
  separate_wider_delim(
    cols = AdmissionDate,
    delim = "-",
    names = c("day", "month","year")
  ) |> 
  unite(
    col = AdmissionDate,
    day, month, year,
    sep = "-",
  )

healthcare_data <- healthcare_data |> 
  separate_wider_delim(
    cols = DischargeDate,
    delim = "-",
    names = c("day", "month", "year"),
  ) |> 
  unite(
    col = DischargeDate,
    day, month, year,
    sep = "-"
  )

# ================================================
# Activity 2: Transform Combined Address Fields into Structured Components
# ================================================
# Use tidyr::separate() to split PatientAddress into structured columns clearly: Street, City, State, ZIP.

healthcare_data <- healthcare_data |> 
  separate_wider_delim(
    cols = PatientAddress,
    names = c("street", "city", "State"),
    delim = ","
  ) |> 
  mutate(across(where(is.character), str_trim)) |> 
  separate_wider_delim(
    cols = State,
    names = c("State", "Zip"),
    delim = " ",
    too_few = "align_start"
  ) |> 
  clean_names()


# ================================================
# Activity 3: Clearly Extract Procedure Details from Text Descriptions
# ================================================
# Extract ProcedureCode, ProcedureType, and ProcedureDetail fields clearly from ProcedureDescription using tidyverse and clearly formulated regex expressions (stringr::str_extract() or tidyr::extract() with regex)..

healthcare_data <- healthcare_data |> 
  select(procedure_description) |> 
  separate_wider_delim(
    cols = procedure_description,
    names = c("procedure_code", "procedure_type", "procedure_detail"),
    delim = " - ",
    too_few = "align_start",
    too_many = "merge"
  )

# ================================================
# Activity 4: Creating Calculated Fields to Support Analysis
# ================================================
# Compute TotalCharge clearly by multiplying UnitCharge × Quantity of each Procedure.


TotalCharge <- UniteCharge * Quantity


# Ungraded Lab: Handling Missing Data, Duplicate Entries, and Outliers in Retail Sales Data

# Load the retail dataset (Practice_set12_P2.csv)
retail_data <- read_csv("data/raw/Practice_set12_P2.csv")  # read_csv() from the readr package reads the CSV file into a data frame.

# Examine the data structure
str(retail_data)  # str() shows the structure of the data frame, including column names and data types. This helps understand the data's organization.

# ================================================
# Activity 1: Fill in Missing Values
# ================================================
# Calculate median prices per product and use these to fill missing price values.
median_prices <-  retail_data |> 
  group_by(ProductDescription) |> 
  summarise(median_price = median(Price, na.rm = TRUE))

retail_data |> 
  is.na() |> 
  colSums()

retail_data |> 
  filter(is.na(Rating) | is.na(Quantity))

# Impute missing price values with median prices
retail_data <- retail_data |> 
  left_join(median_prices, by = "ProductDescription") |> 
  mutate(Price = if_else(is.na(Price), median_price, Price))

# Replace any missing quantities with a default value of 1.
retail_data <- retail_data |> 
  mutate(Quantity = if_else(is.na(Quantity), 1, Quantity))

# ================================================
# Activity 2: Clean Up Duplicate Records
# ================================================
# Identify duplicate orders (same CustomerID, OrderDate, ProductDescription).
# Remove duplicates with distinct().

retail_data <- retail_data |> 
  distinct(CustomerID, OrderDate, ProductDescription)
  

# ================================================
# Activity 3: Adjust Problematic Outliers
# ================================================
# Identify your 1st and 99th percentile price points as upper/lower thresholds.
price_thresholds <- quantile(retail_data$Price, probs = c(0.01, 0.99), na.rm = TRUE)
quantity_thresholds <- quantile(retail_data$Quantity, probs = c(0.01, 0.99), na.rm = TRUE)

price_lower_limit <- quantile(retail_data$Price, probs = 0.01)
price_upper_limit <- quantile(retail_data$Price, probs = 0.09)
quantity_lower_limit <- quantile(retail_data$Quantity, probs = 0.09)


#Adjust Price and Quantity logically based on identified outliers.
retail_data <- # <YOUR CODE HERE>

# ================================================
# Activity 4: Summarize and Validate Your Improvement
# ================================================
# Provide overall descriptive summaries (average, min, max) clearly showing data is analysis-ready.
# Clearly illustrate the number of orders by products.
# Create numeric summaries to show Price and Quantity improvements after outlier adjustments.

# <YOUR CODE HERE>
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
# Final Practice Project ---------------------------------------------------------------

# ================================================
# Final Project Implemenation
# ================================================

# ================================================
# Graded Challenge 1: Handle missing values using specified rules (20 points)
# ================================================

# Please do not change the variable names in this lab, as this could result in
# the autograder not registering your code correctly.

# Missing values (20 points)
# First, import all dependencies and your dataset into a new df called retail_df
library(readr)
library(dplyr)
library(tidyr)
library(stringr)

retail_df <- read_csv("retail_set12.csv")

# Next:
#1. Identify missing values: Use functions like is.na() and sum() to assess the extent of missing data in each column.

# Check for missing values
first_missing_values <- colSums(is.na(retail_df))

#2. Impute missing values: For numerical columns, use the mean or median to replace NAs. For categorical columns, use the mode or a placeholder like "Unknown."

# Impute missing 'UnitPrice' with the median
retail_df$UnitPrice <- ifelse(
  is.na(retail_df$UnitPrice),
  median(retail_df$UnitPrice, na.rm = TRUE),
  retail_df$UnitPrice
)

#3. Impute missing values in the UnitPrice with median and Quantity column with the mean.

# Impute missing 'Quantity' with the mean
retail_df$Quantity <- ifelse(
  is.na(retail_df$Quantity),
  mean(retail_df$Quantity, na.rm = TRUE),
  retail_df$Quantity
)

# Final Missing Values Check 
final_missing_values <- colSums(is.na(retail_df))


# ================================================
# Graded Challenge 2: Customer Analysis
# (20 points)
# ================================================

#Duplicates and outliers
### Graded Challenge 2###

#1. Remove duplicates based on 'CustomerID', 'OrderDate', and 'ProductDescription' columns.
#2. Check for duplicates.
#3. Treat outliers: For the purposes of this lab, treat values outside 1.5 times the interquartile range as outliers and remove the corresponding rows. 

#1. Remove duplicates based on 'CustomerID', 'OrderDate', and 'ProductDescription' columns.
retail_df <- retail_df |>
  distinct(CustomerID, OrderDate, ProductDescription, .keep_all = TRUE)

#2. Check for duplicates.
duplicates <- retail_df |>
  add_count(CustomerID, OrderDate, ProductDescription, name = "duplicate_count") |>
  filter(duplicate_count > 1) |>
  select(-duplicate_count)

print(duplicates)

#3. Treat outliers: For the purposes of this lab, treat values outside 1.5 times the interquartile range as outliers and remove the corresponding rows. The solutions file will show two approaches for doing this.

#Check before removing outliers
print(summary(retail_df))

# Remove rows with UnitPrice or Quantity outside the 1.5-times-IQR bounds
retail_df <- retail_df |>
  filter(
    UnitPrice >= quantile(UnitPrice, 0.25, na.rm = TRUE) - 1.5 * IQR(UnitPrice, na.rm = TRUE),
    UnitPrice <= quantile(UnitPrice, 0.75, na.rm = TRUE) + 1.5 * IQR(UnitPrice, na.rm = TRUE),
    Quantity >= quantile(Quantity, 0.25, na.rm = TRUE) - 1.5 * IQR(Quantity, na.rm = TRUE),
    Quantity <= quantile(Quantity, 0.75, na.rm = TRUE) + 1.5 * IQR(Quantity, na.rm = TRUE)
  )

# View cleaned data
head(retail_df)


# ================================================
# Graded Challenge 3: Standardize Date/Time Formats (20 points)
# ================================================

# Use str_replace_all to expand street abbreviations

#1. Replace "Ln" with "Lane" in the Address column

retail_df <- retail_df %>%
  mutate(Address = str_replace_all(Address,"Ln", "Lane"))

#2. Replace "Blvd" with "Boulevard" in the Address column
retail_df <- retail_df %>%
  mutate(Address = str_replace_all(Address, "Blvd", "Boulevard"))


# ================================================
# Graded Challenge 4: Transform combined fields into structured components (20 points)
# ================================================

#1 Separate the 'Address' column into 'StreetNumber','StreetName','StreetType', 'City', 'State', and 'Zip'
# Separate the address components
retail_df <- retail_df %>%
  separate(
    col = Address,
    into = c("StreetNumber", "StreetName", "StreetType", "City", "State", "Zip"),
    sep = " ", extra = "merge")

#2.Split the FullName column into FirstName and LastName using a space as the separator, taking into account edge cases with middle names.

# Separate the name components
retail_df <- retail_df %>%
  separate(
    col = FullName,
    into = c("FirstName", "LastName"),
    sep = " ", extra = "merge")

print(retail_df)

# ================================================
# Graded Challenge 5: Create required calculated fields (20 points)
# ================================================

#1.Create the Total Revenue field.
## Calculate 'TotalRevenue'
retail_df <- retail_df %>%
    mutate(TotalRevenue =  Quantity * UnitPrice) # YOUR CODE HERE - please use the field name TotalRevenue exactly and do not change it.

#2.Create a EuroPrice field calculating the UnitPrice in Euros (1 USD = 0.92 EUR).
## Add a column for UnitPrice in Euros. Call it EuroPrice (assuming 1 USD = 0.92 EUR)

retail_df <- retail_df %>%
  mutate(EuroPrice = UnitPrice * 0.92)  # YOUR CODE HERE - please use the field name EuroPrice exactly and do not change it.
