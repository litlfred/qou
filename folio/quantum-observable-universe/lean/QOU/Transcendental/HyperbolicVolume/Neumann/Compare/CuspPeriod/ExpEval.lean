import QOU.Core.CurveCrossing
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.Branch
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.Holonomy
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.CuspPeriod.ExistsClosed

/-!
# The periods at a filled cusp: `exp_eval`

Archimedean step: T1 LabelData.exp_eval
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- The exponentials of the two logarithms agree along a closed curve. -/
theorem LabelData.exp_eval (E : LabelData h Γ z) (C : (linkSides h).Curve) :
    exp (C.eval (linkCochain E.L.edgeLog)) = exp (C.eval (linkCochain (logParam z))) := by
  obtain ⟨δ, -, h2, h3⟩ := E.exists_closed C
  rw [h2, h3, (E.exp_m _ _).2]

end QOU.HyperbolicVolume.Neumann
