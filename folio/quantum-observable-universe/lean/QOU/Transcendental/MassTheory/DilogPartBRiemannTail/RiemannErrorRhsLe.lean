import QOU.Transcendental.MassTheory.DilogPartBRiemannTail.RiemannErrorAbsLe

/-!
# `DilogPartBRiemannTail`, step 2 of 5: `riemann_error_rhs_le`

Split from `QOU.Transcendental.MassTheory.DilogPartBRiemannTail` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBRiemannTail.lean`.

Archimedean step: T3 riemann_error_rhs_le
-/

namespace QOU.Archimedean
open _root_.DilogReflection
open _root_.DilogPartAConvergence

open intervalIntegral MeasureTheory Filter Topology

/-- **B3.3 (second inequality).** `(1−q)(h(1) − h(qⁿ)) ≤ (1−q)(−log(1−x))`,
    since `h ≥ 0` on `(0,1]`. -/
theorem riemann_error_rhs_le {x q : ℝ} (hx0 : 0 < x) (hx1 : x < 1)
    (hq0 : 0 < q) (hq1 : q < 1) (n : ℕ) :
    (1 - q) * ((-Real.log (1 - x * 1) / 1)
        - (-Real.log (1 - x * q ^ n) / q ^ n))
      ≤ (1 - q) * (-Real.log (1 - x)) := by
  have hnn := (h_bounds_Ioc hx0 hx1 (pow_pos hq0 n) (pow_le_one₀ hq0.le hq1.le)).1
  rw [mul_one, div_one]
  exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)

end QOU.Archimedean
