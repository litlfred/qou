/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Core.KenyonDiracLaplacian
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Tactic

/-!
# Corner balance for every combinatorial map

`QOU.Core.KenyonDiracLaplacian` proves Kenyon's Lemma 6.1 (Invent. Math. 150 (2002),
`kenyon2002`) for a `PlaneGraph` under the named hypothesis `CornerBalanced`: around every
corner `(v, f)` the signed count of the edges meeting both `v` and `f` is zero. This file
derives that hypothesis from a rotation system, so it is a property of every graph drawn
on an oriented surface and not an extra assumption.

A **rotation system** on edges `E` has darts `E × Bool`: `(e, true)` leaves the tail of `e`
and `(e, false)` leaves its head, and `flip` swaps the two darts of an edge. Each dart has a
vertex `vert` (where it leaves from) and a left face `lf`. The rotation `σ`, a permutation of
the darts, turns each dart counter-clockwise to the next dart at the same vertex, and the face
between a dart and its successor is the left face of the successor and the right face of the
dart. In formulas:

* `vert (σ x) = vert x` (the rotation stays at a vertex);
* `lf (σ x) = lf (flip x)` (the corner between `x` and `σ x` is the face to the left of `σ x`
  and to the right of `x`, and the right face of `x` is the left face of its reverse).

`cornerBalanced` proves corner balance for the `PlaneGraph` of every rotation system: each
corner's signed count is a sum over the darts at `v` of `[lf x = f] − [lf (σ x) = f]`, and
this vanishes because `σ` permutes the darts at `v`. Loops and multiple edges are allowed,
and the surface need not be a sphere. `kenyon_rotation` is then Lemma 6.1 with no hypothesis
on the graph.

Ring-first: no `Real`, no `Matrix`. Bean `qou-lz3i`, the follow-on to the planar corner
hypothesis.
-/

namespace QOU.Core.KenyonRotationSystem

open Finset QOU.Core.KenyonDiracLaplacian

/-- Reverse a dart: the other end of the same edge. -/
def flip {E : Type*} (x : E × Bool) : E × Bool := (x.1, !x.2)

/-- A rotation system: darts `E × Bool`, the vertex each dart leaves from, the face on its
left, and the counter-clockwise rotation `σ` around each vertex. -/
structure RotationSystem (V E F : Type*) where
  vert : E × Bool → V
  lf : E × Bool → F
  σ : Equiv.Perm (E × Bool)
  vert_σ : ∀ x, vert (σ x) = vert x
  lf_σ : ∀ x, lf (σ x) = lf (flip x)

variable {V E F : Type*}

/-- The plane graph of a rotation system: edge `e` runs from the vertex of `(e, true)` to the
vertex of `(e, false)`, with the left face of `(e, true)` on its left and the left face of
`(e, false)` on its right. -/
def RotationSystem.toPlaneGraph (M : RotationSystem V E F) : PlaneGraph V E F where
  src e := M.vert (e, true)
  tgt e := M.vert (e, false)
  left e := M.lf (e, true)
  right e := M.lf (e, false)

/-- **Corner balance holds for every rotation system.** -/
theorem RotationSystem.cornerBalanced [Fintype E] [DecidableEq V] [DecidableEq F]
    (M : RotationSystem V E F) : M.toPlaneGraph.CornerBalanced := by
  intro v f
  -- the contribution of one dart: `[vert x = v] · ([lf x = f] − [lf (flip x) = f])`
  set g : E × Bool → ℤ := fun x =>
    (if M.vert x = v then 1 else 0) *
      ((if M.lf x = f then 1 else 0) - (if M.lf (flip x) = f then 1 else 0)) with hg
  have hedge : ∀ e : E, M.toPlaneGraph.sgnV v e * M.toPlaneGraph.sgnF f e =
      g (e, true) + g (e, false) := by
    intro e
    simp only [PlaneGraph.sgnV, PlaneGraph.sgnF, RotationSystem.toPlaneGraph, hg, flip,
      Bool.not_true, Bool.not_false]
    by_cases h1 : M.vert (e, true) = v <;> by_cases h2 : M.vert (e, false) = v <;>
      by_cases h3 : M.lf (e, true) = f <;> by_cases h4 : M.lf (e, false) = f <;>
      simp [h1, h2, h3, h4]
  -- sum over edges = sum over darts
  have hdarts : ∑ e : E, M.toPlaneGraph.sgnV v e * M.toPlaneGraph.sgnF f e = ∑ x, g x := by
    rw [Fintype.sum_prod_type]
    refine sum_congr rfl fun e _ => ?_
    rw [hedge, Fintype.sum_bool]
  -- split `g` and move the second half along the rotation
  have hsplit : ∑ x, g x =
      ∑ x : E × Bool, (if M.vert x = v then (1 : ℤ) else 0) * (if M.lf x = f then 1 else 0) -
      ∑ x : E × Bool, (if M.vert (M.σ x) = v then (1 : ℤ) else 0) *
        (if M.lf (M.σ x) = f then 1 else 0) := by
    rw [← sum_sub_distrib]
    refine sum_congr rfl fun x _ => ?_
    simp only [hg, M.vert_σ, M.lf_σ]
    ring
  rw [hdarts, hsplit, Equiv.sum_comp M.σ
    (fun x => (if M.vert x = v then (1 : ℤ) else 0) * (if M.lf x = f then 1 else 0)), sub_self]

variable {R : Type*} [CommRing R] [StarRing R]

/-- **Kenyon's Lemma 6.1 for every rotation system.** With isoradial entries `u = α s`,
`t = ι α s'` (`α`, `ι` unitary, `s, s'` self-adjoint, `s s' = 1`), `D̄* D̄` is the Laplacian
with conductances `s²` on vertices, the dual Laplacian with conductances `s'²` on faces, and
zero between them, for the graph of any rotation system. -/
theorem kenyon_rotation [Fintype E] [DecidableEq V] [DecidableEq F]
    (M : RotationSystem V E F) (α s s' : E → R) (ι : R)
    (hα : ∀ e, star (α e) * α e = 1) (hι : star ι * ι = 1)
    (hs : ∀ e, star (s e) = s e) (hs' : ∀ e, star (s' e) = s' e)
    (hss' : ∀ e, s e * s' e = 1) :
    (∀ v v', M.toPlaneGraph.diracSq (fun e => α e * s e) (fun e => ι * α e * s' e)
        (Sum.inl v) (Sum.inl v') = M.toPlaneGraph.lap (fun e => s e ^ 2) v v') ∧
    (∀ f f', M.toPlaneGraph.diracSq (fun e => α e * s e) (fun e => ι * α e * s' e)
        (Sum.inr f) (Sum.inr f') = M.toPlaneGraph.dual.lap (fun e => s' e ^ 2) f f') ∧
    (∀ v f, M.toPlaneGraph.diracSq (fun e => α e * s e) (fun e => ι * α e * s' e)
        (Sum.inl v) (Sum.inr f) = 0) ∧
    (∀ f v, M.toPlaneGraph.diracSq (fun e => α e * s e) (fun e => ι * α e * s' e)
        (Sum.inr f) (Sum.inl v) = 0) :=
  kenyon_lemma_6_1 M.toPlaneGraph α s s' ι hα hι hs hs' hss' M.cornerBalanced

/-! ### The triangle on the sphere as a rotation system -/

/-- The triangle of `QOU.Core.KenyonDiracLaplacian.triangle` as a rotation system: edge `i`
runs `i → i + 1`; at vertex `j` the darts are `(j, true)` (out along edge `j`) and
`(j − 1, false)` (back along edge `j − 1`), and the rotation swaps them. The inner face is
`0` and the outer face `1`. -/
def triangleRot : RotationSystem (Fin 3) (Fin 3) (Fin 2) where
  vert x := if x.2 then x.1 else x.1 + 1
  lf x := if x.2 then 0 else 1
  σ := ⟨fun x => if x.2 then (x.1 - 1, false) else (x.1 + 1, true),
        fun x => if x.2 then (x.1 - 1, false) else (x.1 + 1, true),
        by intro x; rcases x with ⟨i, _ | _⟩ <;> simp,
        by intro x; rcases x with ⟨i, _ | _⟩ <;> simp⟩
  vert_σ x := by rcases x with ⟨i, _ | _⟩ <;> simp
  lf_σ x := by rcases x with ⟨i, _ | _⟩ <;> simp [flip]

/-- The rotation system gives back the triangle. -/
theorem triangleRot_toPlaneGraph : triangleRot.toPlaneGraph = triangle := by
  simp only [RotationSystem.toPlaneGraph, triangleRot, triangle, if_true, Bool.false_eq_true,
    if_false]

end QOU.Core.KenyonRotationSystem
