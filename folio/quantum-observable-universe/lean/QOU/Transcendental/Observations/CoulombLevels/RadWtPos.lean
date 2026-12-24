import QOU.Transcendental.Observations.CoulombLevels.IsRadial

/-!
# CoulombLevels: `radWt_pos`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLevels`.

Archimedean step: T3 radWt_pos
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLevels

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

theorem radWt_pos {q : ℝ} (hq : 0 < q) (n : ℕ) : 0 < radWt ℓ hq n := by
  have h := norm_sq (isRadial ℓ hq) n
  rw [← lag_eq_lagA] at h
  have h1 : radWt ℓ hq n = _ := h
  rw [h1]
  refine mul_pos (mul_pos (by exact_mod_cast n.factorial_pos)
    (Finset.prod_pos fun j _ => by positivity)) ?_
  have h2 := (isBoundaryIntegral_real (add_pos hq hq))
  show 0 < expInt (add_pos hq hq) (X ^ (2 * ℓ + 1) * 1)
  rw [mul_one, expInt, radialReal_X_pow]
  have := add_pos hq hq
  exact mul_pos (Real.rpow_pos_of_pos (by positivity) _) (Real.Gamma_pos_of_pos (by positivity))

end QOU.Transcendental.Observations.CoulombLevels
