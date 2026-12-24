import QOU.Transcendental.MathlibExt.DilogPartAConvergence.ConvexOnNegLogOneSubMul

/-!
# `DilogPartAConvergence`, step 3 of 14: `h_monotoneOn`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 h_monotoneOn
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-- **B3.2 — monotonicity.**  `h(u) = −log(1 - x u)/u` is monotone increasing on
    `(0,1]` for `0 < x < 1`.  Convex-slope: with `g(u) = −log(1 - x u)` convex and
    `g(0) = 0`, `h(u) = (g u − g 0)/(u − 0)` is a secant slope from `0`, which is
    monotone for a convex function (`ConvexOn.secant_mono`). -/
theorem h_monotoneOn {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    MonotoneOn (fun u : ℝ => -Real.log (1 - x * u) / u) (Set.Ioc (0 : ℝ) 1) := by
  have hconv := convexOn_neg_log_one_sub_mul hx0 hx1
  intro u hu v hv huv
  have h0mem : (0 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := ⟨le_refl 0, zero_le_one⟩
  have humem : u ∈ Set.Icc (0 : ℝ) 1 := ⟨hu.1.le, hu.2⟩
  have hvmem : v ∈ Set.Icc (0 : ℝ) 1 := ⟨hv.1.le, hv.2⟩
  have hsec := hconv.secant_mono h0mem humem hvmem (ne_of_gt hu.1) (ne_of_gt hv.1) huv
  simpa [Real.log_one] using hsec

end DilogPartAConvergence
