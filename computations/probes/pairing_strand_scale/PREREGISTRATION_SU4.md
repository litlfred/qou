# Preregistration 17 — SU(4) spin-isospin (Wigner) reframing of the count test and deuteron cell

Refs #12121 (qou-r6r0). Scope (a), nothing wired. Written and committed before the probe runs.

## Literature (comparison only)
Wigner 1937 supermultiplet: nucleon = 4 of SU(4) (spin x isospin). Two nucleons in relative s-wave are spin-isospin antisymmetric = the 6 = (S=1,T=0)+(S=0,T=1): deuteron (1,0) and the like pair / nn,pp,np T=1 (0,1) sit in the SAME irrep. The 10 = (1,1)+(0,0). Jimbo q-Schur-Weyl: H_2(q) on (C^4)^2, shares dim_q(shape)/[4]^2.

## Trials (3, exact, zero-fit, q0 proton pin, [n] symmetric q-numbers as in rep_probe)
- U1 shares: sym = [5]/([2][4]), antisym = [3]/([2][4]) vs y_(2), y_(1,1). Pass if both within 2 %.
- U2 branching consistency: does dim_q^{sl4}(6) = dim_q(1,0)+dim_q(0,1) = 2[3] (sl2 x sl2 q-dims at the same q)? Pass if within 1 %.
- U3 content check: 6 holds both deuteron and like pair, so one irrep weight cannot separate them: pass criterion for "SU(4) explains the two different weights" is that U1 passes AND the two cells get different weights; declared in advance to fail structurally if U1 fails.
Prediction: U1 fails (S3 identity is sl2-specific), U2 fails, so the SU(4) class needs a q-dependent branching rule, not a single-q sl4 trace.
