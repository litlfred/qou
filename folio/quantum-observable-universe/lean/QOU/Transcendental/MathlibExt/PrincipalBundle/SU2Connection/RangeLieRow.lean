import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieRowEq
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MDiffHomeoSymm
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.HomeoOneRow

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The image of the derivative of the first row

Archimedean step: T3 SU2Sphere.range_lieRow
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem range_lieRow (z : ℂ²) : (∃ ξ, lieRow ξ = z) ↔ (z 0).re = 0 := by
  have h1 : (∃ ξ, lieRow ξ = z) ↔ ∃ ζ, mfderiv (𝓡 3) 𝓘(ℝ, ℂ²)
      ((↑) : sphere (0 : ℂ²) 1 → ℂ²) (homeo 1) ζ = z := by
    constructor
    · rintro ⟨ξ, rfl⟩; exact ⟨_, (lieRow_eq ξ).symm⟩
    · rintro ⟨ζ, rfl⟩
      refine ⟨mfderiv (𝓡 3) (𝓡 3) homeo.symm (homeo 1) ζ, ?_⟩
      rw [lieRow_eq]
      refine congrArg _ ?_
      refine (mfderiv_comp_apply_of_eq (g := homeo) (f := homeo.symm) (homeo 1) (mdiff_homeo 1)
        (mdiff_homeo_symm _) (homeo.symm_apply_apply 1) ζ).symm.trans ?_
      rw [homeo.self_comp_symm, mfderiv_id]; rfl
  have h2 := range_mfderiv_coe_sphere (n := 3) (homeo 1)
  have h3 : (∃ ζ, mfderiv (𝓡 3) 𝓘(ℝ, ℂ²) ((↑) : sphere (0 : ℂ²) 1 → ℂ²) (homeo 1) ζ = z) ↔
      z ∈ (Submodule.span ℝ {(homeo 1 : ℂ²)})ᗮ := by rw [← h2]; exact Iff.rfl
  rw [h1, h3, Submodule.mem_orthogonal_singleton_iff_inner_right, PiLp.inner_apply,
    Fin.sum_univ_two, homeo_one_row.1, homeo_one_row.2]
  simp [Complex.inner]

end SU2Sphere
