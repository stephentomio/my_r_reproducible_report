## -----------------------------------------------------------------------------
##' [FILE: Extra-credit-assignment(Vanilla R (Data Wrangling I Redux))]
##' [DATE: April 17th 2026]
##' [AUTH: Stephen Ogunnubi
##
## -----------------------------------------------------------------------------


## Using the hsls_small.csv data set answer the following questions
## Hint: You’re going to need the code book to identify the necessary variables

## For this assignment, you cannot use the tidyverse or any other packages
## Although it’s now part of vanilla R, you can’t use a |> pipe either
## The purpose of this assignment is learn how to write more traditional-style computer code
## Although you’ve already done this task with tidyverse, this is probably still the hardest extra credit, good luck!
  
##  Hint: Calculating the percentages is the trickiest part of this assignment, with and without tidyverse, as we don’t directly talk about it in the lesson. The output of the table() function should give you the information you need, remember you can access specifc elements of any objects (things you assign) with [].



hsls <- read.csv("data/hsls-small.csv", stringsAsFactors = FALSE)



## Question 1a: What is the average standardized math test score?


mean(hsls$x1txmtscor, na.rm = TRUE)

#Ans: The average standardized math test score is **45.93122**
  



  

## Question 1b: How does this differ by gender?**

hsls$x1sex_factor <- factor(hsls$x1sex, levels = c(1, 2), labels = c("Male", "Female"))

mean(hsls$x1txmtscor[hsls$x1sex_factor == "Male"], na.rm = TRUE)
mean(hsls$x1txmtscor[hsls$x1sex_factor == "Female"], na.rm = TRUE)


#Ans: The difference between the average standardized math test score of male and females in the hsls data is **45.7 (for males)** and **46.2 (for females)**
  




  
## Question 2: Among those students who are under 185% of the federal poverty line in the base year of the survey, what is the median household income category? (include what that category represents)**


below_185 <- hsls[hsls$x1poverty185 == 1, ]

median(below_185$x1famincome, na.rm = TRUE)

#Ans: According to the codebook, 2 is the category of families that earn >$15,000 and <= $35,000. Therefore, since the analysis we ran returned with the value 2, the median household income category among students who are under 185% of the federal poverty line in the base year of the survey is **"> $15,000 and <= $35,000"**
  
  



## Question 3: Of the students who earned a high school credential (traditional diploma or GED), what percentage earned a GED or equivalency?**
  

earned_hscred <- hsls[hsls$x4hscompstat %in% c(1, 2), ]

mean(earned_hscred$x4hscompstat == 2, na.rm = TRUE) * 100


#Ans: 4.2% of the students who earned a high school credential earned a GED or equivalence 




  
## Question 3b: How does this differ by region?**

earned_hscred <- hsls[hsls$x4hscompstat %in% c(1, 2), ]

ged_by_region <- tapply(
  earned_hscred$x4hscompstat == 2,
  earned_hscred$x1region,
  mean,
  na.rm = TRUE
) * 100

ged_by_region


#Ans: The percentage of students earning a GED (among those with a credential) varies by region. 
#(1) Northeast - 2.71%
#(2) Midwest - 3.40%
#(3) South - 4.94%
#(4) West - 5.15%
#The South had the highest percent while the Northeast had the lowest





  
## Question 4a: What percentage of students ever attended a post-secondary institution by February 2016?**

ps_percent <- mean(hsls$x4evratndclg == 1, na.rm = TRUE) * 100

ps_percent

#Ans: 55.54% of students attended a post-secondary institution by February 2016


  


## Question 4b: Optional: Give the cross tabulation for both family incomes above/below $35,000 and region**

## -----------------------------------------------------------------------------
##' *END SCRIPT*
## -----------------------------------------------------------------------------