import MathlibExt.LipschitzFlow
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.ODE.ExistUnique

/-!
# The global flow of a smooth vector field with compact support

* `exists_integralCurve`: every point has an integral curve defined for all times;
* `integralCurve_unique`: it is unique;
* `eq_of_reparam`: a curve that follows the direction of the field, with a positive speed factor `r`, is
  the integral curve up to the change of time `∫ r`.

Step 1 of 3 of `QOU.Transcendental.MathlibExt.ReebFlow.Flow`: one archimedean step per module.

Archimedean step: T3 integralCurve_unique
-/

set_option autoImplicit false

open Set Topology MeasureTheory

open scoped ContDiff NNReal

namespace MathlibExt.LipschitzFlow

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {v : E → E}

/-- **Uniqueness.** -/
theorem integralCurve_unique {C : ℝ≥0} (hC : LipschitzWith C v) {γ γ' : ℝ → E}
    (h : ∀ t, HasDerivAt γ (v (γ t)) t) (h' : ∀ t, HasDerivAt γ' (v (γ' t)) t) (h0 : γ 0 = γ' 0) :
    γ = γ' :=
  ODE_solution_unique_univ (v := fun _ => v) (s := fun _ => univ) (K := C) (t₀ := 0)
    (fun _ => hC.lipschitzOnWith) (fun t => ⟨h t, mem_univ _⟩) (fun t => ⟨h' t, mem_univ _⟩) h0

end MathlibExt.LipschitzFlow
