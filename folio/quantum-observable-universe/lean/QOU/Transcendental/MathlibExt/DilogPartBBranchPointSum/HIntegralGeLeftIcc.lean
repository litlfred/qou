import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum.HIntegralLeRightIcc

/-!
# `DilogPartBBranchPointSum`, step 8 of 13: `h_integral_ge_left_Icc`

Split from `QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointSum.lean`.

Archimedean step: T3 h_integral_ge_left_Icc
-/

namespace DilogPartBBranchPointSum
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory Filter Topology

/-- **Lower cell bound.**  `h(a)·(b−a) ≤ ∫_a^b h` on `[a,b] ⊆ (0, 1/x)`
    (`h` increasing ⇒ `h(a)` is the min). -/
theorem h_integral_ge_left_Icc {x a b : ℝ} (hx0 : 0 < x) (ha : 0 < a) (hb : x * b < 1)
    (hab : a ≤ b) :
    (-Real.log (1 - x * a) / a) * (b - a) ≤ ∫ u in a..b, -Real.log (1 - x * u) / u := by
  have hb0 : 0 < b := lt_of_lt_of_le ha hab
  have hamem : a ∈ Set.Ioc (0 : ℝ) b := ⟨ha, hab⟩
  calc (-Real.log (1 - x * a) / a) * (b - a)
      = ∫ _ in a..b, (-Real.log (1 - x * a) / a) := by
        rw [intervalIntegral.integral_const, smul_eq_mul]; ring
    _ ≤ ∫ u in a..b, -Real.log (1 - x * u) / u := by
        refine integral_mono_on hab intervalIntegrable_const
          (h_intervalIntegrable_Icc hx0 ha hb hab) (fun u hu => ?_)
        exact h_monotoneOn_Ioc hx0 hb0.le hb hamem ⟨lt_of_lt_of_le ha hu.1, hu.2⟩ hu.1

end DilogPartBBranchPointSum
