import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieMatrixEntry
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MDiffEntry
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MfderivEntryMul

/-!
# `ζ · g⁻¹` is the product of matrices

Archimedean step: T3 SU2Sphere.lieMatrix_divRight
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- **`ζ · g⁻¹`** in matrices. -/
theorem lieMatrix_divRight (g : SU₂) (ζ : TangentSpace (𝓡 3) g) (i j : Fin 2) :
    (lieMatrix (divRight (𝓡 3) g ζ)).1 i j = ∑ q, dEntry g i q ζ * (g⁻¹).1 q j := by
  haveI h1 : LieGroup (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) SU₂ := lieGroup
  have d : MDifferentiableAt (𝓡 3) (𝓡 3) (fun h : SU₂ => h * g⁻¹) g :=
    (contMDiff_mul_right (I := 𝓡 3) (n := ((⊤ : ℕ∞) : WithTop ℕ∞)) (a := g⁻¹)).mdifferentiable
      (mod_cast le_top) g
  have e : (fun h : SU₂ => (1 * h * g⁻¹).1 i j) = fun h : SU₂ => (h * g⁻¹).1 i j :=
    funext fun h => by rw [one_mul]
  have h2 := mfderiv_entry_mul 1 g⁻¹ g ζ i j
  rw [e] at h2
  rw [lieMatrix_entry]
  refine (mfderiv_comp_apply_of_eq (g := fun h : SU₂ => h.1 i j)
    (f := fun h : SU₂ => h * g⁻¹) g (mdiff_entry i j 1) d (mul_inv_cancel g) ζ).symm.trans
      (h2.trans ?_)
  have h3 : ∀ a : Fin 2 → ℂ, ∑ p, (1 : SU₂).1 i p * a p = a i := fun a => by
    have : ∀ p, (1 : SU₂).1 i p = if i = p then 1 else 0 := fun p => rfl
    simp [this]
  simp only [h3]

end SU2Sphere
