/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvBound

/-!
# The product of the two parts of a Laurent series, nonnegative part

Archimedean step: T3 `conv_split_left`

Gauss bounds in a radius between `1/R` and `1`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

/-- The nonnegative coefficients `∑ a_{j+k} b_j` of the product converge below radius `1`. -/
theorem conv_split_left {R : ℝ} (hR : 1 < R) {a b : ℕ → K} (ha : Conv 1 a) (hb : Conv R b) :
    Conv 1 fun k => ∑' j, a (j + k) * b j := by
  intro s h0 hs
  obtain ⟨s', h1, h2⟩ := exists_between (max_lt hs (inv_lt_one_of_one_lt₀ hR))
  have h1' := (le_max_right s R⁻¹).trans_lt h1
  have hs' : 0 < s' := h0.trans ((le_max_left _ _).trans_lt h1)
  obtain ⟨C, hC0, hC⟩ := ha.bound hs' h2
  obtain ⟨D, hD0, hD⟩ := hb.bound (inv_pos.2 hs') (inv_lt_of_inv_lt₀ (by linarith) h1')
  refine ⟨C * D, fun k => ?_⟩
  refine (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h0.le
    ((le_max_left _ _).trans h1.le) k) (norm_nonneg _)).trans ?_
  rw [← le_div_iff₀ (by positivity)]
  refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg (by positivity) fun j => ?_
  rw [le_div_iff₀ (by positivity), norm_mul]
  calc _ = (‖a (j + k)‖ * s' ^ (j + k)) * (‖b j‖ * s'⁻¹ ^ j) := by
        rw [pow_add, inv_pow]; field_simp
    _ ≤ C * D := by gcongr; exacts [hC _, hD _]

end MathlibExt.ColemanPolylog
