import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.WeightedTerm

/-!
# `FormCMasslessBoseLine`, step 2 of 5: `deltaB3_eq_diracLine`

Split from `QOU.Transcendental.MassTheory.FormCMasslessBoseLine` so that each module carries one
archimedean step. The overview is in `FormCMasslessBoseLine.lean`.

Archimedean step: T2 deltaB3_eq_diracLine
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCMasslessBoseLine

open Real MeasureTheory
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm deltaB3_eq_plane_linear)

/-- **The line's sum is `2π Δ_{B₃}` for every weight.** The KMS-shifted Bose sum of one line
with energy `w|p|`, integrated with `w² d²k` at Reeb gap `2 log q`, is `2π Δ_{B₃}(q)`. -/
theorem deltaB3_eq_diracLine {q w : ℝ} (hq : 0 < q) (hw : 0 < w) :
    (∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * (w ^ 2 * ∫ p : ℝ × ℝ,
      (exp (-(((n + 1 : ℕ) : ℝ) * (w * planeNorm p))) -
        exp (-(((n + 1 : ℕ) : ℝ) * (w * planeNorm p + 2 * Real.log q)))))) =
      2 * π * deltaB3 q := by
  rw [← deltaB3_eq_plane_linear hq]
  congr 1
  funext n
  have hN : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) := by positivity
  rw [bosePlane_weighted_term hN hw, FormCMellinOrder.bosePlane_linear_term hN]

end FormCMasslessBoseLine
end QOU.Archimedean
