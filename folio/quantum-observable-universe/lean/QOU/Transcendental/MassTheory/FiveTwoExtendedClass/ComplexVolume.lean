import QOU.Transcendental.MassTheory.FiveTwoExtendedClass.Point
import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.Volume
import QOU.Transcendental.MassTheory.FiveTwoShapeRegulator
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoShapeCubic

/-!
# The volume of `5₂` from its extended class, and the mirror image

At the complex point with shape `y = fiveTwoShape`:

* `im_value`: **the imaginary part of the value of the extended class is `VOL_5_2`**, the hyperbolic volume
  of the complement of `5₂`.
* `im_mirror`, `re_mirror`: the mirror image has the same volume, and its real part modulo `π²` has the
  opposite sign. The real part is the Chern–Simons part.

The number `−3.0241…` for the Chern–Simons part is a computation and is not proved here. So this file does
not prove that `5₂` differs from its mirror image.

Archimedean step: T1 im_value

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §4.
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoExtendedClass

open Complex ExtendedBloch QOU.Core.ExtendedBlochRing QOU.Archimedean.FiveTwoUniversalClass
  QOU.Archimedean.PreBlochRingHom QOU.Archimedean.NahmRegulator QOU.Knot.FiveTwoVolume
  QOU.Archimedean.UniversalGluingRing
open QOU.HyperbolicVolume.Neumann (imCls)

variable {R : Type*} [CommRing R] {ε : R} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (φ : R →+* ℂ) {ℓ : ℂ}
  (hℓ : exp ℓ = φ ε)

/-- **The volume of `5₂` is the imaginary part of the value of the extended class.** -/
theorem im_value (hy : φ ε ^ 3 = fiveTwoShape) :
    imCls (ringRogers (map (point h φ hℓ) (ordered h))) = VOL_5_2 := by
  have him : (φ ε ^ 3).im ≠ 0 := by rw [hy]; exact fiveTwoShape_im_pos.ne'
  have h1 : ringRogers (map (point h φ hℓ) (extClass (flatSol h (signs R)))) =
      3 • flatRogers (tile h φ hℓ) := by
    have e : ∀ t, ringRogers (ExtPre.of t) = flatRogers t := fun t => ExtPre.lift_of _ _ _
    rw [extClass, map_sum, map_sum, Fin.sum_univ_three]
    simp only [map_of, e]
    change flatRogers (tile h φ hℓ) + flatRogers (tile h φ hℓ) + flatRogers (tile h φ hℓ) = _
    abel
  have h2 : imCls (ExtendedBloch.cls ((Real.pi : ℂ) ^ 2 / 6)) = 0 := by
    change ((Real.pi : ℂ) ^ 2 / 6).im = 0
    rw [show (Real.pi : ℂ) ^ 2 / 6 = ((Real.pi ^ 2 / 6 : ℝ) : ℂ) by push_cast; ring, ofReal_im]
  rw [value_eq h φ hℓ him, map_add, h2, add_zero, ← h1,
    imCls_ringRogers (map_mem_extBloch _ (extClass_mem _)), ← FiveTwoShapeRegulator.regulator_fiveTwoClass]
  congr 1
  rw [extClass, map_sum, map_sum, FiveTwoShapeBloch.fiveTwoClass, TriangulationBlochClass.shapeClass]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_of, forget_of]
  refine congrArg _ ((tile_z h φ hℓ).trans (hy.trans ?_))
  fin_cases i <;> rfl

/-- **The mirror image has the same volume.** -/
theorem im_mirror (hy : φ ε ^ 3 = fiveTwoShape) :
    imCls (ringRogers (mirror (map (point h φ hℓ) (ordered h)))) = VOL_5_2 := by
  rw [imCls_mirror, im_value h φ hℓ hy]

/-- **The mirror image has the opposite real part**, modulo `π²`. -/
theorem re_mirror : rePart (ringRogers (mirror (map (point h φ hℓ) (ordered h)))) =
    -rePart (ringRogers (map (point h φ hℓ) (ordered h))) := rePart_mirror _

/-- There is such a point: `ε = y² − y + 1` in `ℂ`. -/
theorem exists_point : ∃ ε : ℂ, ε ^ 3 + ε ^ 2 - 1 = 0 ∧ ε ^ 3 = fiveTwoShape ∧ ∃ ℓ, exp ℓ = ε := by
  have h1 := cube_eq fiveTwoShape_cubic
  have h2 : (fiveTwoShape ^ 2 - fiveTwoShape + 1) ^ 2 = 1 - fiveTwoShape := by
    linear_combination fiveTwoShape * fiveTwoShape_cubic
  refine ⟨fiveTwoShape ^ 2 - fiveTwoShape + 1, by linear_combination h1 + h2, h1, _, exp_log fun h0 => ?_⟩
  rw [h0] at h1
  have h3 := fiveTwoShape_im_pos
  rw [← h1] at h3
  simp at h3

end QOU.Archimedean.FiveTwoExtendedClass
