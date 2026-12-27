import QOU.Transcendental.MassTheory.DilogLimitError.TrapezoidExpBounds
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.LiTwoSummandSummable

/-!
# One step of the grid `x, qx, q²x, …`

Part of the error bound for the `q → 1` limit of the quantum dilogarithm. The overview is in
`QOU/Transcendental/MassTheory/DilogLimitError.lean`.

Archimedean step: T3 `liTwo_step_bounds`
-/

set_option autoImplicit false

namespace QOU.Archimedean
open _root_.QPochhammer

/-- For `0 ≤ u < 1` and `0 < q < 1`, with `ℓ = -log q`, the difference `Li₂(u) - Li₂(uq)` is the
    trapezoid value `ℓ (L(u) + L(uq)) / 2`, `L(t) = -log (1 - t)`, up to an error between `0` and
    `(ℓ² / 12) (u / (1 - u) - uq / (1 - uq))`. The bounds hold term by term in the power series in
    `u`. -/
theorem liTwo_step_bounds {q u : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (hu0 : 0 ≤ u) (hu1 : u < 1) :
    0 ≤ -Real.log q * (-Real.log (1 - u) + -Real.log (1 - u * q)) / 2
        - (LiTwo u - LiTwo (u * q)) ∧
      -Real.log q * (-Real.log (1 - u) + -Real.log (1 - u * q)) / 2
        - (LiTwo u - LiTwo (u * q)) ≤
        Real.log q ^ 2 / 12 * (u / (1 - u) - u * q / (1 - u * q)) := by
  set h := -Real.log q with hh
  have hh0 : 0 < h := neg_pos.2 (Real.log_neg hq0 hq1)
  have hv0 : 0 ≤ u * q := mul_nonneg hu0 hq0.le
  have hv1 : u * q < 1 := by nlinarith
  have au : |u| < 1 := by rwa [abs_of_nonneg hu0]
  have av : |u * q| < 1 := by rwa [abs_of_nonneg hv0]
  have geom : ∀ {t : ℝ}, 0 ≤ t → t < 1 → HasSum (fun m : ℕ => t ^ (m + 1)) (t / (1 - t)) := by
    intro t h0 h1
    simpa [pow_succ', div_eq_mul_inv] using (hasSum_geometric_of_lt_one h0 h1).mul_left t
  have sA := ((((Real.hasSum_pow_div_log_of_abs_lt_one au).add
    (Real.hasSum_pow_div_log_of_abs_lt_one av)).mul_left h).div_const 2).sub
    ((liTwo_summand_summable au).hasSum.sub (liTwo_summand_summable av).hasSum)
  have sB := ((geom hu0 hu1).sub (geom hv0 hv1)).mul_left (h ^ 2 / 12)
  have key : ∀ m : ℕ,
      h * (u ^ (m + 1) / ((m : ℝ) + 1) + (u * q) ^ (m + 1) / ((m : ℝ) + 1)) / 2
          - (u ^ (m + 1) / ((m : ℝ) + 1) ^ 2 - (u * q) ^ (m + 1) / ((m : ℝ) + 1) ^ 2)
        = u ^ (m + 1) / ((m : ℝ) + 1) ^ 2 *
          (((m : ℝ) + 1) * h * (1 + q ^ (m + 1)) / 2 - (1 - q ^ (m + 1))) := by
    intro m
    have : (m : ℝ) + 1 ≠ 0 := by positivity
    rw [mul_pow]
    field_simp
  have hexp : ∀ m : ℕ, Real.exp (-(((m : ℝ) + 1) * h)) = q ^ (m + 1) := by
    intro m
    have : -(((m : ℝ) + 1) * h) = ((m + 1 : ℕ) : ℝ) * Real.log q := by
      rw [hh]; push_cast; ring
    rw [this, Real.exp_nat_mul, Real.exp_log hq0]
  have tb : ∀ m : ℕ, _ := fun m : ℕ =>
    trapezoid_exp_bounds (y := ((m : ℝ) + 1) * h) (by positivity)
  simp only [hexp] at tb
  have hsq : Real.log q ^ 2 = h ^ 2 := by rw [hh]; ring
  rw [hsq]
  constructor
  · refine sA.nonneg fun m => ?_
    simp only [key]
    exact mul_nonneg (by positivity) (tb m).1
  · refine hasSum_le (fun m => ?_) sA sB
    simp only [key]
    have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    refine (mul_le_mul_of_nonneg_left (tb m).2 (by positivity)).trans (le_of_eq ?_)
    rw [mul_pow u q]
    field_simp

end QOU.Archimedean
