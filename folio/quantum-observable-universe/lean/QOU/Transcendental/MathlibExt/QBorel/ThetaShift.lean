/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import QOU.Transcendental.MathlibExt.QBorel.Defs

/-!
# The theta function on a q-spiral

Archimedean step: T2 theta_zpow_mul (the convergence of the theta series).
-/

set_option autoImplicit false

namespace MathlibExt.QBorel

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower QOU.Core.QRothe
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm)

open QOU.Core.QPochhammerThetaTerm (tri_sub_one) in
/-- `θ_q(q^n y) = θ_q(y) / (q^{n(n-1)/2} y^n)`. -/
theorem theta_zpow_mul {q y : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (hy : y ≠ 0) (n : ℤ) :
    theta q (q ^ n * y) = theta q y / (q ^ QOU.Core.QPochhammerThetaTerm.tri (n - 1) * y ^ n) := by
  have hstep : ∀ z : ℂ, z ≠ 0 → theta q (q * z) = theta q z / z := fun z hz => by
    have h := QPochhammerTheta.jacobiTheta_mul_q (t := -z / q) (div_ne_zero (neg_ne_zero.mpr hz) hq0)
      hq0 hq
    rw [theta, theta, show -(q * z) / q = q * (-z / q) by ring, h, mul_div_cancel₀ _ hq0, neg_div_neg_eq]
  have hs : ∀ n : ℤ, theta q (q ^ (n + 1) * y) = theta q (q ^ n * y) / (q ^ n * y) := fun n => by
    rw [← hstep _ (mul_ne_zero (zpow_ne_zero n hq0) hy), zpow_add_one₀ hq0]
    congr 1; ring
  have he : ∀ n : ℤ, q ^ QOU.Core.QPochhammerThetaTerm.tri n * y ^ (n + 1)
      = q ^ QOU.Core.QPochhammerThetaTerm.tri (n - 1) * y ^ n * (q ^ n * y) := fun n => by
    rw [tri_sub_one, zpow_sub₀ hq0, zpow_add_one₀ hy]
    field_simp
  induction n using Int.induction_on with
  | zero => simp [QOU.Core.QPochhammerThetaTerm.tri]
  | succ n ih => rw [hs, ih, add_sub_cancel_right, he, div_div]
  | pred n ih =>
    have h1 := hs (-n - 1)
    have h2 := he (-n - 1)
    rw [sub_add_cancel] at h1 h2
    have h3 : q ^ (-(n : ℤ) - 1) * y ≠ 0 := mul_ne_zero (zpow_ne_zero _ hq0) hy
    have h4 : q ^ QOU.Core.QPochhammerThetaTerm.tri (-(n : ℤ) - 1 - 1) * y ^ (-(n : ℤ) - 1) ≠ 0 :=
      mul_ne_zero (zpow_ne_zero _ hq0) (zpow_ne_zero _ hy)
    rw [ih, h2, eq_div_iff h3] at h1
    rw [← h1]
    field_simp

end MathlibExt.QBorel
