import QOU.Core.HyperbolicVolume.HermAct
import Mathlib.LinearAlgebra.Alternating.Basic

/-!
# The volume form of the hyperboloid model

The orientation `det4` of four vectors of `ℝ × ℂ × ℝ` as an alternating form (`volForm`), and the action of
an element of `SL₂(ℂ)` on this space as a linear map (`hermLin`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open QOU.HyperbolicVolume

/-- The orientation of four vectors as an alternating form. -/
def volForm : (ℝ × ℂ × ℝ) [⋀^Fin 4]→ₗ[ℝ] ℝ where
  toFun := det4
  map_update_add' {inst} X i Y Z := by
    obtain rfl : inst = instDecidableEqFin 4 := Subsingleton.elim _ _
    exact det4_update_add X i Y Z
  map_update_smul' {inst} X i r Y := by
    obtain rfl : inst = instDecidableEqFin 4 := Subsingleton.elim _ _
    exact det4_update_smul X i r Y
  map_eq_zero_of_eq' X _ _ h hij := det4_eq_zero_of_eq X hij h

/-- The action `X ↦ g X g*` as a linear map. -/
def hermLin (g : SL2) : (ℝ × ℂ × ℝ) →ₗ[ℝ] (ℝ × ℂ × ℝ) where
  toFun := hermAct (ent g)
  map_add' := hermAct_add _
  map_smul' := hermAct_smul _

end MathlibExt.StraightDegree.Hyperbolic
