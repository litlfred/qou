import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSign
import QOU.Core.HyperbolicVolume.Det4Perm

/-!
# Signed cones: symmetry and scaling: `cone_perm`

A step of `ConeSymmetry.lean`.

Archimedean step: T3 cone_perm
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem cone_perm (X : Fin 4 → ℝ × ℂ × ℝ) (π : Equiv.Perm (Fin 4)) : cone (X ∘ π) = cone X := by
  ext p; constructor
  · rintro ⟨μ, hμ, h⟩
    refine ⟨μ ∘ π.symm, fun i => hμ _, ?_⟩
    rw [h]
    exact Fintype.sum_equiv π _ _ (fun i => by simp)
  · rintro ⟨μ, hμ, h⟩
    refine ⟨μ ∘ π, fun i => hμ _, ?_⟩
    rw [h]
    exact (Fintype.sum_equiv π _ _ (fun i => by simp)).symm

end QOU.HyperbolicVolume
