import BraidKnotOctonion.GarnirTableau
import HeckeTemperleyLieb.DominanceIsBruhat

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Garnir tableau is the dominance minimum of its belt

Bean `qou-phir` (Murphy spanning), via `qou-4lft`. Lemma 3.12 of Mathas, brick 3 of the plan on
issue #13014. The proof of 3.12 rearranges the coset sum over `S_ν` into

    {t^λ d : d ∈ S_ν ∩ D_λ}  =  {g}  ∪  {t row standard : t ▷ g}

and the content of that equality is that **every** refilling of the Garnir belt dominates `g`.
Measured first: `computations/hecke/garnir_belt_dominance_probe.py`, 109/109 Garnir nodes over all
partitions of `n = 2..7`.

## The belt, in labels

The Garnir node `(i, j)` has belt `B = [a, a + M)` with `a = rowPrefix μ i + j` and
`M = rowLen μ i + 1`: the tail of row `i` from column `j`, then the head of row `i+1` up to
column `j`, read in `t^λ`'s labelling. That is the block `GarnirTableau.garnirPerm` rotates.
`g_{ij}` puts the **smallest** `j + 1` labels of `B` in row `i+1` (`rowPattern_garnirTab_mem`).

## What is proved

`domRel_garnirTab_of_belt`: if a tableau `t` agrees with `t^λ` row by row outside `B`, puts
every label of `B` in row `i` or `i+1`, and puts exactly `j + 1` of them in row `i+1`, then
`t ⊵ g_{ij}`. No row-standardness is needed: the statement is about tabloids.

The heart of it is `belt_count_le`, a counting fact about two label colourings of an interval,
with no tableaux in it: putting the `k` smallest labels of an interval in the lower row
minimises, for every cut `m`, the number of labels below `m` in the upper row.

-- Ref: [mathas1999] Mathas (1999), Lemma 3.12, p. 32
-/

namespace QOU.BraidKnot.HeckeCellularGarnirBelt

open Equiv Finset
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.GarnirTableau QOU.BraidKnot.IntervalRotate
open QOU.BraidKnot.SpechtDominanceCore (domRel domCount)

/-! ## 1. Counting on an interval of `Fin N` -/

/-- The labels of `Fin N` in `[lo, hi)`, when `hi ≤ N`, number `hi - lo`. -/
theorem card_filter_interval {N lo hi : ℕ} (hhi : hi ≤ N) :
    (univ.filter fun l : Fin N => lo ≤ (l : ℕ) ∧ (l : ℕ) < hi).card = hi - lo := by
  have hmap : (univ.filter fun l : Fin N => lo ≤ (l : ℕ) ∧ (l : ℕ) < hi).map Fin.valEmbedding
      = Finset.Ico lo hi := by
    ext x
    simp only [Finset.mem_map, Finset.mem_filter, Finset.mem_univ, true_and,
      Fin.valEmbedding_apply, Finset.mem_Ico]
    constructor
    · rintro ⟨l, hl, rfl⟩; exact hl
    · intro hx; exact ⟨⟨x, by omega⟩, hx, rfl⟩
  rw [← Finset.card_map, hmap, Nat.card_Ico]

/-- **The counting core.** Two colourings `f, f'` of `Fin N` by rows agree off the interval
`B = [a, a + M)`; on `B` both use only rows `r₀` and `r₀ + 1`; `f` puts exactly the `k` smallest
labels of `B` in row `r₀ + 1`, and `f'` puts some `k` labels there. Then for every row cut `r`
and label cut `m`, `f'` has at least as many labels below `m` in rows `≤ r` as `f` does. -/
theorem belt_count_le {N a M k r₀ : ℕ} (hB : a + M ≤ N)
    (f f' : Fin N → ℕ)
    (hout : ∀ l : Fin N, ¬(a ≤ (l : ℕ) ∧ (l : ℕ) < a + M) → f l = f' l)
    (hf : ∀ l : Fin N, a ≤ (l : ℕ) ∧ (l : ℕ) < a + M →
      f l = if (l : ℕ) < a + k then r₀ + 1 else r₀)
    (hf' : ∀ l : Fin N, a ≤ (l : ℕ) ∧ (l : ℕ) < a + M → f' l = r₀ ∨ f' l = r₀ + 1)
    (hcnt : (univ.filter fun l : Fin N =>
      (a ≤ (l : ℕ) ∧ (l : ℕ) < a + M) ∧ f' l = r₀ + 1).card = k)
    (r m : ℕ) :
    (univ.filter fun l : Fin N => (l : ℕ) < m ∧ f l ≤ r).card
      ≤ (univ.filter fun l : Fin N => (l : ℕ) < m ∧ f' l ≤ r).card := by
  set B : Fin N → Prop := fun l => a ≤ (l : ℕ) ∧ (l : ℕ) < a + M with hBdef
  -- split each count into its part in `B` and its part outside
  have split : ∀ g : Fin N → ℕ,
      (univ.filter fun l : Fin N => (l : ℕ) < m ∧ g l ≤ r).card
        = (univ.filter fun l : Fin N => B l ∧ (l : ℕ) < m ∧ g l ≤ r).card
          + (univ.filter fun l : Fin N => ¬ B l ∧ (l : ℕ) < m ∧ g l ≤ r).card := by
    intro g
    rw [← Finset.card_union_of_disjoint]
    · congr 1; ext l; simp only [Finset.mem_filter, Finset.mem_univ, true_and,
        Finset.mem_union]; tauto
    · rw [Finset.disjoint_filter]; intro l _ h1 h2; exact h2.1 h1.1
  rw [split f, split f']
  have hout_eq : (univ.filter fun l : Fin N => ¬ B l ∧ (l : ℕ) < m ∧ f l ≤ r)
      = (univ.filter fun l : Fin N => ¬ B l ∧ (l : ℕ) < m ∧ f' l ≤ r) := by
    ext l
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨hb, hm, hr⟩; exact ⟨hb, hm, by rwa [← hout l hb]⟩
    · rintro ⟨hb, hm, hr⟩; exact ⟨hb, hm, by rwa [hout l hb]⟩
  rw [hout_eq]
  refine Nat.add_le_add_right ?_ _
  -- the part in `B`
  set Bm := univ.filter fun l : Fin N => B l ∧ (l : ℕ) < m with hBm
  have hBm_card : Bm.card = min (a + M) m - a := by
    have : Bm = univ.filter fun l : Fin N => a ≤ (l : ℕ) ∧ (l : ℕ) < min (a + M) m := by
      ext l; simp only [hBm, hBdef, Finset.mem_filter, Finset.mem_univ, true_and]; omega
    rw [this, card_filter_interval (by omega)]
  rcases lt_trichotomy r r₀ with hr | rfl | hr
  · -- below the belt's rows: the `f` side is empty
    have : (univ.filter fun l : Fin N => B l ∧ (l : ℕ) < m ∧ f l ≤ r) = ∅ := by
      ext l
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.notMem_empty,
        iff_false, not_and]
      intro hb _ hle
      rw [hf l hb] at hle
      split_ifs at hle <;> omega
    rw [this, Finset.card_empty]; exact Nat.zero_le _
  · -- the belt's upper row
    -- `f` side: the labels of `B` below `m` that are not among the `k` smallest
    have hfside : (univ.filter fun l : Fin N => B l ∧ (l : ℕ) < m ∧ f l ≤ r)
        = univ.filter fun l : Fin N => a + k ≤ (l : ℕ) ∧ (l : ℕ) < min (a + M) m := by
      ext l
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · rintro ⟨hb, hm, hle⟩
        rw [hf l hb] at hle
        split_ifs at hle with hlt
        · omega
        · simp only [hBdef] at hb; omega
      · rintro ⟨h1, h2⟩
        have hb : B l := by simp only [hBdef]; omega
        refine ⟨hb, by omega, ?_⟩
        rw [hf l hb, if_neg (by omega)]
    rw [hfside, card_filter_interval (by omega)]
    -- `f'` side: `B` below `m`, minus those `f'` sends to the lower row
    set Low := univ.filter fun l : Fin N => B l ∧ (l : ℕ) < m ∧ f' l = r + 1 with hLow
    have hpart : (univ.filter fun l : Fin N => B l ∧ (l : ℕ) < m ∧ f' l ≤ r).card + Low.card
        = Bm.card := by
      rw [← Finset.card_union_of_disjoint]
      · congr 1; ext l
        simp only [hLow, hBm, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union]
        constructor
        · rintro (⟨hb, hm, _⟩ | ⟨hb, hm, _⟩) <;> exact ⟨hb, hm⟩
        · rintro ⟨hb, hm⟩
          rcases hf' l hb with h | h
          · exact Or.inl ⟨hb, hm, h.le⟩
          · exact Or.inr ⟨hb, hm, h⟩
      · rw [Finset.disjoint_filter]; intro l _ h1 h2; omega
    have hLow_le_k : Low.card ≤ k := by
      rw [← hcnt]
      refine Finset.card_le_card fun l hl => ?_
      simp only [hLow, Finset.mem_filter, Finset.mem_univ, true_and] at hl ⊢
      exact ⟨hl.1, hl.2.2⟩
    have hLow_le_Bm : Low.card ≤ Bm.card := by
      refine Finset.card_le_card fun l hl => ?_
      simp only [hLow, hBm, Finset.mem_filter, Finset.mem_univ, true_and] at hl ⊢
      exact ⟨hl.1, hl.2.1⟩
    rw [hBm_card] at hpart hLow_le_Bm
    omega
  · -- above the belt's rows: the `f'` side is all of `B` below `m`
    have hf'side : (univ.filter fun l : Fin N => B l ∧ (l : ℕ) < m ∧ f' l ≤ r) = Bm := by
      ext l
      simp only [hBm, Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · rintro ⟨hb, hm, _⟩; exact ⟨hb, hm⟩
      · rintro ⟨hb, hm⟩
        refine ⟨hb, hm, ?_⟩
        rcases hf' l hb with h | h <;> omega
    rw [hf'side]
    refine Finset.card_le_card fun l hl => ?_
    simp only [hBm, Finset.mem_filter, Finset.mem_univ, true_and] at hl ⊢
    exact ⟨hl.1, hl.2.1⟩

/-! ## 2. The belt of `g_{ij}`, in labels -/

variable {μ : YoungDiagram} {i j : ℕ}

/-- The belt `[a, a + M)` with `a = rowPrefix μ i + j`, `M = rowLen μ i + 1`. -/
def InBelt (i j : ℕ) (l : Fin (Specht.nOf μ)) : Prop :=
  QOU.BraidKnot.rowPrefix μ i + j ≤ (l : ℕ) ∧
    (l : ℕ) < QOU.BraidKnot.rowPrefix μ i + j + (μ.rowLen i + 1)

instance (l : Fin (Specht.nOf μ)) : Decidable (InBelt (μ := μ) i j l) := by
  unfold InBelt; infer_instance

/-- The belt ends inside row `i + 1`. -/
theorem belt_end_le (h : (i + 1, j) ∈ μ) :
    QOU.BraidKnot.rowPrefix μ i + j + (μ.rowLen i + 1)
      ≤ QOU.BraidKnot.rowPrefix μ (i + 1 + 1) := by
  have h2 : j < μ.rowLen (i + 1) := YoungDiagram.mem_iff_lt_rowLen.1 h
  rw [QOU.BraidKnot.rowPrefix_succ μ (i + 1), QOU.BraidKnot.rowPrefix_succ μ i]
  omega

/-- **Rows of `t^λ` on the belt**: row `i` before `rowPrefix μ (i+1)`, row `i+1` after. -/
theorem rowPattern_refTab_belt (h : (i + 1, j) ∈ μ) {l : Fin (Specht.nOf μ)}
    (hl : InBelt i j l) :
    Specht.rowPattern (refTab μ) l
      = if (l : ℕ) < QOU.BraidKnot.rowPrefix μ (i + 1) then i else i + 1 := by
  obtain ⟨h1, h2⟩ := hl
  have hend := belt_end_le h
  split_ifs with hlt
  · exact QOU.BraidKnot.DominanceIsBruhat.rowPattern_refTab_eq_of_block l (by omega) hlt
  · exact QOU.BraidKnot.DominanceIsBruhat.rowPattern_refTab_eq_of_block l (by omega) (by omega)

/-- The inverse Garnir rotation, on values. -/
theorem garnirPerm_symm_val (h : (i + 1, j) ∈ μ) (l : Fin (Specht.nOf μ)) :
    (((garnirPerm i j h).symm l : Fin (Specht.nOf μ)) : ℕ)
      = rotNat (QOU.BraidKnot.rowPrefix μ i + j) (μ.rowLen i + 1)
          (μ.rowLen i + 1 - (j + 1) % (μ.rowLen i + 1)) l := rfl

/-- **`g_{ij}` on the belt**: the `j + 1` smallest belt labels sit in row `i + 1`, the rest in
row `i`. -/
theorem rowPattern_garnirTab_mem (h : (i + 1, j) ∈ μ) {l : Fin (Specht.nOf μ)}
    (hl : InBelt i j l) :
    Specht.rowPattern (garnirTab i j h) l
      = if (l : ℕ) < QOU.BraidKnot.rowPrefix μ i + j + (j + 1) then i + 1 else i := by
  have hlt := garnir_shift_lt h
  set a := QOU.BraidKnot.rowPrefix μ i + j with ha
  set M := μ.rowLen i + 1 with hM
  -- `rowPattern (σ • t) l = rowPattern t (σ⁻¹ l)`
  have hrp : Specht.rowPattern (garnirTab i j h) l
      = Specht.rowPattern (refTab μ) ((garnirPerm i j h).symm l) := rfl
  set x := (garnirPerm i j h).symm l with hx
  have hxv : (x : ℕ) = a + ((l : ℕ) - a + (M - (j + 1))) % M := by
    rw [hx, garnirPerm_symm_val, Nat.mod_eq_of_lt hlt, rotNat_of_mem hl]
  have hxB : InBelt i j x := by
    unfold InBelt; rw [hxv]
    have : ((l : ℕ) - a + (M - (j + 1))) % M < M := Nat.mod_lt _ (by omega)
    omega
  rw [hrp, rowPattern_refTab_belt h hxB, QOU.BraidKnot.rowPrefix_succ μ i, hxv]
  obtain ⟨h1, h2⟩ := hl
  by_cases hsm : (l : ℕ) < a + (j + 1)
  · -- `p + M - j - 1 ∈ [M - j - 1, M)`: row `i + 1`
    rw [if_pos hsm, Nat.mod_eq_of_lt (by omega), if_neg (by omega)]
  · -- `p ≥ j + 1`: wraps to `p - j - 1 < M - j - 1`: row `i`
    rw [if_neg hsm]
    have hwrap : ((l : ℕ) - a + (M - (j + 1))) % M = (l : ℕ) - a - (j + 1) := by
      rw [show (l : ℕ) - a + (M - (j + 1)) = ((l : ℕ) - a - (j + 1)) + M by omega,
        Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
    rw [hwrap, if_pos (by omega)]

/-- Off the belt, `g_{ij}` agrees with `t^λ`. -/
theorem rowPattern_garnirTab_not_mem (h : (i + 1, j) ∈ μ) {l : Fin (Specht.nOf μ)}
    (hl : ¬ InBelt i j l) :
    Specht.rowPattern (garnirTab i j h) l = Specht.rowPattern (refTab μ) l := by
  have hrp : Specht.rowPattern (garnirTab i j h) l
      = Specht.rowPattern (refTab μ) ((garnirPerm i j h).symm l) := rfl
  have hfix : (garnirPerm i j h).symm l = l := by
    refine Fin.ext ?_
    rw [garnirPerm_symm_val, rotNat_of_not_mem hl]
  rw [hrp, hfix]

/-! ## 3. Every belt refilling dominates `g_{ij}` -/

/-- **Brick 3 of Mathas' Lemma 3.12.** A tableau `t` that agrees with `t^λ` row by row off the
belt, keeps the belt in rows `i` and `i + 1`, and puts exactly `j + 1` belt labels in row `i + 1`,
dominates the Garnir tableau: `t ⊵ g_{ij}`. -/
theorem domRel_garnirTab_of_belt (h : (i + 1, j) ∈ μ) (t : Specht.Tableau μ)
    (hout : ∀ l, ¬ InBelt i j l → Specht.rowPattern t l = Specht.rowPattern (refTab μ) l)
    (hin : ∀ l, InBelt i j l →
      Specht.rowPattern t l = i ∨ Specht.rowPattern t l = i + 1)
    (hcnt : (univ.filter fun l : Fin (Specht.nOf μ) =>
      InBelt i j l ∧ Specht.rowPattern t l = i + 1).card = j + 1) :
    domRel (Specht.Tabloid.mk (garnirTab i j h)) (Specht.Tabloid.mk t) := by
  intro r m
  simp only [QOU.BraidKnot.SpechtDominanceCore.tabloidRowPattern_mk, domCount]
  have hlt := garnir_shift_lt h
  refine belt_count_le (a := QOU.BraidKnot.rowPrefix μ i + j) (M := μ.rowLen i + 1)
    (k := j + 1) (r₀ := i) (garnir_bound h) _ _ ?_ ?_ hin ?_ r m
  · intro l hl
    rw [rowPattern_garnirTab_not_mem h hl, hout l hl]
  · intro l hl
    exact rowPattern_garnirTab_mem h hl
  · simpa [InBelt] using hcnt

end QOU.BraidKnot.HeckeCellularGarnirBelt
