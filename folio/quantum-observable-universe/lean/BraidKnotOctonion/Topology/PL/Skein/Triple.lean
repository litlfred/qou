/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Affine

set_option autoImplicit false

/-!
# Three links that differ at one crossing

Let `a, b, c, d` be the corners of a tetrahedron. The strands `[a, b]` and `[c, d]` pass each other there.
Let `m = c + d - (a + b) / 2`: the middle of `[a, b]`, reflected in the middle of `[c, d]`. The strand
`a, m, b` passes `[c, d]` on the other side. The strands `[a, d]` and `[c, b]` do not cross: they are the
smoothing that follows the directions. A **skein triple** consists of three links that agree outside of
the convex hull of these five points and look like this inside (`SkeinTriple`).

A skein triple can be moved, without changing the link types, so that the axis is far away and all
strands inside run round it in the positive direction (`SkeinTriple.exists_position`). In this
position `a` and `c` are at the same place `-1` along the direction of running, `b` and `d` at the place
`1`, and the strands change sides: `a` is farther from the axis than `c`, and `b` nearer than `d`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

/-- The turning point of the strand from `a` to `b` on the other side of `[c, d]`. -/
noncomputable def turnPt (a b c d : Fin 3 → ℝ) : Fin 3 → ℝ := c + d - (1 / 2 : ℝ) • (a + b)

/-- The corners of a crossing. -/
def crossPts (a b c d : Fin 3 → ℝ) : Set (Fin 3 → ℝ) := {a, b, c, d, turnPt a b c d}

/-- **Three links that differ at one crossing.** -/
structure SkeinTriple (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b c d : Fin 3 → ℝ)
    (P N O : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop where
  /-- The four points are the corners of a tetrahedron. -/
  indep : ∀ u v w : ℝ, u • (b - a) + v • (d - c) + w • (a - c) = 0 → u = 0 ∧ v = 0 ∧ w = 0
  /-- The rest of the links meets the crossing only in its four ends. -/
  clean : ∀ e ∈ S, segment ℝ e.1 e.2 ∩ convexHull ℝ (crossPts a b c d) ⊆ {a, b, c, d}
  /-- The strand from `a` to `b` passes straight. -/
  pass : P.dedges = S ∪ {(a, b), (c, d)}
  /-- It passes on the other side. -/
  other : N.dedges = S ∪ {(a, turnPt a b c d), (turnPt a b c d, b), (c, d)}
  /-- The smoothing. -/
  smooth : O.dedges = S ∪ {(a, d), (c, b)}

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c d : Fin 3 → ℝ}
  {P N O : PolygonalLink ℝ (Fin 3 → ℝ)} {g : (Fin 3 → ℝ) → Fin 3 → ℝ}

lemma Aff.comb (hg : Aff g) (a b c d : Fin 3 → ℝ) :
    g (turnPt a b c d) = turnPt (g a) (g b) (g c) (g d) := by
  have h1 : g ((1 / 2 : ℝ) • (a + b)) = (1 / 2 : ℝ) • (g a + g b) := by
    have := hg a b (1 / 2)
    rw [show (1 / 2 : ℝ) • (a + b) = (1 - 1 / 2 : ℝ) • a + (1 / 2 : ℝ) • b by module, this]; module
  have h2 : g ((1 / 2 : ℝ) • (c + d)) = (1 / 2 : ℝ) • (g c + g d) := by
    have := hg c d (1 / 2)
    rw [show (1 / 2 : ℝ) • (c + d) = (1 - 1 / 2 : ℝ) • c + (1 / 2 : ℝ) • d by module, this]; module
  have h3 := hg ((1 / 2 : ℝ) • (a + b)) ((1 / 2 : ℝ) • (c + d)) 2
  rw [h1, h2] at h3
  unfold turnPt
  rw [show c + d - (1 / 2 : ℝ) • (a + b) =
    (1 - 2 : ℝ) • ((1 / 2 : ℝ) • (a + b)) + (2 : ℝ) • ((1 / 2 : ℝ) • (c + d)) by module, h3]
  module

/-- Affine maps respect segments. -/
lemma Aff.image_segment (hg : Aff g) (a b : Fin 3 → ℝ) :
    g '' segment ℝ a b = segment ℝ (g a) (g b) := by
  ext z
  constructor
  · rintro ⟨y, ⟨u, v, h0, h1, h2, rfl⟩, rfl⟩
    obtain rfl : u = 1 - v := by linarith
    exact ⟨1 - v, v, h0, h1, h2, (hg a b v).symm⟩
  · rintro ⟨u, v, h0, h1, h2, rfl⟩
    obtain rfl : u = 1 - v := by linarith
    exact ⟨_, ⟨1 - v, v, h0, h1, h2, rfl⟩, hg a b v⟩

/-- A bijective affine map moves a skein triple to a skein triple. -/
theorem SkeinTriple.moved (h : SkeinTriple S a b c d P N O) (l : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ))
    (w : Fin 3 → ℝ) (hg : g = fun v => l v + w) {P' N' O' : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hP : Moved g P P') (hN : Moved g N N') (hO : Moved g O O') :
    SkeinTriple (Prod.map g g '' S) (g a) (g b) (g c) (g d) P' N' O' := by
  have ha : Aff g := by subst hg; intro a b u; simp only [map_add, map_smul]; module
  have hi : Function.Injective g := by
    subst hg; intro x y e; exact l.injective (add_right_cancel e)
  have him : g '' convexHull ℝ (crossPts a b c d) =
      convexHull ℝ (crossPts (g a) (g b) (g c) (g d)) := by
    let G : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ) :=
      { toFun := g
        linear := l.toLinearMap
        map_vadd' := fun p v => by subst hg; simp only [vadd_eq_add, map_add]; exact add_assoc _ _ _ }
    have hG : ⇑G = g := rfl
    rw [← hG, AffineMap.image_convexHull, hG]
    simp only [crossPts, image_insert_eq, image_singleton, ← ha.comb]
  refine ⟨fun u v x e => h.indep u v x (l.injective ?_), ?_, ?_, ?_, ?_⟩
  · subst hg
    simp only [map_add, map_sub, map_smul, map_zero]
    rw [← e]; module
  · rintro _ ⟨e, he, rfl⟩ z ⟨hz, hz'⟩
    simp only [Prod.map_fst, Prod.map_snd] at hz
    rw [← ha.image_segment] at hz
    rw [← him] at hz'
    obtain ⟨y, hy, rfl⟩ := hz
    obtain ⟨y', hy', e'⟩ := hz'
    obtain rfl := hi e'
    rcases h.clean e he ⟨hy, hy'⟩ with rfl | rfl | rfl | rfl <;> simp
  · rw [hP, h.pass, image_union]; simp [image_insert_eq]
  · rw [hN, h.other, image_union]; simp [image_insert_eq, ha.comb]
  · rw [hO, h.smooth, image_union]; simp [image_insert_eq]

/-- **The position of a crossing**: it lies far from the axis, `r` away, and its strands run round
the axis from `-1` to `1`. -/
structure Positioned (r : ℝ) (a b c d : Fin 3 → ℝ) : Prop where
  a1 : a 1 = -1
  c1 : c 1 = -1
  b1 : b 1 = 1
  d1 : d 1 = 1
  ac : a 0 - c 0 = 1
  db : d 0 - b 0 = 1
  far : r < a 0 ∧ r < b 0 ∧ r < c 0 ∧ r < d 0 ∧ r < turnPt a b c d 0

/-- **A skein triple can be put into position**, as far from the axis as we like. -/
theorem SkeinTriple.exists_position (h : SkeinTriple S a b c d P N O) (r : ℝ) :
    ∃ S' a' b' c' d' P' N' O', SkeinTriple S' a' b' c' d' P' N' O' ∧ Positioned r a' b' c' d' ∧
      DeltaEquiv P P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  -- the directions of the tetrahedron are a basis; prescribe two functionals on it
  have hli : LinearIndependent ℝ ![b - a, d - c, a - c] := by
    rw [Fintype.linearIndependent_iff]
    intro x hx
    rw [Fin.sum_univ_three] at hx
    obtain ⟨h0, h1, h2⟩ := h.indep _ _ _ hx
    intro i; fin_cases i
    · exact h0
    · exact h1
    · exact h2
  let B := basisOfLinearIndependentOfCardEqFinrank hli (by simp)
  have hB : ∀ i, B i = ![b - a, d - c, a - c] i := fun i => by simp [B]
  have fv : ∀ x : Fin 3 → ℝ, (B.constr ℝ x (b - a) = x 0) ∧ (B.constr ℝ x (d - c) = x 1) ∧
      (B.constr ℝ x (a - c) = x 2) := fun x => by
    refine ⟨?_, ?_, ?_⟩
    · have := B.constr_basis ℝ x 0; rwa [hB] at this
    · have := B.constr_basis ℝ x 1; rwa [hB] at this
    · have := B.constr_basis ℝ x 2; rwa [hB] at this
  -- `f`: `a - c ↦ 1`, `b - d ↦ -1`; `k`: both strands go from `-1` to `1`
  obtain ⟨f0, f1, f2⟩ := fv ![-1, 1, 1]
  obtain ⟨k0, k1, k2⟩ := fv ![2, 2, 0]
  set f := B.constr ℝ ![(-1 : ℝ), 1, 1]
  set k := B.constr ℝ ![(2 : ℝ), 2, 0]
  obtain ⟨l, hl, l0, l1⟩ := exists_movable (f := f) (h := k)
    (fun e => by rw [e] at k0; simp at k0)
    (fun x e => by
      rw [e] at f0 f1
      simp only [LinearMap.smul_apply, k0, k1, smul_eq_mul] at f0 f1
      simp at f0 f1; linarith)
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, map_sub] at f0 f1 f2 k0 k1 k2
  obtain ⟨R, hR⟩ : ∃ R : ℝ, r < l a 0 + R ∧ r < l b 0 + R ∧ r < l c 0 + R ∧ r < l d 0 + R ∧
      r < turnPt (l a) (l b) (l c) (l d) 0 + R := by
    refine ⟨|r| + |l a 0| + |l b 0| + |l c 0| + |l d 0| + |turnPt (l a) (l b) (l c) (l d) 0| + 1,
      ?_, ?_, ?_, ?_, ?_⟩ <;>
    · have := le_abs_self r
      have := neg_abs_le (l a 0); have := neg_abs_le (l b 0); have := neg_abs_le (l c 0)
      have := neg_abs_le (l d 0); have := neg_abs_le (turnPt (l a) (l b) (l c) (l d) 0)
      have := abs_nonneg (l a 0); have := abs_nonneg (l b 0); have := abs_nonneg (l c 0)
      have := abs_nonneg (l d 0); have := abs_nonneg (turnPt (l a) (l b) (l c) (l d) 0)
      linarith
  set w : Fin 3 → ℝ := ![R, -1 - k a, 0] with hw
  set g : (Fin 3 → ℝ) → Fin 3 → ℝ := fun v => l v + w with hg
  have ha : Aff g := by intro a b u; simp only [hg, map_add, map_smul]; module
  have hi : Function.Injective g := fun x y e => l.injective (add_right_cancel e)
  have eqv : ∀ {L K}, Moved g L K → DeltaEquiv L K := fun {L K} hK => by
    obtain ⟨M, hM⟩ := exists_moved (aff_linear l) l.injective L
    refine Relation.EqvGen.trans _ _ _ (hl.deltaEquiv hM) (Moved.deltaEquiv_add (w := w) ?_)
    rw [Moved, hK, hM, ← image_comp]; rfl
  obtain ⟨P', hP⟩ := exists_moved ha hi P
  obtain ⟨N', hN⟩ := exists_moved ha hi N
  obtain ⟨O', hO⟩ := exists_moved ha hi O
  have g0 : ∀ v, g v 0 = l v 0 + R := fun v => rfl
  have g1 : ∀ v, g v 1 = k v - k a - 1 := fun v => by
    have : g v 1 = l v 1 + (-1 - k a) := rfl
    rw [this, l1]; ring
  refine ⟨_, _, _, _, _, P', N', O', h.moved l w hg hP hN hO, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, eqv hP,
    eqv hN, eqv hO⟩
  · rw [g1]; ring
  · rw [g1]; linarith
  · rw [g1]; linarith
  · rw [g1]; linarith
  · rw [g0, g0, l0, l0]; linarith
  · rw [g0, g0, l0, l0]; linarith
  · refine ⟨by rw [g0]; exact hR.1, by rw [g0]; exact hR.2.1, by rw [g0]; exact hR.2.2.1,
      by rw [g0]; exact hR.2.2.2.1, ?_⟩
    have e : turnPt (g a) (g b) (g c) (g d) 0 = turnPt (l a) (l b) (l c) (l d) 0 + R := by
      simp [turnPt, g0]; ring
    rw [e]; exact hR.2.2.2.2

/-- Coordinate `1` of the turning point is `0`. -/
lemma Positioned.m1 {r : ℝ} (h : Positioned r a b c d) : turnPt a b c d 1 = 0 := by
  simp [turnPt, h.a1, h.b1, h.c1, h.d1]

/-- **All strands of a crossing in position turn positively.** -/
theorem Positioned.turns {r : ℝ} (hr : 0 ≤ r) (h : Positioned r a b c d) :
    0 < turn a b ∧ 0 < turn c d ∧ 0 < turn a (turnPt a b c d) ∧ 0 < turn (turnPt a b c d) b ∧
      0 < turn a d ∧ 0 < turn c b := by
  obtain ⟨h0, h1, h2, h3, h4⟩ := h.far
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [turn, h.a1, h.b1, h.c1, h.d1, h.m1] <;> linarith

end QOU.MathlibExt.PL
