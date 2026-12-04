####################################################################################################
####################################################################################################
##
##  ######## ##     ##    ###    ##     ##     #######
##  ##        ##   ##    ## ##   ###   ###    ##     ##
##  ##         ## ##    ##   ##  #### ####           ##
##  ######      ###    ##     ## ## ### ##     #######
##  ##         ## ##   ######### ##     ##           ##
##  ##        ##   ##  ##     ## ##     ##    ##     ##
##  ######## ##     ## ##     ## ##     ##     #######
##
##  ######## ##     ## ######## ########  ##    ## ######## ##     ## #### ##    ##  ######
##  ##       ##     ## ##       ##     ##  ##  ##     ##    ##     ##  ##  ###   ## ##    ##
##  ##       ##     ## ##       ##     ##   ####      ##    ##     ##  ##  ####  ## ##
##  ######   ##     ## ######   ########     ##       ##    #########  ##  ## ## ## ##   ####
##  ##        ##   ##  ##       ##   ##      ##       ##    ##     ##  ##  ##  #### ##    ##
##  ##         ## ##   ##       ##    ##     ##       ##    ##     ##  ##  ##   ### ##    ##
##  ########    ###    ######## ##     ##    ##       ##    ##     ## #### ##    ##  ######
##
##  >>> EXAM 3 (FINAL, Chapter 4)  |  EVERYTHING SCRIPT  |  master test blocks + Days 22-26 solved
##
####################################################################################################
####################################################################################################


##########################################################################
##  t-TEST CARD  -  paste into R, change the 5 INPUT lines, run the whole thing
##########################################################################

bhat  <- 1.32    # INPUT: the estimate (the coefficient)
se    <- 0.14    # INPUT: its standard error
a     <- 1       # INPUT: the number after "H0: beta =" (almost always 0)   <- NOT alpha
alpha <- 0.05    # INPUT: the significance level (5% = 0.05, 1% = 0.01; none given -> 0.05)
df    <- 88      # INPUT: degrees of freedom = n - K - 1  (real data: reg$df.residual)

## LINE 1: the t-statistic = how many standard errors the estimate is from the H0 number
t <- (bhat - a) / se
t

## LINE 2: the critical value c = how far out t must be to reject H0. Pick the one that matches H1:
c_two   <- qt(1 - alpha / 2, df)   # H1 says "!=" (any effect / either direction)
c_right <- qt(1 - alpha, df)       # H1 says ">"  (increases / positive)
c_left  <- qt(alpha, df)           # H1 says "<"  (reduces / negative)  -> this c is NEGATIVE
c(c_two = c_two, c_right = c_right, c_left = c_left)

## DECISION: TRUE = REJECT H0, FALSE = fail to reject H0
c(reject_if_H1_is_not_equal = abs(t) > c_two,     # compare t without its sign
  reject_if_H1_is_greater   = t > c_right,        # a negative t can never reject here
  reject_if_H1_is_less      = t < c_left)         # a positive t can never reject here

## LINE 3: the two-sided p-value = how unlikely a t this far out is if H0 were true
p <- 2 * (1 - pt(abs(t), df))
p
c(reject_at_10pct = p < 0.10, reject_at_5pct = p < 0.05, reject_at_1pct = p < 0.01)   # reject when p < alpha

## (real data, H0: beta = 0 only: R already prints this p in the Pr(>|t|) column of summary(reg))

##########################################################################
##  EXAM 3 (FINAL, Chapter 4) - EVERYTHING SCRIPT
##  PART 0 = master blocks (print EVERYTHING for a test at once)
##  PART 1 = every Chapter 4 computation, one per item (same as Exam 3 QUICK)
##  PART 2 = Days 22-26 solved
##  Change the INPUT lines, highlight the WHOLE block, Ctrl+Enter.
##########################################################################
options(scipen = 999)


##########################################################################
##  PART 0-A   t-TEST MASTER BLOCK  (given numbers)
##  Prints: t, critical values for all three alternatives at 10/5/1%, decisions, p-value, CI
##########################################################################
bhat  <- -0.75                  # INPUT estimate
se    <- 0.46                   # INPUT standard error
a     <- 1                      # INPUT the value in H0 (usually 0)
df    <- 60                     # INPUT df (or n - K - 1: type n and K below)
n <- NA; K <- NA                # INPUT only if df is not given
t_in  <- NA                     # INPUT only if the question GIVES the t-statistic (then bhat/se are ignored)
if (!is.na(n)) df <- n - K - 1
t <- if (!is.na(t_in)) t_in else (bhat - a) / se
out <- sapply(c(0.10, 0.05, 0.01), function(al) c(
  c_right = qt(1 - al, df), c_left = qt(al, df), c_two = qt(1 - al / 2, df),
  reject_if_H1_greater = t > qt(1 - al, df), reject_if_H1_less = t < qt(al, df),
  reject_if_H1_twosided = abs(t) > qt(1 - al / 2, df)))
colnames(out) <- c("10%", "5%", "1%")
c(t = t, df = df, p_two_sided = 2 * (1 - pt(abs(t), df)), p_one_sided_right = 1 - pt(t, df), p_one_sided_left = pt(t, df))
round(out, 4)                   # 1 = REJECT, 0 = fail to reject
if (is.na(t_in)) rbind(CI_90 = bhat + c(-1, 1) * qt(0.95, df) * se,
                       CI_95 = bhat + c(-1, 1) * qt(0.975, df) * se,
                       CI_99 = bhat + c(-1, 1) * qt(0.995, df) * se)
# check (as typed): t -3.80.   With t_in <- -1.80, df 60: c_left 5% -1.67 (reject), c_two 5% 2.00 (fail).


##########################################################################
##  PART 0-B   REAL-DATA TEST MASTER BLOCK
##  Prints the full table, df, and for ONE variable: t for H0: beta = a, p-value, critical values, decisions, CI
##########################################################################
library(wooldridge)
reg <- lm(log(salary) ~ log(sales) + log(mktval) + ceoten, data = ceosal2)   # INPUT
v   <- "log(sales)"             # INPUT variable name EXACTLY as in the formula
a   <- 0.2                      # INPUT value in H0 (usually 0)
s <- summary(reg)$coefficients; df <- reg$df.residual
print(round(s, 4))              # Estimate | Std. Error | t value (tests 0) | Pr(>|t|) (two-sided, tests 0)
t <- (s[v, "Estimate"] - a) / s[v, "Std. Error"]
c(df = df, n_used = nobs(reg), estimate = s[v, "Estimate"], se = s[v, "Std. Error"],
  t_for_H0_a = t, p_two_sided = 2 * (1 - pt(abs(t), df)), p_right = 1 - pt(t, df), p_left = pt(t, df))
round(sapply(c(0.10, 0.05, 0.01), function(al) c(alpha = al, c_right = qt(1 - al, df), c_left = qt(al, df), c_two = qt(1 - al / 2, df),
                                                 reject_greater = t > qt(1 - al, df), reject_less = t < qt(al, df), reject_two = abs(t) > qt(1 - al / 2, df))), 4)
rbind(CI_90 = confint(reg, level = 0.90)[v, ], CI_95 = confint(reg, level = 0.95)[v, ], CI_99 = confint(reg, level = 0.99)[v, ])
# check: t_for_H0_a -0.95, p_two_sided 0.35, CI_95 lower 0.09


##########################################################################
##  PART 0-C   p-VALUE / CI DECISIONS  (given p or a CI)
##########################################################################
p <- 0.03                       # INPUT two-sided p-value for H0: beta = 0
c(reject_10 = p < 0.10, reject_5 = p < 0.05, reject_1 = p < 0.01,
  zero_outside_90CI = p < 0.10, zero_outside_95CI = p < 0.05, zero_outside_99CI = p < 0.01)
L <- -0.30; U <- 0.10           # INPUT a CI
a_vals <- c(0, 0.2)             # INPUT the H0 values to check
sapply(a_vals, function(a) if (a >= L && a <= U) "inside: FAIL TO REJECT" else "outside: REJECT")



##########################################################################
##########################################################################
##  PART 1   EVERY CHAPTER 4 COMPUTATION
##########################################################################
##########################################################################

## ===================== A1. DEGREES OF FREEDOM =====================

# A multiple regression with K independent variables is estimated on n observations. How many degrees of freedom does the t-statistic for Bjhat have?
n <- 189; K <- 5                         # INPUT
n - K - 1                                # check: 183    (Quiz 11: n = 82, K = 2 -> 79)

# Data: wage1. Regress log(wage) on educ, exper and numdep. How many degrees of freedom does this regression have?
library(wooldridge)
lm(log(wage) ~ educ + exper + numdep, data = wage1)$df.residual        # INPUT the regression   check: 522


## ===================== A2. t-STATISTIC (given numbers) =====================

# An estimate is Bjhat with se(Bjhat). Find the t-statistic for H0: Bj = 0.
bhat <- 2.27; se <- 0.69                 # INPUT
bhat / se                                # check: 3.29   (Quiz 11: 4 and 3 -> 1.33)

# An estimate is Bjhat with se(Bjhat). Find the t-statistic for testing H0: Bj = a  (a is NOT 0).
bhat <- -0.75; se <- 0.46; a <- 1        # INPUT  (H0: beta = 1 -> a <- 1;  H0: beta = -1 -> a <- -1)
(bhat - a) / se                          # check: -3.8


## ===================== A3. CRITICAL VALUE c =====================

# For a test of H0: Bj = 0 against H1: Bj > 0 (RIGHT tail, one-sided) at the alpha level with df, find the critical value c.
alpha <- 0.05; df <- 12                  # INPUT
qt(1 - alpha, df)                        # check: 1.78

# For a test of H0: Bj = 0 against H1: Bj < 0 (LEFT tail, one-sided) at the alpha level with df, find the critical value c.
alpha <- 0.05; df <- 37                  # INPUT
qt(alpha, df)                            # check: -1.69   (always NEGATIVE)

# For a test of H0: Bj = 0 against H1: Bj != 0 (TWO-sided) at the alpha level with df, find the critical value c (the positive one).
alpha <- 0.05; df <- 30                  # INPUT
qt(1 - alpha / 2, df)                    # check: 2.04    (1% level, df 21 -> 2.83)

# Which R command gives the critical value c for H0: Bj = 0 against H1: Bj != 0 at the 5% level?
#   ANSWER: qt(0.975, df = df)      (one-sided > : qt(0.95, df);  one-sided < : qt(0.05, df);  two-sided 1%: qt(0.995, df))


## ===================== A4. [FOCUS PS14] DECISION: reject or fail to reject =====================

# You test H0: Bj = 0 with a t-statistic and df (or a given c). What do you conclude?  -> prints all three alternatives at 5% AND 1%
t <- -1.80; df <- 60                     # INPUT the t-statistic (with its sign) and df
for (alpha in c(0.05, 0.01)) print(c(alpha = alpha,
                                     H1_greater = if (t > qt(1 - alpha, df)) "REJECT" else "fail to reject",
                                     H1_less    = if (t < qt(alpha, df)) "REJECT" else "fail to reject",
                                     H1_twosided = if (abs(t) > qt(1 - alpha / 2, df)) "REJECT" else "fail to reject"))
# check (t = -1.80, df = 60, 5%): greater: fail | less: REJECT | two-sided: fail
#   -> "Reject H0 against H1: Bj < 0, but fail to reject against H1: Bj != 0"

# The critical value c is GIVEN in the question. Compare by hand:
#   H1: beta > 0  -> REJECT if t > c          (t = 1.52, c = 1.71 -> fail to reject, because t < c)
#   H1: beta < 0  -> REJECT if t < c (c < 0)  (t = -2.10, c = -1.70 -> reject; t = -1.20 -> fail)
#   H1: beta != 0 -> REJECT if |t| > c        (t = 2.30: c 1.98 -> reject at 5%; c 2.63 -> fail at 1% => significant at 5% but not 1%)
#   A NEGATIVE t never rejects against H1: beta > 0 (t = -2.50: fail vs >, but reject vs != with c = 2.02).

# Significant at which level? Given t (two-sided) and df: prints the two-sided p-value and the decision at 10%, 5%, 1%.
t <- 2.30; df <- 100                     # INPUT
p <- 2 * (1 - pt(abs(t), df))
c(p_value = p, at_10pct = p < 0.10, at_5pct = p < 0.05, at_1pct = p < 0.01)     # TRUE = reject / significant


## ===================== A5. [FOCUS PS15] p-VALUES =====================

# The two-sided p-value for H0: Bj = 0 is p. What do you conclude?   (reject when p < alpha)
p <- 0.02                                # INPUT
c(reject_at_10pct = p < 0.10, reject_at_5pct = p < 0.05, reject_at_1pct = p < 0.01)
# check: p = 0.02 -> reject at 5%, NOT at 1%.    p = 0.03 -> 0 is NOT in the 95% CI but IS in the 99% CI.

# Find the two-sided p-value from a t-statistic and df.
t <- -0.95; df <- 173                    # INPUT
2 * (1 - pt(abs(t), df))                 # check: about 0.34   (t = 2.10, df = 18 -> 0.05)

# A regression table lists p-values. Which variables are significant at 5% but NOT at 1%?
p <- c(educ = 0.0005, exper = 0.011, tenure = 0.046, female = 0.240)     # INPUT (< 0.001 -> type 0.0005)
names(p)[p < 0.05 & p >= 0.01]           # check: exper, tenure
#   significant at 1%:  names(p)[p < 0.01]     not significant at 5%:  names(p)[p >= 0.05]


## ===================== A6. [FOCUS PS15] CONFIDENCE INTERVALS =====================

# An estimate is Bjhat with se(Bjhat), from a regression with df. Find the upper / lower bound of the 95% confidence interval.
bhat <- 0.71; se <- 1.71; df <- 22; level <- 0.95      # INPUT  (99% CI -> level <- 0.99)
bhat + c(lower = -1, upper = 1) * qt(1 - (1 - level) / 2, df) * se                  # check: upper 4.26

# The CI for Bj is [L, U]. Reject H0: Bj = a (two-sided, at the CI's level)?  a INSIDE -> fail to reject; OUTSIDE -> reject.
L <- -0.30; U <- 0.10; a <- 0            # INPUT
if (a >= L && a <= U) "a is INSIDE: FAIL TO REJECT" else "a is OUTSIDE: REJECT"
# check: [-0.30, 0.10]: a = 0 fail to reject; a = 0.2 reject.   A 99% CI = the 1% test; a 95% CI = the 5% test.


## ===================== A7. [FOCUS PS14 + PS15] REAL DATA TEST KIT  (one answer per line) =====================
##  Set the 4 INPUT lines, run them, then run ONLY the line that answers the question.

library(wooldridge)
reg   <- lm(log(salary) ~ log(sales) + log(mktval) + ceoten, data = ceosal2)   # INPUT the regression from the question
v     <- "log(sales)"                    # INPUT the variable, in quotes, EXACTLY as written in the formula
a     <- 0.2                             # INPUT the value in H0 (usually 0)
alpha <- 0.05                            # INPUT the significance level
s <- summary(reg)$coefficients; df <- reg$df.residual

s[v, "Estimate"]                         # the estimate Bjhat
s[v, "Std. Error"]                       # its standard error
s[v, "t value"]                          # t-statistic for H0: beta = 0            (R's column)
(s[v, "Estimate"] - a) / s[v, "Std. Error"]                        # t-statistic for H0: beta = a     check: -0.95
s[v, "Pr(>|t|)"]                         # two-sided p-value for H0: beta = 0      (R's column)
2 * (1 - pt(abs((s[v, "Estimate"] - a) / s[v, "Std. Error"]), df)) # two-sided p-value for H0: beta = a   check: 0.35
df                                       # degrees of freedom
qt(1 - alpha, df)                        # critical value, H1: beta > a (right)
qt(alpha, df)                            # critical value, H1: beta < a (left, negative)
qt(1 - alpha / 2, df)                    # critical value, H1: beta != a (two-sided)
confint(reg, level = 1 - alpha)[v, ]     # confidence interval (lower, upper)    check 95%: lower 0.09

## ---- the real-data problems, one line each (exact numbers checked) ----

# Data: wage1. reg <- lm(log(wage) ~ educ + exper + tenure). Find the t-statistic for tenure by dividing its estimate by its standard error.
library(wooldridge); s <- summary(lm(log(wage) ~ educ + exper + tenure, data = wage1))$coefficients
s["tenure", "Estimate"] / s["tenure", "Std. Error"]                # check: 7.13  (= s["tenure", "t value"])

# Data: ceosal1. reg <- lm(log(salary) ~ log(sales) + roe). Test H0: B_roe = 0 against H1: B_roe > 0. Find the t-statistic for roe.
library(wooldridge); reg <- lm(log(salary) ~ log(sales) + roe, data = ceosal1)
summary(reg)$coefficients["roe", "t value"]                        # check: 4.52
qt(0.95, df = reg$df.residual)           # critical value at 5%    check: 1.65  -> t > c: REJECT (higher roe, higher salary, holding sales fixed)

# Data: bwght. reg <- lm(bwght ~ cigs + faminc). Test H0: B_cigs = 0 against H1: B_cigs < 0 at the 1% level. Find the t-statistic for cigs.
library(wooldridge); reg <- lm(bwght ~ cigs + faminc, data = bwght)
summary(reg)$coefficients["cigs", "t value"]                       # check: -5.06
qt(0.01, df = reg$df.residual)           # critical value at 1%, LEFT tail   check: -2.33  -> t < c: REJECT
summary(reg)$coefficients["faminc", "t value"]                     # t for faminc   check: 3.18

# Data: sleep75. reg <- lm(sleep ~ totwrk + educ + age). Test whether more education reduces sleep: H0: B_educ = 0 against H1: B_educ < 0.
library(wooldridge); reg <- lm(sleep ~ totwrk + educ + age, data = sleep75)
summary(reg)$coefficients["educ", "t value"]                       # check: -1.89
qt(0.05, df = reg$df.residual)           # 5% critical value, left   check: -1.65  -> REJECT vs < 0
qt(0.975, df = reg$df.residual)          # two-sided 5% c           check: 1.96   -> |t| < c: fail to reject vs != 0

# Data: discrim. reg <- lm(log(psoda) ~ prpblck + log(income) + prppov). t-statistic for H0: B_prpblck = 0, and the 1% two-sided critical value.
library(wooldridge); reg <- lm(log(psoda) ~ prpblck + log(income) + prppov, data = discrim)
summary(reg)$coefficients["prpblck", "t value"]                    # check: 2.37
qt(0.995, df = reg$df.residual)          # 1% two-sided c (MISSING ROWS: never nrow(discrim))   check: 2.59
#   2.37 > 1.97 but < 2.59 -> significant at 5% but not at 1%

# Data: hprice1. reg <- lm(log(price) ~ log(assess)). Find the t-statistic for H0: B1 = 1.
library(wooldridge); s <- summary(lm(log(price) ~ log(assess), data = hprice1))$coefficients
(s["log(assess)", "Estimate"] - 1) / s["log(assess)", "Std. Error"]   # check: 0.22  -> |t| < 1.99: fail to reject
#   (NOT the t value column 16.76 - that tests B1 = 0)

# Data: ceosal2. reg <- lm(log(salary) ~ log(sales) + log(mktval) + ceoten). Two-sided p-value for H0: B_log(mktval) = 0.
library(wooldridge); reg <- lm(log(salary) ~ log(sales) + log(mktval) + ceoten, data = ceosal2)
summary(reg)$coefficients["log(mktval)", "Pr(>|t|)"]               # check: 0.03 -> reject at 5%, not at 1%
confint(reg, level = 0.99)["log(mktval)", ]                         # 99% CI contains 0 -> fail to reject at 1%
confint(reg, level = 0.95)["log(sales)", ]                          # 95% CI lower bound   check: 0.09

# Data: campus. reg <- lm(log(crime) ~ log(enroll)). t for H0: B = 1 (one-sided H1: B > 1).
library(wooldridge); reg <- lm(log(crime) ~ log(enroll), data = campus); s <- summary(reg)$coefficients
(s["log(enroll)", "Estimate"] - 1) / s["log(enroll)", "Std. Error"]   # check: 2.46
qt(0.95, df = reg$df.residual)                                        # check: 1.66 -> reject

# Data: hprice2. reg <- lm(log(price) ~ log(nox) + log(dist) + rooms + stratio). t for H0: B_log(nox) = -1 (two-sided).
library(wooldridge); reg <- lm(log(price) ~ log(nox) + log(dist) + rooms + stratio, data = hprice2); s <- summary(reg)$coefficients
(s["log(nox)", "Estimate"] - (-1)) / s["log(nox)", "Std. Error"]      # check: 0.40 -> fail to reject (c = 1.96)

# Data: gpa1. reg <- lm(colGPA ~ hsGPA + ACT + skipped). p-values.
library(wooldridge)
summary(lm(colGPA ~ hsGPA + ACT + skipped, data = gpa1))$coefficients[, "Pr(>|t|)"]   # skipped 0.002 (reject), ACT 0.17 (fail)




##########################################################################
##########################################################################
##  PART 2   DAY SCRIPTS 22-26, SOLVED  (simulation demos left out - not tested)
##########################################################################
##########################################################################

## ======================== DAY 22 | the t-statistic ========================
library(wooldridge)
reg <- lm(wage ~ educ, data = wage1)
s <- summary(reg)$coefficients
s                                        # columns: 1 Estimate | 2 Std. Error | 3 t value | 4 Pr(>|t|)
s[, 1] / s[, 2]                          # column 1 / column 2 = column 3, the t value
## Problems: bhat = 0.54, se = 0.05
0.54 / 0.05                              # (a) t = 10.8
## (b) Is |t| big? YES (10.8 standard errors from 0).   (c) What null does it test? H0: beta = 0
## c = 1.68, H1: beta > 0:  (d) t = 2.4 REJECT   (e) t = 0.9 FAIL TO REJECT   (f) t = -3.0 FAIL TO REJECT (wrong direction)

## ======================== DAY 23 | one-sided tests ========================
library(wooldridge)
reg <- lm(log(wage) ~ educ + exper + tenure, data = wage1)
s <- summary(reg)$coefficients
b_exper <- s["exper", "Estimate"]; se_exper <- s["exper", "Std. Error"]
b_exper / se_exper; s["exper", "t value"]          # same: t = 2.39
qt(0.95, df = reg$df.residual)           # 5% c = 1.65 -> t > c: REJECT at 5%
qt(0.99, df = reg$df.residual)           # 1% c = 2.33 -> t < c: FAIL TO REJECT at 1%   (Example 4.1)
reg <- lm(math10 ~ totcomp + staff + enroll, data = meap93)
summary(reg)$coefficients["enroll", "t value"]     # t = -0.92
qt(0.05, df = reg$df.residual)           # c = -1.65 -> t > c: FAIL TO REJECT  (Example 4.2: no evidence larger schools do worse)
## Problems: H1 > 0, 5%, df 40: c = qt(0.95, 40) = 1.68.  t = 2.4 reject; 0.9 fail; -3.0 fail.
##           H1 < 0, 5%, df 30: c = qt(0.05, 30) = -1.70 (NEGATIVE).  t = -2.10 reject; -1.20 fail.

## ======================== DAY 24 | one-sided (finish); two-sided idea ========================
## H1: beta != 0 -> reject if |t| > qt(1 - alpha/2, df)   (alpha/2 in EACH tail)
qt(0.975, df = 18)                       # two-sided 5% c at n = 20, SLR: 2.10

## ======================== DAY 25 | two-sided tests; testing beta = a ========================
library(wooldridge)
reg <- lm(colGPA ~ hsGPA + ACT + skipped, data = gpa1)
summary(reg)$coefficients[c("ACT", "skipped"), "t value"]            # ACT 1.39 (fail), skipped -3.20 (reject)
reg <- lm(log(crime) ~ log(enroll), data = campus); s <- summary(reg)$coefficients
(s["log(enroll)", 1] - 1) / s["log(enroll)", 2]                    # t for H0: beta = 1 -> 2.46
qt(0.95, df = reg$df.residual)           # one-sided 5% c = 1.66 -> REJECT (crime rises more than one-for-one)
reg <- lm(log(price) ~ log(nox) + log(dist) + rooms + stratio, data = hprice2); s <- summary(reg)$coefficients
(s["log(nox)", 1] - (-1)) / s["log(nox)", 2]                       # t for H0: beta = -1 -> 0.40
qt(0.975, df = reg$df.residual)          # two-sided 5% c = 1.96 -> FAIL TO REJECT
## Problems: (a) qt(0.975, 40) = 2.02, BIGGER than the one-sided 1.68 (only 2.5% in each tail).
##           (b) c = 1.98: t = -3.2 REJECT (|t| > c); t = 1.5 FAIL.
##           (c) bhat 0.8, se 0.25, H0: beta = 1: t = (0.8 - 1)/0.25 = -0.8 -> FAIL TO REJECT (c = 2).

## ======================== DAY 26 | p-values; confidence intervals ========================
library(wooldridge)
reg <- lm(colGPA ~ hsGPA + ACT + skipped, data = gpa1); s <- summary(reg)$coefficients
s["skipped", "Pr(>|t|)"]                 # 0.002 -> reject at 5% AND 1%
s["ACT", "Pr(>|t|)"]                     # 0.17  -> fail to reject at 5% and 1%
reg <- lm(log(crime) ~ log(enroll), data = campus); s <- summary(reg)$coefficients
t_enroll <- (s[2, 1] - 1) / s[2, 2]
2 * (1 - pt(abs(t_enroll), df = reg$df.residual))                  # two-sided p for H0: beta = 1 -> 0.016: reject at 5%, fail at 1%
reg <- lm(log(price) ~ log(nox) + log(dist) + rooms + stratio, data = hprice2)
confint(reg, level = 0.95)               # log(nox) CI contains -1 (fail to reject beta = -1); excludes 0 (reject beta = 0)
## Problems: (a) p = 0.03: reject at 0.05, NOT at 0.01.
##           (b) bhat 0.30, se 0.10, c 1.96: CI = [0.104, 0.496]
0.30 + c(-1, 1) * 1.96 * 0.10
##           (c) H0: beta = 0 REJECT (outside); beta = 0.2 FAIL (inside); beta = 0.6 REJECT (outside)

## END
