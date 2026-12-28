# Unequal pp, nn and pn bond strengths and port saturation (bean qou-6ldx)

Follow-up to PR 20743, which showed that with equal bond strengths every lowest-energy
bond placement fills all six ports of every nucleon.

## Literature first
- Isospin: Heisenberg (1932) and Wigner (1937). The deuteron is the only bound
  two-nucleon state, so a pn bond is expected to be stronger than a like bond (r > 1).
  Coulomb makes pp slightly weaker.
- Maximum-weight b-matching: Edmonds (1965); Schrijver, *Combinatorial Optimization*
  (2003), ch. 31–33. Maximum weight does not imply maximum size, even when a perfect
  b-matching exists.

## Method
Preregistered (`computations/probes/unequal_bond_strengths/PREREGISTRATION.md`, commit
5578fd3832). The bond-strength ratio was swept over a fixed grid and never fitted. Exact
integer dynamic programme over production's FCC cluster for ⁴He, ⁸Be, ¹²C and ¹⁶O.

## Result
- ⁴He and ¹⁶O saturate at every ratio from 1/4 to 4 and in every Coulomb row.
- ¹²C saturates for r < 2.
- ⁸Be saturates only for 1/2 < r < 3/2.
- Each boundary is an exact tie between a saturated and a non-saturated placement.
- For r > 1, the ground state takes the 3-factor with the most pn bonds. In ¹⁶O every
  bond is then pn.
- Prediction U2 (saturation for 1/2 < r < 2) failed at ⁸Be. U1, U3 and U4 passed as
  scoped in `RESULTS.md`.

## Added after the run (not preregistered)
Production's isospin bond energies (μ₊ for like pairs, μ₋ for pn, through F(1) − F(V))
give d_pn/d_pp = 3.3139 at the proton q₀ with canonical_sign=True. At that ratio, ⁸Be
(11 bonds) and ¹²C (17 bonds) do not saturate, while ⁴He and ¹⁶O do.

## Consequence for the conjecture
Saturation (P2) is derived only for equal energies, and for ratios inside each nucleus's
window. With production's own bond energies, the port-placement reading does not give
P2 at ⁸Be or ¹²C. Production does not optimise a placement: it caps every edge sum. So
this is a tension between the placement reading and the isospin energies, not a change
in any production number. No content block changes; any change to the conjecture block
needs the owner.

## Scope
(a). Additive bond energies, production cluster and p/n placement, A ≤ 16. Nothing wired.
