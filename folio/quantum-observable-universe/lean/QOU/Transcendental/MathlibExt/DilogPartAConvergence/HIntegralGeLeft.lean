import QOU.Transcendental.MathlibExt.DilogPartAConvergence.HIntegralLeRight

/-!
# `DilogPartAConvergence`, step 7 of 14: `h_integral_ge_left`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 h_integral_ge_left
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-- **B3.3 lower cell bound.**  `h(a)·(b−a) ≤ ∫_a^b h` on `[a,b] ⊆ (0,1]`
    (monotone: `h(a)` is the min). -/
theorem h_integral_ge_left {x a b : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (ha : 0 < a)
    (hb1 : b ≤ 1) (hab : a ≤ b) :
    (-Real.log (1 - x * a) / a) * (b - a) ≤ ∫ u in a..b, -Real.log (1 - x * u) / u := by
  have hamem : a ∈ Set.Ioc (0 : ℝ) 1 := ⟨ha, le_trans hab hb1⟩
  calc (-Real.log (1 - x * a) / a) * (b - a)
      = ∫ _ in a..b, (-Real.log (1 - x * a) / a) := by
        rw [intervalIntegral.integral_const, smul_eq_mul]; ring
    _ ≤ ∫ u in a..b, -Real.log (1 - x * u) / u := by
        refine integral_mono_on hab intervalIntegrable_const
          (h_intervalIntegrable hx0 hx1 hb1 ha hab) (fun u hu => ?_)
        exact h_monotoneOn hx0 hx1 hamem ⟨lt_of_lt_of_le ha hu.1, le_trans hu.2 hb1⟩ hu.1

end DilogPartAConvergence
