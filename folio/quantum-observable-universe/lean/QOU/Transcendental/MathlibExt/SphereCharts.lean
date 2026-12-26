import MathlibExt.StereographicCaps

/-!
# The sphere minus two antipodes

Stereographic projection from `v` identifies the sphere minus `±v` with the punctured hyperplane
`(ℝ ∙ v)ᗮ ∖ {0}` (`puncturedHomeo`); continuity of the projection and its inverse is the one
topological input.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SphereCharts

open Metric Set

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (v : sphere (0 : E) 1)

/-- **The sphere minus two antipodal points is homeomorphic to a punctured hyperplane.** -/
def puncturedHomeo :
    (({v}ᶜ ∩ {-v}ᶜ : Set (sphere (0 : E) 1))) ≃ₜ ({0}ᶜ : Set (ℝ ∙ (v : E))ᗮ) where
  toFun x := ⟨st v x, st_ne_zero v x.2.1 x.2.2⟩
  invFun y := ⟨(st v).symm y, by
      have hs : (st v).symm y ∈ (st v).source := (st v).map_target (by
        rw [stereographic_target]; trivial)
      refine ⟨by rw [st_source] at hs; exact hs, fun h => y.2 ?_⟩
      have := (st v).right_inv (x := y) (by rw [stereographic_target]; trivial)
      rw [← this, show (st v).symm y = -v from h, stereographic_apply_neg]
      exact mem_singleton _⟩
  left_inv x := Subtype.ext ((st v).left_inv (by rw [st_source]; exact x.2.1))
  right_inv y := Subtype.ext ((st v).right_inv (by rw [stereographic_target]; trivial))
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    refine (st v).continuousOn.comp_continuous continuous_subtype_val fun x => ?_
    rw [st_source]; exact x.2.1
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    refine (st v).continuousOn_symm.comp_continuous continuous_subtype_val fun y => ?_
    rw [stereographic_target]; trivial

end MathlibExt.SphereCharts
