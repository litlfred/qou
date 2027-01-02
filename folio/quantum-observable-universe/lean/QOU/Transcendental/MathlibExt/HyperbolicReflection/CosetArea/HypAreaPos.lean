import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.HypAreaSmul
import QOU.Transcendental.MathlibExt.HyperbolicReflection.CosetArea.ExistsMatrix

/-!
# The area of a fundamental domain of a subgroup of a reflection group

Archimedean step: T3 `hypArea_pos`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory CoxeterChamber

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

/-- A set that contains a non-empty open set has positive area. -/
theorem hypArea_pos {S U : Set ℍ} (hU : IsOpen U) (hne : U.Nonempty) (hUS : U ⊆ S) :
    0 < hypArea S := by
  have h1 : IsOpen (((↑) : ℍ → ℂ) '' U) := isOpenEmbedding_coe.isOpenMap U hU
  refine lt_of_lt_of_le ?_ (lintegral_mono_set (Set.image_mono hUS))
  have hm : Measurable fun z : ℂ => ENNReal.ofReal ((z.im ^ 2)⁻¹) :=
    ENNReal.measurable_ofReal.comp (Complex.measurable_im.pow_const 2).inv
  rw [setLIntegral_pos_iff hm]
  refine lt_of_lt_of_le (h1.measure_pos volume (hne.image _)) (measure_mono ?_)
  rintro _ ⟨z, hz, rfl⟩
  refine ⟨?_, z, hz, rfl⟩
  have := z.im_pos
  rw [Function.mem_support, Ne, ENNReal.ofReal_eq_zero, not_le, coe_im]
  positivity

end MathlibExt.UpperHalfPlaneWall
