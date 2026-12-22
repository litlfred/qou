/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Star.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Sum
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Tactic.Ring

/-!
# Kenyon's factorisation `Δ = D̄* D̄` of the critical Laplacian, ring-first

Kenyon (Invent. Math. 150 (2002) 409–439, Lemma 6.1; bibliography key `kenyon2002`)
relates the Laplacian of an isoradially embedded planar graph `G_T` to a Dirac
operator `D̄` on the double graph `G_D`: the black vertices of `G_D` are the vertices
and the faces of `G_T`, the white vertices are its edges, and

* restricted to vertices of `G_T`, `D̄* D̄ = Δ_{G_T}` with conductances `c(e) = tan θ`;
* restricted to faces, `D̄* D̄ = Δ_{G_T^*}` with conductances `1 / tan θ`;
* the vertex–face block vanishes, because the two edges bounding a corner contribute
  `+i` and `−i`.

This file states and proves the lemma over an arbitrary commutative `*`-ring `R`.
The proof only uses three per-edge identities of the matrix entries of `D̄` at the
white vertex `e`: with `u e` the entry at the tail vertex and `t e` the entry at the
left face,

  `star (u e) * u e = c e`,  `star (t e) * t e = c' e`,  `star (u e) * t e = ι`

for one fixed `ι` (Kenyon: `u = α √tan θ`, `t = i α / √tan θ`, `ι = i`).
`isoradial_entries` shows these hold for `u = α s`, `t = ι α s'` whenever `α` and `ι`
are unitary and `s, s'` are self-adjoint with `s * s' = 1`. So no square root, cosine
or complex number enters: `c = s²` and `c' = s'²` satisfy `c * c' = 1`, which is
Kenyon's `tan θ · (1 / tan θ) = 1`.

The vanishing of the vertex–face block is reduced to the planar **corner balance**
`CornerBalanced`: for every vertex `v` and face `f`, the signed count of edges incident
to both is zero. In a planar map each corner `(v, f)` is bounded by two edges at `v`,
one with `f` on its left as it leaves `v` and one with `f` on its right, so the count is
`1 − 1 = 0`. This file takes it as a named hypothesis; it is a combinatorial property of
the embedding, not an analytic input.

The Laplacian is defined in the standard form (degree on the diagonal, minus the
conductance between distinct neighbours; loops contribute nothing), not as the incidence
product, and `lap_eq_incidence` proves the two agree.

Bean `qou-lz3i` part (1). Ring-first: no `Real`, no `Matrix`, no `classical`.
-/

namespace QOU.Core.KenyonDiracLaplacian

open Finset

/-- A graph embedded in a surface: each edge has a tail and head vertex and a left and
right face. Multiple edges and loops are allowed. -/
structure PlaneGraph (V E F : Type*) where
  src : E → V
  tgt : E → V
  left : E → F
  right : E → F

variable {V E F : Type*}

/-- The dual graph: vertices are the faces, and each edge runs from its left face to its
right face, with the original tail and head as its left and right "faces". -/
def PlaneGraph.dual (G : PlaneGraph V E F) : PlaneGraph F E V where
  src := G.left
  tgt := G.right
  left := G.tgt
  right := G.src

variable (G : PlaneGraph V E F)

/-- The signed vertex–edge incidence: `+1` at the tail, `−1` at the head, `0` elsewhere
(and `0` for a loop). -/
def PlaneGraph.sgnV [DecidableEq V] (v : V) (e : E) : ℤ :=
  (if G.src e = v then 1 else 0) - (if G.tgt e = v then 1 else 0)

/-- The signed face–edge incidence: `+1` on the left face, `−1` on the right face. -/
def PlaneGraph.sgnF [DecidableEq F] (f : F) (e : E) : ℤ :=
  (if G.left e = f then 1 else 0) - (if G.right e = f then 1 else 0)

/-- The face incidence of `G` is the vertex incidence of its dual. -/
theorem PlaneGraph.sgnF_eq_dual_sgnV [DecidableEq F] (f : F) (e : E) :
    G.sgnF f e = G.dual.sgnV f e := rfl

variable {R : Type*} [CommRing R] [StarRing R]

/-- The weighted Laplacian in standard form: on the diagonal the total conductance of the
non-loop edges at `v`, off the diagonal minus the total conductance of the edges joining
`v` and `v'`. -/
def PlaneGraph.lap [Fintype E] [DecidableEq V] (c : E → R) (v v' : V) : R :=
  if v = v' then
    ∑ e ∈ univ.filter (fun e => (G.src e = v ∨ G.tgt e = v) ∧ G.src e ≠ G.tgt e), c e
  else
    -∑ e ∈ univ.filter (fun e => (G.src e = v ∧ G.tgt e = v') ∨ (G.src e = v' ∧ G.tgt e = v)),
      c e

omit [StarRing R] in
/-- Per-edge form of `lap_eq_incidence`. -/
theorem PlaneGraph.incidence_term [DecidableEq V] (c : E → R) (v v' : V) (e : E) :
    c e * ((G.sgnV v e : R) * (G.sgnV v' e : R)) =
      if v = v' then
        (if (G.src e = v ∨ G.tgt e = v) ∧ G.src e ≠ G.tgt e then c e else 0)
      else
        -(if (G.src e = v ∧ G.tgt e = v') ∨ (G.src e = v' ∧ G.tgt e = v) then c e else 0) := by
  unfold sgnV
  by_cases h1 : G.src e = v <;> by_cases h2 : G.tgt e = v <;>
    by_cases h3 : G.src e = v' <;> by_cases h4 : G.tgt e = v' <;> by_cases h5 : v = v' <;>
    simp_all
  all_goals (intro h; simp_all)

omit [StarRing R] in
/-- The standard Laplacian is the incidence product `B C Bᵀ`. -/
theorem PlaneGraph.lap_eq_incidence [Fintype E] [DecidableEq V] (c : E → R) (v v' : V) :
    ∑ e, c e * ((G.sgnV v e : R) * (G.sgnV v' e : R)) = G.lap c v v' := by
  simp_rw [incidence_term]
  unfold lap
  split_ifs with h
  · rw [Finset.sum_filter]
  · rw [Finset.sum_neg_distrib, Finset.sum_filter]

/-- Kenyon's operator `D̄` on the double graph: rows are the white vertices (edges of
`G`), columns the black vertices (vertices and faces of `G`). -/
def PlaneGraph.dirac [DecidableEq V] [DecidableEq F] (u t : E → R) (e : E) : V ⊕ F → R
  | Sum.inl v => (G.sgnV v e : R) * u e
  | Sum.inr f => (G.sgnF f e : R) * t e

/-- `(D̄* D̄)(b, b') = Σ_w conj(D̄(w, b)) · D̄(w, b')`. -/
def PlaneGraph.diracSq [Fintype E] [DecidableEq V] [DecidableEq F] (u t : E → R) (b b' : V ⊕ F) : R :=
  ∑ e, star (G.dirac u t e b) * G.dirac u t e b'

/-- Planar corner balance: around every corner `(v, f)` the signed count of the edges
incident to both `v` and `f` is zero. -/
def PlaneGraph.CornerBalanced [Fintype E] [DecidableEq V] [DecidableEq F] : Prop :=
  ∀ v f, ∑ e, G.sgnV v e * G.sgnF f e = 0

section Kenyon

variable [Fintype E] [DecidableEq V] [DecidableEq F]
variable (u t c c' : E → R) (ι : R)

/-- **Kenyon, Lemma 6.1, vertex block.** `D̄* D̄ = Δ_{G}` on vertices. -/
theorem PlaneGraph.diracSq_vertex (hu : ∀ e, star (u e) * u e = c e) (v v' : V) :
    G.diracSq u t (Sum.inl v) (Sum.inl v') = G.lap c v v' := by
  rw [← lap_eq_incidence]
  unfold diracSq dirac
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [star_mul, star_intCast, ← hu e]
  ring

/-- **Kenyon, Lemma 6.1, face block.** `D̄* D̄ = Δ_{G*}` on faces, with the dual
conductances `c'`. -/
theorem PlaneGraph.diracSq_face (ht : ∀ e, star (t e) * t e = c' e) (f f' : F) :
    G.diracSq u t (Sum.inr f) (Sum.inr f') = G.dual.lap c' f f' := by
  rw [← lap_eq_incidence]
  unfold diracSq dirac
  refine Finset.sum_congr rfl fun e _ => ?_
  simp only [PlaneGraph.sgnF_eq_dual_sgnV]
  rw [star_mul, star_intCast, ← ht e]
  ring

/-- The vertex–face block is `ι` times the signed corner count. -/
theorem PlaneGraph.diracSq_vertex_face (hι : ∀ e, star (u e) * t e = ι) (v : V) (f : F) :
    G.diracSq u t (Sum.inl v) (Sum.inr f) =
      ι * ((∑ e, G.sgnV v e * G.sgnF f e : ℤ) : R) := by
  unfold diracSq dirac
  push_cast
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [star_mul, star_intCast, ← hι e]
  ring

/-- **Kenyon, Lemma 6.1, cross block.** Under corner balance the vertex–face block
vanishes. -/
theorem PlaneGraph.diracSq_vertex_face_eq_zero (hι : ∀ e, star (u e) * t e = ι)
    (hG : G.CornerBalanced) (v : V) (f : F) :
    G.diracSq u t (Sum.inl v) (Sum.inr f) = 0 := by
  rw [diracSq_vertex_face G u t ι hι, hG v f, Int.cast_zero, mul_zero]

/-- The face–vertex block is the conjugate of the vertex–face block, so it vanishes too. -/
theorem PlaneGraph.diracSq_face_vertex_eq_zero (hι : ∀ e, star (u e) * t e = ι)
    (hG : G.CornerBalanced) (f : F) (v : V) :
    G.diracSq u t (Sum.inr f) (Sum.inl v) = 0 := by
  have h : G.diracSq u t (Sum.inr f) (Sum.inl v) =
      star (G.diracSq u t (Sum.inl v) (Sum.inr f)) := by
    unfold diracSq
    rw [star_sum]
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [star_mul, star_star, mul_comm]
  rw [h, diracSq_vertex_face_eq_zero G u t ι hι hG, star_zero]

end Kenyon

/-- **Isoradial entries.** If `α` and `ι` are unitary and `s, s'` are self-adjoint with
`s * s' = 1`, the entries `u = α s`, `t = ι α s'` satisfy Kenyon's three identities with
conductances `s²` and `s'²`, and these conductances are mutually inverse
(Kenyon: `α √tan θ`, `i α / √tan θ`, `tan θ`, `1 / tan θ`). -/
theorem isoradial_entries (α ι s s' : R) (hα : star α * α = 1) (hι : star ι * ι = 1)
    (hs : star s = s) (hs' : star s' = s') (hss' : s * s' = 1) :
    star (α * s) * (α * s) = s ^ 2 ∧
      star (ι * α * s') * (ι * α * s') = s' ^ 2 ∧
      star (α * s) * (ι * α * s') = ι ∧
      s ^ 2 * s' ^ 2 = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [star_mul, hs]
    calc s * star α * (α * s) = (star α * α) * s ^ 2 := by ring
      _ = s ^ 2 := by rw [hα, one_mul]
  · rw [star_mul, star_mul, hs']
    calc s' * (star α * star ι) * (ι * α * s') = (star ι * ι) * (star α * α) * s' ^ 2 := by
          ring
      _ = s' ^ 2 := by rw [hι, hα, one_mul, one_mul]
  · rw [star_mul, hs]
    calc s * star α * (ι * α * s') = ι * (star α * α) * (s * s') := by ring
      _ = ι := by rw [hα, hss', mul_one, mul_one]
  · calc s ^ 2 * s' ^ 2 = (s * s') ^ 2 := by ring
      _ = 1 := by rw [hss', one_pow]

/-- **Kenyon's Lemma 6.1 for isoradial entries, assembled.** With `u = α s`,
`t = ι α s'` (per edge, `α`, `ι` unitary, `s, s'` self-adjoint, `s s' = 1`) and corner
balance, `D̄* D̄` is block diagonal: `Δ_G` with conductances `s²` on vertices, `Δ_{G*}`
with conductances `s'² = (s²)⁻¹` on faces, and zero between them. -/
theorem kenyon_lemma_6_1 [Fintype E] [DecidableEq V] [DecidableEq F]
    (α s s' : E → R) (ι : R) (hα : ∀ e, star (α e) * α e = 1) (hι : star ι * ι = 1)
    (hs : ∀ e, star (s e) = s e) (hs' : ∀ e, star (s' e) = s' e)
    (hss' : ∀ e, s e * s' e = 1) (hG : G.CornerBalanced) :
    (∀ v v', G.diracSq (fun e => α e * s e) (fun e => ι * α e * s' e) (Sum.inl v) (Sum.inl v')
        = G.lap (fun e => s e ^ 2) v v') ∧
    (∀ f f', G.diracSq (fun e => α e * s e) (fun e => ι * α e * s' e) (Sum.inr f) (Sum.inr f')
        = G.dual.lap (fun e => s' e ^ 2) f f') ∧
    (∀ v f, G.diracSq (fun e => α e * s e) (fun e => ι * α e * s' e) (Sum.inl v) (Sum.inr f)
        = 0) ∧
    (∀ f v, G.diracSq (fun e => α e * s e) (fun e => ι * α e * s' e) (Sum.inr f) (Sum.inl v)
        = 0) := by
  have H := fun e => isoradial_entries (α e) ι (s e) (s' e) (hα e) hι (hs e) (hs' e) (hss' e)
  refine ⟨fun v v' => ?_, fun f f' => ?_, fun v f => ?_, fun f v => ?_⟩
  · exact G.diracSq_vertex _ _ _ (fun e => (H e).1) v v'
  · exact G.diracSq_face _ _ _ (fun e => (H e).2.1) f f'
  · exact G.diracSq_vertex_face_eq_zero _ _ ι (fun e => (H e).2.2.1) hG v f
  · exact G.diracSq_face_vertex_eq_zero _ _ ι (fun e => (H e).2.2.1) hG f v

/-- The triangle on the sphere: vertices and edges `Fin 3`, edge `i` runs `i → i + 1` with
the inner face (`0`) on its left and the outer face (`1`) on its right. -/
def triangle : PlaneGraph (Fin 3) (Fin 3) (Fin 2) where
  src i := i
  tgt i := i + 1
  left _ := 0
  right _ := 1

/-- Corner balance holds for the triangle (a finite check), so `CornerBalanced` is not a
vacuous hypothesis. -/
theorem triangle_cornerBalanced : triangle.CornerBalanced := by
  unfold PlaneGraph.CornerBalanced
  decide

/-- A graph whose corner count fails: one edge from vertex `0` to vertex `1` with face `0`
on the left and face `1` on the right is not balanced at the corner `(0, 0)`. So the
hypothesis carries content. -/
theorem singleEdge_not_cornerBalanced :
    ¬ (⟨fun _ => 0, fun _ => 1, fun _ => 0, fun _ => 1⟩ :
      PlaneGraph (Fin 2) (Fin 1) (Fin 2)).CornerBalanced := by
  unfold PlaneGraph.CornerBalanced
  decide

end QOU.Core.KenyonDiracLaplacian
