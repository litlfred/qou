# Preregistration 2 (written before the run): paired test on well-bound nuclei

Repairs the badly chosen mean criterion of PREREGISTRATION.md (dominated by near-unbound exotics). Same five rules, same evaluator, same columns (strong - corpus Coulomb, no shell term), nothing refitted.
Population, fixed now: AME nuclei with 2 <= A <= 40 and B_AME/A >= 5 MeV (excludes the near-unbound exotics; the cut is a property of AME binding per nucleon, stated before looking at any rule's error).
Statistics: (i) paired wins of a rule over R0 by |error|, (ii) median |error|, (iii) median signed error (bias), (iv) count within 10 %. Pass for a rule: wins >= 60 % of the nuclei AND median |error| < R0's.
Trials: 4 rules x 2 pass conditions = 8 checks, 4 statistics reported. R3 vs R4 are one convention apart; if both pass, the Stokes thread decides, nothing here chooses.
Also reported (diagnostic): per-A median signed error for R0 and R4, to see whether the residual is a smooth function of A (shell/surface) or structure at light A.
