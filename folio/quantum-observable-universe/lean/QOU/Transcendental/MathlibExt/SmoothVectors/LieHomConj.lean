import QOU.Transcendental.MathlibExt.SmoothVectors.CoeLieHom

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 15 of 16: `lieHom_conj`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.lieHom_conj`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

/-- The group acts on the Lie algebra by conjugation. -/
theorem lieHom_conj (g : Aˣ) (x : A) (v : smoothVectors π) :
    (lieHom π (g * x * ↑g⁻¹) ⟨π g v, apply_mem v.2 g⟩ : H) = π g (lieHom π x v) := by
  rw [coe_lieHom, coe_lieHom]
  have h₁ : HasFDerivAt (fun y : A => orbit π v.1 (y * g))
      ((fderiv ℝ (orbit π v.1) g).comp ((ContinuousLinearMap.mul ℝ A).flip g)) 1 := by
    have h := hasFDerivAt_orbit v.2 g
    rw [← one_mul (g : A)] at h
    have h' := h.comp (1 : A) ((ContinuousLinearMap.mul ℝ A).flip (g : A)).hasFDerivAt
    rwa [one_mul] at h'
  have h₂ : orbit π (π g v.1) =ᶠ[𝓝 1] fun y => orbit π v.1 (y * g) := by
    filter_upwards [(isOpen_isUnit A).mem_nhds isUnit_one] with y ⟨k, hk⟩
    rw [← hk, ← Units.val_mul, orbit_coe, orbit_coe, map_mul]
    rfl
  rw [(h₁.congr_of_eventuallyEq h₂).fderiv, ← fderiv_orbit_mul v.2 g x]
  simp [mul_assoc]

end MathlibExt.SmoothVectors
