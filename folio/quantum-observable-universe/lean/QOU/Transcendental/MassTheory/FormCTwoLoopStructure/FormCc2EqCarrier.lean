import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import QOU.MassTheory.EmTwoLoopMeasureConnected
import QOU.MassTheory.FormCTwoLoopPaths
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Group.Integral

/-!
# `FormCTwoLoopStructure`, step 1 of 12: `formCc2_eq_carrier`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T1 formCc2_eq_carrier
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-! ## §1 Bookkeeping -/

/-- The per-loop measure `μ₁ = 1/(8π)` (Betti route `1/(π b₁)`, `b₁ = 8`). -/
noncomputable def mu1 : ℝ := 1 / (8 * π)

/-- Form C's two-loop coefficient `c₂ = [2]_q · μ₁² · Δ_{B₃}(q)`. -/
noncomputable def formCc2 (q : ℝ) : ℝ := (q + q⁻¹) * mu1 ^ 2 * deltaB3 q

/-- `c₂` is the carrier's term `habiroNorm q · (Δ_{B₃}/(π b₁))`. -/
theorem formCc2_eq_carrier (q : ℝ) :
    formCc2 q = habiroNorm q * (deltaB3 q / (π * firstBetti 4)) := by
  rw [(twoLoop_blochB3_tiling_measure q (deltaB3 q)).1]
  unfold formCc2 mu1
  field_simp
  ring

end FormCTwoLoopStructure
end QOU.Archimedean
