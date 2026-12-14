import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `FormCThermalCharge`, step 1 of 3: `deltaB3_eq_thermal`

Split from `QOU.Transcendental.MassTheory.FormCThermalCharge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCThermalCharge.lean`.

Archimedean step: T2 deltaB3_eq_thermal
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalCharge

open Real AlphaEmFormCConditionalContent

/-- The thermal step's eigenvalue on Reeb weight `n`: `σ_q|_{A_n} = q^{−2n}`. -/
noncomputable def thermalEigen (q : ℝ) (n : ℕ) : ℝ := (q ^ 2)⁻¹ ^ n

/-- **`Δ_{B₃}` is the `n^{−3}`-weighted thermal defect.** -/
theorem deltaB3_eq_thermal (q : ℝ) :
    deltaB3 q = ∑' n : ℕ, (1 - thermalEigen q (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3 := rfl

end FormCThermalCharge
end QOU.Archimedean
