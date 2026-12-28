import QOU.Core.AngledGluingDependent
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.EdgeLogTangent

/-!
# The Dehn invariant of the logarithms of the labels

Archimedean step: T3 LabelData.sum_edgeLog_form_of_dep
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The Dehn invariant of the logarithms of the labels vanishes** if the logarithms of any two curves on one vertex link are integral multiples of one
number `ω`. -/
theorem LabelData.sum_edgeLog_form_of_dep (E : LabelData h Γ z) (hdep : ∀ C C' : (linkSides h).Curve, (linkSides h).Joined C.start C'.start →
      ∃ (ω : ℂ) (a b : ℤ), C.eval (linkCochain E.L.edgeLog) = a • ω ∧ C'.eval (linkCochain E.L.edgeLog) = b • ω) {A : Type*}
    [AddCommGroup A] (B : ℂ →+ ℂ →+ A) (hB0 : ∀ v, B v v = 0) : ∑ i, B (E.L.edgeLog (i, 0)) (E.L.edgeLog (i, 1)) = 0 := by
  haveI : IsAddTorsionFree ℂ := IsAddTorsionFree.of_noZeroSMulDivisors_int inferInstance
  exact sum_alternating_eq_zero_of_dep h B hB0 E.isTangent hdep

end QOU.HyperbolicVolume.Neumann
