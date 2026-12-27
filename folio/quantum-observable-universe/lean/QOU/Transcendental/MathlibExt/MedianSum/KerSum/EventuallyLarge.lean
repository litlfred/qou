import QOU.Transcendental.MathlibExt.MedianSum.KerSum.KerSumTermLe

/-!
# Sums of one kernel at the points of a tower: `eventually_large`

A step of `KerSum`.

Archimedean step: T2 eventually_large
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

theorem eventually_large {α : ℂ} (hα : α ≠ 0) (r : ℝ) : ∃ N : ℕ, ∀ m, N ≤ m → 2 * r ≤ ‖α‖ * m := by
  obtain ⟨N, hN⟩ := exists_nat_ge (2 * r / ‖α‖)
  refine ⟨N, fun m hm => ?_⟩
  have hα' : 0 < ‖α‖ := norm_pos_iff.2 hα
  rw [div_le_iff₀ hα'] at hN
  have : (N : ℝ) ≤ m := by exact_mod_cast hm
  nlinarith

end MathlibExt.MedianSum
