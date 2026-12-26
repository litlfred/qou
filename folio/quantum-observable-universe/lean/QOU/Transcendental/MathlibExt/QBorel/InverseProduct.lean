/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import QOU.Transcendental.MathlibExt.QBorel.Defs
import QOU.Transcendental.MathlibExt.QBorel.PochInfNeZero

/-!
# The inverse of `(z; q)_∞` through the theta function

Archimedean step: T2 inv_pochInf_eq (the Jacobi triple product).
-/

set_option autoImplicit false

namespace MathlibExt.QBorel

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower QOU.Core.QRothe
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm)

/-- `1 / (z; q)_∞ = (q; q)_∞ (q/z; q)_∞ / θ_q(-z)` for `z ∉ q^ℤ`. -/
theorem inv_pochInf_eq {q z : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (hz : z ≠ 0)
    (h : ∀ n : ℤ, z ≠ q ^ n) :
    (pochInf q z)⁻¹ = pochInf q q * pochInf q (q / z) / theta q (-z) := by
  have h1 : theta q (-z) = pochInf q z * pochInf q (q / z) * pochInf q q := by
    have h2 := JacobiTripleProductAnalytic.jacobiTripleProduct (z / q) q (div_ne_zero hz hq0) hq0 hq
    rw [mul_div_cancel₀ _ hq0, inv_div] at h2
    rw [theta, neg_neg]
    exact h2
  have h3 : pochInf q (q / z) ≠ 0 := pochInf_ne_zero_of_forall hq fun n hn => by
    refine h (n + 1) ?_
    rw [div_mul_eq_mul_div, div_eq_one_iff_eq hz] at hn
    rw [← hn, zpow_add_one₀ hq0, zpow_natCast, mul_comm]
  have h4 := pochInf_ne_zero hq hq
  rw [h1, inv_eq_one_div]
  by_cases h5 : pochInf q z = 0
  · simp [h5]
  · field_simp

end MathlibExt.QBorel
