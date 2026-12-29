import BraidKnotOctonion.CompositionCosetSum
import HeckeTemperleyLieb.BruhatRankCriterion

/-!
# Dipper–James for a composition: dominance on row-standard tableaux is the Bruhat order

Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group*, Proposition 3.7:

> Let `μ` be a composition of `n` and suppose that `s` and `t` are row standard `μ`-tableaux.
> Then `s ⊵ t` if and only if `d(s) ≤ d(t)` in the Bruhat order.

`DominanceIsBruhat.dominance_iff_bruhatLe` proves this when `μ` is a partition. This file
proves it for every composition, which is how the source states it.

## Tableaux of composition shape, through their permutations

Fill the rows of the composition `c` in order with `0, 1, …, n`: that is the reference
tableau `t^c`, and label `x` of `t^c` lies in row `c.index x`. Every `c`-tableau is
`t = t^c · d(t)` for exactly one permutation `d(t)`: the cell holding `x` in `t^c` holds
`d(t) x` in `t`. So a `c`-tableau *is* its permutation `e = d(t)`, and

* label `y` lies in row `c.index (e⁻¹ y)` of `t`;
* `t` is **row standard** exactly when `e` increases along each block of `c`
  (`IsRowStandard`), which is the statement that `e` is the minimal representative of its
  coset `e S_c` (`isRowStandard_iff_isDistinguishedL`);
* `s ⊵ t` is the count condition: for every row `i` and every bound `m`, `t` has at most as
  many labels below `m` in rows `0, …, i` as `s` has (`Dominates`). This is dominance of the
  shapes of `s↓m` and `t↓m` for every `m`, Mathas' definition.

## The proof

The count of labels below `m` in rows `0, …, i` is the rank number `rk e (c.sizeUpTo (i+1)) m`
(`count_eq_rk`). So dominance is the rank inequality at the block cuts `c.sizeUpTo k`. The
Bruhat order is the same rank inequality at *every* cut (Ehresmann's criterion,
`BruhatRank.bruhatLe_of_rk_le` and `rk_le_of_bruhatLe`). The two are equal because the
dominating permutation increases inside each block, and `BruhatRank.rk_le_of_endpoints`
fills in an inequality inside a block from its two ends.

The converse holds for arbitrary `c`-tableaux; the forward half uses only that `s`, the
dominating tableau, is row standard.
-/

namespace QOU.BraidKnot.CompositionDominanceBruhat

open Equiv
open QOU.Hecke.SymmetricCoxeter
open QOU.Machinery.CoxeterBruhat
open QOU.Machinery.BruhatRank (rk rk_eq_card IncreasingOn)
open QOU.BraidKnot.CompositionMinimal (IsDistinguished)
open QOU.BraidKnot.CompositionCosetSum (IsDistinguishedL)

variable {N : ℕ}

/-- **Row standard**, for the `c`-tableau with permutation `e`: the entries increase along
each row, i.e. `e` increases on each block of `c`. -/
def IsRowStandard (c : Composition N) (e : Perm (Fin N)) : Prop :=
  ∀ x y : Fin N, c.index x = c.index y → x < y → e x < e y

/-- Row standard is the same as being the minimal-length representative of the left coset
`e S_c`. -/
theorem isRowStandard_iff_isDistinguishedL (c : Composition N) (e : Perm (Fin N)) :
    IsRowStandard c e ↔ IsDistinguishedL c e := by
  unfold IsDistinguishedL IsDistinguished IsRowStandard
  constructor
  · intro hd a b hidx hab
    rcases lt_trichotomy (e⁻¹ a) (e⁻¹ b) with hlt | heq | hgt
    · exact hlt
    · exact absurd (e⁻¹.injective heq) (ne_of_lt hab)
    · have := hd (e⁻¹ b) (e⁻¹ a) (by simpa using hidx.symm) hgt
      simp only [Equiv.Perm.inv_def, Equiv.apply_symm_apply] at this
      exact absurd hab (not_lt.mpr this.le)
  · intro hd X Y hidx hXY
    rcases lt_trichotomy (e X) (e Y) with hlt | heq | hgt
    · exact hlt
    · exact absurd (e.injective heq) (ne_of_lt hXY)
    · have := hd (e Y) (e X) (by simpa using hidx.symm) hgt
      simp only [Equiv.Perm.inv_def, Equiv.symm_apply_apply] at this
      exact absurd hXY (not_lt.mpr this.le)

/-- The number of labels below `m` lying in rows `0, …, i` of the `c`-tableau with
permutation `e`. -/
noncomputable def count (c : Composition N) (e : Perm (Fin N)) (i m : ℕ) : ℕ :=
  (Finset.univ.filter fun y : Fin N => (c.index (e⁻¹ y) : ℕ) ≤ i ∧ (y : ℕ) < m).card

/-- **Dominance** of `c`-tableaux: `Dominates c s t` is `s ⊵ t`. -/
def Dominates (c : Composition N) (s t : Perm (Fin N)) : Prop :=
  ∀ i m : ℕ, count c t i m ≤ count c s i m

theorem dominates_refl (c : Composition N) (s : Perm (Fin N)) : Dominates c s s :=
  fun _ _ => le_rfl

theorem dominates_trans (c : Composition N) {s t u : Perm (Fin N)}
    (h₁ : Dominates c s t) (h₂ : Dominates c t u) : Dominates c s u :=
  fun i m => (h₂ i m).trans (h₁ i m)

/-- A label lies in rows `0, …, i` of `t^c` exactly when it is below the cut
`c.sizeUpTo (i + 1)`. -/
theorem index_le_iff (c : Composition N) (x : Fin N) (i : ℕ) :
    (c.index x : ℕ) ≤ i ↔ (x : ℕ) < c.sizeUpTo (i + 1) := by
  constructor
  · intro h
    have h1 := c.lt_sizeUpTo_index_succ x
    rw [Fin.val_succ] at h1
    exact lt_of_lt_of_le h1 (c.monotone_sizeUpTo (by omega))
  · intro h
    by_contra hne
    have h1 := c.sizeUpTo_index_le x
    have h2 : c.sizeUpTo (i + 1) ≤ c.sizeUpTo (c.index x) := c.monotone_sizeUpTo (by omega)
    omega

/-- **The dominance count is a rank number of `e`**, read at the cut `c.sizeUpTo (i + 1)`. -/
theorem count_eq_rk (c : Composition N) (e : Perm (Fin N)) (i m : ℕ) :
    count c e i m = rk e (c.sizeUpTo (i + 1)) m := by
  rw [count, rk_eq_card]
  refine Finset.card_equiv e.symm ?_
  intro y
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, ← index_le_iff]
  simp [Equiv.Perm.inv_def]

/-- **Dominance is the rank inequality at the block cuts.** -/
theorem dominates_iff_rk_cut (c : Composition N) (s t : Perm (Fin N)) :
    Dominates c s t ↔ ∀ k m : ℕ, rk t (c.sizeUpTo k) m ≤ rk s (c.sizeUpTo k) m := by
  constructor
  · intro h k m
    cases k with
    | zero => simp [QOU.Machinery.BruhatRank.rk_zero]
    | succ i => simpa [count_eq_rk] using h i m
  · intro h i m
    simpa [count_eq_rk] using h (i + 1) m

/-- A row-standard permutation increases across each block `[sizeUpTo r, sizeUpTo (r+1))`. -/
theorem increasingOn_block {c : Composition N} {e : Perm (Fin N)} (he : IsRowStandard c e)
    (r : ℕ) : IncreasingOn e (c.sizeUpTo r) (c.sizeUpTo (r + 1)) := by
  intro x y hrx hxy hyr
  have hidx : ∀ z : Fin N, c.sizeUpTo r ≤ (z : ℕ) → (z : ℕ) < c.sizeUpTo (r + 1) →
      (c.index z : ℕ) = r := by
    intro z h1 h2
    have hle : (c.index z : ℕ) ≤ r := (index_le_iff c z r).2 h2
    by_contra hne
    have hlt : (c.index z : ℕ) + 1 ≤ r := by omega
    have := (index_le_iff c z (c.index z)).1 le_rfl
    have hm : c.sizeUpTo ((c.index z : ℕ) + 1) ≤ c.sizeUpTo r := c.monotone_sizeUpTo hlt
    omega
  have hx := hidx x hrx (by omega)
  have hy := hidx y (by omega) hyr
  exact Fin.lt_def.mp (he x y (Fin.ext (hx.trans hy.symm)) (Fin.lt_def.mpr hxy))

/-- **Dominance gives the rank inequality at every cut**, when the dominating tableau is row
standard. -/
theorem rk_le_of_dominates {c : Composition N} {s t : Perm (Fin N)} (hs : IsRowStandard c s)
    (h : Dominates c s t) (i m : ℕ) : rk t i m ≤ rk s i m := by
  have hcut := (dominates_iff_rk_cut c s t).1 h
  rcases le_or_gt N i with hNi | hiN
  · rw [QOU.Machinery.BruhatRank.rk_eq_of_index_ge t hNi,
      QOU.Machinery.BruhatRank.rk_eq_of_index_ge s hNi]
    have := hcut c.length m
    rwa [c.sizeUpTo_length] at this
  · set x : Fin N := ⟨i, hiN⟩
    set r : ℕ := (c.index x : ℕ)
    have h1 : c.sizeUpTo r ≤ i := c.sizeUpTo_index_le x
    have h2 : i < c.sizeUpTo (r + 1) := by
      have := c.lt_sizeUpTo_index_succ x
      rwa [Fin.val_succ] at this
    exact QOU.Machinery.BruhatRank.rk_le_of_endpoints s t (increasingOn_block hs r)
      (c.sizeUpTo_le _) h1 h2.le (hcut r m) (hcut (r + 1) m)

variable {n : ℕ}

/-- **Forward half of Proposition 3.7, for a composition**: if `s` is row standard and
`s ⊵ t`, then `d(s) ≤ d(t)` in the Bruhat order. -/
theorem dominates_to_bruhatLe {c : Composition (n + 1)} {s t : Perm (Fin (n + 1))}
    (hs : IsRowStandard c s) (h : Dominates c s t) :
    BruhatLe (permCoxeterSystem n) s t :=
  QOU.Machinery.BruhatRank.bruhatLe_of_rk_le (rk_le_of_dominates hs h)

/-- **Converse half of Proposition 3.7, for a composition**, true for arbitrary
`c`-tableaux: `d(s) ≤ d(t)` gives `s ⊵ t`. -/
theorem bruhatLe_to_dominates (c : Composition (n + 1)) {s t : Perm (Fin (n + 1))}
    (h : BruhatLe (permCoxeterSystem n) s t) : Dominates c s t :=
  (dominates_iff_rk_cut c s t).2 fun _ m =>
    QOU.Machinery.BruhatRank.rk_le_of_bruhatLe h _ m

/-- **Mathas' Proposition 3.7 (Dipper–James), for any composition.** Let `c` be a composition
of `n + 1` and let `s`, `t` be row-standard `c`-tableaux, given by their permutations
`d(s)`, `d(t)`. Then `s ⊵ t` if and only if `d(s) ≤ d(t)` in the Bruhat order.
Cited result: hecke-alg#proposition:3.7 -/
-- Ref: [dipper-james1986]; [mathas1999] Proposition 3.7.
theorem dominates_iff_bruhatLe (c : Composition (n + 1)) {s t : Perm (Fin (n + 1))}
    (hs : IsRowStandard c s) (_ht : IsRowStandard c t) :
    Dominates c s t ↔ BruhatLe (permCoxeterSystem n) s t :=
  ⟨dominates_to_bruhatLe hs, bruhatLe_to_dominates c⟩

end QOU.BraidKnot.CompositionDominanceBruhat
