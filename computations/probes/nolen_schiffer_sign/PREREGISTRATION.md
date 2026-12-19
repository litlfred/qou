# Preregistration: sign test of the Nolen–Schiffer anomaly against the corpus Coulomb laws (bean `qou-4waf`)

**Date:** 2026-12-13. Committed before the script exists. Not blind: the signed mirror errors of law H, L2 and c = q0² are already in `one-radius-law.witness.json` (regenerated with the `cell="one"` fix in PR 13991) and I have read them.

## Literature first
Nolen & Schiffer, Ann. Rev. Nucl. Sci. 19 (1969) 471: with a proper charge density the Coulomb displacement energy *under*shoots the measured mirror splitting by about 7 % in medium nuclei, a nearly mass-independent anomaly attributed to charge-symmetry breaking in the NN force (Miller, Opper & Stephenson 2006 review). The bean's own A = 3 target (+0.083 MeV) is a crude estimate (±25 %).

## Question
Does any corpus Coulomb law (c = q0², law L2, law H, strand-pair fold) leave a residual of the Nolen–Schiffer *sign* (theory below experiment) of ~7 %? If the corpus laws overshoot instead, a CSB term of the literature sign cannot be added without worsening the fit, and the bean's "required +0.083 MeV" premise does not hold at the corpus radii.

## Construction (no fitting)
Signed err = d_theory/d_exp − 1 for the 8 mirror pairs, read from the committed one-radius-law witness (columns err_q0sq, err_L2, err_H); the required CSB energy is −err·split. No new Coulomb computation.

## Predictions
* N1: law H and L2 have err > 0 in at least 6 of 8 pairs (theory overshoots, opposite to Nolen–Schiffer).
* N2: c = q0² has err < 0 for A ≥ 11 (theory undershoots, NSA sign) with mean about −17 %, larger than the literature 7 %, because that is the radius defect (qou-usft), not CSB.
* N3: only at A = 3 is the corpus within the ±25 % band of the bean's target; there err_q0sq = +0.76 %, i.e. the corpus leaves no room for the +0.083 MeV.
Failure of N1 would reopen the bean's premise. Scope (a) reading only.
