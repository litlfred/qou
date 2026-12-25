# Preregistration 18 — spin-isospin (S,T) split of the pair weight with the corpus SU(4) branching

Refs #12121 (qou-r6r0). Scope (a), nothing wired. Committed before the probe runs.

## Corpus / literature (verified present on main)
QOU/Nuclear/NucleonSU4Characters.lean (SU(4) -> SU(2)_S x SU(2)_T branching, s-shell columns), UqSU4CasimirFromFullTwist.lean (UqSU4CasimirOfFullTwist). Wigner 1937. Two-nucleon s-wave = column [1^2] = the 6 = (S=1,T=0) + (S=0,T=1).

## Trials (3, exact, zero-fit, q0 proton pin; target: deuteron cell 2.953*w vs AME 2.2246 within 1 %, like pair weight ~ y_(2) within 2 %)
- B1 classical branching of the 6: dims (3,3), share 1/2 each, deuteron cell 2.953/2.
- B2 q-branching: (1,0) -> [3][1], (0,1) -> [1][3], normalised share within the 6.
- B3 product of per-doublet Hecke shares: w(S,T) = s_S * s_T with s_1 = y_(2), s_0 = y_(1,1); component weights (1,0), (0,1), (1,1), (0,0).
Prediction: all three are exactly symmetric under S<->T, so deuteron and like pair get EQUAL weight and no trial separates them; all fail (deuteron cell and the count cannot both pass).
