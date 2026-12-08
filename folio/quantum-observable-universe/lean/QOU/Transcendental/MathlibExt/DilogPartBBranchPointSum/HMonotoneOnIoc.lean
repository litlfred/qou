import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum.ConvexOnNegLogOneSubMulIcc

/-!
# `DilogPartBBranchPointSum`, step 4 of 13: `h_monotoneOn_Ioc`

Split from `QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointSum.lean`.

Archimedean step: T3 h_monotoneOn_Ioc
-/

namespace DilogPartBBranchPointSum
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory Filter Topology

/-- Monotonicity of `h(u) = −log(1 − x u)/u` on `(0, b]` whenever `x·b < 1` — the
    going-up generalisation of `h_monotoneOn` (which is `b = 1`).  Convex-slope:
    `h(u) = (g u − g 0)/(u − 0)` is a secant slope from `0` of the convex `g`,
    hence monotone (`ConvexOn.secant_mono`). -/
theorem h_monotoneOn_Ioc {x b : ℝ} (hx0 : 0 < x) (hb0 : 0 ≤ b) (hb : x * b < 1) :
    MonotoneOn (fun u : ℝ => -Real.log (1 - x * u) / u) (Set.Ioc (0 : ℝ) b) := by
  have hconv := convexOn_neg_log_one_sub_mul_Icc hx0 hb
  intro u hu v hv huv
  have h0mem : (0 : ℝ) ∈ Set.Icc (0 : ℝ) b := ⟨le_refl 0, hb0⟩
  have humem : u ∈ Set.Icc (0 : ℝ) b := ⟨hu.1.le, hu.2⟩
  have hvmem : v ∈ Set.Icc (0 : ℝ) b := ⟨hv.1.le, hv.2⟩
  have hsec := hconv.secant_mono h0mem humem hvmem (ne_of_gt hu.1) (ne_of_gt hv.1) huv
  simpa [Real.log_one] using hsec

end DilogPartBBranchPointSum
