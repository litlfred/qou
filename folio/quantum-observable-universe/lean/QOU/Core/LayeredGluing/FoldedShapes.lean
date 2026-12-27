import QOU.Core.LayeredGluing.FoldedEdges
import QOU.Core.LayeredGluing.Shapes

/-!
# Labels of the edges of the layered triangulation of a 2-bridge link

The labels of the edges are as for a cyclic word (`Labels`), but the layers are in a row. A fold glues the edge `d` in the middle of a surface to an
edge `o` beside it. In a further layer of thickness zero the relation of Ptolemy is `d * e = o * o + f * f` with an edge `d` below of length zero, so
the two edges that are glued have the squares `o²` and `-o²`. Written additively, `d = o + t` or `d = o - t`, where `t` stands for a square root
of `-1`.

So a fold changes the signs of the sides of the triangles at the vertices. The four punctures of the sphere get a sign by a linear form on
`(ℤ / 2)²` that is not zero on the slopes of the two folds. Its values on the slopes `a` and `b` are `α` and `β`. With this sign the sides fit together.

* `FoldedLabels`: the labels, the linear form, and the conditions at the two folds.
* `FoldedLabels.edgeSum_exponent`, `FoldedLabels.holonomy_exponent`: the exponents of the shape parameters add up to zero around every edge and along
  every closed normal curve.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer (the folded ends of a 2-bridge link).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {m : ℕ} {M : Type*} [AddCommGroup M]

/-- **Labels of the edges** of the folded layers of the word `w`, with values in an abelian group and the element `t` for a square root of `-1`. -/
structure FoldedLabels (w : Fin (m + 1) → Bool) (t : M) where
  /-- The edges with the first slope. -/
  a : ℕ → M
  /-- The edges with the second slope. -/
  b : ℕ → M
  /-- The edge below. -/
  d : ℕ → M
  /-- The edge above. -/
  e : ℕ → M
  /-- The sign of the first slope. -/
  α : ℕ → M
  /-- The sign of the second slope. -/
  β : ℕ → M
  a_next : ∀ i, a (i + 1) = bif letterAt w (i + 1) then a i else e i
  b_next : ∀ i, b (i + 1) = bif letterAt w (i + 1) then e i else b i
  d_next : ∀ i, d (i + 1) = bif letterAt w (i + 1) then b i else a i
  α_next : ∀ i, α (i + 1) = bif letterAt w (i + 1) then α i else α i + β i
  β_next : ∀ i, β (i + 1) = bif letterAt w (i + 1) then α i + β i else β i
  sign : t + t + (t + t) = 0
  α_sign : α 0 + α 0 = 0
  β_sign : β 0 + β 0 = 0
  bottom : d 0 = (bif letterAt w 0 then a 0 else b 0) + t ∨ d 0 = (bif letterAt w 0 then a 0 else b 0) + -t
  bottom_sign : (bif letterAt w 0 then β 0 else α 0) = t + t
  top : ∀ i, i + 1 = m → e i = (bif letterAt w m then a i else b i) + t ∨ e i = (bif letterAt w m then a i else b i) + -t
  top_sign : ∀ i, i + 1 = m → (bif letterAt w m then β i else α i) = t + t

/-- The side in the face `k` of the triangle at the vertex `v` of the tetrahedron `c`, for the labels and signs of a layer. -/
def sideOf (s A B D E α β : M) (c : Fin 2) (v k : Fin 4) : M :=
  ((bif isTop k then 0 else s) + lenOf A B D E (others v k).1 (others v k).2 - lenOf A B D E v (others v k).1 - lenOf A B D E v (others v k).2) +
    (![0, α] c + ![0, α + β, β, α] v)

theorem isTop_values : isTop 0 = true ∧ isTop 1 = true ∧ isTop 2 = false ∧ isTop 3 = false := ⟨rfl, rfl, rfl, rfl⟩

/-- The entries of a list of two. -/
theorem entries_two {α : Type*} (x y : α) : ![x, y] 0 = x ∧ ![x, y] 1 = y := ⟨rfl, rfl⟩

theorem eq_of_add {x y u : M} (hu : u = 0) (h : x = y + u) : x = y := by rw [h, hu, add_zero]

set_option maxHeartbeats 1000000 in
/-- A face between two layers changes the sign of the sides. -/
theorem sideOf_up {s A B D E α β : M} (hα : α + α = 0) (hβ : β + β = 0) (E' : M) (L : Bool) (c : Fin 2) {v k : Fin 4} (hv : v ≠ k)
    (hk : isTop k = true) :
    sideOf s (bif L then A else E) (bif L then E else B) (bif L then B else A) E' (bif L then α else α + β) (bif L then α + β else β)
      (cross L c k).1 ((cross L c k).2 v) ((cross L c k).2 k) = s + sideOf s A B D E α β c v k := by
  have hαβ : (α + α) + (β + β) = 0 := by rw [hα, hβ, add_zero]
  cases L <;> fin_cases k <;>
    first
    | exact absurd hk (by decide)
    | skip
  all_goals
    fin_cases c <;> fin_cases v <;>
      first
      | exact absurd rfl hv
      | skip
  all_goals
    simp only [sideOf, cross, lenOf, others, isTop_values, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, entries_four,
      cond_true, cond_false, entries_two]
    first
    | abel1
    | exact eq_of_add hα (by abel1)
    | exact eq_of_add hβ (by abel1)
    | exact eq_of_add hαβ (by abel1)
    | exact (eq_of_add hα (by abel1)).symm

set_option maxHeartbeats 1000000 in
/-- A fold changes the sign of the sides. Here `t` is the quotient of the labels of the two edges that are glued. -/
theorem sideOf_fold {t A B D E α β : M} (ht : t + t + (t + t) = 0) (hα : α + α = 0) (hβ : β + β = 0) (L : Bool)
    (h' : (bif L then β else α) = t + t) (c : Fin 2) {v k : Fin 4} (hv : v ≠ k)
    (h : (bif isTop k then E else D) = (bif L then A else B) + t) :
    sideOf (t + t) A B D E α β (fold L c k).1 ((fold L c k).2 v) ((fold L c k).2 k) = t + t + sideOf (t + t) A B D E α β c v k := by
  have hα' : t + t + (t + t) + (α + α) = 0 := by rw [ht, hα, add_zero]
  have hβ' : t + t + (t + t) + (β + β) = 0 := by rw [ht, hβ, add_zero]
  have hα'' : t + t + (t + t) - (α + α) = 0 := by rw [ht, hα, sub_zero]
  cases L <;> fin_cases k <;> simp only [isTop_values, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
    cond_true, cond_false] at h h' <;> subst h h'
  all_goals
    fin_cases c <;> fin_cases v <;>
      first
      | exact absurd rfl hv
      | skip
  all_goals
    simp only [sideOf, fold, otherFace, cross, lenOf, others, isTop_values, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, entries_four,
      cond_true, cond_false, if_true, if_false, Bool.false_eq_true, entries_two]
    first
    | abel1
    | exact eq_of_add ht (by abel1)
    | exact (eq_of_add ht (by abel1)).symm
    | exact eq_of_add hα (by abel1)
    | exact (eq_of_add hα (by abel1)).symm
    | exact eq_of_add hβ (by abel1)
    | exact (eq_of_add hβ (by abel1)).symm
    | exact eq_of_add hα' (by abel1)
    | exact (eq_of_add hα' (by abel1)).symm
    | exact eq_of_add hβ' (by abel1)
    | exact (eq_of_add hβ' (by abel1)).symm
    | exact eq_of_add hα'' (by abel1)
    | exact (eq_of_add hα'' (by abel1)).symm

namespace FoldedLabels

variable {w : Fin (m + 1) → Bool} {t : M} (ℓ : FoldedLabels w t)

/-- The exponents of the shape parameters. -/
def exponent (x : Fin (m * 2) × Fin 3) : M :=
  let i := (finProdFinEquiv.symm x.1).1
  ![t + t + 2 • ℓ.b i - 2 • ℓ.a i, 2 • ℓ.a i - ℓ.d i - ℓ.e i, ℓ.d i + ℓ.e i - 2 • ℓ.b i] x.2

/-- The side in the face `k` of the triangle at the vertex `v`. -/
def side (x : Fin (m * 2)) (v k : Fin 4) : M :=
  let i := (finProdFinEquiv.symm x).1
  sideOf (t + t) (ℓ.a i) (ℓ.b i) (ℓ.d i) (ℓ.e i) (ℓ.α i) (ℓ.β i) (finProdFinEquiv.symm x).2 v k

/-- The signs of the slopes have order two in every layer. -/
theorem signs (i : ℕ) : ℓ.α i + ℓ.α i = 0 ∧ ℓ.β i + ℓ.β i = 0 := by
  induction i with
  | zero => exact ⟨ℓ.α_sign, ℓ.β_sign⟩
  | succ i ih =>
    have h : ℓ.α i + ℓ.β i + (ℓ.α i + ℓ.β i) = 0 := by rw [add_add_add_comm, ih.1, ih.2, add_zero]
    rw [ℓ.α_next, ℓ.β_next]
    cases letterAt w (i + 1)
    · exact ⟨h, ih.2⟩
    · exact ⟨ih.1, h⟩

/-- **A face changes the sign of the side.** -/
theorem side_across (x : Fin (m * 2)) {v k : Fin 4} (hv : v ≠ k) :
    ℓ.side ((folded w).partner x k).1 ((folded w).perm x k v) ((folded w).perm x k k) = t + t + ℓ.side x v k := by
  obtain ⟨i, c, rfl⟩ := exists_cell x
  have hc : ∀ (i : Fin m) (c : Fin 2) (v k : Fin 4), ℓ.side (cell i c) v k =
      sideOf (t + t) (ℓ.a i) (ℓ.b i) (ℓ.d i) (ℓ.e i) (ℓ.α i) (ℓ.β i) c v k := fun i c v k => by
    simp only [side, cell, Equiv.symm_apply_apply]
  have hneg : -t + -t = t + t := by rw [← neg_add]; exact neg_eq_of_add_eq_zero_left ℓ.sign
  -- from a layer to the next
  have up : ∀ (i j : Fin m) (c : Fin 2) {v k : Fin 4}, j.1 = i.1 + 1 → v ≠ k → isTop k = true →
      ℓ.side (cell j (cross (letterAt w j) c k).1) ((cross (letterAt w j) c k).2 v) ((cross (letterAt w j) c k).2 k) = t + t + ℓ.side (cell i c) v k := by
    intro i j c v k hj hv hk
    rw [hc, hc, hj, ℓ.a_next, ℓ.b_next, ℓ.d_next, ℓ.α_next, ℓ.β_next]
    exact sideOf_up (ℓ.signs i).1 (ℓ.signs i).2 _ _ c hv hk
  have fold : ∀ (L : Bool), (bif L then ℓ.β i else ℓ.α i) = t + t →
      ((bif isTop k then ℓ.e i else ℓ.d i) = (bif L then ℓ.a i else ℓ.b i) + t ∨ (bif isTop k then ℓ.e i else ℓ.d i) = (bif L then ℓ.a i else ℓ.b i) + -t) →
      ℓ.side (cell i (fold L c k).1) ((fold L c k).2 v) ((fold L c k).2 k) = t + t + ℓ.side (cell i c) v k := by
    intro L h1 h2
    rw [hc, hc]
    rcases h2 with h2 | h2
    · exact sideOf_fold ℓ.sign (ℓ.signs i).1 (ℓ.signs i).2 L h1 c hv h2
    · have := sideOf_fold (t := -t) (by rw [hneg, ℓ.sign]) (ℓ.signs i).1 (ℓ.signs i).2 L (by rw [hneg, h1]) c hv h2
      rwa [hneg] at this
  rw [folded_partner, folded_perm]
  cases hk : isTop k
  · have hs : sideLetter w i k = letterAt w i := by
      rw [sideLetter, if_neg (by rw [hk]; decide), letterAt, dif_pos (by omega)]; rfl
    rcases Nat.eq_zero_or_pos i.1 with h0 | h0
    · have ha : across i k = none := by rw [across, if_neg (by rw [hk]; decide), if_pos h0]
      have hy : LayeredGluing.side w i c k = (i, LayeredGluing.fold (letterAt w i) c k) := by simp only [LayeredGluing.side, ha, hs]
      rw [hy]
      rw [hk] at fold
      exact fold _ (by rw [h0]; exact ℓ.bottom_sign) (by rw [h0]; exact ℓ.bottom)
    · have ha : across i k = some ⟨i - 1, by omega⟩ := by rw [across, if_neg (by rw [hk]; decide), if_neg h0.ne']
      have hy : LayeredGluing.side w i c k = (⟨i - 1, by omega⟩, cross (letterAt w i) c k) := by simp only [LayeredGluing.side, ha, hs]
      rw [hy]
      have h2 : ∀ (L : Bool) (c : Fin 2) (k : Fin 4), (cross L (cross L c k).1 ((cross L c k).2 k)).1 = c ∧
          ∀ x, (cross L (cross L c k).1 ((cross L c k).2 k)).2 ((cross L c k).2 x) = x := by decide
      have hi : ∀ (L : Bool) (c : Fin 2) (k x y : Fin 4), x ≠ y → (cross L c k).2 x ≠ (cross L c k).2 y := by decide
      obtain ⟨g1, g2⟩ := h2 (letterAt w i) c k
      have h := up ⟨i - 1, by omega⟩ i (cross (letterAt w i) c k).1 (v := (cross (letterAt w i) c k).2 v) (k := (cross (letterAt w i) c k).2 k)
        (by dsimp only; omega) (hi _ _ _ _ _ hv) (by rw [isTop_cross, hk]; rfl)
      rw [g1, g2, g2] at h
      rw [h, ← add_assoc, ℓ.sign, zero_add]
  · have hs : sideLetter w i k = letterAt w (i + 1) := by
      rw [sideLetter, if_pos hk, letterAt, dif_pos (by omega)]; rfl
    by_cases h1 : i.1 + 1 < m
    · have ha : across i k = some ⟨i + 1, h1⟩ := by rw [across, if_pos hk, dif_pos h1]
      have hy : LayeredGluing.side w i c k = (⟨i + 1, h1⟩, cross (letterAt w (i + 1)) c k) := by simp only [LayeredGluing.side, ha, hs]
      rw [hy]
      exact up i ⟨i + 1, h1⟩ c rfl hv hk
    · have ha : across i k = none := by rw [across, if_pos hk, dif_neg h1]
      have hm : i.1 + 1 = m := by omega
      have hy : LayeredGluing.side w i c k = (i, LayeredGluing.fold (letterAt w (i + 1)) c k) := by simp only [LayeredGluing.side, ha, hs]
      rw [hy]
      rw [hk] at fold
      have hl : letterAt w (i.1 + 1) = letterAt w m := congrArg _ hm
      rw [hl]
      exact fold _ (ℓ.top_sign i hm) (ℓ.top i hm)

/-- **The next side** of a curve is the last one plus the exponent of the corner between them. -/
theorem side_next (x : Fin (m * 2)) {v a b : Fin 4} (ha : a ≠ v) (hb : b ≠ v) (hab : a ≠ b) :
    ℓ.side ((folded w).partner x b).1 ((folded w).perm x b v) ((folded w).perm x b b) =
      ℓ.side x v a + (if inversions ![v, a, b, 2 - v - a - b] % 2 = 1 then (1 : ℤ) else -1) • ℓ.exponent (x, edgeLabel a b) := by
  rw [ℓ.side_across x hb.symm]
  have h := lenOf_turn ℓ.sign ha hb hab (ℓ.a (finProdFinEquiv.symm x).1) (ℓ.b (finProdFinEquiv.symm x).1) (ℓ.d (finProdFinEquiv.symm x).1)
    (ℓ.e (finProdFinEquiv.symm x).1) (if inversions ![v, a, b, 2 - v - a - b] % 2 = 1 then (1 : ℤ) else -1)
    (by split_ifs with h; exacts [.inl ⟨h, rfl⟩, .inr ⟨h, rfl⟩])
  simp only [side, sideOf, exponent]
  rw [← add_assoc, h, add_right_comm]

/-- **The exponents add up to zero along every closed normal curve.** -/
theorem holonomy_exponent {γ : ℕ → Seg (m * 2)} {N : ℕ} (h : IsClosedCurve (folded w) γ N) : holonomy ℓ.exponent γ N = 0 := by
  let f : Seg (m * 2) → M := fun g => ℓ.side g.tet g.v g.enter
  have hf : ∀ j, f (γ (j + 1)) = f (γ j) + (γ j).turn • ℓ.exponent (γ j).corner := fun j => by
    obtain ⟨h1, h2, h3⟩ := h.follows j
    have := ℓ.side_next (γ j).tet (γ j).enter_ne (γ j).exit_ne (γ j).ne
    rw [← h1, ← h2, ← h3] at this
    exact this
  have : ∀ n, f (γ n) = f (γ 0) + holonomy ℓ.exponent γ n := by
    intro n
    induction n with
    | zero => simp [holonomy]
    | succ n ih => rw [hf, ih, holonomy, holonomy, Finset.sum_range_succ, add_assoc]
  have e := this N
  rw [h.closed] at e
  exact left_eq_add.1 e

/-- **The exponents add up to zero around every edge.** -/
theorem edgeSum_exponent {φ : Flag (m * 2)} (hφ : φ.2.1 ≠ φ.2.2) : edgeSum (folded w) ℓ.exponent φ = 0 := by
  let G := folded w
  let f : Flag (m * 2) → M := fun φ => ℓ.side φ.1 (endOf φ.2.1 φ.2.2) φ.2.2
  have h1 : ∀ k l : Fin 4, k ≠ l → l ≠ endOf k l ∧ k ≠ endOf k l ∧ inversions ![endOf k l, l, k, 2 - endOf k l - l - k] % 2 = 1 ∧
      edgeLabel l k = edgeLabel k l := by decide
  have h2 : ∀ (L : Bool) (c : Fin 2) (k l : Fin 4), k ≠ l → endOf ((cross L c k).2 l) ((cross L c k).2 k) = (cross L c k).2 (endOf k l) ∧
      endOf ((fold L c k).2 l) ((fold L c k).2 k) = (fold L c k).2 (endOf k l) := by decide
  have hf : ∀ φ : Flag (m * 2), φ.2.1 ≠ φ.2.2 → (G.next φ).2.1 ≠ (G.next φ).2.2 ∧ f (G.next φ) = f φ + ℓ.exponent (edgeKey φ) := by
    rintro ⟨x, k, l⟩ hkl
    refine ⟨(name_next (w := w) hkl).1, ?_⟩
    obtain ⟨g1, g2, g3, g4⟩ := h1 k l hkl
    have h3 : endOf ((folded w).perm x k l) ((folded w).perm x k k) = (folded w).perm x k (endOf k l) := by
      obtain ⟨i, c, rfl⟩ := exists_cell x
      rw [folded_perm, LayeredGluing.side]
      cases across i k with
      | none => exact (h2 _ c k l hkl).2
      | some j => exact (h2 _ c k l hkl).1
    have := ℓ.side_next x g1 g2 (Ne.symm hkl)
    rw [if_pos g3, one_zsmul, g4, ← h3] at this
    exact this
  have : ∀ n, (G.next^[n] φ).2.1 ≠ (G.next^[n] φ).2.2 ∧ f (G.next^[n] φ) = f φ + ∑ j ∈ Finset.range n, ℓ.exponent (edgeKey (G.next^[j] φ)) := by
    intro n
    induction n with
    | zero => exact ⟨hφ, by simp⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply', Finset.sum_range_succ, ← add_assoc, ← ih.2]
      exact hf _ ih.1
  have e := (this (Function.minimalPeriod G.next φ)).2
  rw [Function.iterate_minimalPeriod] at e
  rw [edgeSum, cycleSum_eq_sum_range]
  exact left_eq_add.1 e

end FoldedLabels

end QOU.Core.LayeredGluing
