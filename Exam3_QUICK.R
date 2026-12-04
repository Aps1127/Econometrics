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
##   #######  ##     ## ####  ######  ##    ##
##  ##     ## ##     ##  ##  ##    ## ##   ##
##  ##     ## ##     ##  ##  ##       ##  ##
##  ##     ## ##     ##  ##  ##       #####
##  ##  ## ## ##     ##  ##  ##       ##  ##
##  ##    ##  ##     ##  ##  ##    ## ##   ##
##   ##### ##  #######  ####  ######  ##    ##
##
##  >>> EXAM 3 (FINAL, Chapter 4)  |  QUICK FORMULA SCRIPT  |  t, c, p-value, CI, one answer each
##
####################################################################################################
####################################################################################################

##########################################################################
##  EXAM 3 MATERIAL = CHAPTER 4 INFERENCE (about HALF of the final)
##  Built from Problem Sets 13-15, Quiz 11 and Days 22-26.   [FOCUS] = PS14 / PS15 (built for the final)
##  Review half: use the Exam 1 and Exam 2 QUICK scripts.
##
##  HOW TO USE
##   1. Ctrl+F a few plain words from the question ("critical value", "p-value", "decimal", "women" ...)
##   2. Highlight from the INPUT line down to the answer line, run, round to the hundredths.
##   3. RETYPE EVERY INPUT for the new question. On Exam II, 3 points were lost to numbers left over
##      from the previous question (Q21 used Q20's numbers; Q34 reused Q33's answer).
##   4. A FALL / DECREASE = negative number. Coefficients by NAME, never by position.
##   5. df: use reg$df.residual for real data (R counts n - K - 1 for you, missing rows too).
##  If library(wooldridge) errors: install.packages("wooldridge")
##########################################################################
options(scipen = 999)   # run once: no 1e-14 style numbers


##########################################################################
##########################################################################
##  PART A   CHAPTER 4: t-TESTS, p-VALUES, CONFIDENCE INTERVALS
##########################################################################
##########################################################################
##  RULES (also in the concept file)
##   t = (bhat - a) / se       a = the number in H0 (usually 0). R's "t value" column ALWAYS uses a = 0.
##   df = n - K - 1
##   H1: beta > 0   right tail  c = qt(1 - alpha, df)     reject if t > c
##   H1: beta < 0   left tail   c = qt(alpha, df)  (NEGATIVE)  reject if t < c
##   H1: beta != 0  two-sided   c = qt(1 - alpha/2, df)   reject if |t| > c
##   p-value (two-sided) = 2 * (1 - pt(abs(t), df))       reject if p < alpha
##   CI = bhat +/- qt(1 - alpha/2, df) * se     a inside the CI = FAIL TO REJECT H0: beta = a (two-sided)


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


## END
