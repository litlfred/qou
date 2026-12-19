import Mathlib.Tactic.LinearCombination

/-!
# Dirac-Coulomb level formula as an algebraic reduction to the Coulomb ladder

Conditional route, scope (a), bean qou-zf1b. Nothing here derives the Dirac equation. It shows that
two stated hypotheses give the Dirac fine-structure level formula by ring identities alone:

* (H1) the squared radial Dirac-Coulomb equation for the channel `kappa = +-(j + 1/2)` has the
  Coulomb form with inverse-square coefficient `nu (nu - 1)` where `nu^2 = kappa^2 - alpha^2`
  (Dirac's own reduction; imported);
* (H2) the Coulomb radial ladder for that form: with `p^2 = 1 - E^2` (units `m c^2 = 1`),
  the quantisation reads `E * alpha = p * N` with `N = n_r + nu` (the same degree -2 against degree -1
  balance as `prop:rydberg-scale-balance`, with the integer `n` replaced by the shifted `N`).

The conclusion `E^2 (N^2 + alpha^2) = N^2` is `E = (1 + alpha^2/N^2)^(-1/2)`, the Dirac formula, written
division-free. No measured value enters.
-/

namespace QOU.Core.DiracCoulombLevelReduction

variable {R : Type*} [CommRing R]

/-- From `E^2 + p^2 = 1` and the ladder `E alpha = p N`, the Dirac level relation. -/
theorem dirac_level (E p alpha N : R) (hp : E ^ 2 + p ^ 2 = 1) (hl : E * alpha = p * N) :
    E ^ 2 * (N ^ 2 + alpha ^ 2) = N ^ 2 := by
  linear_combination (N ^ 2) * hp + (E * alpha + p * N) * hl

/-- The shift `delta = kappa - nu` satisfies `delta (kappa + nu) = alpha^2` when `nu^2 = kappa^2 - alpha^2`. -/
theorem shift_relation (kappa nu alpha : R) (h : nu ^ 2 = kappa ^ 2 - alpha ^ 2) :
    (kappa - nu) * (kappa + nu) = alpha ^ 2 := by
  linear_combination (-1 : R) * h

/-- The j-dependence: `N = n - delta` where `n = n_r + kappa`, so `N = n_r + nu`. -/
theorem effective_number (n_r kappa nu : R) : (n_r + kappa) - (kappa - nu) = n_r + nu := by ring

end QOU.Core.DiracCoulombLevelReduction
