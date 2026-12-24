import QOU.Transcendental.MathlibExt.DilogPartAConvergence

/-!
# `DilogPartBRiemannTail`, step 1 of 5: `riemann_error_abs_le`

Split from `QOU.Transcendental.MassTheory.DilogPartBRiemannTail` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBRiemannTail.lean`.

Archimedean step: T3 riemann_error_abs_le
-/

namespace QOU.Archimedean
open _root_.DilogReflection
open _root_.DilogPartAConvergence

open intervalIntegral MeasureTheory Filter Topology

/-- **B3.3 (abs form, first inequality).** -/
theorem riemann_error_abs_le {x q : ℝ} (hx0 : 0 < x) (hx1 : x < 1)
    (hq0 : 0 < q) (hq1 : q < 1) (n : ℕ) :
    |(∑ k ∈ Finset.range n,
          (-Real.log (1 - x * q ^ k) / q ^ k) * (q ^ k - q ^ (k + 1)))
        - ∫ u in q ^ n..(1 : ℝ), -Real.log (1 - x * u) / u|
      ≤ (1 - q) * ((-Real.log (1 - x * 1) / 1)
          - (-Real.log (1 - x * q ^ n) / q ^ n)) := by
  obtain ⟨hlo, hhi⟩ := riemann_error_bound hx0 hx1 hq0 hq1 n
  rw [abs_of_nonneg hlo]; exact hhi

end QOU.Archimedean
