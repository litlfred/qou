import QOU.Transcendental.HyperbolicVolume.Straightening.CombPushB

set_option autoImplicit false

/-!
# Straightening of singular simplices: `str_comp_pushB`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `str_comp_pushB`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]
variable [DecidableEq ι]

/-- **(2) Naturality**: `str (σ ∘ θ) = str σ ∘ θ` for every simplicial operator `θ`. -/
theorem str_comp_pushB {κ : Type*} [Fintype κ] [DecidableEq κ] (θ : ι → κ) (σ : C(Bary κ, H3)) :
    str (σ.comp ⟨pushB θ, continuous_pushB θ⟩) = (str σ).comp ⟨pushB θ, continuous_pushB θ⟩ := by
  ext1 f
  have hv : verts (σ.comp ⟨pushB θ, continuous_pushB θ⟩) = verts σ ∘ θ := by
    funext i; simp [verts, pushB_vertex]
  rw [ContinuousMap.comp_apply, str_apply, str_apply]
  refine straight_congr (w := verts σ) (g := pushB θ f) ?_
  rw [hv, comb_pushB]

end Straight
end QOU.HyperbolicVolume
