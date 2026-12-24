import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.ProperTimeMoment

/-!
# `FormCTwoLoopStructure`, step 9 of 12: `properTime_term`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T3 properTime_term
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-- The `n`-th term (`n ≥ 1`) of the proper-time integrand. -/
theorem properTime_term {x : ℝ} (n : ℕ) :
    (1 / ((n + 1 : ℕ) : ℝ)) * ∫ s in Ioi (0 : ℝ),
        s * (exp (-(((n + 1 : ℕ) : ℝ) * s)) - exp (-(((n + 1 : ℕ) : ℝ) * (s + x)))) =
      (1 - exp (-(((n + 1 : ℕ) : ℝ) * x))) / ((n + 1 : ℕ) : ℝ) ^ 3 := by
  set r : ℝ := ((n + 1 : ℕ) : ℝ) with hr
  have hr0 : 0 < r := by rw [hr]; positivity
  have hpt : ∀ s : ℝ, s * (exp (-(r * s)) - exp (-(r * (s + x)))) =
      (1 - exp (-(r * x))) * (s * exp (-(r * s))) := by
    intro s
    rw [show -(r * (s + x)) = -(r * s) + -(r * x) by ring, Real.exp_add]
    ring
  simp_rw [hpt]
  rw [integral_const_mul, properTime_moment hr0]
  field_simp

end FormCTwoLoopStructure
end QOU.Archimedean
