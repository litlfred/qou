import QOU.BraidsAndKnots.NeumannFrames.CoordPt

/-!
# The two models of `SL(2, ℂ)`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

/-- **The group in the other model** of `SL(2, ℂ)`. -/
theorem exists_hom_toSL2C (Γ : Subgroup SL2C) : ∃ ψ : Γ →* SL2, ∀ γ, toSL2C (ψ γ) = γ := by
  have hinj : Function.Injective toSL2C := fun g g' e => by
    have e' := fun i j => congrFun (congrFun (congrArg Subtype.val e) i) j
    exact Subtype.ext (Mat2.ext (e' 0 0) (e' 0 1) (e' 1 0) (e' 1 1))
  choose r hr using exists_toSL2C
  exact ⟨MonoidHom.mk' (fun γ => r γ) fun γ γ' => hinj (by rw [toSL2C_mul, hr, hr, hr]; rfl), fun γ => hr γ⟩

end QOU.HyperbolicVolume.Neumann
