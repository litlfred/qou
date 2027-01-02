/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant
import BraidKnotOctonion.Topology.PL.TriangleComplex
import BraidKnotOctonion.Topology.Surface.SeifertMatrix

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The Seifert matrix of a polygonal surface with a curve system

## Vertex moves preserve `lk`

`lk_setV`: replacing the vertex `P.v i` by `z` does not change `lk P Q` when the two triangles
`u y z` and `y z w` (with `u, y, w` the vertices `i - 1, i, i + 1`) miss `Q`. This is the
`lk`-level form of `lkCone_setV_left`, with no general-position hypothesis on `P`, `Q` or `z`.

## The Seifert matrix

A `SeifertSystem k` is an embedded triangle complex `S` in `ℝ³` (the surface), `k` closed
polygons `curve i` lying on `S`, and `k` closed polygons `pushoff i` missing `S`. Its
**Seifert matrix** is

    V i j = lk (curve i) (pushoff j).

Every entry is the linking number of two *disjoint* polygons (`curve_disjoint_pushoff`): a curve
lies on `S` and a push-off misses `S`. This is the point of carrying the surface.

## What is a THEOREM here

* `lk_setV` — vertex-move invariance of `lk`.
* `curve_disjoint_pushoff` — the entries are linking numbers of disjoint polygons.
* `seifertMatrix_transpose_apply` — `Vᵀ i j = lk (pushoff i) (curve j)`.
* `seifertMatrix_setCurveV` — moving one vertex of a curve, within the surface and with both
  triangles missing every push-off, does not change the Seifert matrix.
* `SeifertSystem.genus_bound_algebraic` — for `k = 2g` and `det (V - Vᵀ) = ±1`, the conclusions
  of `QOU.MathlibExt.Surface.seifert_genus_bound_algebraic` for `Δ_V(t) = det (t V - Vᵀ)`.

## What is not here

The data of a `SeifertSystem` does not say that `∂S` is a given link, that the curves form a
basis of `H₁(S)`, or that `pushoff i` is the push-off of `curve i` along the positive normal.
Accordingly `det (V - Vᵀ) = ±1` is a hypothesis (`hJ`), not derived: deriving it needs the
geometric identity `lk (a, b⁺) - lk (a⁺, b) = a · b` together with a symplectic curve basis.
-/

namespace QOU.MathlibExt.PL

open Finset Polygon Metric Set Filter Topology

local notation "E3" => Fin 3 → ℝ

/-! ## Vertex moves -/

section VertexMove

variable (P Q : Polygon ℝ E3)

/-- **Moving one vertex of `P` does not change `lk`** when both triangles of the move miss `Q`. -/
theorem lk_setV (i : Fin (P.n + 1)) (z : E3) (h : Disjoint P.carrier Q.carrier)
    (h' : Disjoint (P.setV i z).carrier Q.carrier)
    (t1 : Disjoint (convexHull ℝ {P.v i, z, P.v (P.next i)}) Q.carrier)
    (t2 : Disjoint (convexHull ℝ {P.v (P.prev i), P.v i, z}) Q.carrier) :
    lk (P.setV i z) Q = lk P Q := by
  obtain ⟨ε1, hε1, s1⟩ := lk_spec P Q h
  obtain ⟨ε2, hε2, s2⟩ := lk_spec _ Q h'
  obtain ⟨δ1, hδ1, hT1⟩ := t1.exists_thickenings
    ((Set.toFinite _).isCompact_convexHull ℝ) Q.isClosed_carrier
  obtain ⟨δ2, hδ2, hT2⟩ := t2.exists_thickenings
    ((Set.toFinite _).isCompact_convexHull ℝ) Q.isClosed_carrier
  set η := min (min ε1 ε2) (min δ1 δ2) with hη
  have hη0 : 0 < η := lt_min (lt_min hε1 hε2) (lt_min hδ1 hδ2)
  have hη1 : η ≤ ε1 := (min_le_left _ _).trans (min_le_left _ _)
  have hη2 : η ≤ ε2 := (min_le_left _ _).trans (min_le_right _ _)
  have hηd1 : η ≤ δ1 := (min_le_right _ _).trans (min_le_left _ _)
  have hηd2 : η ≤ δ2 := (min_le_right _ _).trans (min_le_right _ _)
  -- the base configuration, with one extra point (`none`) for `z`
  let X : Option (Idx P.n Q.n) → E3 := fun a => match a with
    | none => z
    | some b => baseConf P Q 0 b
  obtain ⟨t, ht, hd⟩ := exists_generalPosition_near X hη0
  have dt : ∀ a, dist (t a) (X a) < η := fun a => by
    rw [dist_comm]; exact (dist_le_pi_dist X t a).trans_lt hd
  let cP : Idx P.n Q.n → E3 := t ∘ some
  let g : Idx P.n Q.n → Option (Idx P.n Q.n) := Function.update some (some (.inl i)) none
  have hg : Function.Injective g := by
    intro a b hab
    by_cases ha : a = some (.inl i) <;> by_cases hb : b = some (.inl i)
    · rw [ha, hb]
    · simp [g, ha, hb, Function.update_of_ne] at hab
    · simp [g, ha, hb, Function.update_of_ne] at hab
    · simpa [g, ha, hb, Function.update_of_ne] using hab
  have hcP : GeneralPosition cP := ht.comp (Option.some_injective _)
  have hcP' : GeneralPosition (t ∘ g) := ht.comp hg
  have eg : t ∘ g = Function.update cP (some (.inl i)) (t none) := by
    funext a
    by_cases ha : a = some (.inl i)
    · subst ha; simp [g]
    · simp [g, cP, ha, Function.update_of_ne]
  have nP : Near P Q ε1 cP :=
    ⟨fun k => (dt (some (some (.inl k)))).trans_le hη1,
      fun j => (dt (some (some (.inr j)))).trans_le hη1⟩
  have nP' : Near (P.setV i z) Q ε2 (t ∘ g) := by
    refine ⟨fun k => ?_, fun j => ?_⟩
    · rw [eg]
      by_cases hk : k = i
      · rw [hk]
        simp only [Polygon.setV, Function.update_self]
        exact (dt none).trans_le hη2
      · rw [Function.update_of_ne (by simpa using hk)]
        simp only [Polygon.setV, Function.update_of_ne hk]
        exact (dt (some (some (.inl k)))).trans_le hη2
    · rw [eg, Function.update_of_ne (by simp)]
      exact (dt (some (some (.inr j)))).trans_le hη2
  rw [s1 cP hcP nP, s2 _ hcP' nP']
  change lkConeV P Q (t ∘ g) = lkConeV P Q cP
  rw [eg, lkConeV_update_inl, lkConeV]
  have key := lkCone_setV_left (cP none) (t none) (P.withV fun k => cP (some (.inl k)))
    (Q.withV fun j => cP (some (.inr j))) i
  simp only [Polygon.withV_v, Polygon.withV_next, Polygon.withV_prev] at key
  -- closeness of the moved points to the two triangles and to `Q`
  have mem : ∀ {δ : ℝ} {A : Set E3} {p s : E3}, s ∈ A → dist p s < δ → p ∈ thickening δ A :=
    fun hs hp => mem_thickening_iff.2 ⟨_, hs, hp⟩
  have seg : ∀ {δ : ℝ}, η ≤ δ → ∀ j, segment ℝ (cP (some (.inr j))) (cP (some (.inr (Q.next j))))
      ⊆ thickening δ Q.carrier := fun hδ j =>
    (((convex_segment _ _).thickening _).segment_subset
      (mem (s := Q.v j) (left_mem_segment ℝ _ _) ((dt (some (some (.inr j)))).trans_le hδ))
      (mem (s := Q.v (Q.next j)) (right_mem_segment ℝ _ _)
        ((dt (some (some (.inr (Q.next j))))).trans_le hδ))).trans
      (thickening_subset_of_subset _ (Q.edge_subset_carrier j))
  refine key (fun j => ?_) (fun j => ?_) (fun j => ?_) (fun j => ?_)
  · exact genPos6_of_generalPosition ht (i0 := some (some (.inr j)))
      (i1 := some (some (.inr (Q.next j)))) (i2 := some none) (i3 := some (some (.inl i)))
      (i4 := none) (i5 := some (some (.inl (P.next i))))
      (by simp [List.nodup_cons, (P.next_ne _).symm, (Q.next_ne _).symm])
  · have hull : convexHull ℝ {cP (some (.inl i)), t none, cP (some (.inl (P.next i)))} ⊆
        thickening δ1 (convexHull ℝ {P.v i, z, P.v (P.next i)}) :=
      convexHull_min
        (triple_sub (mem (s := P.v i) (subset_convexHull ℝ _ (by simp))
            ((dt (some (some (.inl i)))).trans_le hηd1))
          (mem (s := z) (subset_convexHull ℝ _ (by simp)) ((dt none).trans_le hηd1))
          (mem (s := P.v (P.next i)) (subset_convexHull ℝ _ (by simp))
            ((dt (some (some (.inl (P.next i))))).trans_le hηd1)))
        ((convex_convexHull ℝ _).thickening _)
    exact not_crosses_of_disjoint (fun _ hx => hx.ne'.isUnit)
      (hT1.mono hull (seg hηd1 j)).symm
  · exact genPos6_of_generalPosition ht (i0 := some (some (.inr j)))
      (i1 := some (some (.inr (Q.next j)))) (i2 := some none)
      (i3 := some (some (.inl (P.prev i)))) (i4 := some (some (.inl i))) (i5 := none)
      (by simp [List.nodup_cons, P.prev_ne, (Q.next_ne _).symm])
  · have hull : convexHull ℝ {cP (some (.inl (P.prev i))), cP (some (.inl i)), t none} ⊆
        thickening δ2 (convexHull ℝ {P.v (P.prev i), P.v i, z}) :=
      convexHull_min
        (triple_sub (mem (s := P.v (P.prev i)) (subset_convexHull ℝ _ (by simp))
            ((dt (some (some (.inl (P.prev i))))).trans_le hηd2))
          (mem (s := P.v i) (subset_convexHull ℝ _ (by simp))
            ((dt (some (some (.inl i)))).trans_le hηd2))
          (mem (s := z) (subset_convexHull ℝ _ (by simp)) ((dt none).trans_le hηd2)))
        ((convex_convexHull ℝ _).thickening _)
    exact not_crosses_of_disjoint (fun _ hx => hx.ne'.isUnit)
      (hT2.mono hull (seg hηd2 j)).symm

end VertexMove

/-! ## Seifert systems -/

/-- A **Seifert system**: an embedded triangle complex `S` in `ℝ³`, `k` closed polygons on `S`
and `k` closed polygons off `S`. -/
structure SeifertSystem (k : ℕ) where
  /-- Vertex type of the surface. -/
  V : Type
  [fin : Fintype V]
  [dec : DecidableEq V]
  /-- The triangulated surface. -/
  K : TriComplex V
  /-- Its vertex positions. -/
  f : V → E3
  embedded : K.Embedded f
  /-- The curves on the surface. -/
  curve : Fin k → Polygon ℝ E3
  /-- The push-offs. -/
  pushoff : Fin k → Polygon ℝ E3
  curve_on : ∀ i, (curve i).carrier ⊆ K.carrier f
  pushoff_off : ∀ i, Disjoint (pushoff i).carrier (K.carrier f)

namespace SeifertSystem

variable {k : ℕ} (S : SeifertSystem k)

attribute [instance] SeifertSystem.fin SeifertSystem.dec

/-- The surface point set. -/
def surface : Set E3 := S.K.carrier S.f

/-- **A curve and a push-off are disjoint**, so every entry is a genuine linking number. -/
theorem curve_disjoint_pushoff (i j : Fin k) :
    Disjoint (S.curve i).carrier (S.pushoff j).carrier :=
  ((S.pushoff_off j).mono_right (S.curve_on i)).symm

/-- **The Seifert matrix** `V i j = lk (curve i) (pushoff j)`. -/
noncomputable def seifertMatrix : Matrix (Fin k) (Fin k) ℤ :=
  fun i j => lk (S.curve i) (S.pushoff j)

theorem seifertMatrix_apply (i j : Fin k) : S.seifertMatrix i j = lk (S.curve i) (S.pushoff j) :=
  rfl

theorem seifertMatrix_transpose_apply (i j : Fin k) :
    S.seifertMatrix.transpose i j = lk (S.pushoff i) (S.curve j) := by
  rw [Matrix.transpose_apply, seifertMatrix_apply, lk_symm]

/-- The system with the `i`-th curve replaced by `P`, given that `P` lies on the surface. -/
def setCurve (i : Fin k) (P : Polygon ℝ E3) (hP : P.carrier ⊆ S.K.carrier S.f) : SeifertSystem k :=
  { S with
    curve := Function.update S.curve i P
    curve_on := fun j => by
      by_cases hj : j = i
      · subst hj; simpa using hP
      · rw [Function.update_of_ne hj]; exact S.curve_on j }

/-- **Moving a vertex of a curve within the surface** does not change the Seifert matrix,
when both triangles of the move miss every push-off. -/
theorem seifertMatrix_setCurveV (i : Fin k) (a : Fin ((S.curve i).n + 1)) (z : E3)
    (hon : ((S.curve i).setV a z).carrier ⊆ S.K.carrier S.f)
    (t1 : ∀ j, Disjoint (convexHull ℝ {(S.curve i).v a, z, (S.curve i).v ((S.curve i).next a)})
      (S.pushoff j).carrier)
    (t2 : ∀ j, Disjoint (convexHull ℝ {(S.curve i).v ((S.curve i).prev a), (S.curve i).v a, z})
      (S.pushoff j).carrier) :
    (S.setCurve i _ hon).seifertMatrix = S.seifertMatrix := by
  ext i' j
  simp only [seifertMatrix_apply, setCurve]
  by_cases hi : i' = i
  · subst hi
    rw [Function.update_self]
    exact lk_setV _ _ a z (S.curve_disjoint_pushoff i' j)
      (((S.pushoff_off j).mono_right hon).symm) (t1 j) (t2 j)
  · rw [Function.update_of_ne hi]

open QOU.MathlibExt.Surface in
/-- **The algebraic genus bound for a Seifert system.** For `2g` curves whose Seifert matrix
`V` has `det (V - Vᵀ) = ±1`, the polynomial `Δ_V(t) = det (t V - Vᵀ)` is nonzero, has degree
span at most `2g`, its coefficients of `t^{2g}` and `t⁰` are `det V`, and when `det V ≠ 0` its
span is exactly `2g` with leading and trailing coefficient `det V`. -/
theorem genus_bound_algebraic {g : ℕ} (S : SeifertSystem (2 * g))
    (hJ : (S.seifertMatrix - S.seifertMatrix.transpose).det = 1 ∨
      (S.seifertMatrix - S.seifertMatrix.transpose).det = -1) :
    seifertAlex S.seifertMatrix ≠ 0 ∧
    (seifertAlex S.seifertMatrix).natDegree - (seifertAlex S.seifertMatrix).natTrailingDegree
      ≤ 2 * g ∧
    (seifertAlex S.seifertMatrix).coeff (2 * g) = S.seifertMatrix.det ∧
    (seifertAlex S.seifertMatrix).coeff 0 = S.seifertMatrix.det ∧
    (S.seifertMatrix.det ≠ 0 →
      (seifertAlex S.seifertMatrix).natDegree = 2 * g ∧
      (seifertAlex S.seifertMatrix).natTrailingDegree = 0 ∧
      (seifertAlex S.seifertMatrix).leadingCoeff = S.seifertMatrix.det ∧
      (seifertAlex S.seifertMatrix).trailingCoeff = S.seifertMatrix.det) :=
  seifert_genus_bound_algebraic g S.seifertMatrix (by rcases hJ with h | h <;> rw [h] <;> decide)

end SeifertSystem

end QOU.MathlibExt.PL
