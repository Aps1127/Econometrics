####################################################################################################
####################################################################################################
##
##  ######## ##     ##    ###    ##     ##     #######
##  ##        ##   ##    ## ##   ###   ###    ##     ##
##  ##         ## ##    ##   ##  #### ####           ##
##  ######      ###    ##     ## ## ### ##     #######
##  ##         ## ##   ######### ##     ##    ##
##  ##        ##   ##  ##     ## ##     ##    ##
##  ######## ##     ## ##     ## ##     ##    #########
##
##   #######  ##     ## ####  ######  ##    ##
##  ##     ## ##     ##  ##  ##    ## ##   ##
##  ##     ## ##     ##  ##  ##       ##  ##
##  ##     ## ##     ##  ##  ##       #####
##  ##  ## ## ##     ##  ##  ##       ##  ##
##  ##    ##  ##     ##  ##  ##    ## ##   ##
##   ##### ##  #######  ####  ######  ##    ##
##
##  >>> EXAM 2  |  QUICK FORMULA SCRIPT  |  one question type per item, one answer each
##
####################################################################################################
####################################################################################################

##  EXAM 2 MATERIAL: units, logs, variance of OLS, standard errors, multiple regression, omitted-variable bias
##  Built from Exam II (every computation, exact wording), Problem Sets 8-12 and Quizzes 8-10.
##  Each item: question wording -> type the numbers on the INPUT line -> run -> ONE answer.
##  ** RETYPE EVERY INPUT for each new question ** (Exam II: Q21 used Q20's numbers, Q34 reused Q33's answer)
##  A FALL / DECREASE = negative number.  Coefficients by NAME: b["educ"].  df: reg$df.residual
##  If library(wooldridge) errors: install.packages("wooldridge")
##########################################################################
options(scipen = 999)   # run once


## ===================== B1. UNITS OF MEASUREMENT =====================

# x measured in PERCENT (15 means 15%) -> measured as a DECIMAL instead (0.15 means 15%). New slope?   x got DIVIDED by 100 -> slope TIMES 100
b1 <- 21.38                              # INPUT
b1 * 100                                 # check: 2138  (Exam II #14)   (PS13: 0.098 -> 9.8)

# x measured as a DECIMAL (0.05 means 5%) -> measured in PERCENT instead (5 means 5%). New slope?   x got MULTIPLIED by 100 -> slope DIVIDED by 100
b1 <- 81                                 # INPUT
b1 / 100                                 # check: 0.81  (Quiz 11 #6)

# Every value of y is MULTIPLIED by m (dollars to cents m = 100; thousands to dollars m = 1000). New OLS slope?
b1 <- 1.66; m <- 100                     # INPUT
b1 * m                                   # check: 166      (intercept also times m)

# Every value of y is DIVIDED by k. New OLS slope?
b1 <- 1.66; k <- 1000                    # INPUT
b1 / k

# Every value of x is MULTIPLIED by m. New OLS slope?
b1 <- 0.34; m <- 10                      # INPUT
b1 / m                                   # check: 0.034    (intercept unchanged, R^2 unchanged)

# Every value of x is DIVIDED by k. New OLS slope?
b1 <- 0.97; k <- 1000                    # INPUT
b1 * k                                   # check: 970

# Both: y in cents (x100) AND educ in months (x12). New slope?
b1 <- 0.54; my <- 100; mx <- 12          # INPUT
b1 * my / mx                             # check: 4.5

# log(y) regression, y measured in dollars instead of thousands (y times 1000). New INTERCEPT?
b0 <- 4.2; m <- 1000                     # INPUT  (the SLOPE does not change)
b0 + log(m)                              # check: 11.11

# Covariance of income ($) and educ is 2,200, correlation 0.14. Income in thousands instead. New CORRELATION?   ANSWER: 0.14 (never changes)
# New covariance:  2200 / 1000 = 2.2

# Data: ceosal1. lm(salary ~ sales). Salary in DOLLARS instead of thousands. New OLS slope?
library(wooldridge)
coef(lm(salary ~ sales, data = ceosal1))["sales"] * 1000      # check: 15.47


## ===================== B2. LOG MODELS (given numbers) =====================

# LOG-LEVEL: log(y)hat = b0 + b1 x. By about what percent does predicted y change when x rises by dx?
b1 <- 0.051; dx <- 2                     # INPUT (x FALLS by 1 -> dx <- -1)
100 * b1 * dx                            # check: 10.2  (Exam II #15)

# LOG-LEVEL with TWO x's: log(y)hat = b0 + b1 x1 + b2 x2. x1 changes by dx1 and x2 by dx2. Percent change in y?
b1 <-  0.038; dx1 <- 3                   # INPUT slope WITH its sign, change WITH its sign
b2 <- -0.042; dx2 <- 3                   # INPUT   ** RETYPE ALL FOUR NUMBERS **
100 * (b1 * dx1 + b2 * dx2)              # check: -1.2  (Exam II #21)

# LOG-LEVEL, x measured in MONTHS, asked about one more YEAR. Percent change?
b1 <- 0.0032                             # INPUT slope per month
100 * b1 * 12                            # check: 3.84

# LOG-LOG: log(y)hat = b0 + b1 log(x). Percent change in y when x rises by pct%? (ELASTICITY)
b1 <- 0.78; pct <- 12                    # INPUT (x FALLS 19% -> pct <- -19)
b1 * pct                                 # check: 9.36  (Exam II #16)

# LEVEL-LOG: y = b0 + b1 log(x). How many UNITS does y change when x rises by pct%?
b1 <- 33.9; pct <- 9                     # INPUT
b1 / 100 * pct                           # check: 3.05


## ===================== B3. LOG MODELS (real data) =====================

# Data: ceosal1. Regress log(salary) on log(sales). By about what percent does predicted salary change when sales rise by 21%?  (LOG-LOG)
library(wooldridge); b <- coef(lm(log(salary) ~ log(sales), data = ceosal1))
b["log(sales)"] * 21                     # INPUT the 21    check: 5.39  (Exam II #30)

# Data: bwght. lm(log(bwght) ~ log(faminc)) LOG-LOG. Percent change in birth weight when family income rises 15%?
library(wooldridge); b <- coef(lm(log(bwght) ~ log(faminc), data = bwght))
b["log(faminc)"] * 15                    # check: 0.31

# Data: ceosal1. lm(log(salary) ~ roe). Percent change in salary when roe rises by 4 points?
library(wooldridge); b <- coef(lm(log(salary) ~ roe, data = ceosal1))
100 * b["roe"] * 4                       # check: 5.55

# Data: wage1. lm(log(wage) ~ exper). Percent change in wage with 10 more years of experience?
library(wooldridge); b <- coef(lm(log(wage) ~ exper, data = wage1))
100 * b["exper"] * 10                    # check: 4.36

# Data: ceosal1. lm(salary ~ log(sales)) LEVEL-LOG. Thousand-dollar change in salary when sales rise 10%?
library(wooldridge); b <- coef(lm(salary ~ log(sales), data = ceosal1))
b["log(sales)"] / 100 * 10               # check: 26.29

# Data: wage1. Regress log(wage) on educ, exper and numdep. Percent change when education rises by 2 years AND experience rises by 4 years?
library(wooldridge); b <- coef(lm(log(wage) ~ educ + exper + numdep, data = wage1))
100 * (b["educ"] * 2 + b["exper"] * 4)   # INPUT names and changes   check: 24.1  (Exam II #34)

# Data: wage1. Same regression. Predicted hourly wage IN DOLLARS at educ = 13, exper = 17, numdep = 1?
library(wooldridge); b <- coef(lm(log(wage) ~ educ + exper + numdep, data = wage1))
exp(b["(Intercept)"] + b["educ"] * 13 + b["exper"] * 17 + b["numdep"] * 1)   # check: 5.29  (Exam II #33)

# Data: wage1. lm(log(wage) ~ educ + exper + tenure). Percent change when educ rises 1 and tenure rises 2?
library(wooldridge); b <- coef(lm(log(wage) ~ educ + exper + tenure, data = wage1))
100 * (b["educ"] * 1 + b["tenure"] * 2)  # check: 13.62

# Data: hprice1. reg <- lm(log(price) ~ log(sqrft) + bdrms). Predicted price of a 2,000-square-foot house with 3 bedrooms (thousands)?
library(wooldridge); b <- coef(lm(log(price) ~ log(sqrft) + bdrms, data = hprice1))
exp(b["(Intercept)"] + b["log(sqrft)"] * log(2000) + b["bdrms"] * 3)        # check: 279.89  (2,500 and 4 -> 348.23)

# Data: ceosal1. lm(log(salary) ~ log(sales) + roe). Predicted salary at sales 5000 and roe 15?
library(wooldridge); b <- coef(lm(log(salary) ~ log(sales) + roe, data = ceosal1))
exp(b["(Intercept)"] + b["log(sales)"] * log(5000) + b["roe"] * 15)          # check: 1067.66


## ===================== B4. VARIANCE OF OLS / STANDARD ERRORS (given numbers) =====================

# A simple regression on n observations has sigma-hat, and the sample STANDARD DEVIATION of X is Sx. Find se(B1hat).
n <- 18; sigma_hat <- 9.3; Sx <- 0.7     # INPUT   (Sx is a STANDARD DEVIATION -> it gets squared)
sigma_hat / sqrt((n - 1) * Sx^2)         # check: 3.22  (Exam II #17)

# Same, but the sample VARIANCE of X (Sx^2) is given.
n <- 26; sigma <- 3; Sx2 <- 4            # INPUT   (Sx2 is a VARIANCE -> NOT squared again)
sigma / sqrt((n - 1) * Sx2)              # check: 0.3

# sd(B1hat) is given. The sample is k times as large (SST k times as large, R^2 unchanged). New sd(B1hat)?   DIVIDE by sqrt(k)
sd_old <- 6.72; k <- 8                   # INPUT
sd_old / sqrt(k)                         # check: 2.38  (Exam II #18)   (PS13: 2.83, 25 times -> 0.57)

# Var(B1hat) = sigma^2 / SST_X. Given sigma^2 and SST_X, find Var(B1hat).
sigma2 <- 9; SSTx <- 40                  # INPUT
sigma2 / SSTx

# Given the error SD sigma and the x values, find sd(B1hat).
sigma <- 4; x <- c(2, 7, 8, 9, 10)       # INPUT
sigma / sqrt(sum((x - mean(x))^2))       # check: 0.64

# Given n and the sample SD of x, find SST_X.
n <- 149; Sx <- 3.2                      # INPUT
(n - 1) * Sx^2                           # check: 1515.52

# SIMPLE regression: given n and SSR, find the estimate of the error variance sigma-hat^2.
n <- 29; SSR <- 294                      # INPUT
SSR / (n - 2)                            # (simple regression divides by n - 2)

# MULTIPLE regression with K independent variables on n observations has SSR. Find the standard error of the regression sigma-hat.
n <- 38; K <- 5; SSR <- 597              # INPUT
sqrt(SSR / (n - K - 1))                  # check: 4.32  (Exam II #25)

# A multiple regression has sigma-hat. For X_j, SST_j and R_j^2 are given. Find se(Bjhat).
sigma_hat <- 29.3; SSTj <- 74; R2j <- 0.19   # INPUT
sigma_hat / sqrt(SSTj * (1 - R2j))       # check: 3.78  (Exam II #26)


## ===================== B5. STANDARD ERROR PIECES IN R (PS12 / Exam II #36-37) =====================
##  EDIT the reg line and the variable names. Example: wage2, X_j = educ.
library(wooldridge)
reg <- lm(wage ~ educ + exper + IQ, data = wage2)                  # INPUT the regression from the question

# How many degrees of freedom?
reg$df.residual                          # check: 931

# Compute the standard error of the regression, sigma-hat = sqrt(SSR / (n - K - 1)).
sqrt(sum(reg$residuals^2) / reg$df.residual)                       # check: 370.76  (Exam II #36)  (= summary(reg)$sigma)

# For X_j, find R_j^2: the R^2 from regressing X_j on the OTHER independent variables (NO y).
summary(lm(educ ~ exper + IQ, data = wage2))$r.squared             # INPUT X_j ~ the other x's   check: 0.39  (Exam II #37)

# SST_j for X_j.
sum((wage2$educ - mean(wage2$educ))^2)   # INPUT the X_j variable (both places)

# se(Bjhat) by hand = sigma-hat / sqrt(SST_j (1 - R_j^2)), and the check from summary().
summary(reg)$sigma / sqrt(sum((wage2$educ - mean(wage2$educ))^2) * (1 - summary(lm(educ ~ exper + IQ, data = wage2))$r.squared))
summary(reg)$coefficients["educ", "Std. Error"]                    # must match the line above

# PS12 version: hprice1, price ~ sqrft + bdrms + lotsize, X_j = bdrms -> df 84, sigma-hat 59.83, SST_j 61.59, R_j^2 0.28, se 9.01
# PS13 #19: wage1, log(wage) ~ educ + exper + tenure, X_j = tenure -> summary(lm(tenure ~ educ + exper, data = wage1))$r.squared = 0.26


## ===================== B6. MULTIPLE REGRESSION =====================

# A multiple regression gives yhat = b0 + b1 x1 + b2 x2. Find the predicted value yhat at x1, x2.
b0 <- 2; b1 <- 0.5; b2 <- 0.4            # INPUT
x1 <- 12; x2 <- 5                        # INPUT
b0 + b1 * x1 + b2 * x2                   # check: 10  (Exam II #19)

# yhat = b0 + b1 x1 + b2 x2. If x1 rises by dx1 and x2 rises by dx2, by how much does yhat change? (intercept drops out)
b1 <- 2.1; dx1 <- 3                      # INPUT
b2 <- -1.8; dx2 <- 6                     # INPUT
b1 * dx1 + b2 * dx2                      # check: -4.5  (Exam II #20)   (Exam I: 3.7*4 + (-1.7)*(-3) = 19.9)

# The sample means of the independent variables are given. What is the sample mean ybar? (point of means)
b0 <- 4.4; b1 <- 1.6; b2 <- -0.2         # INPUT
x1bar <- 9.8; x2bar <- 3.7               # INPUT
b0 + b1 * x1bar + b2 * x2bar             # check: 19.34  (Exam II #22)

# Data: gpa1. Regress colGPA on ACT and hsGPA. Predicted college GPA at ACT = 21 and hsGPA = 3.4?
library(wooldridge); b <- coef(lm(colGPA ~ ACT + hsGPA, data = gpa1))
b["(Intercept)"] + b["ACT"] * 21 + b["hsGPA"] * 3.4                 # check: 3.03  (Exam II #31)

# Data: wage1. reg <- lm(wage ~ educ + exper + tenure). Predicted hourly wage at educ 14, exper 10, tenure 5?
library(wooldridge); b <- coef(lm(wage ~ educ + exper + tenure, data = wage1))
b["(Intercept)"] + b["educ"] * 14 + b["exper"] * 10 + b["tenure"] * 5      # check: 6.58

# Data: wage1. Same regression. Change in predicted wage when tenure rises by 3 (educ, exper fixed)?
library(wooldridge); b <- coef(lm(wage ~ educ + exper + tenure, data = wage1))
b["tenure"] * 3                          # check: 0.51


## ===================== B7. OMITTED-VARIABLE BIAS  (3.23: simple = multiple + bhat2 * dtilde1) =====================

# Simple slope btilde1, bhat2 and dtilde1 given. Find the MULTIPLE-regression slope bhat1.
btilde1 <- -0.76; bhat2 <- 0.24; dtilde1 <- 0.63    # INPUT
btilde1 - bhat2 * dtilde1                # check: -0.91  (Exam II #23)

# bhat1, bhat2, dtilde1 given. Find the SIMPLE-regression slope btilde1.
bhat1 <- -0.45; bhat2 <- 2.2; dtilde1 <- -0.3       # INPUT
bhat1 + bhat2 * dtilde1

# btilde1, bhat1, dtilde1 given. Find bhat2.
btilde1 <- 0.92; bhat1 <- 0.61; dtilde1 <- 0.4      # INPUT
(btilde1 - bhat1) / dtilde1

# In the population, B2 and the slope from regressing the omitted on the included (delta1) are given. What is the bias, Bias(btilde1)?
beta2 <- 8.12; delta1 <- 0.32            # INPUT (keep both signs)
beta2 * delta1                           # check: 2.6  (Exam II #24)   (PS13: -3.4 * -0.63 = 2.14)

# Data: wage2. lm(wage ~ educ + IQ) and lm(IQ ~ educ). Compute bhat2 * dtilde1 (IQ coefficient times the educ slope).
library(wooldridge)
coef(lm(wage ~ educ + IQ, data = wage2))["IQ"] * coef(lm(IQ ~ educ, data = wage2))["educ"]    # check: 18.16  (Exam II #35)
#   pattern: coef(lm(Y ~ X1 + X2))["X2"] * coef(lm(X2 ~ X1))["X1"]
#   hprice1: price ~ bdrms + sqrft, sqrft ~ bdrms -> 46.83     wage1: wage ~ educ + exper, exper ~ educ -> -0.10


## ===================== B8. DATA BASICS IN R =====================

# Data: hprice1. Sample mean of price / sample standard deviation of sqrft.
library(wooldridge)
mean(hprice1$price)                      # check: 293.55  (Exam II #27)
sd(hprice1$sqrft)                        # check: 577.19  (Exam II #29)

# Data: wage1. Sample mean hourly wage AMONG WOMEN (female = 1).  (NOT mean(wage1$female) - that is the share of women)
library(wooldridge)
mean(wage1$wage[wage1$female == 1])      # check: 4.59  (Exam II #28)      men: female == 0

# Data: ceosal1. Number of CEOs / mean of roe / correlation of salary and roe.
library(wooldridge)
nrow(ceosal1); mean(ceosal1$roe); cor(ceosal1$salary, ceosal1$roe)   # check: 209, 17.18, 0.11

# Data: wage1. reg <- lm(wage ~ tenure). Slope / predicted wage at tenure 10 / change for 9 more years / % of variation explained / RESIDUAL of row 2.
library(wooldridge); reg <- lm(wage ~ tenure, data = wage1)
coef(reg)["tenure"]                      # check: 0.18
coef(reg)["(Intercept)"] + coef(reg)["tenure"] * 10     # check: 6.76
coef(reg)["tenure"] * 9                  # check: 1.6
100 * summary(reg)$r.squared             # check: 12.03
reg$residuals[2]                         # INPUT row   check: -2.11   (residual, NOT fitted: reg$fitted.values[2])

# Data: bwght. lm(bwght ~ faminc). Explained sum of squares SSE / change for +8 faminc.
library(wooldridge); reg <- lm(bwght ~ faminc, data = bwght)
sum((bwght$bwght - mean(bwght$bwght))^2) - sum(reg$residuals^2)   # check: 6819.05
coef(reg)["faminc"] * 8                  # check: 0.95




## ===================== B9. MORE FROM PS9-12 =====================

# SIMPLE regression: given n, SSR and SST_X (or sd of x), find the standard error se(B1hat).
n <- 30; SSR <- 190; SSTx <- 80          # INPUT  (given sd of x: SSTx <- (n - 1) * sd^2)
sqrt(SSR / (n - 2)) / sqrt(SSTx)

# Data: ceosal1, reg <- lm(salary ~ roe). Standard error of the roe slope by hand.
library(wooldridge); reg <- lm(salary ~ roe, data = ceosal1)
sqrt(sum(reg$residuals^2) / (nrow(ceosal1) - 2)) / sqrt(sum((ceosal1$roe - mean(ceosal1$roe))^2))   # check: 11.12

# Data: wage1, reg <- lm(wage ~ educ). Standard error of the regression sigma-hat?
library(wooldridge)
summary(lm(wage ~ educ, data = wage1))$sigma                         # check: 3.38

# Data: wage1. SST_x for educ (total sum of squares of the explanatory variable)?
library(wooldridge)
sum((wage1$educ - mean(wage1$educ))^2)   # check: 4025.43

# Data: hprice1. reg <- lm(price ~ sqrft + bdrms + lotsize), X_j = bdrms: df, sigma-hat, SST_j, R_j^2, se (PS12 #8-12).
library(wooldridge); reg <- lm(price ~ sqrft + bdrms + lotsize, data = hprice1)
reg$df.residual                          # check: 84
summary(reg)$sigma                       # check: 59.83
sum((hprice1$bdrms - mean(hprice1$bdrms))^2)                        # check: 61.59
summary(lm(bdrms ~ sqrft + lotsize, data = hprice1))$r.squared      # check: 0.28
summary(reg)$coefficients["bdrms", "Std. Error"]                    # check: 9.01

# Data: gpa1. reg <- lm(colGPA ~ ACT + hsGPA). Predicted colGPA at the means of ACT and hsGPA? (point of means)
library(wooldridge); b <- coef(lm(colGPA ~ ACT + hsGPA, data = gpa1))
b["(Intercept)"] + b["ACT"] * mean(gpa1$ACT) + b["hsGPA"] * mean(gpa1$hsGPA)   # check: 3.06 (= mean(gpa1$colGPA))

# Data: ceosal1. lm(log(salary) ~ log(sales) + roe). Percent change in salary when roe rises 10 (sales fixed)?
library(wooldridge); b <- coef(lm(log(salary) ~ log(sales) + roe, data = ceosal1))
100 * b["roe"] * 10                      # check: 17.87

# Data: bwght. Slope on cigs in the simple regression lm(bwght ~ cigs) / holding faminc fixed?
library(wooldridge)
coef(lm(bwght ~ cigs, data = bwght))["cigs"]                        # check: -0.51
coef(lm(bwght ~ cigs + faminc, data = bwght))["cigs"]               # check: -0.46

# Data: vote1. totexpend = expendA + expendB included with both -> R reports NA (perfect collinearity, MLR3).
library(wooldridge); v <- vote1; v$totexpend <- v$expendA + v$expendB
coef(lm(voteA ~ expendA + expendB + totexpend, data = v))           # totexpend = NA

## END
