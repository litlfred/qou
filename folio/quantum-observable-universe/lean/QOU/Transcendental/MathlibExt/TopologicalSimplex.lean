/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import Mathlib.AlgebraicTopology.SingularSet
import Mathlib.Topology.Instances.NNReal.Lemmas

/-!
# The topological simplex in barycentric coordinates

Mathlib's `SimplexCategory.toTop` is built on the convex space
`Convexity.StdSimplex ℝ (Fin (n + 1))`. This file gives the same cosimplicial space by
coordinates, as the points of `Fin (n + 1) → ℝ≥0` with sum one, and compares the two.

* `SimplexCategory.toTopObj`, `SimplexCategory.toTopMap`: the simplex and its structure maps;
  `toTopMap f` adds up the coordinates over the fibres of `f` (`coe_toTopMap`).
* `SimplexCategory.toTopObjOneHomeo`: the first coordinate identifies the `1`-simplex with the
  unit interval.
* `SimplexCategory.toTopHomeo`: the homeomorphism with Mathlib's simplex, natural by
  `toTopHomeo_map`.
* `TopCat.toSSetCoordEquiv`: singular simplices are the continuous maps out of `toTopObj`,
  naturally in the simplex (`toSSetCoordEquiv_map`) and in the space (`toSSetCoordEquiv_app`).
-/

set_option autoImplicit false

noncomputable section

universe u

open CategoryTheory Convexity NNReal Opposite

namespace SimplexCategory

/-- The topological simplex: non-negative coordinates with sum one. -/
def toTopObj (x : SimplexCategory) : Set (Fin (x.len + 1) → ℝ≥0) := {f | ∑ i, f i = 1}

instance (x : SimplexCategory) : CoeFun x.toTopObj fun _ => Fin (x.len + 1) → ℝ≥0 :=
  ⟨fun f => f.1⟩

@[ext]
theorem toTopObj.ext {x : SimplexCategory} (f g : x.toTopObj)
    (h : (f : Fin (x.len + 1) → ℝ≥0) = g) : f = g := Subtype.ext h

/-- The map of topological simplices of a morphism of the simplex category. -/
def toTopMap {x y : SimplexCategory} (f : x ⟶ y) (g : x.toTopObj) : y.toTopObj :=
  ⟨fun i => ∑ j ∈ Finset.univ.filter (fun k => f.toOrderHom k = i), g j, by
    have h : ∑ j, g j = 1 := g.2
    exact (Finset.sum_fiberwise _ _ _).trans h⟩

@[simp]
theorem coe_toTopMap {x y : SimplexCategory} (f : x ⟶ y) (g : x.toTopObj)
    (i : Fin (y.len + 1)) :
    toTopMap f g i = ∑ j ∈ Finset.univ.filter (fun k => f.toOrderHom k = i), g j := rfl

@[continuity, fun_prop]
theorem continuous_toTopMap {x y : SimplexCategory} (f : x ⟶ y) : Continuous (toTopMap f) :=
  Continuous.subtype_mk (continuous_pi fun _ => continuous_finsetSum _ fun j _ =>
    (continuous_apply j).comp continuous_subtype_val) _

private theorem toTopObjOne_mem (x : unitInterval) :
    (![unitInterval.toNNReal x, unitInterval.toNNReal (unitInterval.symm x)] : Fin 2 → ℝ≥0) ∈
      (mk 1).toTopObj := by
  show ∑ i : Fin 2, ![unitInterval.toNNReal x, unitInterval.toNNReal (unitInterval.symm x)] i = 1
  rw [Fin.sum_univ_two]
  exact NNReal.eq (add_sub_cancel (x : ℝ) 1)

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

@[simp] theorem coe_toTopObjOneHomeo (f : (mk 1).toTopObj) :
    (toTopObjOneHomeo f : ℝ) = (f 0 : ℝ≥0) := rfl

/-- The coordinates of a point of Mathlib's simplex. -/
def coordEquiv (x : SimplexCategory) : StdSimplex ℝ (Fin (x.len + 1)) ≃ x.toTopObj where
  toFun w := ⟨fun i => (⟨w.weights i, w.nonneg i⟩ : ℝ≥0),
    NNReal.eq ((NNReal.coe_sum _ _).trans w.total_of_fintype)⟩
  invFun f := ⟨Finsupp.equivFunOnFinite.symm fun i => (f i : ℝ), fun i => (f i).2, by
    rw [Finsupp.sum_fintype _ _ fun _ => rfl]
    have h : ∑ i, f i = 1 := f.2
    exact (NNReal.coe_sum _ _).symm.trans (congrArg NNReal.toReal h)⟩
  left_inv w := StdSimplex.weights_inj.mp (Finsupp.ext fun _ => rfl)
  right_inv f := rfl

/-- Mathlib's simplex is homeomorphic to the simplex in coordinates. -/
def coordHomeo (x : SimplexCategory) : StdSimplex ℝ (Fin (x.len + 1)) ≃ₜ x.toTopObj where
  toEquiv := coordEquiv x
  continuous_toFun := Continuous.subtype_mk (continuous_pi fun i => Continuous.subtype_mk
    ((continuous_apply i).comp (StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous) _) _
  continuous_invFun := (StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous_iff.mpr
    (continuous_pi fun i =>
      NNReal.continuous_coe.comp ((continuous_apply i).comp continuous_subtype_val))

theorem coordHomeo_map {x y : SimplexCategory} (f : x ⟶ y) (w : StdSimplex ℝ (Fin (x.len + 1))) :
    coordHomeo y (w.map f.toOrderHom) = toTopMap f (coordHomeo x w) := by
  ext i
  rw [coe_toTopMap, NNReal.coe_sum]
  change (w.weights.mapDomain f.toOrderHom) i = _
  rw [Finsupp.mapDomain, Finsupp.sum_fintype _ _ fun _ => Finsupp.single_zero _,
    Finsupp.finsetSum_apply, Finset.sum_filter]
  exact Finset.sum_congr rfl fun j _ => Finsupp.single_apply

/-- The space `toTop.obj x` is homeomorphic to the simplex in coordinates. -/
def toTopHomeo (x : SimplexCategory) : toTop.{u}.obj x ≃ₜ x.toTopObj :=
  Homeomorph.ulift.trans (coordHomeo x)

theorem toTopHomeo_map {x y : SimplexCategory} (f : x ⟶ y) (p : toTop.{u}.obj x) :
    toTopHomeo y (toTop.{u}.map f p) = toTopMap f (toTopHomeo x p) :=
  coordHomeo_map f p.down

theorem toTopMap_id (x : SimplexCategory) (p : x.toTopObj) : toTopMap (𝟙 x) p = p := by
  ext i
  rw [coe_toTopMap]
  exact congrArg NNReal.toReal
    ((Finset.sum_filter _ _).trans (Fintype.sum_ite_eq' i fun j => p j))

theorem toTopMap_comp {x y z : SimplexCategory} (f : x ⟶ y) (g : y ⟶ z) (p : x.toTopObj) :
    toTopMap (f ≫ g) p = toTopMap g (toTopMap f p) := by
  obtain ⟨p, rfl⟩ := (coordHomeo x).surjective p
  rw [← coordHomeo_map, ← coordHomeo_map, ← coordHomeo_map, ← StdSimplex.map_comp]
  rfl

end SimplexCategory

namespace TopCat

open SimplexCategory

variable {X Y : TopCat.{u}}

/-- Singular simplices are the continuous maps out of the simplex in coordinates. -/
def toSSetCoordEquiv (X : TopCat.{u}) (m : SimplexCategoryᵒᵖ) :
    (toSSet.obj X).obj m ≃ C(m.unop.toTopObj, X) :=
  (toSSetObjEquiv X m).trans ((coordHomeo m.unop).continuousMapCongr (.refl _))

theorem toSSetCoordEquiv_coord {m : SimplexCategoryᵒᵖ} (s : (toSSet.obj X).obj m)
    (w : StdSimplex ℝ (Fin (m.unop.len + 1))) :
    toSSetCoordEquiv X m s (coordHomeo m.unop w) = toSSetObjEquiv X m s w :=
  congrArg (toSSetObjEquiv X m s) ((coordHomeo m.unop).symm_apply_apply w)

theorem toSSetCoordEquiv_map {m m' : SimplexCategoryᵒᵖ} (θ : m ⟶ m')
    (s : (toSSet.obj X).obj m) (p : m'.unop.toTopObj) :
    toSSetCoordEquiv X m' ((toSSet.obj X).map θ s) p =
      toSSetCoordEquiv X m s (toTopMap θ.unop p) := by
  obtain ⟨p, rfl⟩ := (coordHomeo m'.unop).surjective p
  rw [← coordHomeo_map, toSSetCoordEquiv_coord, toSSetCoordEquiv_coord]
  rfl

theorem toSSetCoordEquiv_app (f : X ⟶ Y) {m : SimplexCategoryᵒᵖ} (s : (toSSet.obj X).obj m) :
    toSSetCoordEquiv Y m ((toSSet.map f).app m s) = f.hom.comp (toSSetCoordEquiv X m s) := rfl

end TopCat

end
