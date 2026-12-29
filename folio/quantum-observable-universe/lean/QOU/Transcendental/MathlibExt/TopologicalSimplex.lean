/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import MathlibExt.SimplexCoordinates

/-!
# The topology of the simplex in coordinates

* `SimplexCategory.continuous_toTopMap`: the structure maps are continuous.
* `SimplexCategory.toTopObjOneHomeo`: the first coordinate identifies the `1`-simplex with the
  unit interval.
* `SimplexCategory.toTopHomeo`: the homeomorphism with Mathlib's simplex.
* `TopCat.toSSetCoordEquiv`: singular simplices are the continuous maps out of `toTopObj`.

The naturality of these maps is in `MathlibExt.TopologicalSimplexMaps`.

Archimedean step: T3 `continuous_toTopMap`
-/

set_option autoImplicit false

noncomputable section

universe u

open CategoryTheory Convexity NNReal Opposite

namespace SimplexCategory

@[continuity, fun_prop]
theorem continuous_toTopMap {x y : SimplexCategory} (f : x ⟶ y) : Continuous (toTopMap f) :=
  Continuous.subtype_mk (continuous_pi fun _ => continuous_finsetSum _ fun j _ =>
    (continuous_apply j).comp continuous_subtype_val) _

/-- The first coordinate, as a homeomorphism of the `1`-simplex with the unit interval. -/
def toTopObjOneHomeo : (mk 1).toTopObj ≃ₜ unitInterval where
  toFun f := ⟨(f 0 : ℝ≥0), (f 0).2, by
    have h : f 0 + f 1 = 1 := (Fin.sum_univ_two _).symm.trans f.2
    exact_mod_cast h ▸ (le_self_add : f 0 ≤ f 0 + f 1)⟩
  invFun x := ⟨![unitInterval.toNNReal x, unitInterval.toNNReal (unitInterval.symm x)],
    toTopObjOne_mem x⟩
  left_inv f := by
    have h : f 0 + f 1 = 1 := (Fin.sum_univ_two _).symm.trans f.2
    ext i
    fin_cases i
    · rfl
    · have h' : (f 0 : ℝ) + f 1 = 1 := by exact_mod_cast h
      exact (eq_sub_of_add_eq' h').symm
  right_inv x := rfl
  continuous_toFun := Continuous.subtype_mk
    (NNReal.continuous_coe.comp
      ((continuous_apply (0 : Fin 2)).comp continuous_subtype_val)) _
  continuous_invFun := Continuous.subtype_mk (continuous_pi fun i => by
    fin_cases i
    · exact Continuous.subtype_mk continuous_subtype_val _
    · exact Continuous.subtype_mk (continuous_const.sub continuous_subtype_val) _) toTopObjOne_mem

/-- Mathlib's simplex is homeomorphic to the simplex in coordinates. -/
def coordHomeo (x : SimplexCategory) : StdSimplex ℝ (Fin (x.len + 1)) ≃ₜ x.toTopObj where
  toEquiv := coordEquiv x
  continuous_toFun := Continuous.subtype_mk (continuous_pi fun i => Continuous.subtype_mk
    ((continuous_apply i).comp (StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous) _) _
  continuous_invFun := (StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous_iff.mpr
    (continuous_pi fun i =>
      NNReal.continuous_coe.comp ((continuous_apply i).comp continuous_subtype_val))

/-- The space `toTop.obj x` is homeomorphic to the simplex in coordinates. -/
def toTopHomeo (x : SimplexCategory) : toTop.{u}.obj x ≃ₜ x.toTopObj :=
  Homeomorph.ulift.trans (coordHomeo x)

end SimplexCategory

namespace TopCat

open SimplexCategory

/-- Singular simplices are the continuous maps out of the simplex in coordinates. -/
def toSSetCoordEquiv (X : TopCat.{u}) (m : SimplexCategoryᵒᵖ) :
    (toSSet.obj X).obj m ≃ C(m.unop.toTopObj, X) :=
  (toSSetObjEquiv X m).trans ((coordHomeo m.unop).continuousMapCongr (.refl _))

end TopCat

end
