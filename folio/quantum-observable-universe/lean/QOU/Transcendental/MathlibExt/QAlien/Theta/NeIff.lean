import QOU.Transcendental.MathlibExt.QAlien.Theta.AnalyticAt

/-!
# The theta function as a function of the variable and the direction: `ne_iff`

A step of `Theta`.

Archimedean step: T1 ne_iff
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology MathlibExt.QDiffSummation

namespace IsTheta

/-- The zeros of `Θ(z / c)` are the points of the spiral `[-c; q]`. -/
theorem ne_iff {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ) {c z : ℂ} (hc : c ≠ 0) (hz : z ≠ 0) :
    Θ (z / c) ≠ 0 ↔ OffSpiral q c z := by
  refine ⟨fun h1 n hn => h1 ?_, fun h1 => h.ne _ (div_ne_zero hz hc) fun n hn => h1 n ?_⟩
  · rw [hn, neg_mul, neg_div, mul_div_cancel_left₀ _ hc]; exact (h.zero n).1
  · rw [div_eq_iff hc] at hn; rw [hn]; ring

end IsTheta

end MathlibExt.QAlien
