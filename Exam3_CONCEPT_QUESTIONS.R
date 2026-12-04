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
##   ######   #######  ##    ##  ######  ######## ########  ########
##  ##    ## ##     ## ###   ## ##    ## ##       ##     ##    ##
##  ##       ##     ## ####  ## ##       ##       ##     ##    ##
##  ##       ##     ## ## ## ## ##       ######   ########     ##
##  ##       ##     ## ##  #### ##       ##       ##           ##
##  ##    ## ##     ## ##   ### ##    ## ##       ##           ##
##   ######   #######  ##    ##  ######  ######## ##           ##
##
##  >>> EXAM 3 (FINAL, Chapter 4)  |  CONCEPT QUESTIONS  |  exact wording + flips
##
####################################################################################################
####################################################################################################

##########################################################################
##  EXAM 3 (FINAL) - EVERY CHAPTER 4 NON-CALCULATION QUESTION (exact wording, all options)
##  From PS13-15, Quiz 11, Days 22-26.  [PS14]/[PS15] = sets built for the final.
##  Review concept questions: Exam 2 CONCEPT script and the Exam 1 EVERYTHING script (Part 1).
##  Ctrl+F a few plain words. ANSWER is under each. FLIP = the opposite version.
##  Plain-text math: Bjhat = beta-j-hat, se = standard error, H0 / H1 = null / alternative, != means "not equal".
##
##  SECTIONS:  C1 WHY t, NOT NORMAL | C2 CHOOSING H1 | C3 CRITICAL VALUES | C4 REJECT OR NOT
##             C5 WHAT TESTS MEAN (alpha, fail to reject, t value column) | C6 p-VALUES | C7 CONFIDENCE INTERVALS
############################################################################
##  DECISION CHEAT LINES
##   H1: beta > 0   reject only if t > c (c positive)        a NEGATIVE t never rejects here
##   H1: beta < 0   reject only if t < c (c negative)        a POSITIVE t never rejects here
##   H1: beta != 0  reject if |t| > c  (c = qt(1 - alpha/2, df), bigger than the one-sided c)
##   p-value: reject if p < alpha.   smaller alpha (1%) = harder to reject.
##   reject at 1%  -> ALSO reject at 5% and 10%.    fail at 5% -> ALSO fail at 1%.
##   CI: a INSIDE the (1 - alpha) CI <-> fail to reject H0: beta = a, two-sided, at alpha.
##   The SIZE of the coefficient never decides a test - only t (or p) does.
##########################################################################


##########################################################################
##  C1. WHY A t DISTRIBUTION (not the normal)
##########################################################################

# [PS13 #1] Under MLR1-MLR6, (Bjhat - Bj)/sd(Bjhat) has a N(0,1) distribution, but (Bjhat - Bj)/se(Bjhat) has a t distribution. Why?
#   - The standard error is always larger than the standard deviation.
#   - Bjhat is not normally distributed when we use the standard error.
#   - The t distribution applies only when the sample is small.
#   - The standard error replaces the unknown sigma with the estimate sigma-hat, which varies from sample to sample.
#   ANSWER: The standard error replaces the unknown sigma with the estimate sigma-hat, which varies from sample to sample.

# [Quiz 11 #1] Under MLR1-MLR6, a classmate computes (Bjhat - Bj)/se(Bjhat) and compares it with the N(0,1) distribution. Why should they use a t distribution instead?
#   - Because Bjhat is not normally distributed under MLR1-MLR6.
#   - Because the t distribution is only for very large samples.
#   - Because the standard error uses sigma-hat, which is always smaller than sigma.
#   - Because the standard error uses sigma-hat, which varies from sample to sample, so the tails are fatter than N(0,1).
#   ANSWER: Because the standard error uses sigma-hat, which varies from sample to sample, so the tails are fatter than N(0,1).

# [PS13 #2] In the Day 22 simulation, we reran the experiment with larger and larger samples. What happened as n grew?
#   - The histogram of B1hat concentrated around the true B1, while the histogram of t kept its width and looked more and more like N(0,1).
#   - Neither histogram changed.
#   - Both histograms, of B1hat and of t = (B1hat - B1)/se(B1hat), shrank toward a single value.
#   - The histogram of B1hat spread out, while the histogram of t concentrated around 0.
#   ANSWER: The histogram of B1hat concentrated around the true B1, while the histogram of t kept its width and looked more and more like N(0,1).

# (Day 22) MLR6 = normality: U is independent of the x's and normally distributed, U ~ N(0, sigma^2). MLR1-MLR6 = the classical linear model.
# (Day 22) The t value column = Estimate / Std. Error = "how many standard errors Bjhat is from zero". What null does it test?  ANSWER: H0: Bj = 0.
# (Day 22) Theorem 4.1: dividing by the TRUE sd gives N(0,1). Theorem 4.2: dividing by the estimated se gives t with df = n - K - 1.
# (Day 22) As df grows, the t distribution looks more and more like N(0,1) (t critical values shrink toward 1.645 / 1.96).
# (Day 23 demo) When H0 is true, a 5% test rejects about 5% of the time at EVERY n. When H1 is true, the share rejected GROWS with n.


##########################################################################
##  C2. CHOOSING THE ALTERNATIVE H1
##########################################################################

# [PS14 #1] Using data on manufacturing firms, you regress the scrap rate on hours of job training per employee, plus controls.
# You want to know whether training REDUCES the scrap rate, ceteris paribus. Which alternative hypothesis fits, with B1 the training coefficient?
#   - H1: B1 < 0  |  H1: B1 != 0  |  H1: B1 = 0  |  H1: B1 > 0
#   ANSWER: H1: B1 < 0
#   FLIP ("increases" / "raises" / "positive"): H1: B1 > 0.

# [PS14 #2] You regress a school's average test score on its student-teacher ratio, plus controls. You want to know whether the ratio has ANY
# ceteris paribus effect on test scores, in either direction. Which alternative hypothesis fits?
#   - H1: B1 = 0  |  H1: B1 != 0  |  H1: B1 > 0  |  H1: B1 < 0
#   ANSWER: H1: B1 != 0     ("any effect" / "in either direction" / "has an effect" -> two-sided)
#   H0 is ALWAYS the "no effect" equality (B1 = 0, or B1 = a). H1 is what you want evidence FOR.


##########################################################################
##  C3. CRITICAL VALUES
##########################################################################

# [PS14 #3] Which R command gives the critical value c for testing H0: Bj = 0 against H1: Bj != 0 at the 5% level?
#   - qt(0.05, df = df)  |  qt(0.90, df = df)  |  qt(0.975, df = df)  |  qt(0.95, df = df)
#   ANSWER: qt(0.975, df = df)
#   FLIP: H1: Bj > 0 at 5% -> qt(0.95, df);  H1: Bj < 0 at 5% -> qt(0.05, df);  two-sided 1% -> qt(0.995, df);  two-sided 10% -> qt(0.95, df)

# [PS14 #4] With df = 40 and alpha = 0.05, the critical value is c = 1.68 against H1: Bj > 0 but c = 2.02 against H1: Bj != 0. Why is the two-sided c larger?
#   - A two-sided test splits alpha between the tails, 2.5% in each, so c must cut off only 2.5% on the right, which is farther out.
#   - A two-sided test uses the normal distribution, because it looks at both tails of the estimate.
#   - A two-sided test has fewer degrees of freedom, because it estimates the effect in both directions.
#   - A two-sided test checks two hypotheses at once, so it needs twice as much evidence and its c is doubled.
#   ANSWER: A two-sided test splits alpha between the tails, 2.5% in each, so c must cut off only 2.5% on the right, which is farther out.
#   FLIP (why is the one-sided c smaller?): all 5% sits in one tail, so c cuts off 5%, which is closer in.

# (Day 24 / PS13) For H1: Bj < 0, is the critical value c positive or negative?   ANSWER: NEGATIVE (left tail): qt(0.05, df).
#   The normal cutoffs 1.64 / 1.96 are NOT accepted - always use qt() with the right df.
# (Day 25) Is the two-sided qt(0.975, 40) bigger or smaller than the one-sided qt(0.95, 40) = 1.68?   ANSWER: BIGGER (2.02).
# 1% critical value vs 5% critical value (same test):  the 1% c is LARGER in absolute value (farther out).
#   (Example 4.1: c = 2.33 at 1%, c = 1.65 at 5%)


##########################################################################
##  C4. REJECT OR FAIL TO REJECT
##########################################################################

# [PS13 #7] You test H0: Bj = 0 against H1: Bj > 0 at the 5% level with df = 25, so c = 1.71. The t-statistic is t = 1.52. What do you conclude?
#   - Reject H0, because t < c.  |  Reject H0, because t > 0.  |  Fail to reject H0, because t > 0.  |  Fail to reject H0, because t < c.
#   ANSWER: Fail to reject H0, because t < c.
#   FLIP (t = 2.05, c = 1.72, Quiz 11 #4): Reject H0, because t > c.   (NOT "because t > 0", NOT "because t < 1.96")

# [PS13 #9] You test H0: Bj = 0 against H1: Bj < 0 at the 5% level with df = 30, so c = -1.70. Two researchers with different samples get t = -2.10 and t = -1.20.
# Which conclusions are correct?
#   - Fail to reject H0 when t = -2.10; reject when t = -1.20.
#   - Fail to reject H0 in both cases, because a one-sided test rejects only when t is positive.
#   - Reject H0 in both cases, because both t-statistics are negative.
#   - Reject H0 when t = -2.10; fail to reject when t = -1.20.
#   ANSWER: Reject H0 when t = -2.10; fail to reject when t = -1.20.

# [PS13 #13] ceosal1, H0: B_roe = 0 against H1: B_roe > 0, t = 4.52 and c = 1.65. What do you conclude at the 5% level?
#   - Fail to reject H0, because t > c.
#   - Reject H0, because the roe coefficient is positive.
#   - Reject H0, because t > c: a higher roe is associated with a higher salary, holding sales fixed.
#   - Fail to reject H0, because the roe coefficient (about 0.018) is close to 0.
#   ANSWER: Reject H0, because t > c: a higher roe is associated with a higher salary, holding sales fixed.

# [PS13 #16] bwght, H0: B_cigs = 0 against H1: B_cigs < 0, t = -5.06 and c = -2.33. What do you conclude at the 1% level?
#   - Reject H0, because t < c: more cigarettes per day are associated with a lower birth weight, holding family income fixed.
#   - Fail to reject H0, because a one-sided test rejects only when t is positive.
#   - Fail to reject H0, because t < c.
#   - Fail to reject H0, because the cigs coefficient (about -0.46 ounces per cigarette) is small.
#   ANSWER: Reject H0, because t < c: more cigarettes per day are associated with a lower birth weight, holding family income fixed.

# [PS14 #8] With df = 60 and alpha = 0.05, c = -1.67 against H1: Bj < 0 and c = 2.00 against H1: Bj != 0. The t-statistic is t = -1.80. What do you conclude?
#   - Reject H0 against both alternatives.
#   - Fail to reject H0 against H1: Bj < 0, but reject against H1: Bj != 0.
#   - Reject H0 against H1: Bj < 0, but fail to reject against H1: Bj != 0.
#   - Fail to reject H0 against both alternatives.
#   ANSWER: Reject H0 against H1: Bj < 0, but fail to reject against H1: Bj != 0.     (-1.80 < -1.67, but |-1.80| < 2.00)
#   ** You missed this one on PS14: the one-sided test can reject when the two-sided one does not. **

# [PS14 #9] With df = 40 and alpha = 0.05, c = 1.68 against H1: Bj > 0 and c = 2.02 against H1: Bj != 0. The t-statistic is t = -2.50. What do you conclude?
#   - Reject H0 against H1: Bj > 0, but fail to reject against H1: Bj != 0.
#   - Fail to reject H0 against both alternatives, because t is negative.
#   - Reject H0 against both alternatives, because |t| is large.
#   - Fail to reject H0 against H1: Bj > 0, but reject against H1: Bj != 0.
#   ANSWER: Fail to reject H0 against H1: Bj > 0, but reject against H1: Bj != 0.   (only a large POSITIVE t is evidence for > 0)

# [PS14 #16] sleep75, educ: t = -1.89, c = -1.65 (one-sided 5%), two-sided 5% c = 1.96. What do you conclude at the 5% level?
#   - Fail to reject H0 against H1: B_educ < 0, but reject against H1: B_educ != 0.
#   - Reject H0 in favor of H1: B_educ < 0, but fail to reject against H1: B_educ != 0.
#   - Reject H0 against both H1: B_educ < 0 and H1: B_educ != 0.
#   - Fail to reject H0 against both, because the educ coefficient (about -11 minutes per week) is small.
#   ANSWER: Reject H0 in favor of H1: B_educ < 0, but fail to reject against H1: B_educ != 0.

# [PS14 #10] With df = 100, the two-sided critical values are c = 1.98 at the 5% level and c = 2.63 at the 1% level. t = 2.30. Which statement is correct?
#   - Bj is statistically significant at both levels.
#   - Bj is statistically significant at the 1% level but not at the 5% level.
#   - Bj is not statistically significant at either level.
#   - Bj is statistically significant at the 5% level but not at the 1% level.
#   ANSWER: Bj is statistically significant at the 5% level but not at the 1% level.
#   ("significant at 1% but not 5%" is IMPOSSIBLE - always wrong)

# [PS14 #19] discrim, prpblck: t = 2.37, two-sided c = 1.97 (5%) and 2.59 (1%). Which statement is correct?
#   - prpblck is statistically significant at both the 5% and the 1% level.
#   - prpblck is statistically significant at the 5% level but not at the 1% level.
#   - prpblck is statistically significant at the 1% level but not at the 5% level.
#   - prpblck is not statistically significant at either level, because its coefficient (about 0.07) is small.
#   ANSWER: prpblck is statistically significant at the 5% level but not at the 1% level.

# [PS14 #11] In some regression, you reject H0: Bj = 0 in favor of H1: Bj > 0 at the 1% level. Using the same t-statistic and df, what happens at the 5% level?
#   - You also reject: the 5% critical value is smaller, so t > c_1% implies t > c_5%.
#   - You cannot tell without the t-statistic.
#   - You fail to reject: a test can reject at only one level.
#   - You fail to reject: the 5% critical value is larger.
#   ANSWER: You also reject: the 5% critical value is smaller, so t > c_1% implies t > c_5%.
#   FLIP (you FAIL to reject at 5%; what about 1%?): you also fail to reject at 1% (its c is larger).

# [PS14 #21] hprice1, H0: B1 = 1 against H1: B1 != 1 at 5% with c = 1.99, t = 0.22. What do you conclude?
#   - Fail to reject H0, because |t| < 1.99: the data are consistent with assessments proportional to prices.
#   - Reject H0, because the t value in R's table (16.76) is larger than 1.99.
#   - Fail to reject H0, because the estimate is positive.
#   - Reject H0, because the estimate (about 1.013) is not exactly 1.
#   ANSWER: Fail to reject H0, because |t| < 1.99: the data are consistent with assessments proportional to prices.

# (Day 23/24 problems) H1: beta > 0, c = 1.68:  t = 2.4 -> reject;  t = 0.9 -> fail;  t = -3.0 -> FAIL (negative t, wrong direction).
# (Day 25 problems)   H1: beta != 0, c = 1.98:  t = -3.2 -> reject (|t| = 3.2 > 1.98);  t = 1.5 -> fail.
#                     bhat = 0.8, se = 0.25, H0: beta = 1, c = 2: t = (0.8 - 1)/0.25 = -0.8 -> fail to reject.


##########################################################################
##  C5. WHAT THE TEST MEANS (alpha, "fail to reject", the t value column)
##########################################################################

# [PS13 #10] What does a significance level of alpha = 0.05 mean?
#   - If H0 is true, there is a 5% chance that the test rejects it.
#   - 95% of the observations fit the regression line.
#   - There is a 5% chance that H0 is true.
#   - The estimate Bjhat is within 5% of Bj.
#   ANSWER: If H0 is true, there is a 5% chance that the test rejects it.   (alpha = the error rate of rejecting a TRUE H0)

# [PS14 #13] At the 5% level, you fail to reject H0: Bj = 0 against H1: Bj != 0. What does this mean?
#   - There is a 95% chance that Bj = 0.
#   - The data prove that Bj = 0.
#   - The estimate Bjhat equals 0.
#   - The data do not give strong enough evidence, at the 5% level, that Bj != 0. Bj could still be different from 0.
#   ANSWER: The data do not give strong enough evidence, at the 5% level, that Bj != 0. Bj could still be different from 0.
#   (we NEVER "accept" H0 and never say it is "proved")

# [PS14 #12] A classmate tests H0: Bj = 1 against H1: Bj != 1 by comparing the absolute value of the t value column of summary(reg)$coefficients with c. What is wrong?
#   - The t value column is Bjhat/se(Bjhat), which tests Bj = 0. For Bj = 1, they need t = (Bjhat - 1)/se(Bjhat).
#   - Nothing: the t value column already uses the estimate and the standard error, which is all a t-statistic needs.
#   - They should subtract 1 from the t value, because the null value is 1.
#   - They should compare with qt(1 - alpha, df), because a null other than 0 makes the test one-sided.
#   ANSWER: The t value column is Bjhat/se(Bjhat), which tests Bj = 0. For Bj = 1, they need t = (Bjhat - 1)/se(Bjhat).

# [PS13 #22] In score = B0 + B1 hours + U, ability is part of U. More able students study more hours (a positive but not perfect correlation). Which statement is correct?
#   - MLR3 and MLR4 both hold, because the correlation is not perfect.
#   - MLR4 fails, because ability is in U and moves with hours, so E[U | hours] != 0.
#   - No assumption fails, because ability is not in the model.
#   - MLR3 fails, because ability and hours are correlated.
#   ANSWER: MLR4 fails, because ability is in U and moves with hours, so E[U | hours] != 0.
#   RULE: something in U correlated with an x -> MLR4.  MLR3 is ONLY about an EXACT linear relation among the x's IN the model.
#   ** Same idea as Exam II #8 (family income in U, correlated with class size -> MLR4), which you missed. **


##########################################################################
##  C6. p-VALUES
##########################################################################

# [PS15 #1] What is the p-value of a test of H0: Bj = 0?
#   - The smallest significance level alpha at which we would reject H0.
#   - The probability that H0 is true.
#   - The significance level alpha you choose before looking at the data.
#   - The probability that Bjhat = 0.
#   ANSWER: The smallest significance level alpha at which we would reject H0.

# [PS15 #2] The two-sided p-value for H0: Bj = 0 is p = 0.02. What do you conclude?
#   - Reject H0 at both the 5% and the 1% level.  |  Fail to reject H0 at both levels.
#   - Reject H0 at the 5% level, but not at the 1% level.  |  Reject H0 at the 1% level, but not at the 5% level.
#   ANSWER: Reject H0 at the 5% level, but not at the 1% level.    (reject if alpha > p: 0.05 > 0.02 yes; 0.01 > 0.02 no)
#   FLIP: p = 0.004 -> reject at both.  p = 0.08 -> fail at both (reject only at 10%).  p = 0.20 -> fail at all.

# [PS15 #3] A wage regression reports p-values: educ < 0.001, exper 0.011, tenure 0.046, female 0.240.
# Which variables are statistically significant at the 5% level but NOT at the 1% level?
#   - tenure only  |  educ only  |  exper, tenure and female  |  exper and tenure
#   ANSWER: exper and tenure
#   FLIP: significant at 1% -> educ.  not significant at 5% -> female.  significant at 5% (any) -> educ, exper, tenure.

# [PS15 #10] ceosal2, p = 0.03 for H0: B_log(mktval) = 0 against a two-sided alternative. What do you conclude?
#   - Reject at the 1% level, but not at the 5% level.  |  Fail to reject at both levels.
#   - Reject at both the 5% and 1% level.  |  Reject at the 5% level, but not at the 1% level.
#   ANSWER: Reject at the 5% level, but not at the 1% level.

# (Day 26) For H0: beta = 0, R reports the two-sided p-value in the Pr(>|t|) column (column 4). For H0: beta = a, build it:
#   t = (bhat - a)/se, then p = 2 * (1 - pt(abs(t), df)).
# Smaller p = stronger evidence against H0. A bigger |t| gives a smaller p.


##########################################################################
##  C7. CONFIDENCE INTERVALS
##########################################################################

# [PS15 #4] In any regression, how does the 99% confidence interval for Bj compare with the 95% confidence interval?
#   - It is wider, because c = qt(0.995, df) is larger than qt(0.975, df).
#   - It is the same width, because Bjhat and se(Bjhat) do not change.
#   - It is narrower, because c = qt(0.995, df) is smaller than qt(0.975, df).
#   - It is centered at a different point.
#   ANSWER: It is wider, because c = qt(0.995, df) is larger than qt(0.975, df).
#   FLIP (90% vs 95%): the 90% CI is NARROWER (c = qt(0.95, df) is smaller). Same center (Bjhat) always.
#   A larger se -> wider CI. More data (smaller se) -> narrower CI.

# [PS15 #5] The two-sided p-value for H0: Bj = 0 is p = 0.03. Does 0 lie in the 95% confidence interval for Bj? In the 99% confidence interval?
#   - 0 is in both intervals.  |  0 is in neither interval.
#   - 0 is not in the 95% interval, but it is in the 99% interval.  |  0 is in the 95% interval but not in the 99% interval.
#   ANSWER: 0 is not in the 95% interval, but it is in the 99% interval.   (p = 0.03: reject at 5% -> 0 outside 95% CI; fail at 1% -> 0 inside 99% CI)
#   FLIP: p = 0.004 -> 0 in neither.  p = 0.20 -> 0 in both.  ("in the 95% but not the 99%" is IMPOSSIBLE)

# [PS15 #7] The 95% confidence interval for Bj is [-0.30, 0.10]. Which conclusions about two-sided tests at the 5% level are correct?
#   - Fail to reject H0: Bj = 0; reject H0: Bj = 0.2.
#   - Fail to reject both, because the interval is narrow.
#   - Reject both H0: Bj = 0 and H0: Bj = 0.2, because Bjhat is negative.
#   - Reject H0: Bj = 0; fail to reject H0: Bj = 0.2.
#   ANSWER: Fail to reject H0: Bj = 0; reject H0: Bj = 0.2.     (0 inside, 0.2 outside)

# [PS15 #8] The 99% confidence interval for Bj is [-0.05, 0.40]. Which conclusion about H0: Bj = 0 against H1: Bj != 0 follows from this interval?
#   - Reject H0 at the 1% level.  |  Reject H0 at the 5% level.  |  Fail to reject H0 at the 1% level.  |  Fail to reject H0 at the 5% level.
#   ANSWER: Fail to reject H0 at the 1% level.     (a 99% CI = the 1% test; it says NOTHING directly about 5%)

# [PS15 #11] ceosal2: confint(reg, level = 0.99). What does the 99% confidence interval for B_log(mktval) say about H0: B_log(mktval) = 0?
#   - 0 is in the interval: fail to reject H0 at the 5% level.
#   - 0 is not in the interval: reject H0 at the 1% level.
#   - 0 is in the interval: fail to reject H0 at the 1% level, which matches problem 10.
#   - 0 is not in the interval: reject H0 at the 5% level, but the 99% interval says nothing about the 1% level.
#   ANSWER: 0 is in the interval: fail to reject H0 at the 1% level, which matches problem 10.

# (Day 26) bhat = 0.30, se = 0.10, c = 1.96: CI = [0.104, 0.496].  H0: beta = 0 -> reject (0 outside).  H0: beta = 0.2 -> fail (inside).  H0: beta = 0.6 -> reject (outside).
# (Day 26) p = 0.03 for H0: beta = 0. Reject at 0.05? YES. At 0.01? NO.
# Interpretation: "a 95% CI" = a range built so that, in 95% of samples, it contains the true Bj. (NOT "95% chance Bjhat is in it")


## END
