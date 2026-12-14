import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum.HIntervalIntegrableIcc

/-!
# `DilogPartBBranchPointSum`, step 7 of 13: `h_integral_le_right_Icc`

Split from `QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointSum.lean`.

Archimedean step: T3 h_integral_le_right_Icc
-/

namespace DilogPartBBranchPointSum
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory Filter Topology

/-- **Upper cell bound.**  `∫_a^b h ≤ h(b)·(b−a)` on `[a,b] ⊆ (0, 1/x)`
    (`h` increasing ⇒ `h(b)` is the max). -/
theorem h_integral_le_right_Icc {x a b : ℝ} (hx0 : 0 < x) (ha : 0 < a) (hb : x * b < 1)
    (hab : a ≤ b) :
    (∫ u in a..b, -Real.log (1 - x * u) / u) ≤ (-Real.log (1 - x * b) / b) * (b - a) := by
  have hb0 : 0 < b := lt_of_lt_of_le ha hab
  have hbmem : b ∈ Set.Ioc (0 : ℝ) b := ⟨hb0, le_refl b⟩
  calc (∫ u in a..b, -Real.log (1 - x * u) / u)
      ≤ ∫ _ in a..b, (-Real.log (1 - x * b) / b) := by
        refine integral_mono_on hab (h_intervalIntegrable_Icc hx0 ha hb hab)
          intervalIntegrable_const (fun u hu => ?_)
        exact h_monotoneOn_Ioc hx0 hb0.le hb ⟨lt_of_lt_of_le ha hu.1, hu.2⟩ hbmem hu.2
    _ = (-Real.log (1 - x * b) / b) * (b - a) := by
        rw [intervalIntegral.integral_const, smul_eq_mul]; ring

end DilogPartBBranchPointSum
