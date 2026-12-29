/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvBound

/-!
# The product of the two parts of a Laurent series, negative part

Archimedean step: T3 `conv_split_right`

Gauss bounds in a radius between `1` and `R`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

/-- The negative coefficients `∑ a_i b_{i+k+1}` of the product converge below radius `R`. -/
theorem conv_split_right {R : ℝ} (hR : 1 < R) {a b : ℕ → K} (ha : Conv 1 a) (hb : Conv R b) :
    Conv R fun k => ∑' i, a i * b (i + k + 1) := by
  intro t h0 ht
  obtain ⟨t', h1, h2⟩ := exists_between (max_lt ht hR)
  have h1' := (le_max_right t 1).trans_lt h1
  have ht' : 0 < t' := by linarith
  obtain ⟨C, hC0, hC⟩ := ha.bound (inv_pos.2 ht') (inv_lt_one_of_one_lt₀ h1')
  obtain ⟨D, hD0, hD⟩ := hb.bound ht' h2
  refine ⟨C * D, fun k => ?_⟩
  refine (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h0.le
    ((le_max_left _ _).trans h1.le) k) (norm_nonneg _)).trans ?_
  rw [← le_div_iff₀ (by positivity)]
  refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg (by positivity) fun i => ?_
  rw [le_div_iff₀ (by positivity), norm_mul]
  calc ‖a i‖ * ‖b (i + k + 1)‖ * t' ^ k ≤ ‖a i‖ * ‖b (i + k + 1)‖ * t' ^ (k + 1) := by
        gcongr
        · exact h1'.le
        · omega
    _ = (‖a i‖ * t'⁻¹ ^ i) * (‖b (i + k + 1)‖ * t' ^ (i + k + 1)) := by
        rw [add_assoc, pow_add _ i, inv_pow]; field_simp
    _ ≤ C * D := by gcongr; exacts [hC _, hD _]

end MathlibExt.ColemanPolylog
