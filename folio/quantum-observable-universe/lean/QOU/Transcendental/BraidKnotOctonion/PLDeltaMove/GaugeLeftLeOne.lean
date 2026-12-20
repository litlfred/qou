import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.GaugeApexLt

/-!
# `PLDeltaMove`, step 4 of 12: `gauge_left_le_one`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 gauge_left_le_one
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}

lemma gauge_left_le_one (hρ : 0 < ρ) : gauge (deltaSet a b c ρ) (a - midpoint ℝ a b) ≤ 1 := by
  by_contra hg
  push_neg at hg
  set g := gauge (deltaSet a b c ρ) (a - midpoint ℝ a b)
  have hg0 : 0 < g := by linarith
  have hr0 : 0 < 1 / g := by positivity
  have hr1 : 1 / g < 1 := by rw [div_lt_one hg0]; exact hg
  have hmem : (1 / g) • (a - midpoint ℝ a b) ∈ deltaSet a b c ρ := by
    show midpoint ℝ a b + (1 / g) • (a - midpoint ℝ a b) ∈ interior (deltaBody a b c ρ)
    have := convex_deltaBody.combo_interior_self_mem_interior
      (midpoint_mem_interior_deltaBody hρ) (left_mem_deltaBody (a := a) (b := b) (c := c) (ρ := ρ))
      (sub_pos.mpr hr1) hr0.le (by ring)
    convert this using 1
    module
  have := gauge_lt_one_of_mem_of_isOpen isOpen_deltaSet hmem
  rw [gauge_smul_of_nonneg hr0.le, smul_eq_mul, one_div, inv_mul_cancel₀ hg0.ne'] at this
  exact lt_irrefl _ this
end QOU.MathlibExt.PL
