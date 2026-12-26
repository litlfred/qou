import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieMatrixEntry
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MDiffEntry
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MfderivEntryMul

/-!
# The adjoint action is conjugation of matrices

Archimedean step: T3 SU2Sphere.lieMatrix_Ad
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- **`Ad_g ξ = g ξ g⁻¹`** in matrices. -/
theorem lieMatrix_Ad (g : SU₂) (ξ : 𝔤) (i j : Fin 2) :
    (lieMatrix (Ad (𝓡 3) g ξ)).1 i j =
      ∑ q, (∑ p, g.1 i p * (lieMatrix ξ).1 p q) * (g⁻¹).1 q j := by
  haveI h1 : LieGroup (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) SU₂ := lieGroup
  have d : MDifferentiableAt (𝓡 3) (𝓡 3) (fun h : SU₂ => g * h * g⁻¹) 1 :=
    (((contMDiff_mul_right (I := 𝓡 3) (n := ((⊤ : ℕ∞) : WithTop ℕ∞)) (a := g⁻¹)).comp
      contMDiff_mul_left).mdifferentiable (mod_cast le_top)) 1
  simp only [lieMatrix_entry]
  rw [← mfderiv_entry_mul]
  exact (mfderiv_comp_apply_of_eq (g := fun h : SU₂ => h.1 i j)
    (f := fun h : SU₂ => g * h * g⁻¹) (1 : SU₂) (mdiff_entry i j 1) d (by simp) ξ).symm

end SU2Sphere
