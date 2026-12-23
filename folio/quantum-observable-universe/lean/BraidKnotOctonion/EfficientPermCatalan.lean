import BraidKnotOctonion.TwoRowSYTBallot

/-!
# Efficient permutations are counted by the Catalan numbers

A permutation `w` of `1, …, 2n+1` is efficient (Lam–Pylyavskyy, Section 4.2) if
`w(1) < w(3) < ⋯ < w(2n+1)`, `w(2) < w(4) < ⋯ < w(2n)` and `w(2i-1) < w(2i)` for `1 ≤ i ≤ n`. With
the values at the odd places as first row and those at the even places as second row, these are the
conditions on a standard Young tableau of shape `(n+1, n)` (`efficientToSYT`, bijective). The
number of these tableaux is the ballot number, which is the Catalan number `C_{n+1}`
(`card_efficient`).

The places and values in this file start at `0`.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Corollary 4.6. [lam-pylyavskyy2015]
-/

namespace QOU.BraidsAndKnots.EfficientPerm

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.TwoRowSYTBallot

/-- Efficient permutations. Places start at `0`, so the odd places of the paper are even here. -/
structure IsEfficient {n : ℕ} (w : Equiv.Perm (Fin (2 * n + 1))) : Prop where
  /-- `w(1) < w(3) < ⋯` and `w(2) < w(4) < ⋯`. -/
  row : ∀ a b : Fin (2 * n + 1), (a : ℕ) % 2 = (b : ℕ) % 2 → a < b → w a < w b
  /-- `w(1) < w(2)`, `w(3) < w(4)`, …. -/
  col : ∀ a b : Fin (2 * n + 1), (a : ℕ) % 2 = 0 → (a : ℕ) + 1 = b → w a < w b

variable {n : ℕ}

/-- The shape `(n+1, n)`. -/
abbrev shape (n : ℕ) : YoungDiagram := twoRow (n + 1) n (Nat.le_succ n)

theorem mem_shape {i j : ℕ} : (i, j) ∈ shape n ↔ i < 2 ∧ 2 * j + i < 2 * n + 1 := by
  rw [mem_twoRow]; omega

theorem mem_cells_shape {c : ℕ × ℕ} : c ∈ (shape n).cells ↔ c.1 < 2 ∧ 2 * c.2 + c.1 < 2 * n + 1 := by
  rw [YoungDiagram.mem_cells]; exact mem_shape

/-- The cells of the shape are the places. -/
def cellEquiv (n : ℕ) : Fin (2 * n + 1) ≃ {c // c ∈ (shape n).cells} where
  toFun a := ⟨((a : ℕ) % 2, (a : ℕ) / 2), mem_cells_shape.mpr (by have := a.2; simp only; omega)⟩
  invFun c := ⟨2 * c.1.2 + c.1.1, (mem_cells_shape.mp c.2).2⟩
  left_inv a := Fin.ext (show 2 * ((a : ℕ) / 2) + (a : ℕ) % 2 = a by omega)
  right_inv c := by
    have := (mem_cells_shape.mp c.2).1
    exact Subtype.ext (Prod.ext (by simp only; omega) (by simp only; omega))

theorem card_shape (n : ℕ) : (shape n).cells.card = 2 * n + 1 := by
  rw [← Fintype.card_coe, ← Fintype.card_congr (cellEquiv n), Fintype.card_fin]

/-- The tableau of an efficient permutation. -/
def efficientToSYT (w : {w : Equiv.Perm (Fin (2 * n + 1)) // IsEfficient w}) :
    StandardYoungTableau (shape n) where
  toSsyt :=
    { entry := fun i j => if h : i < 2 ∧ 2 * j + i < 2 * n + 1 then (w.1 ⟨2 * j + i, h.2⟩ : ℕ) + 1 else 0
      row_weak' := fun {i j₁ j₂} hj hc => by
        have h2 := mem_shape.mp hc
        have h1 : i < 2 ∧ 2 * j₁ + i < 2 * n + 1 := ⟨h2.1, by omega⟩
        rw [dif_pos h1, dif_pos h2]
        have := w.2.row ⟨2 * j₁ + i, h1.2⟩ ⟨2 * j₂ + i, h2.2⟩ (by simp only; omega)
          (Fin.lt_def.mpr (by simp only; omega))
        exact Nat.succ_le_succ this.le
      col_strict' := fun {i₁ i₂ j} hi hc => by
        have h2 := mem_shape.mp hc
        have h1 : i₁ < 2 ∧ 2 * j + i₁ < 2 * n + 1 := ⟨by omega, by omega⟩
        rw [dif_pos h1, dif_pos h2]
        have := w.2.col ⟨2 * j + i₁, h1.2⟩ ⟨2 * j + i₂, h2.2⟩ (by simp only; omega)
          (by simp only; omega)
        exact Nat.succ_lt_succ this
      zeros' := fun {i j} hc => dif_neg fun h => hc (mem_shape.mpr h) }
  bijOn := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨i, j⟩ hc
      have h := mem_cells_shape.mp (Finset.mem_coe.mp hc)
      simp only at h
      change (if h : i < 2 ∧ 2 * j + i < 2 * n + 1 then _ else 0) ∈ _
      rw [dif_pos h, card_shape]
      exact ⟨by omega, (w.1 _).2⟩
    · rintro ⟨i, j⟩ hc ⟨i', j'⟩ hc' he
      have h := mem_cells_shape.mp (Finset.mem_coe.mp hc)
      have h' := mem_cells_shape.mp (Finset.mem_coe.mp hc')
      simp only at h h'
      change (if h : i < 2 ∧ 2 * j + i < 2 * n + 1 then _ else 0)
        = (if h : i' < 2 ∧ 2 * j' + i' < 2 * n + 1 then _ else 0) at he
      rw [dif_pos h, dif_pos h'] at he
      have h3 := congrArg Fin.val (w.1.injective (Fin.ext (Nat.succ_injective he)))
      simp only at h3
      exact Prod.ext (by simp only; omega) (by simp only; omega)
    · rintro v ⟨hv1, hv2⟩
      rw [card_shape] at hv2
      have hs := w.1.apply_symm_apply ⟨v - 1, by omega⟩
      set a := w.1.symm ⟨v - 1, by omega⟩
      have h : (a : ℕ) % 2 < 2 ∧ 2 * ((a : ℕ) / 2) + (a : ℕ) % 2 < 2 * n + 1 := by omega
      refine ⟨((a : ℕ) % 2, (a : ℕ) / 2), Finset.mem_coe.mpr (mem_cells_shape.mpr h), ?_⟩
      change (if h : _ ∧ _ then _ else 0) = v
      rw [dif_pos h, show (⟨2 * ((a : ℕ) / 2) + (a : ℕ) % 2, h.2⟩ : Fin (2 * n + 1)) = a from
        Fin.ext (by simp only; omega), hs]
      simp only; omega

theorem efficientToSYT_entry (w : {w : Equiv.Perm (Fin (2 * n + 1)) // IsEfficient w})
    (a : Fin (2 * n + 1)) :
    (efficientToSYT w).entry ((a : ℕ) % 2) ((a : ℕ) / 2) = (w.1 a : ℕ) + 1 := by
  have h : (a : ℕ) % 2 < 2 ∧ 2 * ((a : ℕ) / 2) + (a : ℕ) % 2 < 2 * n + 1 := by omega
  refine (dif_pos h).trans ?_
  rw [show (⟨2 * ((a : ℕ) / 2) + (a : ℕ) % 2, h.2⟩ : Fin (2 * n + 1)) = a from
    Fin.ext (by simp only; omega)]

theorem efficientToSYT_bijective :
    Function.Bijective (efficientToSYT : _ → StandardYoungTableau (shape n)) := by
  constructor
  · intro w w' h
    refine Subtype.ext (Equiv.ext fun a => Fin.ext (Nat.succ_injective ?_))
    exact (efficientToSYT_entry w a).symm.trans ((congrArg (fun T => StandardYoungTableau.entry T ((a : ℕ) % 2) ((a : ℕ) / 2)) h).trans
      (efficientToSYT_entry w' a))
  · intro T
    have hm : ∀ a : Fin (2 * n + 1), (((a : ℕ) % 2, (a : ℕ) / 2) : ℕ × ℕ) ∈ shape n := fun a =>
      mem_shape.mpr (by omega)
    have hr : ∀ a : Fin (2 * n + 1), 1 ≤ T.entry ((a : ℕ) % 2) ((a : ℕ) / 2) ∧
        T.entry ((a : ℕ) % 2) ((a : ℕ) / 2) ≤ 2 * n + 1 := fun a => by
      have := T.mapsTo_cells (StandardYoungTableau.mem_coe_cells (hm a))
      rwa [card_shape] at this
    let f : Fin (2 * n + 1) → Fin (2 * n + 1) := fun a =>
      ⟨T.entry ((a : ℕ) % 2) ((a : ℕ) / 2) - 1, by have := hr a; omega⟩
    have hf : ∀ a, (f a : ℕ) + 1 = T.entry ((a : ℕ) % 2) ((a : ℕ) / 2) := fun a => by
      have := hr a; simp only [f]; omega
    have hinj : Function.Injective f := fun a b hab => by
      have h1 := (hf a).symm.trans ((congrArg (fun z : Fin (2 * n + 1) => (z : ℕ) + 1) hab).trans (hf b))
      have h2 := T.injOn_cells (StandardYoungTableau.mem_coe_cells (hm a))
        (StandardYoungTableau.mem_coe_cells (hm b)) h1
      have h3 := congrArg Prod.fst h2
      have h4 := congrArg Prod.snd h2
      simp only at h3 h4
      exact Fin.ext (by omega)
    let w : Equiv.Perm (Fin (2 * n + 1)) :=
      Equiv.ofBijective f (Finite.injective_iff_bijective.mp hinj)
    have hw : ∀ a, (w a : ℕ) + 1 = T.entry ((a : ℕ) % 2) ((a : ℕ) / 2) := hf
    have he : IsEfficient w := by
      constructor
      · intro a b hab hlt
        have h1 := T.row_strict (i := (b : ℕ) % 2) (j1 := (a : ℕ) / 2) (j2 := (b : ℕ) / 2)
          (by have := Fin.lt_def.mp hlt; omega) (hm b)
        rw [← hab, ← hw a, hab, ← hw b] at h1
        exact Fin.lt_def.mpr (by omega)
      · intro a b ha hab
        have h1 := T.toSsyt.col_strict (i1 := (a : ℕ) % 2) (i2 := (b : ℕ) % 2) (j := (b : ℕ) / 2)
          (by omega) (hm b)
        have h2 : (b : ℕ) / 2 = (a : ℕ) / 2 := by omega
        have h3 : T.entry ((a : ℕ) % 2) ((a : ℕ) / 2) < T.entry ((b : ℕ) % 2) ((b : ℕ) / 2) := by
          rw [← h2]; exact h1
        rw [← hw a, ← hw b] at h3
        exact Fin.lt_def.mpr (by omega)
    refine ⟨⟨w, he⟩, StandardYoungTableau.encode_injective (funext fun ⟨c, hc⟩ => Fin.ext ?_)⟩
    have h := mem_cells_shape.mp hc
    have e1 : (2 * c.2 + c.1) % 2 = c.1 := by omega
    have e2 : (2 * c.2 + c.1) / 2 = c.2 := by omega
    have h1 := efficientToSYT_entry ⟨w, he⟩ ⟨2 * c.2 + c.1, h.2⟩
    have h2 := hw ⟨2 * c.2 + c.1, h.2⟩
    simp only [e1, e2] at h1 h2
    exact h1.trans h2

/-- `ballot (2n+1) n = catalan (n+1)`. -/
theorem ballot_eq_catalan (n : ℕ) : ballot (2 * n + 1) n = (catalan (n + 1) : ℤ) := by
  have h1 := ballot_succ_succ (2 * n + 1) n
  rw [ballot_boundary_zero, zero_add] at h1
  rw [← h1, ballot_succ, catalan_eq_choose_sub]
  have hsym : (2 * (n + 1)).choose (n + 1 + 1) = (2 * (n + 1)).choose n :=
    Nat.choose_symm_of_eq_add (by omega)
  rw [hsym]; rfl

/-- **Lam–Pylyavskyy, Corollary 4.6.** The number of efficient permutations of `2n + 1` letters is
the Catalan number `C_{n+1}`.
Ref: [lam-pylyavskyy2015] Corollary 4.6. Cited result: arxiv-1103.3475v3#corollary:4.6 -/
theorem card_efficient (n : ℕ) :
    Nat.card {w : Equiv.Perm (Fin (2 * n + 1)) // IsEfficient w} = catalan (n + 1) := by
  rw [Nat.card_congr (Equiv.ofBijective _ efficientToSYT_bijective),
    ← numStandardYoungTableaux_eq_natCard]
  have h := numSYT_twoRow_eq_ballot (n + 1) n (Nat.le_succ n)
  rw [show n + 1 + n = 2 * n + 1 by ring, ballot_eq_catalan] at h
  exact_mod_cast h

end QOU.BraidsAndKnots.EfficientPerm
