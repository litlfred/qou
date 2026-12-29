/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Core.KenyonDiracLaplacian
import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Kenyon's factorisation on the FCC `(111)` layer

A `(111)` layer of the face-centred cubic lattice is a triangular lattice. In units of half
the cube edge, FCC is the integer points with even coordinate sum, and the layer through
the origin is `x + y + z = 0`. The map `(a, b) ↦ a(1,−1,0) + b(0,1,−1)` is a bijection from
`ℤ²` onto that layer (`layer_iff`), and it sends the three directions `(1,0)`, `(0,1)`,
`(1,1)` to the FCC nearest-neighbour vectors `(1,−1,0)`, `(0,1,−1)`, `(1,0,−1)`
(squared length `2`, `layer_nn`).

`tri n` is the triangular lattice on the `n × n` torus (a periodic `(111)` belt), as a
`PlaneGraph` of `QOU.Core.KenyonDiracLaplacian`: vertices `ZMod n × ZMod n`, edges `(w, i)`
from `w` to `w + dᵢ` with `d₀ = (1,0)`, `d₁ = (0,1)`, `d₂ = (1,1)`, and faces
`(w, 0) = {w, w + d₀, w + d₂}` (up) and `(w, 1) = {w, w + d₁, w + d₂}` (down). With the
directions at a vertex in counter-clockwise order `d₀, d₂, d₁, −d₀, −d₂, −d₁`, the left and
right faces of each edge are read off the six triangles around its tail.

`tri_cornerBalanced` proves the planar corner balance for every `n`, so Kenyon's Lemma 6.1
applies with no hypothesis left on the graph (`kenyon_fcc111`): `D̄* D̄` is the Laplacian of
the layer on vertices, the Laplacian of the dual honeycomb on faces, and zero between them.
The proof does not need `n ≥ 3`: the twelve signed incidence terms around a corner cancel in
pairs as formal symbols, before any coincidence of positions is used.

For the critical (isoradial) weights every rhombus has half-angle `θ = π/6`, so the uniform
conductance is `s² = tan(π/6)` and the dual one `s'² = 1/s²`; the lemma takes `s, s'` as
ring elements with `s s' = 1` and needs no value.

Bean `qou-lz3i`, the `(111)` specialisation. Ring-first: no `Real`, no `Matrix`.
-/

namespace QOU.Core.KenyonFcc111

open Finset QOU.Core.KenyonDiracLaplacian

/-! ### The `(111)` layer of FCC -/

/-- The embedding `(a, b) ↦ a(1,−1,0) + b(0,1,−1)` of the triangular lattice into `ℤ³`. -/
def embed (a b : ℤ) : ℤ × ℤ × ℤ := (a, b - a, -b)

/-- A point of `ℤ³` is in the `(111)` layer of FCC through the origin (even coordinate sum
and `x + y + z = 0`) exactly when it is `embed a b` for some `a, b`. -/
theorem layer_iff (x y z : ℤ) :
    (2 ∣ x + y + z ∧ x + y + z = 0) ↔ ∃ a b : ℤ, embed a b = (x, y, z) := by
  constructor
  · rintro ⟨-, h⟩
    refine ⟨x, -z, ?_⟩
    simp only [embed, Prod.mk.injEq, true_and, neg_neg, and_true]
    linarith
  · rintro ⟨a, b, h⟩
    simp only [embed, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl, rfl⟩ := h
    exact ⟨⟨0, by ring⟩, by ring⟩

/-- The three lattice directions go to FCC nearest-neighbour vectors: each is a difference of
layer points with squared length `2`. -/
theorem layer_nn (a b : ℤ) :
    embed (a + 1) b - embed a b = (1, -1, 0) ∧
    embed a (b + 1) - embed a b = (0, 1, -1) ∧
    embed (a + 1) (b + 1) - embed a b = (1, 0, -1) ∧
    (1 : ℤ) ^ 2 + (-1) ^ 2 + 0 ^ 2 = 2 := by
  simp only [embed, Prod.mk_sub_mk, Prod.mk.injEq]
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ?_⟩ <;> ring

/-! ### The triangular torus as a plane graph -/

variable (n : ℕ)

/-- The three edge directions `(1,0)`, `(0,1)`, `(1,1)`. -/
def dir : Fin 3 → ZMod n × ZMod n
  | 0 => (1, 0)
  | 1 => (0, 1)
  | 2 => (1, 1)

/-- The left face of edge `(w, i)`. -/
def leftFace : (ZMod n × ZMod n) × Fin 3 → (ZMod n × ZMod n) × Fin 2
  | (w, 0) => (w, 0)
  | (w, 1) => (w - (1, 0), 0)
  | (w, 2) => (w, 1)

/-- The right face of edge `(w, i)`. -/
def rightFace : (ZMod n × ZMod n) × Fin 3 → (ZMod n × ZMod n) × Fin 2
  | (w, 0) => (w - (0, 1), 1)
  | (w, 1) => (w, 1)
  | (w, 2) => (w, 0)

/-- The triangular lattice on the `n × n` torus. -/
def tri : PlaneGraph (ZMod n × ZMod n) ((ZMod n × ZMod n) × Fin 3) ((ZMod n × ZMod n) × Fin 2) where
  src e := e.1
  tgt e := e.1 + dir n e.2
  left := leftFace n
  right := rightFace n

/-- **Corner balance on the triangular torus, for every period `n`.** -/
theorem tri_cornerBalanced [NeZero n] : (tri n).CornerBalanced := by
  intro v f
  -- the signed face incidence of the edge `(w, i)`, as a function of its tail `w`
  set X : Fin 3 → ZMod n × ZMod n → ℤ := fun i w =>
    (if leftFace n (w, i) = f then 1 else 0) - (if rightFace n (w, i) = f then 1 else 0) with hX
  have hsplit : ∀ i : Fin 3, ∑ w : ZMod n × ZMod n,
      (tri n).sgnV v (w, i) * (tri n).sgnF f (w, i) = X i v - X i (v - dir n i) := by
    intro i
    have h1 : ∀ w : ZMod n × ZMod n, (tri n).sgnV v (w, i) * (tri n).sgnF f (w, i) =
        (if w = v then X i w else 0) - (if w = v - dir n i then X i w else 0) := by
      intro w
      simp only [PlaneGraph.sgnV, PlaneGraph.sgnF, tri, hX, eq_sub_iff_add_eq]
      by_cases h₁ : w = v <;> by_cases h₂ : w + dir n i = v <;> by_cases h₃ : leftFace n (w, i) = f <;>
        by_cases h₄ : rightFace n (w, i) = f <;> simp [h₁, h₂, h₃, h₄] <;> (try simp_all) <;> ring
    simp only [h1, sum_sub_distrib, sum_ite_eq', mem_univ, if_true]
  rw [Fintype.sum_prod_type_right, Fin.sum_univ_three, hsplit, hsplit, hsplit]
  have e1 : v - (1, 0) - (0, 1) = v - (1, 1) := by
    ext <;> simp
  have e2 : v - (0, 1) - (1, 0) = v - (1, 1) := by
    ext <;> simp
  simp only [hX, dir, leftFace, rightFace, e1, e2]
  first | ring | (split_ifs <;> (try simp_all) <;> (try ring))

/-! ### Kenyon's lemma on the layer -/

variable {R : Type*} [CommRing R] [StarRing R]

/-- **Kenyon's Lemma 6.1 on the FCC `(111)` layer.** On the triangular torus of any period,
with isoradial entries `u = α s`, `t = ι α s'` (`α`, `ι` unitary, `s, s'` self-adjoint,
`s s' = 1`), `D̄* D̄` is the layer Laplacian with conductances `s²` on vertices, the dual
honeycomb Laplacian with conductances `s'²` on faces, and zero between them. -/
theorem kenyon_fcc111 [NeZero n] (α s s' : (ZMod n × ZMod n) × Fin 3 → R) (ι : R)
    (hα : ∀ e, star (α e) * α e = 1) (hι : star ι * ι = 1)
    (hs : ∀ e, star (s e) = s e) (hs' : ∀ e, star (s' e) = s' e)
    (hss' : ∀ e, s e * s' e = 1) :
    (∀ v v', (tri n).diracSq (fun e => α e * s e) (fun e => ι * α e * s' e)
        (Sum.inl v) (Sum.inl v') = (tri n).lap (fun e => s e ^ 2) v v') ∧
    (∀ f f', (tri n).diracSq (fun e => α e * s e) (fun e => ι * α e * s' e)
        (Sum.inr f) (Sum.inr f') = (tri n).dual.lap (fun e => s' e ^ 2) f f') ∧
    (∀ v f, (tri n).diracSq (fun e => α e * s e) (fun e => ι * α e * s' e)
        (Sum.inl v) (Sum.inr f) = 0) ∧
    (∀ f v, (tri n).diracSq (fun e => α e * s e) (fun e => ι * α e * s' e)
        (Sum.inr f) (Sum.inl v) = 0) :=
  kenyon_lemma_6_1 (tri n) α s s' ι hα hι hs hs' hss' (tri_cornerBalanced n)

end QOU.Core.KenyonFcc111
