import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries

/-!
# `DeltaB3DilogIntegral`, step 1 of 3: `term_eq_integral`

Split from `QOU.Transcendental.MassTheory.DeltaB3DilogIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DeltaB3DilogIntegral.lean`.

Archimedean step: T3 term_eq_integral
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace DeltaB3DilogIntegral

open _root_.QPochhammer (LiTwo)
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open MeasureTheory intervalIntegral

/-- **Termwise identity.** `(1 − x^(k+1))/(k+1)³ = ∫_x^1 t^k/(k+1)² dt`. -/
theorem term_eq_integral (x : ℝ) (k : ℕ) :
    (1 - x ^ (k + 1)) / ((k + 1 : ℕ) : ℝ) ^ 3 =
      ∫ t in x..1, t ^ k / ((k : ℝ) + 1) ^ 2 := by
  rw [intervalIntegral.integral_div, integral_pow]
  push_cast
  have hk : ((k : ℝ) + 1) ≠ 0 := by positivity
  field_simp
  ring

end DeltaB3DilogIntegral
end QOU.Archimedean
