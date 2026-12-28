import QOU.Transcendental.MathlibExt.MedianSum.QSeries.ThroughQseries

/-!
# The mean of the two ray integrals of a `q`-series: `ray_add_ray_qseries_pos`

A step of `QSeries`.

Archimedean step: T2 ray_add_ray_qseries_pos
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- **The sum of the two ray integrals of a `q`-series**, for `p = m - 1/2 + k`, `k ≥ 1`. -/
theorem ray_add_ray_qseries_pos {G : ℂ → ℂ} (hG : RayDecay G) {c : ℕ → ℂ} (hc : QCoeff c)
    (hs : ∀ t : ℂ, 0 < t.im → HasSum (fun n : ℕ => c n * exp (2 * Real.pi * I * n * t)) (G t))
    {p : ℝ} (hp : 0 < p) (hcos : Real.cos (Real.pi * p) = 0) {w : ℂ} (hw : 0 < w.im) {b₁ b₂ : ℝ}
    (h1 : 0 < b₁) (h2 : b₁ < w.arg) (h3 : w.arg < b₂) (h4 : b₂ < Real.pi) :
    ray G (p + 1) p b₁ w + ray G (p + 1) p b₂ w = medConst p * qser c (p + 1) w := by
  rw [ray_add_ray hG (p + 1) hp hcos hw h1 h2 h3 h4, through_eq, through_qseries hc hs hp hw]

end MathlibExt.MedianSum
