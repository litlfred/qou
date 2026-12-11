import QOU.Transcendental.MassTheory.DilogPartBRiemannTail.RiemannErrorRhsLe

/-!
# `DilogPartBRiemannTail`, step 3 of 5: `riemann_error_abs_le_log`

Split from `QOU.Transcendental.MassTheory.DilogPartBRiemannTail` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBRiemannTail.lean`.

Archimedean step: T3 riemann_error_abs_le_log
-/

namespace QOU.Archimedean
open _root_.DilogReflection
open _root_.DilogPartAConvergence

open intervalIntegral MeasureTheory Filter Topology

/-- **B3.3 (bean form).**
    `|Σ_{k<n} h(qᵏ)(qᵏ−qᵏ⁺¹) − ∫_{qⁿ}^1 h| ≤ (1−q)(−log(1−x))`. -/
theorem riemann_error_abs_le_log {x q : ℝ} (hx0 : 0 < x) (hx1 : x < 1)
    (hq0 : 0 < q) (hq1 : q < 1) (n : ℕ) :
    |(∑ k ∈ Finset.range n,
          (-Real.log (1 - x * q ^ k) / q ^ k) * (q ^ k - q ^ (k + 1)))
        - ∫ u in q ^ n..(1 : ℝ), -Real.log (1 - x * u) / u|
      ≤ (1 - q) * (-Real.log (1 - x)) :=
  (riemann_error_abs_le hx0 hx1 hq0 hq1 n).trans (riemann_error_rhs_le hx0 hx1 hq0 hq1 n)

end QOU.Archimedean
