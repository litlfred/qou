import QOU.Transcendental.MassTheory.DilogPartBRiemannTail.RiemannErrorAbsLeLog

/-!
# `DilogPartBRiemannTail`, step 4 of 5: `tail_abs_le`

Split from `QOU.Transcendental.MassTheory.DilogPartBRiemannTail` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBRiemannTail.lean`.

Archimedean step: T3 tail_abs_le
-/

namespace QOU.Archimedean
open _root_.DilogReflection
open _root_.DilogPartAConvergence

open intervalIntegral MeasureTheory Filter Topology

/-- **B3.4 (tail, bean form).** `|∫₀^{qⁿ} h| ≤ qⁿ/(1−x)` (in fact `≤ qⁿ·x/(1−x)`). -/
theorem tail_abs_le {x q : ℝ} (hx0 : 0 < x) (hx1 : x < 1)
    (hq0 : 0 < q) (hq1 : q ≤ 1) (n : ℕ) :
    |∫ u in (0 : ℝ)..q ^ n, -Real.log (1 - x * u) / u| ≤ q ^ n / (1 - x) := by
  have hqn := pow_pos hq0 n
  obtain ⟨hlo, hhi⟩ := tail_bound hx0 hx1 hqn (pow_le_one₀ hq0.le hq1)
  rw [abs_of_nonneg hlo]
  refine hhi.trans ?_
  rw [mul_div_assoc']
  exact div_le_div_of_nonneg_right (by nlinarith) (by linarith)

end QOU.Archimedean
