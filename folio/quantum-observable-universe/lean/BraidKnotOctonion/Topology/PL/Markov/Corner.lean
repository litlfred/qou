/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Pull

set_option autoImplicit false

/-!
# The tetrahedron of a stabilisation

A stabilisation replaces the edge `(a, b)` of a closed braid by `(a, m), (m, d), (d, b)`, across the
triangles `a b m` and `m b d`. Together with the next edge `(b, z)` this is a `Corner`. The tetrahedron
`a b m d` may well meet other edges. But only the two triangles are needed: there is a thin tetrahedron
close to the triangle `m b d` that does the same (`Corner.tet`).

There are two cases, by the direction of `(b, z)`. If it points into the space between the two triangles,
the thin tetrahedron has a short piece of `(b, z)` as an edge. Otherwise it has a short piece of `(a, b)`
as an edge.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Filter Topology

variable {a b m d z u v : Fin 3 → ℝ} {R S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- **The place of a stabilisation.** -/
structure Corner (R : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b m d z : Fin 3 → ℝ) : Prop where
  ind : Ind b a m d
  ab : 0 < turn a b
  bz : 0 < turn b z
  am : 0 < turn a m
  bm : 0 < turn b m
  md : 0 < turn m d
  db : 0 < turn d b
  near1 : ∀ f ∈ R, ∀ y ∈ convexHull ℝ {a, b, m}, y ∈ segment ℝ f.1 f.2 → y = a
  near2 : ∀ f ∈ R, ∀ y ∈ convexHull ℝ {m, b, d}, y ∉ segment ℝ f.1 f.2
  near3 : ∀ f ∈ R, ∀ y ∈ segment ℝ b z, y ∈ segment ℝ f.1 f.2 → y = z
  ray1 : ∀ c : ℝ, 0 ≤ c → pt b z c ∉ segment ℝ a m
  ray2 : ∀ c : ℝ, 0 ≤ c → pt b z c ∉ segment ℝ m d

/-- Four points close to a triangle span a tetrahedron close to it. -/
lemma exists_thin {K : Set (Fin 3 → ℝ)} (hK : IsClosed K) (h : Disjoint (convexHull ℝ {m, b, d}) K) :
    ∃ η, 0 < η ∧ ∀ p q, dist p b < η → dist q b < η → ∀ w, Bary w → bc p q m d w ∉ K := by
  have hT : IsCompact (convexHull ℝ {m, b, d}) := (Set.toFinite _).isCompact_convexHull
  obtain ⟨δ, hδ, hs⟩ := hT.exists_thickening_subset_open hK.isOpen_compl
    (disjoint_left.1 h)
  refine ⟨δ / 2, by positivity, fun p q hp hq w hw => hs ?_⟩
  refine Metric.mem_thickening_iff.2 ⟨bc b b m d w, mem_tri.2 ⟨w 2, w 0 + w 1, w 3, hw.nonneg _,
    add_nonneg (hw.nonneg _) (hw.nonneg _), hw.nonneg _, by linarith [hw.sum], by unfold bc; module⟩, ?_⟩
  have e : bc p q m d w - bc b b m d w = w 0 • (p - b) + w 1 • (q - b) := by unfold bc; module
  rw [dist_eq_norm] at hp hq ⊢
  rw [e]
  have n0 := hw.nonneg 0; have n1 := hw.nonneg 1; have n2 := hw.nonneg 2; have n3 := hw.nonneg 3
  have hs := hw.sum
  calc ‖w 0 • (p - b) + w 1 • (q - b)‖ ≤ w 0 * ‖p - b‖ + w 1 * ‖q - b‖ := by
        refine (norm_add_le _ _).trans ?_
        rw [norm_smul, norm_smul, Real.norm_of_nonneg n0, Real.norm_of_nonneg n1]
    _ ≤ w 0 * (δ / 2) + w 1 * (δ / 2) :=
        add_le_add (mul_le_mul_of_nonneg_left hp.le n0) (mul_le_mul_of_nonneg_left hq.le n1)
    _ < δ := by nlinarith

lemma isClosed_edges (hR : R.Finite) : IsClosed (⋃ e ∈ R, segment ℝ e.1 e.2) :=
  hR.isClosed_biUnion fun e _ => by
    rw [segment_eq_image]; exact (isCompact_Icc.image (by fun_prop)).isClosed

/-- A continuous function that is positive at `0` is positive close to it. -/
lemma ev_pos {f : ℝ → ℝ} (hf : Continuous f) (h : 0 < f 0) : ∀ᶠ ε in 𝓝[>] (0 : ℝ), 0 < f ε :=
  (hf.continuousAt.eventually (lt_mem_nhds h)).filter_mono nhdsWithin_le_nhds

lemma ev_dist (b z : Fin 3 → ℝ) {η : ℝ} (hη : 0 < η) : ∀ᶠ ε in 𝓝[>] (0 : ℝ), dist (pt b z ε) b < η := by
  have := ev_pos (f := fun ε => η - dist (pt b z ε) b) (by unfold pt; fun_prop) (by simpa using hη)
  exact this.mono fun ε h => sub_pos.1 h

/-! ## Coordinates -/

lemma pt_bc (p q : Fin 4 → ℝ) (κ : ℝ) :
    pt (bc a b u v p) (bc a b u v q) κ = bc a b u v fun i => (1 - κ) * p i + κ * q i := by
  unfold pt bc; module

lemma Corner.clean1 (h : Corner R a b m d z) {p q x : Fin 4 → ℝ} (hp : Bary p) (hq : Bary q)
    (hx : Bary x) (p3 : p 3 = 0) (q3 : q 3 = 0) (x3 : x 3 = 0) (H : TS p q x e1 e1) :
    Clean (bc b a m d p) (bc b a m d q) (bc b a m d x) R := by
  have key : ∀ {w}, Bary w → w 3 = 0 → bc b a m d w ∈ convexHull ℝ {a, b, m} := by
    intro w hw w3
    refine mem_tri.2 ⟨w 1, w 0, w 2, hw.nonneg _, hw.nonneg _, hw.nonneg _, by linarith [hw.sum], ?_⟩
    unfold bc; rw [w3]; module
  intro f hf y hy hy'
  have hy1 : y = a := h.near1 f hf y (convexHull_min (by
    rintro _ (rfl | rfl | rfl)
    exacts [key hp p3, key hq q3, key hx x3]) (convex_convexHull ℝ _) hy) hy'
  refine H.meet h.ind hp hq hx bary1 bary1 y hy ?_
  rw [hy1, bc1]; exact left_mem_segment ℝ _ _

/-! ## Computing with coordinates -/

set_option hygiene false in
/-- Read an equation between points, coordinate by coordinate. -/
macro "coords" : tactic => `(tactic|
  (intro x y w δ η hx hy hw hd he hs hs' K
   have k1 := K 1
   have k2 := K 2
   have k3 := K 3
   clear K
   simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
     mul_one, add_zero, zero_add] at k1 k2 k3))

set_option hygiene false in
/-- Read an equation between a point of the tetrahedron and a point of an edge. -/
macro "coords4" : tactic => `(tactic|
  (intro w hw δ η hd he hs' K
   have n0 := hw.nonneg 0
   have n1 := hw.nonneg 1
   have n2 := hw.nonneg 2
   have n3 := hw.nonneg 3
   have hs := hw.sum
   have k1 := K 1
   have k2 := K 2
   have k3 := K 3
   clear K
   simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
     mul_one, add_zero, zero_add] at k1 k2 k3))

lemma zero_of_mul' {x A : ℝ} (hA : 0 < A) (h : A * x = 0) : x = 0 :=
  (mul_eq_zero.1 h).resolve_left hA.ne'

/-- The tetrahedron with corners `p, q, e2, e3` meets the edge `(s, t)` only in `p` or `q`. -/
def TE (p q s t : Fin 4 → ℝ) : Prop :=
  ∀ w, Bary w → ∀ δ η : ℝ, 0 ≤ δ → 0 ≤ η → δ + η = 1 →
    (∀ i, w 0 * p i + w 1 * q i + w 2 * e2 i + w 3 * e3 i = δ * s i + η * t i) →
    (w 1 = 0 ∧ w 2 = 0 ∧ w 3 = 0) ∨ (w 0 = 0 ∧ w 2 = 0 ∧ w 3 = 0)

lemma bc_two (p q w : Fin 4 → ℝ) : bc (bc a b u v p) (bc a b u v q) u v w =
    bc a b u v fun i => w 0 * p i + w 1 * q i + w 2 * e2 i + w 3 * e3 i := by
  simp only [bc, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; module

lemma TE.meet (h : Ind a b u v) {p q s t : Fin 4 → ℝ} (hp : Sum1 p) (hq : Sum1 q) (hs : Sum1 s)
    (ht : Sum1 t) (H : TE p q s t) {w : Fin 4 → ℝ} (hw : Bary w)
    (hz : bc (bc a b u v p) (bc a b u v q) u v w ∈ segment ℝ (bc a b u v s) (bc a b u v t)) :
    bc (bc a b u v p) (bc a b u v q) u v w = bc a b u v p ∨
      bc (bc a b u v p) (bc a b u v q) u v w = bc a b u v q := by
  obtain ⟨δ, η, g1, g2, g3, g4⟩ := hz
  have hw1 := hw.sum
  unfold Sum1 at hp hq hs ht
  have key := h.eq (w := fun i => w 0 * p i + w 1 * q i + w 2 * e2 i + w 3 * e3 i)
    (w' := fun i => δ * s i + η * t i)
    (by simp only [e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
        linear_combination w 0 * hp + w 1 * hq - δ * hs - η * ht + hw1 - g3)
    (by rw [← bc_two, ← g4]; unfold bc; module)
  rcases H w hw δ η g1 g2 g3 key with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · left; conv_lhs => rw [bc, h1, h2, h3, show w 0 = 1 by linarith]
    module
  · right; conv_lhs => rw [bc, h1, h2, h3, show w 1 = 1 by linarith]
    module

/-- The stabilisation in a tetrahedron. -/
def TetForm (L L' : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∃ (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b u v : Fin 3 → ℝ) (L₁ L₁' : PolygonalLink ℝ (Fin 3 → ℝ)),
    GoodEquiv L L₁ ∧ GoodEquiv L' L₁' ∧ Tet S a b u v ∧ L₁.dedges = insert (a, b) S ∧
      L₁'.dedges = insert (a, u) (insert (u, v) (insert (v, b) S))

end QOU.MathlibExt.PL
