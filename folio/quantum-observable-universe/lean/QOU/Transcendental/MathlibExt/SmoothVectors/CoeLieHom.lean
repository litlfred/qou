import QOU.Transcendental.MathlibExt.SmoothVectors.FderivOrbitSmul

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 14 of 16: `coe_lieHom`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.coe_lieHom`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

attribute [local instance 100] LieRing.ofAssociativeRing

variable (π) in
/-- **The representation of the Lie algebra on the smooth vectors.** -/
noncomputable def lieHom : A →ₗ⁅ℝ⁆ Module.End ℝ (smoothVectors π) where
  toFun x :=
    { toFun := fun v => ⟨fderiv ℝ (orbit π v.1) 1 x, fderiv_mem v.2 x⟩
      map_add' := fun v w => Subtype.ext
        (DFunLike.congr_fun (fderiv_orbit_add v.2 w.2) x)
      map_smul' := fun c v => Subtype.ext (DFunLike.congr_fun (fderiv_orbit_smul v.2 c) x) }
  map_add' x y := LinearMap.ext fun v => Subtype.ext (map_add (fderiv ℝ (orbit π v.1) 1) x y)
  map_smul' c x := LinearMap.ext fun v => Subtype.ext (map_smul (fderiv ℝ (orbit π v.1) 1) c x)
  map_lie' {x y} := LinearMap.ext fun v => Subtype.ext (fderiv_commutator v.2 x y)

theorem coe_lieHom (x : A) (v : smoothVectors π) :
    (lieHom π x v : H) = fderiv ℝ (orbit π v.1) 1 x := rfl

end MathlibExt.SmoothVectors
