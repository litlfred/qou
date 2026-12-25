import Mathlib.Geometry.Manifold.Instances.Sphere
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Stereographic caps of the sphere

For a unit vector `v` of a real inner product space, stereographic projection from `v`
(Mathlib's `stereographic`) identifies the sphere minus `v` with the hyperplane `(ℝ ∙ v)ᗮ`
(`complHomeo`), so the cap is contractible; `-v` goes to `0` (`st_ne_zero`).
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
  exact ne_zero_of_mem_unit_sphere v ((eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_left two_ne_zero)

theorem neg_mem_source : -v ∈ (st v).source := by rw [st_source]; exact neg_ne v

theorem st_ne_zero {x : sphere (0 : E) 1} (h1 : x ≠ v) (h2 : x ≠ -v) : st v x ≠ 0 := by
  intro h
  refine h2 ((st v).injOn (by rw [st_source]; exact h1) (neg_mem_source v) ?_)
  rw [h, stereographic_apply_neg]

end MathlibExt.SphereCharts
