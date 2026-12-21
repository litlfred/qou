import QOU.BringsSurface.IcosahedralBranchedCoversG2
import QOU.Core.Cech.BringTriSurface

/-!
# The `A₅`-action on Bring's 24-vertex triangulation, with signature `(0; 2, 5, 5)`

`CentralExtension.Cech.Bring.bring` is Bring's surface as a triangulation: 24 vertices, 90 edges
and 60 oriented triangles (the table `QOU.Brings.LiftedTriangulation.triangles`). This file gives
an action of `A₅ = IcoGroup` on its vertices and checks by kernel computation that it permutes
the oriented triangles, with the stabilisers of signature `(0; 2, 5, 5)`.

## The action

`A₅` acts on the 12 vertices of the icosahedron through its 5-cycles. The rotation by `2π/5`
about vertex `v` is a 5-cycle `rot v`, and the 12 cycles `rot 0, …, rot 11` form one conjugacy
class of `A₅`. An element `g` sends `v` to the vertex whose cycle is `g · rot v · g⁻¹`
(`icoAct`). Vertex `v` of the triangulation lies over icosahedron vertex `v % 12`, on the
ramified sheet if `v < 12` and on the unramified one if `v ≥ 12`; `g` moves the base vertex and
keeps the sheet (`act`). The cycles in `rot` come from
`computations/probes/icosahedral_volume/bring_lifted_tiling.py`, which builds the triangle table
from the same action.

## Results, all checked by the kernel (`decide +kernel`) or derived from such checks

* `actPerm : IcoGroup →* Perm (Fin 24)`: the action is a group homomorphism.
* `act_preserves_faces`: every `g` sends each oriented triangle to an oriented triangle, with
  its vertices in the same cyclic order.
* `face_free`, `face_free_setwise`: only the identity fixes a triangle, even as a vertex set. The
  60 triangles form one free orbit (`face_orbit`).
* `vertex_stab_card`: every vertex stabiliser has 5 elements; `vertex_orbit_ramified` and
  `vertex_orbit_unramified`: the vertices form two orbits of 12.
* `edge_stab_card`: an edge between two ramified vertices has a stabiliser of order 2, and its
  non-identity element swaps the two ends (`edge_flip`); every other edge has a trivial
  stabiliser. `edge_orbit_rr` and `edge_orbit_ru`: the edges form one orbit of 30 and one of 60.
* `riemann_hurwitz_255`: these orbit data give the Riemann–Hurwitz count
  `2 − 2·4 = 60 · (2 − 1/2 − 4/5 − 4/5)`, scaled by 10.

So the quotient is a sphere with three cone points: one of order 2 (the midpoints of the 30
flipped edges) and two of order 5 (the two vertex orbits). This is the `A₅`-action of signature
`(0; 2, 5, 5)`.

## What is not proved here

A compact genus-4 surface with an `A₅`-action of signature `(0; 2, 5, 5)` is Bring's curve:
Riemann existence makes the surface determined by its generating vector, and the generating
vectors of type `(2, 5, 5)` in `A₅` form one class under `Aut(A₅) = S₅` (checked numerically by
the probe above). That identification is the cited premise
`CentralExtension.Cech.TriSurface.BringCurveRealisesTriangulation`.

No `sorry`, no axiom, no empirical input.

-- Ref: [leitner2026] brings-surface, Bring's surface as an A₅-equivariant cover (bean qou-mlo7)
-/

set_option autoImplicit false

-- The kernel checks below are large; run them one at a time so their memory does not add up.
set_option Elab.async false

namespace QOU.Brings.A5Action

open Equiv QOU.BringsSurface.IcosahedralBranchedCoversG2

/-! ## 1. `A₅` on the icosahedron's vertices -/

/-- `rot v` is the 5-cycle of the rotation by `2π/5` about icosahedron vertex `v`, written as the
list of images of `0, …, 4`. -/
def rot : Fin 12 → Fin 5 → Fin 5 :=
  ![![1, 2, 3, 4, 0], ![2, 4, 1, 0, 3], ![3, 0, 4, 2, 1], ![3, 2, 4, 1, 0],
    ![2, 4, 3, 1, 0], ![2, 0, 4, 1, 3], ![4, 3, 1, 0, 2], ![4, 3, 0, 2, 1],
    ![1, 3, 0, 4, 2], ![4, 0, 1, 2, 3], ![3, 2, 0, 4, 1], ![1, 4, 3, 0, 2]]

/-- The vertex whose 5-cycle is `c` (vertex `0` if there is none). -/
def vertexOf (c : Fin 5 → Fin 5) : Fin 12 :=
  ((List.finRange 12).find? fun v => decide (∀ i, c i = rot v i)).getD 0

/-- `g` sends vertex `v` to the vertex whose cycle is `g · rot v · g⁻¹`. -/
def icoAct (g : IcoGroup) (v : Fin 12) : Fin 12 :=
  vertexOf fun i => g.1 (rot v (g.1.symm i))

/-- The 12 cycles are closed under conjugation by `A₅`: `rot (g • v) = g · rot v · g⁻¹`. -/
theorem rot_icoAct :
    ∀ g : IcoGroup, ∀ v i, rot (icoAct g v) i = g.1 (rot v (g.1.symm i)) := by
  decide +kernel

theorem icoAct_one (v : Fin 12) : icoAct 1 v = v := by
  revert v; decide +kernel

theorem icoAct_mul (g h : IcoGroup) (v : Fin 12) :
    icoAct (g * h) v = icoAct g (icoAct h v) := by
  show vertexOf _ = vertexOf fun i => g.1 (rot (icoAct h v) (g.1.symm i))
  simp only [rot_icoAct]
  rfl

/-! ## 2. `A₅` on the 24 vertices -/

/-- `g` moves the base vertex `v % 12` and keeps the sheet `v / 12`. -/
def act (g : IcoGroup) (v : Fin 24) : Fin 24 :=
  ⟨(icoAct g ⟨v.1 % 12, Nat.mod_lt _ (by norm_num)⟩).1 + 12 * (v.1 / 12), by
    have h1 := (icoAct g ⟨v.1 % 12, Nat.mod_lt _ (by norm_num)⟩).isLt
    have h2 := v.isLt
    omega⟩

theorem act_mod (g : IcoGroup) (v : Fin 24) :
    (act g v).1 % 12 = (icoAct g ⟨v.1 % 12, Nat.mod_lt _ (by norm_num)⟩).1 := by
  have h1 := (icoAct g ⟨v.1 % 12, Nat.mod_lt _ (by norm_num)⟩).isLt
  simp only [act]
  omega

theorem act_div (g : IcoGroup) (v : Fin 24) : (act g v).1 / 12 = v.1 / 12 := by
  have h1 := (icoAct g ⟨v.1 % 12, Nat.mod_lt _ (by norm_num)⟩).isLt
  simp only [act]
  omega

theorem act_one (v : Fin 24) : act 1 v = v := by
  apply Fin.ext
  simp only [act, icoAct_one]
  omega

theorem act_mul (g h : IcoGroup) (v : Fin 24) : act (g * h) v = act g (act h v) := by
  have hv : (⟨(act h v).1 % 12, Nat.mod_lt _ (by norm_num)⟩ : Fin 12) =
      icoAct h ⟨v.1 % 12, Nat.mod_lt _ (by norm_num)⟩ := Fin.ext (act_mod h v)
  apply Fin.ext
  show (icoAct (g * h) _).1 + 12 * (v.1 / 12) =
    (icoAct g ⟨(act h v).1 % 12, _⟩).1 + 12 * ((act h v).1 / 12)
  rw [hv, act_div, icoAct_mul]

/-- The action as a homomorphism `A₅ → Perm (Fin 24)`. -/
def actPerm : IcoGroup →* Perm (Fin 24) where
  toFun g :=
    { toFun := act g
      invFun := act g⁻¹
      left_inv := fun v => by rw [← act_mul, inv_mul_cancel, act_one]
      right_inv := fun v => by rw [← act_mul, mul_inv_cancel, act_one] }
  map_one' := Equiv.ext act_one
  map_mul' g h := Equiv.ext (act_mul g h)

@[simp] theorem actPerm_apply (g : IcoGroup) (v : Fin 24) : actPerm g v = act g v := rfl

/-! ## 3. Triangles: one free orbit -/

open CentralExtension.Cech.Bring

/-- The oriented triangle `f` as a triple of vertices. -/
def tri (f : Fin 60) : Fin 24 × Fin 24 × Fin 24 := (bring.fA f, bring.fB f, bring.fC f)

/-- `g` applied to each vertex of a triple. -/
def actTri (g : IcoGroup) (t : Fin 24 × Fin 24 × Fin 24) : Fin 24 × Fin 24 × Fin 24 :=
  (act g t.1, act g t.2.1, act g t.2.2)

theorem actTri_mul (g h : IcoGroup) (t : Fin 24 × Fin 24 × Fin 24) :
    actTri (g * h) t = actTri g (actTri h t) := by
  simp only [actTri, act_mul]

/-- The index of the triangle equal to `t` (triangle `0` if there is none). -/
def faceIdx (t : Fin 24 × Fin 24 × Fin 24) : Fin 60 :=
  ((List.finRange 60).find? fun f => decide (tri f = t)).getD 0

/-- Every image of triangle `0` is a triangle, in the same cyclic order. -/
theorem tri_faceIdx_orbit :
    ∀ g : IcoGroup, tri (faceIdx (actTri g (tri 0))) = actTri g (tri 0) := by
  decide +kernel

/-- The images of triangle `0` are 60 different triangles. -/
theorem face_orbit_card :
    (Finset.univ.image fun g : IcoGroup => faceIdx (actTri g (tri 0))).card = 60 := by
  decide +kernel

/-- The 60 triangles are one orbit. -/
theorem face_orbit :
    (Finset.univ.image fun g : IcoGroup => faceIdx (actTri g (tri 0))) = Finset.univ :=
  Finset.eq_univ_of_card _ (by rw [face_orbit_card, Fintype.card_fin])

theorem face_orbit_injective :
    Function.Injective fun g : IcoGroup => faceIdx (actTri g (tri 0)) := by
  have h : (Finset.univ.image fun g : IcoGroup => faceIdx (actTri g (tri 0))).card =
      (Finset.univ : Finset IcoGroup).card := by
    rw [face_orbit_card, Finset.card_univ, card_ico_group]
  intro a b hab
  exact Finset.injOn_of_card_image_eq h (Finset.mem_univ a) (Finset.mem_univ b) hab

theorem exists_eq_actTri (f : Fin 60) : ∃ h : IcoGroup, tri f = actTri h (tri 0) := by
  have hf : f ∈ Finset.univ.image fun g : IcoGroup => faceIdx (actTri g (tri 0)) := by
    rw [face_orbit]; exact Finset.mem_univ f
  obtain ⟨h, -, hh⟩ := Finset.mem_image.1 hf
  exact ⟨h, by rw [← hh, tri_faceIdx_orbit]⟩

/-- Every `g` sends each oriented triangle to an oriented triangle. -/
theorem act_preserves_faces (g : IcoGroup) (f : Fin 60) :
    ∃ f' : Fin 60, actTri g (tri f) = tri f' := by
  obtain ⟨h, hf⟩ := exists_eq_actTri f
  exact ⟨faceIdx (actTri (g * h) (tri 0)), by rw [tri_faceIdx_orbit, actTri_mul, hf]⟩

/-- Only the identity fixes an oriented triangle. -/
theorem face_free (g : IcoGroup) (f : Fin 60) (hg : actTri g (tri f) = tri f) : g = 1 := by
  obtain ⟨h, hf⟩ := exists_eq_actTri f
  rw [hf, ← actTri_mul] at hg
  have : g * h = h := face_orbit_injective (by simp only [hg])
  simpa using this

/-- The vertex set of triangle `f`. -/
def triSet (f : Fin 60) : Finset (Fin 24) := {bring.fA f, bring.fB f, bring.fC f}

/-- Different triangles have different vertex sets. -/
theorem triSet_injective : ∀ f f' : Fin 60, triSet f = triSet f' → f = f' := by
  decide +kernel

/-- Only the identity maps a triangle onto itself, even allowing its vertices to be permuted. -/
theorem face_free_setwise (g : IcoGroup) (f : Fin 60)
    (hg : ({act g (bring.fA f), act g (bring.fB f), act g (bring.fC f)} : Finset (Fin 24)) =
      triSet f) : g = 1 := by
  obtain ⟨f', hf'⟩ := act_preserves_faces g f
  have hset : triSet f' = triSet f := by
    rw [← hg]
    simp only [tri, actTri, Prod.mk.injEq] at hf'
    simp only [triSet, hf'.1, hf'.2.1, hf'.2.2]
  have hff := triSet_injective f' f hset
  subst hff
  exact face_free g f' hf'

/-! ## 4. Vertices: two orbits of 12, stabilisers of order 5 -/

/-- Every vertex stabiliser has 5 elements. -/
theorem vertex_stab_card :
    ∀ v : Fin 24, (Finset.univ.filter fun g : IcoGroup => act g v = v).card = 5 := by
  decide +kernel

/-- The orbit of vertex `0` is the 12 ramified vertices. -/
theorem vertex_orbit_ramified :
    (Finset.univ.image fun g : IcoGroup => act g 0) = Finset.univ.filter fun v => v.1 < 12 := by
  decide +kernel

/-- The orbit of vertex `12` is the 12 unramified vertices. -/
theorem vertex_orbit_unramified :
    (Finset.univ.image fun g : IcoGroup => act g 12) = Finset.univ.filter fun v => 12 ≤ v.1 := by
  decide +kernel

/-! ## 5. Edges: an orbit of 30 with flips, and a free orbit of 60 -/

/-- `g` fixes the edge `e`, possibly swapping its ends. -/
def FixesEdge (g : IcoGroup) (e : Fin 90) : Prop :=
  (act g (bring.eA e) = bring.eA e ∧ act g (bring.eB e) = bring.eB e) ∨
    (act g (bring.eA e) = bring.eB e ∧ act g (bring.eB e) = bring.eA e)

instance (g : IcoGroup) (e : Fin 90) : Decidable (FixesEdge g e) := by
  unfold FixesEdge; infer_instance

/-! The edge stabilisers are checked in six blocks of 15 edges, to keep each kernel check
small. -/

theorem edge_stab_card_0 :
    ∀ e : Fin 90, 0 ≤ e.1 → e.1 < 15 →
      (Finset.univ.filter fun g : IcoGroup => FixesEdge g e).card =
        if (bring.eB e).1 < 12 then 2 else 1 := by
  decide +kernel

theorem edge_stab_card_1 :
    ∀ e : Fin 90, 15 ≤ e.1 → e.1 < 30 →
      (Finset.univ.filter fun g : IcoGroup => FixesEdge g e).card =
        if (bring.eB e).1 < 12 then 2 else 1 := by
  decide +kernel

theorem edge_stab_card_2 :
    ∀ e : Fin 90, 30 ≤ e.1 → e.1 < 45 →
      (Finset.univ.filter fun g : IcoGroup => FixesEdge g e).card =
        if (bring.eB e).1 < 12 then 2 else 1 := by
  decide +kernel

theorem edge_stab_card_3 :
    ∀ e : Fin 90, 45 ≤ e.1 → e.1 < 60 →
      (Finset.univ.filter fun g : IcoGroup => FixesEdge g e).card =
        if (bring.eB e).1 < 12 then 2 else 1 := by
  decide +kernel

theorem edge_stab_card_4 :
    ∀ e : Fin 90, 60 ≤ e.1 → e.1 < 75 →
      (Finset.univ.filter fun g : IcoGroup => FixesEdge g e).card =
        if (bring.eB e).1 < 12 then 2 else 1 := by
  decide +kernel

theorem edge_stab_card_5 :
    ∀ e : Fin 90, 75 ≤ e.1 → e.1 < 90 →
      (Finset.univ.filter fun g : IcoGroup => FixesEdge g e).card =
        if (bring.eB e).1 < 12 then 2 else 1 := by
  decide +kernel

/-- An edge between two ramified vertices has a stabiliser of order 2; every other edge has a
trivial stabiliser. (Every edge starts at a ramified vertex.) -/
theorem edge_stab_card (e : Fin 90) :
    (Finset.univ.filter fun g : IcoGroup => FixesEdge g e).card =
      if (bring.eB e).1 < 12 then 2 else 1 := by
  have he := e.isLt
  by_cases h1 : e.1 < 15
  · exact edge_stab_card_0 e (by omega) h1
  by_cases h2 : e.1 < 30
  · exact edge_stab_card_1 e (by omega) h2
  by_cases h3 : e.1 < 45
  · exact edge_stab_card_2 e (by omega) h3
  by_cases h4 : e.1 < 60
  · exact edge_stab_card_3 e (by omega) h4
  by_cases h5 : e.1 < 75
  · exact edge_stab_card_4 e (by omega) h5
  · exact edge_stab_card_5 e (by omega) (by omega)

/-- The non-identity element fixing a ramified–ramified edge swaps its ends, so the edge's
midpoint is a cone point of order 2. -/
theorem edge_flip :
    ∀ e : Fin 90, (bring.eB e).1 < 12 →
      ∃ g : IcoGroup, act g (bring.eA e) = bring.eB e ∧ act g (bring.eB e) = bring.eA e := by
  decide +kernel

/-- The index of the edge joining `a` and `b` (edge `0` if there is none). -/
def edgeIdx (a b : Fin 24) : Fin 90 :=
  ((List.finRange 90).find? fun e =>
    decide (bring.eA e = min a b ∧ bring.eB e = max a b)).getD 0

/-- The images of edge `0 = {0, 1}` are edges. -/
theorem edgeIdx_orbit_rr : ∀ g : IcoGroup,
    bring.eA (edgeIdx (act g 0) (act g 1)) = min (act g 0) (act g 1) ∧
    bring.eB (edgeIdx (act g 0) (act g 1)) = max (act g 0) (act g 1) := by
  decide +kernel

/-- The images of edge `5 = {0, 13}` are edges. -/
theorem edgeIdx_orbit_ru : ∀ g : IcoGroup,
    bring.eA (edgeIdx (act g 0) (act g 13)) = min (act g 0) (act g 13) ∧
    bring.eB (edgeIdx (act g 0) (act g 13)) = max (act g 0) (act g 13) := by
  decide +kernel

/-- The 30 ramified–ramified edges are one orbit. -/
theorem edge_orbit_rr :
    (Finset.univ.image fun g : IcoGroup => edgeIdx (act g 0) (act g 1)) =
      Finset.univ.filter fun e => (bring.eB e).1 < 12 := by
  decide +kernel

/-- The 60 ramified–unramified edges are one orbit. -/
theorem edge_orbit_ru :
    (Finset.univ.image fun g : IcoGroup => edgeIdx (act g 0) (act g 13)) =
      Finset.univ.filter fun e => 12 ≤ (bring.eB e).1 := by
  decide +kernel

theorem edge_orbit_counts :
    (Finset.univ.filter fun e : Fin 90 => (bring.eB e).1 < 12).card = 30 ∧
    (Finset.univ.filter fun e : Fin 90 => 12 ≤ (bring.eB e).1).card = 60 := by
  decide +kernel

/-! ## 6. Riemann–Hurwitz for signature `(0; 2, 5, 5)` -/

/-- The orbit data give `χ = 24 − 90 + 60` as `|A₅| · (2 − (1 − 1/2) − 2·(1 − 1/5))`, scaled
by 10 to stay in `ℤ`: the quotient is a sphere with cone points of orders 2, 5 and 5. -/
theorem riemann_hurwitz_255 :
    10 * ((24 : ℤ) - 90 + 60) = 60 * (10 * 2 - 5 * (2 - 1) - 2 * (5 - 1) - 2 * (5 - 1)) := by
  norm_num

end QOU.Brings.A5Action
