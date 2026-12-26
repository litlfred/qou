import QOU.Transcendental.HyperbolicVolume.Generators.PoincareExtSmulH
import QOU.Transcendental.HyperbolicVolume.Smearing.ProperSpace
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume

/-!
# The two models of `ℍ³` and of `SL(2, ℂ)`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric
open scoped Pointwise
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

set_option quotPrecheck false in
local notation "o" => (⟨0, 1, one_pos⟩ : H3)

/-- The element of `SLtwo ℂ` with the entries of `g`. -/
theorem exists_toSL2C (g : SL2C) : ∃ g' : SL2, toSL2C g' = g :=
  ⟨⟨⟨g 0 0, g 0 1, g 1 0, g 1 1⟩, sl_det g⟩, Subtype.ext (funext fun i => funext fun j => by fin_cases i <;> fin_cases j <;> rfl)⟩

/-- The point of `ℍ³` with given real coordinates. -/
noncomputable def coordPt (y : H3) : Fin 3 → ℝ := (vecHomeo y).1

theorem coordPt_mem (y : H3) : coordPt y ∈ upperHalfSpace := (vecHomeo y).2

theorem exists_coordPt {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) : ∃ y, coordPt y = p :=
  ⟨vecHomeo.symm ⟨p, hp⟩, congrArg Subtype.val (vecHomeo.apply_symm_apply ⟨p, hp⟩)⟩

end QOU.HyperbolicVolume.Neumann
