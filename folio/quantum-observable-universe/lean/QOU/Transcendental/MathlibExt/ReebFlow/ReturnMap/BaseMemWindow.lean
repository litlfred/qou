import QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.Period

/-!
# ReturnMap, step 6 of 7: `base_mem_window`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.LiftMemWindow`.

Archimedean step: T3 base_mem_window
-/

set_option autoImplicit false

open Set Complex Topology MeasureTheory

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.ReebSphere MathlibExt.ReebSphere.Perturbation MathlibExt.LipschitzFlow

theorem base_mem_window {N : ℕ} (hN : 0 < N) {M : ℝ} (hM : 4 * M ≤ N) {p : ℝ × ℝ} (hp : ‖p‖ ≤ M)
    {O : Set (ℝ × ℝ)} : base N p ∈ window N O ↔ p ∈ O := by
  rw [base, lift_mem_window (norm_base hN hM hp), scale_back hN, Real.cos_zero]
  exact and_iff_right (by norm_num)

end MathlibExt.SliceFlow

end
