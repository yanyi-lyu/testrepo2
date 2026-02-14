## Übung 1
bundesliga <- c(
  "FC Bayern" = 55L,
  "BVB"  = 51L,
  "RB Leipzig"= 50L,
  "Borussia MGB"= 49L,
  "Bayer 04" = 47L,
  "FC Schalke 04"  = 37L,
  "VfL Wolfsburg"= 36L,
  "SC Freiburg" = 36L,
  "TSG Hoffenheim" = 35L,
  "1. FC Köln"= 32L,
  "Union Berlin"= 30L,
  "Eintracht Frankfurt" = 28L,
  "Hertha Berlin"= 28L,
  "FC Augsburg"  = 27L,
  "Mainz 05" = 26L,
  "Fortuna Duesseldorf" = 22L,
  "Werder Bremen" = 26L,
  "SC Paderborn"  = 16L)

typeof(bundesliga)

head(bundesliga, 3)
tail(bundesliga, 3)

team_selection <- bundesliga[c("SC Freiburg", "SC Paderborn","TSG Hoffenheim" )]
mean(team_selection)
sum(team_selection)

x <- (team_selection - mean(team_selection)/11.26943
x

  
## Übung 2
wines <- c("sauvignon blanc", "chardonnay", "merlot", "pinot grigio", "riesling",
  "white", "zinfadel", "sauvignon blanc", "rose", "cabernet sauvignon",
  "primitivo", "saint emilion", "pinot blanc", "riesling", "white", "white",
  "lugana", "red", "merlot", "white", "sauvignon blanc", "amarone",
  "pinot gris", "elbling", "blanc de noirs", "merlot", "beer", "rioja") 

wines_cat <-  c("white", "white", "red", "white", "white", "white", "red", "white", "other",
    "red", "red", "red", "white", "white", "white", "white", "white", "red", "red")
wines_cat <- as.factor(wines_cat)
wines_cat

table(wines_cat)

wines_cat <- factor(wines_cat, levels = c("red", "white", "other","Rose wines"))
table(wines_cat)
wines_cat[9] <- "Rose wines"
table(wines_cat)

wine_prices <- c("0-20", "20-100", "20-100", "0-20", "0-20", "0-20", "0-20", "100-200")
wine_prices <- as.factor(wine_prices)
table(wine_prices)


name <- c("Linda", "Eva", "Matthias")
gender <- as.factor(c("F","F", "M"))
point_ex1 <- c(15,18,12)
point_ex2 <- c(9, 16, 8)
point_ex3 <- c(83,95,39)

mylist <- list(name = c("Linda", "Eva", "Matthias"),
               gender = c("F","F", "M"),
               point_ex1 = c(15,18,12),
               point_ex2 = c(9, 16, 8),
               point_ex3 = c(83,95,39))

mylist

mylist[[3]]
mylist$point_ex1
mylist["point_ex1"]

str(mylist)
summary(mylist)

#a <- ifelse(point_ex1 < 10, F, T)
#b <- ifelse(point_ex2 < 10, F, T)
#c <- ifelse(point_ex3 < 50, F, T)
#passend <- a & b & c
#passend
#mylist$passend <-  a & b & c
#str(mylist)
#class(mylist)

standard <- (20+20+100)/2
mylist$points_total <- mylist$point_ex1 + mylist$point_ex2 + mylist$point_ex3
mylist$passend <- ifelse(mylist$points_total < standard, F, T )
mylist$points_total <- NULL
str(mylist)
class(mylist)


mylist$passed_factor <- as.factor(ifelse(mylist$passend == TRUE, "yes", "no"))
str(mylist)

mylist <- mylist[c(6,1,2,3,4,5,7)]
mylist

mylist$name <- NULL
mylist

class(mylist[1])
class(mylist[[1]])



cohorts <- list(
  Monday = c(1.0, 1.0, 5.0, 3.3, 2.0),
  Tuesday = c(2.0, 2.0, 4.0, 5.0, 1.0, 1.3, 1.7, 2.0),
  Wednesday = c(3.3, 4.0, 5.0, 1.0, 5.0, 5.0))


lapply(cohorts, length)

names(cohorts) <- c("cohort1", "cohort2", "cohort3")
cohorts

cohorts_sort <- lapply(cohorts, sort)
cohorts_sort

lapply(cohorts, "<", 5)
