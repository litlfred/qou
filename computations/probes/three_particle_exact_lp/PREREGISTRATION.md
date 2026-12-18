# Preregistration: exact rational reading-3 LP for the three-particle chain (bean qou-ygwv)

**Date:** 2026-12-15, written before the script is committed or re-run in the repo. Owner tap "All three"
(12:16Z, on the milestone-drain card covering card C3 option B), via the thread "Drain the milestone backlogs".

## What is being checked

The thread "Try polytope methods for three particles" (2026-11-29) solved the reading-3 confinement LP
exactly in its scratch folder (`/mnt/project-files/polytope-three-particle-2026-11-29/`, `exact_lp.py`,
`lp_exact.json`, report §3), but nothing reached the repository. This probe re-runs that script, unchanged in
method, on current main and lands it.

* **Model (fixed).** V = σ₀σ₁⁻¹ per particle in H₃, three particles with windows k ∈ 1..6 and bond setting
  m ∈ 1..3 (1944 states), Young seminormal representations over ℚ at the exact rational value of the 50-digit
  pin q₀ (`Q_50_DIGIT_STR`), quadratic and braid relations asserted exactly, the 27-word reduction, exact simplex
  (Bland's rule), exact dual certificate. python-flint `fmpq` throughout; no float enters a decision.
* **Pass rule (fixed now).** (1) The dual is feasible on all 1944 states and primal − dual = 0 exactly.
  (2) g* equals the exact rational recorded in `lp_exact.json` (numerator and denominator identical).
  (3) The ILP value is 30, attained at (3,3,3;1,2) and (3,3,3;2,1). Any mismatch is reported as such; nothing is
  adjusted.
* **What it does not claim.** The physical reading of the LP (confinement heights) stays the 2026-11-29 report's
  reading; the 1.874093 threshold of report §4 and the four-particle case stay open.

No measured value enters. No content block and no Lean change.
