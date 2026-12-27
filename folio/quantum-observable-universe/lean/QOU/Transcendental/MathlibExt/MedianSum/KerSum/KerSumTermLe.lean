import QOU.Transcendental.MathlibExt.MedianSum.Binom
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Topology.Algebra.InfiniteSum.NatInt

/-!
# Sums of one kernel at the points of a tower: `kerSum_term_le`

A step of `KerSum`.

Archimedean step: T2 kerSum_term_le
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

/-- The sum of the kernel `R` at the points of the tower `αm`. -/
noncomputable def kerSum (b : ℕ → ℂ) (α : ℂ) (R : ℂ → ℂ) (u : ℂ) : ℂ :=
  ∑' m : ℕ, b m / (α * m) * R (u / (α * m))

theorem kerSum_term_le {b : ℕ → ℂ} (hb0 : b 0 = 0) {α : ℂ} (hα : α ≠ 0) {R : ℂ → ℂ} {ℓ : ℕ} {C : ℝ}
    (hR : ∀ x : ℂ, ‖x‖ ≤ 1 / 2 → ‖R x‖ ≤ C * ‖x‖ ^ ℓ) {r : ℝ} {u : ℂ} (hu : ‖u‖ ≤ r) {m : ℕ}
    (hm : 2 * r ≤ ‖α‖ * m) : ‖b m / (α * m) * R (u / (α * m))‖ ≤
      |C| * r ^ ℓ / ‖α‖ ^ (ℓ + 1) * (‖b m‖ / (m : ℝ) ^ (ℓ + 1)) := by
  have hr : 0 ≤ r := (norm_nonneg u).trans hu
  rcases Nat.eq_zero_or_pos m with rfl | h0
  · simp [hb0]
  have hα' : 0 < ‖α‖ := norm_pos_iff.2 hα
  have hm' : (0 : ℝ) < m := by exact_mod_cast h0
  have hn : ‖α * (m : ℂ)‖ = ‖α‖ * m := by rw [norm_mul, norm_natCast]
  have h1 : ‖u / (α * m)‖ ≤ r / (‖α‖ * m) := by rw [norm_div, hn]; gcongr
  have h2 : ‖u / (α * m)‖ ≤ 1 / 2 := h1.trans (by rw [div_le_iff₀ (by positivity)]; linarith)
  have h3 : ‖R (u / (α * m))‖ ≤ |C| * (r / (‖α‖ * m)) ^ ℓ :=
    (hR _ h2).trans (by gcongr; exact le_abs_self C)
  rw [norm_mul, norm_div, hn]
  calc _ ≤ ‖b m‖ / (‖α‖ * m) * (|C| * (r / (‖α‖ * m)) ^ ℓ) := by gcongr
    _ = _ := by rw [div_pow, mul_pow, pow_succ, pow_succ]; field_simp

end MathlibExt.MedianSum
