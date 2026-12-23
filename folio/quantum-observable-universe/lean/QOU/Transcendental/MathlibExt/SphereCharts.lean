import Mathlib.Geometry.Manifold.Instances.Sphere
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Stereographic pieces of the sphere

For a unit vector `v` of a real inner product space, stereographic projection from `v`
(Mathlib's `stereographic`) identifies the sphere minus `v` with the hyperplane `(ℝ ∙ v)ᗮ`
(`complHomeo`), so it is contractible, and the sphere minus `±v` with the punctured hyperplane
(`puncturedHomeo`), since `-v` goes to `0`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SphereCharts

open Metric Set

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (v : sphere (0 : E) 1)

/-- Stereographic projection from `v`. -/
abbrev st : OpenPartialHomeomorph (sphere (0 : E) 1) (ℝ ∙ (v : E))ᗮ :=
  stereographic (norm_eq_of_mem_sphere v)

theorem st_source : (st v).source = {v}ᶜ := by
  rw [stereographic_source]

/-- **The sphere minus a point is homeomorphic to a hyperplane.** -/
def complHomeo : ({v}ᶜ : Set (sphere (0 : E) 1)) ≃ₜ (ℝ ∙ (v : E))ᗮ :=
  (Homeomorph.setCongr (st_source v).symm).trans ((st v).toHomeomorphSourceTarget.trans
    ((Homeomorph.setCongr (stereographic_target _)).trans (Homeomorph.Set.univ _)))

instance : ContractibleSpace ({v}ᶜ : Set (sphere (0 : E) 1)) := (complHomeo v).contractibleSpace

theorem neg_ne (v : sphere (0 : E) 1) : -v ≠ v := by
  intro h
  have h' : (-(v : E)) = v := congrArg Subtype.val h
  have h2 : (2 : ℝ) • (v : E) = 0 := by
    rw [two_smul]
    nth_rewrite 1 [← h']
    exact neg_add_cancel _
  exact ne_zero_of_mem_unit_sphere v ((smul_eq_zero.1 h2).resolve_left two_ne_zero)

theorem neg_mem_source : -v ∈ (st v).source := by rw [st_source]; exact neg_ne v

theorem st_ne_zero {x : sphere (0 : E) 1} (h1 : x ≠ v) (h2 : x ≠ -v) : st v x ≠ 0 := by
  intro h
  refine h2 ((st v).injOn (by rw [st_source]; exact h1) (neg_mem_source v) ?_)
  rw [h, stereographic_apply_neg]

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
