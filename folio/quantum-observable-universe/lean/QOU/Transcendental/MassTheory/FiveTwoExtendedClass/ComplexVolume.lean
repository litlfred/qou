import QOU.Transcendental.MassTheory.FiveTwoExtendedClass.Value
import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.Volume
import QOU.Transcendental.MassTheory.FiveTwoShapeRegulator

/-!
# The volume of `5₂` from its extended class

At a complex point with shape `y = fiveTwoShape`, **the imaginary part of the value of the extended class is
`VOL_5_2`**, the hyperbolic volume of the complement of `5₂`.

Archimedean step: T1 im_value

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §4.
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoExtendedClass

open Complex ExtendedBloch QOU.Core.ExtendedBlochRing QOU.Archimedean.FiveTwoUniversalClass
  QOU.Archimedean.PreBlochRingHom QOU.Archimedean.NahmRegulator QOU.Knot.FiveTwoVolume
  QOU.Archimedean.UniversalGluingRing
open QOU.HyperbolicVolume.Neumann (imCls)

variable {R : Type*} [CommRing R] {ε : R} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (φ : R →+* ℂ)

/-- **The volume of `5₂` is the imaginary part of the value of the extended class.** -/
theorem im_value {ℓ : ℂ} (hℓ : exp ℓ = φ ε) (hy : φ ε ^ 3 = fiveTwoShape) :
    imCls (ringRogers (map (complexPoint h φ hℓ) (ordered h))) = VOL_5_2 := by
  have him : (φ ε ^ 3).im ≠ 0 := by rw [hy]; exact fiveTwoShape_im_pos.ne'
  have m : map (complexPoint h φ hℓ) (extClass (flatSol h (signs R))) =
      3 • ExtPre.of (complexTile h φ hℓ) := map_extClass h _ φ _
  have tz : (complexTile h φ hℓ).z = φ ε ^ 3 := tile_z h _ φ _
  have h1 : ringRogers (map (complexPoint h φ hℓ) (extClass (flatSol h (signs R)))) =
      3 • flatRogers (complexTile h φ hℓ) := by
    rw [m, map_nsmul]
    exact congrArg _ (ExtPre.lift_of _ _ _)
  have h2 : imCls (ExtendedBloch.cls ((Real.pi : ℂ) ^ 2 / 6)) = 0 := by
    change ((Real.pi : ℂ) ^ 2 / 6).im = 0
    rw [show (Real.pi : ℂ) ^ 2 / 6 = ((Real.pi ^ 2 / 6 : ℝ) : ℂ) by push_cast; ring, ofReal_im]
  rw [value_eq h φ hℓ him, map_add, h2, add_zero, ← h1,
    imCls_ringRogers (map_mem_extBloch _ (extClass_mem _)),
    ← FiveTwoShapeRegulator.regulator_fiveTwoClass,
    m, map_nsmul, forget_of, tz, hy, FiveTwoShapeBloch.fiveTwoClass,
    TriangulationBlochClass.shapeClass, Fin.sum_univ_three]
  congr 1
  change 3 • _ = TriangulationBlochClass.cls fiveTwoShape + TriangulationBlochClass.cls fiveTwoShape +
    TriangulationBlochClass.cls fiveTwoShape
  abel

end QOU.Archimedean.FiveTwoExtendedClass
