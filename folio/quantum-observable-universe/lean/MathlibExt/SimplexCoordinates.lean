/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import Mathlib.AlgebraicTopology.SingularSet
import Mathlib.Topology.Instances.NNReal.Lemmas

/-!
# The coordinates of the standard simplex

Mathlib's `SimplexCategory.toTop` is built on the convex space
`Convexity.StdSimplex ℝ (Fin (n + 1))`. This file gives the same cosimplicial set by
coordinates, as the points of `Fin (n + 1) → ℝ≥0` with sum one.

* `SimplexCategory.toTopObj`, `SimplexCategory.toTopMap`: the simplex and its structure maps;
  `toTopMap f` adds up the coordinates over the fibres of `f` (`coe_toTopMap`).
* `SimplexCategory.coordEquiv`: the bijection with Mathlib's simplex, natural by `coordEquiv_map`.

The topology is in `QOU.Transcendental.MathlibExt.TopologicalSimplex`.
-/

set_option autoImplicit false

noncomputable section

universe u

open CategoryTheory Convexity NNReal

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

theorem toTopObjOne_mem (x : unitInterval) :
    (![unitInterval.toNNReal x, unitInterval.toNNReal (unitInterval.symm x)] : Fin 2 → ℝ≥0) ∈
      (mk 1).toTopObj := by
  show ∑ i : Fin 2, ![unitInterval.toNNReal x, unitInterval.toNNReal (unitInterval.symm x)] i = 1
  rw [Fin.sum_univ_two]
  exact NNReal.eq (add_sub_cancel (x : ℝ) 1)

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

theorem coordEquiv_map {x y : SimplexCategory} (f : x ⟶ y) (w : StdSimplex ℝ (Fin (x.len + 1))) :
    coordEquiv y (w.map f.toOrderHom) = toTopMap f (coordEquiv x w) := by
  ext i
  rw [coe_toTopMap, NNReal.coe_sum]
  change (w.weights.mapDomain f.toOrderHom) i = _
  rw [Finsupp.mapDomain, Finsupp.sum_fintype _ _ fun _ => Finsupp.single_zero _,
    Finsupp.finsetSum_apply, Finset.sum_filter]
  exact Finset.sum_congr rfl fun j _ => Finsupp.single_apply

theorem toTopMap_id (x : SimplexCategory) (p : x.toTopObj) : toTopMap (𝟙 x) p = p := by
  ext i
  rw [coe_toTopMap]
  exact congrArg NNReal.toReal
    ((Finset.sum_filter _ _).trans (Fintype.sum_ite_eq' i fun j => p j))

theorem toTopMap_comp {x y z : SimplexCategory} (f : x ⟶ y) (g : y ⟶ z) (p : x.toTopObj) :
    toTopMap (f ≫ g) p = toTopMap g (toTopMap f p) := by
  obtain ⟨p, rfl⟩ := (coordEquiv x).surjective p
  rw [← coordEquiv_map, ← coordEquiv_map, ← coordEquiv_map, ← StdSimplex.map_comp]
  rfl

end SimplexCategory

end
