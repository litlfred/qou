import QOU.Transcendental.MathlibExt.DilogPartAConvergence.HIntervalIntegrable

/-!
# `DilogPartAConvergence`, step 6 of 14: `h_integral_le_right`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 h_integral_le_right
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-- **B3.3 upper cell bound.**  `∫_a^b h ≤ h(b)·(b−a)` on `[a,b] ⊆ (0,1]`
    (monotone: `h(b)` is the max). -/
theorem h_integral_le_right {x a b : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (ha : 0 < a)
    (hb1 : b ≤ 1) (hab : a ≤ b) :
    (∫ u in a..b, -Real.log (1 - x * u) / u) ≤ (-Real.log (1 - x * b) / b) * (b - a) := by
  have hbmem : b ∈ Set.Ioc (0 : ℝ) 1 := ⟨lt_of_lt_of_le ha hab, hb1⟩
  calc (∫ u in a..b, -Real.log (1 - x * u) / u)
      ≤ ∫ _ in a..b, (-Real.log (1 - x * b) / b) := by
        refine integral_mono_on hab (h_intervalIntegrable hx0 hx1 hb1 ha hab)
          intervalIntegrable_const (fun u hu => ?_)
        exact h_monotoneOn hx0 hx1 ⟨lt_of_lt_of_le ha hu.1, le_trans hu.2 hb1⟩ hbmem hu.2
    _ = (-Real.log (1 - x * b) / b) * (b - a) := by
        rw [intervalIntegral.integral_const, smul_eq_mul]; ring

end DilogPartAConvergence
