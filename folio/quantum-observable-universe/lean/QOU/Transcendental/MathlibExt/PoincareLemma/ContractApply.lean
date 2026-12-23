import QOU.Transcendental.MathlibExt.PoincareLemma.ContDiffOnCurryLeft

/-!
# The Poincaré lemma on an open star-shaped set, step 3 of 18: `contract_apply`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.contract_apply`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- Contraction with a fixed vector, as a continuous linear map on forms. -/
noncomputable def contract (e : E) :
    (E [⋀^Fin (n + 1)]→L[ℝ] F) →L[ℝ] E [⋀^Fin n]→L[ℝ] F :=
  isBoundedBilinearMap_curryLeft.isBoundedLinearMap_left e |>.toContinuousLinearMap

theorem contract_apply (f : E [⋀^Fin (n + 1)]→L[ℝ] F) (e : E) :
    contract e f = f.curryLeft e := rfl

end MathlibExt.Poincare
