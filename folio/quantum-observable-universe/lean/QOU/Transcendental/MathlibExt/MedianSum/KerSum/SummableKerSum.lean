import QOU.Transcendental.MathlibExt.MedianSum.KerSum.EventuallyLarge

/-!
# Sums of one kernel at the points of a tower: `summable_kerSum`

A step of `KerSum`.

Archimedean step: T2 summable_kerSum
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

theorem summable_kerSum {b : ℕ → ℂ} (hb0 : b 0 = 0) {α : ℂ} (hα : α ≠ 0) {R : ℂ → ℂ} {ℓ : ℕ}
    {C : ℝ} (hR : ∀ x : ℂ, ‖x‖ ≤ 1 / 2 → ‖R x‖ ≤ C * ‖x‖ ^ ℓ)
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) (u : ℂ) :
    Summable fun m : ℕ => b m / (α * m) * R (u / (α * m)) := by
  obtain ⟨N, hN⟩ := eventually_large hα ‖u‖
  refine Summable.of_norm_bounded_eventually_nat (hb.mul_left
    (|C| * ‖u‖ ^ ℓ / ‖α‖ ^ (ℓ + 1))) ?_
  filter_upwards [eventually_ge_atTop N] with m hm
  exact kerSum_term_le hb0 hα hR le_rfl (hN m hm)

end MathlibExt.MedianSum
