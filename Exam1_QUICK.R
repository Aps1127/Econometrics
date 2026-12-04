####################################################################################################
####################################################################################################
##
##  ######## ##     ##    ###    ##     ##       ##
##  ##        ##   ##    ## ##   ###   ###     ####
##  ##         ## ##    ##   ##  #### ####       ##
##  ######      ###    ##     ## ## ### ##       ##
##  ##         ## ##   ######### ##     ##       ##
##  ##        ##   ##  ##     ## ##     ##       ##
##  ######## ##     ## ##     ## ##     ##     ######
##
##   #######  ##     ## ####  ######  ##    ##
##  ##     ## ##     ##  ##  ##    ## ##   ##
##  ##     ## ##     ##  ##  ##       ##  ##
##  ##     ## ##     ##  ##  ##       #####
##  ##  ## ## ##     ##  ##  ##       ##  ##
##  ##    ##  ##     ##  ##  ##    ## ##   ##
##   ##### ##  #######  ####  ######  ##    ##
##
##  >>> EXAM 1  |  QUICK FORMULA SCRIPT  |  one question type per item, one answer each
##
####################################################################################################
####################################################################################################

##  EXAM 1 MATERIAL: Chapters 1-2 (data, probability, sample statistics, simple regression, R^2, units, logs)
##  Built from Exam I, Quizzes 1-6, Problem Sets 1-8 and the Exam 1 master script.
##  Each item: question wording -> type the numbers on the INPUT line -> run -> ONE answer.
##  Ctrl+F plain words from the question. Round to the hundredths at the end.
##  ** RETYPE EVERY INPUT for each new question. ** A fall / decrease = negative number.
##  POPULATION (probabilities given) -> weight by p, never var()/sd()/cov()/cor().
##  SAMPLE (a list of data)         -> var(), sd(), cov(), cor() (they divide by n - 1).
##  SSE = EXPLAINED, SSR = RESIDUAL (this class's naming).
##########################################################################
options(scipen = 999)   # run once


## ===================== A. PERCENT CHANGE vs PERCENTAGE POINTS =====================

# A rate rises from 6% to 7.2%. By what PERCENT does it change?  (and the change in percentage POINTS)
old <- 6; new <- 7.2                     # INPUT
c(percent_change = 100 * (new - old) / old, percentage_points = new - old)    # check: 20 and 1.2
#   The unemployment rate falls from 5% to 4%: fell 20% AND fell 1 percentage point (select both).

# Percent change when x goes from 42 to 79.
x_old <- 42; x_new <- 79                 # INPUT
100 * (x_new - x_old) / x_old            # check: 88.1


## ===================== B. SUMS, MEANS, SAMPLE STATISTICS (a list of data) =====================

# A vector of 16 numbers has first element 44, and each of the remaining elements equals 10. Find the sample mean.
x <- c(44, rep(10, 15))                  # INPUT  (rep(10, 15) = fifteen 10s)
mean(x)                                  # check: 12.13

# A set of n numbers adds up to a total. What is their mean?
total <- 150; n <- 6                     # INPUT
total / n                                # check: 25

# Find the sample standard deviation of x.
x <- c(8, 9, 11, 4)                      # INPUT
sd(x)                                    # check: 2.94      (variance: var(x))

# Find the sample covariance / correlation of x and y.
x <- c(4, 2, 5); y <- c(7, 7, 4)         # INPUT
c(cov = cov(x, y), cor = cor(x, y))      # check: cor -0.76

# A sample has sample covariance Sxy, sample STANDARD DEVIATION Sx, and sample VARIANCE Sy^2. Find the sample correlation.
Sxy <- -9; Sx <- 3; Sy2 <- 36            # INPUT  (a variance gets sqrt; a standard deviation does not)
Sxy / (Sx * sqrt(Sy2))                   # check: -0.5

# Covariance of income ($) and educ is 2,200; correlation 0.14. Income measured in thousands instead. New CORRELATION?
#   ANSWER: 0.14  (correlation never changes with units).  New covariance = 2200 / 1000 = 2.2


## ===================== C. RANDOM VARIABLES (probabilities given) =====================

# A random variable X takes the values ... with probabilities .... Find E[X], E[X^2], Var(X), sd(X).
vals <- c(5, 11, 18); p <- c(0.4, 0.4, 0.2)     # INPUT  (equally likely 3 values: p <- rep(1/3, 3))
c(EX = sum(vals * p), EX2 = sum(vals^2 * p), VarX = sum(vals^2 * p) - sum(vals * p)^2,
  sdX = sqrt(sum(vals^2 * p) - sum(vals * p)^2))                       # check: Var 23.2

# E[X] and E[X^2] are given. Find the standard deviation of aX + b.
EX <- 1; EX2 <- 21; a <- 2               # INPUT  (2X - 4 -> a <- 2; the -4 NEVER matters)
abs(a) * sqrt(EX2 - EX^2)                # check: 8.94   (Exam I #18 - you answered 4.94)

# E[X] and E[X^2] given. Find Var(X).
EX <- 6; EX2 <- 41                       # INPUT
EX2 - EX^2                               # check: 5

# Var(X) given. Find Var(aX + b) / sd(aX + b).
VarX <- 2; a <- 2                        # INPUT
c(Var = a^2 * VarX, sd = abs(a) * sqrt(VarX))                         # check: Var 8

# E[X], E[Y] given. Find E[aX + bY + c].
EX <- 3; EY <- 8; a <- 2; b <- 5; c0 <- -5     # INPUT  ("- c" -> type c0 negative)
a * EX + b * EY + c0                     # check: 41

# Var(X) = 8, Var(Y) = 8, and Cov(X,Y) = -5.7. Find Var(3X - 2Y).
VarX <- 8; VarY <- 8; CovXY <- -5.7; a <- 3; b <- -2       # INPUT (the minus sign goes on b)
a^2 * VarX + b^2 * VarY + 2 * a * b * CovXY                 # check: 172.4   (independent: CovXY <- 0)

# Given E[XY], E[X], E[Y], find Cov(X, Y).
EXY <- 9; EX <- 2; EY <- 2               # INPUT
EXY - EX * EY                            # check: 5

# Given Cov(X, Y), sd(X), sd(Y), find Cor(X, Y).
CovXY <- -4; sdX <- 2; sdY <- 4          # INPUT  (given VARIANCES: sdX <- sqrt(VarX))
CovXY / (sdX * sdY)                      # check: -0.5

# Cov(a1 X + b1, a2 Y + b2) = a1 a2 Cov(X, Y).
CovXY <- 3; a1 <- 5; a2 <- 3             # INPUT
a1 * a2 * CovXY                          # check: 45


## ===================== D. JOINT PROBABILITY TABLE =====================

# X and Y have the joint distribution below. Find Cor(X, Y)  (also E[X], E[Y], Cov, Var, population slope).
X <- c(1, 5, 7, 8)                       # INPUT x column
Y <- c(3, 9, 2, 2)                       # INPUT y column
p <- c(0.1, 0.4, 0.3, 0.2)               # INPUT probability column
EX <- sum(X * p); EY <- sum(Y * p); CovXY <- sum(X * Y * p) - EX * EY
VarX <- sum(X^2 * p) - EX^2; VarY <- sum(Y^2 * p) - EY^2
c(EX = EX, EY = EY, CovXY = CovXY, VarX = VarX, VarY = VarY,
  CorXY = CovXY / sqrt(VarX * VarY), slope_B1 = CovXY / VarX)          # check: Cor -0.41
#   paired values "each equally likely" -> p <- rep(1/3, 3)


## ===================== E. CONDITIONAL EXPECTATION =====================

# Given X = x, Y takes the values 12, 27, and 43 with probabilities 0.5, 0.3, and 0.2. Find E[2Y + 3 | X = x].
vals <- c(12, 27, 43); p <- c(0.5, 0.3, 0.2); a <- 2; b <- 3     # INPUT  (just E[Y | X = x]: a <- 1; b <- 0)
a * sum(vals * p) + b                    # check: 48.4   (Exam I #19 - you answered 167 = no probabilities)

# Among the observations with X = x, the Y values are .... Find E[Y | X = x] (the subgroup average).
y_sub <- c(6, 0, 4, 5)                   # INPUT
mean(y_sub)                              # check: 3.75


## ===================== F. LINES: predict, change, slope =====================

# Suppose y = 5 + 3.7 X1 - 1.7 X2. If X1 rises by 4 and X2 falls by 3, by how much does y change?
b1 <- 3.7; dX1 <- 4                      # INPUT
b2 <- -1.7; dX2 <- -3                    # INPUT  (falls -> negative)
b1 * dX1 + b2 * dX2                      # check: 19.9

# For y = B0 + B1 x, predict y at x.
B0 <- 9; B1 <- 4; x0 <- 6                # INPUT
B0 + B1 * x0                             # check: 33

# On a line, when x increases by dx, y increases by dy. Find the slope.
dx <- 2; dy <- 33                        # INPUT
dy / dx                                  # check: 16.5


## ===================== G. OLS BY HAND (a small sample) =====================

# For the sample x, y, find the OLS slope B1hat from regressing y on x.
x <- c(1, 2, 4, 9, 10); y <- c(1, 1, 10, 5, 9)     # INPUT
coef(lm(y ~ x))[["x"]]                   # check: 0.64     intercept: coef(lm(y ~ x))[[1]]

# For the sample x, y, regress y on x by OLS. Find the OLS residual of the i-th observation.
x <- c(1, 2, 3, 4, 9); y <- c(9, 7, 8, 10, 4); i <- 3              # INPUT
resid(lm(y ~ x))[[i]]                    # check: -0.04    (fitted value: fitted(lm(y ~ x))[[i]])

# For the sample x, y: predict yhat at x0.
x <- c(2, 6, 8); y <- c(2, 2, 8); x0 <- 3                          # INPUT
sum(coef(lm(y ~ x)) * c(1, x0))          # check: 2

# For the sample x, y, regress y on x by OLS. Compute sum of x_i * uhat_i.
#   ANSWER: 0  (ALWAYS - an OLS property; no calculation needed)

# Given cov(x, y) and var(x), find the OLS slope. Given ybar, xbar, slope, find the intercept.
covxy <- -5; varx <- 4                   # INPUT
covxy / varx                             # check: -1.25
ybar <- 12; xbar <- 9; B1hat <- 0.7      # INPUT
ybar - B1hat * xbar                      # check: 5.7

# A fitted line yhat = B0hat + B1hat x. A person has x and actual y. Find the OLS residual.
B0hat <- 1; B1hat <- 0.2; x0 <- 16; y0 <- 8                        # INPUT
y0 - (B0hat + B1hat * x0)                # check: 3.8   (positive = UNDER-predicted)

# For the fitted line yhat = B0hat + B1hat x and the points (X_i, Y_i), find SSR.
B0hat <- 2; B1hat <- 0.5; X <- c(3, 10, 4); Y <- c(8, 7, 1)        # INPUT
sum((Y - (B0hat + B1hat * X))^2)         # check: 29.25


## ===================== H. SST, SSE, SSR, R^2 =====================

# A sample of n = 40 observations has sample variance Sy^2 = 21. Find the total sum of squares, SST.
n <- 40; Sy2 <- 21                       # INPUT  (given an sd instead: Sy2 <- sd^2)
(n - 1) * Sy2                            # check: 819

# A regression has explained sum of squares SSE = 75 and R^2 = 0.33. Find the sum of squared residuals, SSR.
SSE <- 75; R2 <- 0.33                    # INPUT
SSE / R2 - SSE                           # check: 152.27  (SST = SSE / R2 first, then subtract)

# Given SSR and R^2, find SSE.
SSR <- 90; R2 <- 0.40                    # INPUT
SSR / (1 - R2) - SSR                     # check: 60

# Given SST and SSR: SSE / R^2 / fraction UNEXPLAINED.
SST <- 358; SSR <- 161                   # INPUT
c(SSE = SST - SSR, R2 = 1 - SSR / SST, unexplained = SSR / SST)    # check: SSE 197

# Given SST and R^2: SSR and SSE.
SST <- 317; R2 <- 0.58                   # INPUT
c(SSR = SST * (1 - R2), SSE = SST * R2)  # check: SSR 133.14


## ===================== I. OLS PROPERTIES (point of means, missing residual) =====================

# An OLS regression line has intercept B0hat = 1 and slope B1hat = 1.7. The sample mean of x is 5. What is the sample mean of y?
B0hat <- 1; B1hat <- 1.7; xbar <- 5      # INPUT
B0hat + B1hat * xbar                     # check: 9.5

# An OLS regression on five observations has residuals 2.2, -1.7, 1.1, 1.3, and one more. What is the fifth residual?
-sum(c(2.2, -1.7, 1.1, 1.3))             # INPUT the known residuals (CHECK THE MINUS SIGNS)   check: -2.9


## ===================== J. REAL DATA IN R =====================

# Data: ceosal1. How many CEOs are in the sample? / sample mean of roe / sample correlation of salary and roe.
library(wooldridge)
nrow(ceosal1)                            # check: 209
mean(ceosal1$roe)                        # check: 17.18
cor(ceosal1$salary, ceosal1$roe)         # check: 0.11

# Data: wage1. Run the OLS regression of wage on tenure. What is the OLS slope?
library(wooldridge); reg <- lm(wage ~ tenure, data = wage1)
coef(reg)[["tenure"]]                    # check: 0.18

# Data: wage1. Using the OLS regression of wage on tenure, what is the predicted hourly wage of a worker with 10 years of tenure?
library(wooldridge); b <- coef(lm(wage ~ tenure, data = wage1))
b[["(Intercept)"]] + b[["tenure"]] * 10  # check: 6.76

# Data: wage1. Using the OLS regression of wage on tenure, by how much does the predicted hourly wage change when tenure rises from 0 to 9 years?
library(wooldridge); b <- coef(lm(wage ~ tenure, data = wage1))
b[["tenure"]] * 9                        # check: 1.6

# Data: wage1. What percentage of the sample variation in wage is explained by tenure? (percent)
library(wooldridge)
100 * summary(lm(wage ~ tenure, data = wage1))$r.squared            # check: 12.03

# Data: wage1. Using the OLS regression of wage on tenure, what is the OLS residual of the worker in the second row of wage1?
library(wooldridge); reg <- lm(wage ~ tenure, data = wage1)
reg$residuals[[2]]                       # INPUT row   check: -2.11  (residual, NOT fitted)

# Data: bwght. Regress bwght on faminc. Explained sum of squares SSE?
library(wooldridge); reg <- lm(bwght ~ faminc, data = bwght)
sum((bwght$bwght - mean(bwght$bwght))^2) - sum(reg$residuals^2)   # check: 6819.05

# Data: bwght. Same regression. Change in predicted birth weight when faminc rises by 8?
library(wooldridge)
coef(lm(bwght ~ faminc, data = bwght))[["faminc"]] * 8              # check: 0.95

# Data: wage1. Sample mean / sd of a variable; mean within a group.
library(wooldridge)
mean(wage1$wage); sd(wage1$educ)         # check: 5.9, 2.77
mean(wage1$wage[wage1$educ == 12])       # E[wage | educ = 12]   (women: wage1$female == 1)

# Data: wage1. lm(wage ~ educ): slope, intercept, SSR, R^2, predicted wage at 14 years, change for +2 years.
library(wooldridge); reg <- lm(wage ~ educ, data = wage1); b <- coef(reg)
c(slope = b[["educ"]], intercept = b[["(Intercept)"]], SSR = sum(reg$residuals^2),
  R2 = summary(reg)$r.squared, pred_14 = b[[1]] + b[["educ"]] * 14, change_2 = b[["educ"]] * 2)   # check: slope 0.54, SSR 5980.68

# Data: bwght. lm(bwght ~ cigs). Change in predicted birth weight when the mother smokes 5 more cigarettes per day?
library(wooldridge)
coef(lm(bwght ~ cigs, data = bwght))[["cigs"]] * 5                   # check: -2.57


## ===================== K. UNITS AND LOGS (Days 12-13) =====================

# Salary in $1000s on roe gives intercept 963.19 and slope 18.50. Salary in DOLLARS (y x 1000)?  -> both x 1000
B0hat <- 963.19; B1hat <- 18.50; m <- 1000     # INPUT
c(B0hat * m, B1hat * m)                  # check: 963190, 18500

# roe as a DECIMAL instead of percent (x divided by 100) -> slope x 100, intercept unchanged
B1hat <- 18.50                           # INPUT
B1hat * 100                              # check: 1850

# log-level: log(wage)hat = 0.58 + 0.08 educ. Percent change in wage from +dx years of school?
B1hat <- 0.08; dx <- 4                   # INPUT
100 * B1hat * dx                         # check: 32

# log-log (elasticity): salary on sales slope 0.257. Sales rise 10% -> salary rises by what percent?
B1hat <- 0.257; pct_x <- 10              # INPUT
B1hat * pct_x                            # check: 2.57

## END
