import HeckeTemperleyLieb.BruhatRankCriterion
import Mathlib.Algebra.BigOperators.Fin

/-!
# Dipper–James: dominance is the Bruhat order, for compositions

Let `l : Fin k → ℕ` be a composition of `n + 1`; parts equal to zero are allowed. An `l`-tableau is a
bijection from the cells `(i, j)`, `j < l i`, to `{0, …, n}`. The tableau `t^l` numbers the cells
row by row, and `d(t)` is the permutation that carries `t^l` to `t`.

`dominates_iff_bruhatLe`: for tableaux `s`, `t` with `s` row standard, `s` dominates `t` if and only if
`d(s) ≤ d(t)` in the Bruhat order. Mathas orders the symmetric group the other way round, so that his
statement reads `d(s) ⊵ d(t)`. Only the dominating tableau has to be row standard.

The proof compares ranks. The number of entries less than `m` in the first `i` rows of `t` is the rank
number of `d(t)` at the end of row `i`. Dominance is therefore the rank inequality at the row ends, row
standardness of `s` extends it to all positions, and Ehresmann's criterion turns it into the Bruhat
order. `HeckeTemperleyLieb.DominanceIsBruhat` has the case of a partition, for tableaux on a Young
diagram.

-- Ref: [dipper-james1986] Dipper, James, Proc. LMS (3) 54 (1987), 57–82.
-- Ref: [mathas1999] Mathas, Iwahori–Hecke algebras and Schur algebras, Proposition 3.7.
-/

set_option autoImplicit false

open Finset Equiv QOU.Machinery.BruhatRank QOU.Hecke.SymmetricCoxeter

namespace HeckeTemperleyLieb.CompositionDominance

variable {k n : ℕ} {l : Fin k → ℕ}

/-- A tableau of shape `l`: a bijection from the cells to the entries `0, …, n`. -/
abbrev Tableau (l : Fin k → ℕ) (n : ℕ) := ((i : Fin k) × Fin (l i)) ≃ Fin (n + 1)

/-- The entries increase along each row. -/
def IsRowStandard (t : Tableau l n) : Prop := ∀ i, StrictMono fun j : Fin (l i) => t ⟨i, j⟩

/-- The tableau `t^l`, which numbers the cells row by row. -/
def initial (h : ∑ i, l i = n + 1) : Tableau l n := finSigmaFinEquiv.trans (finCongr h)

/-- The permutation `d(t)` with `d(t) ∘ t^l = t`. -/
def d (h : ∑ i, l i = n + 1) (t : Tableau l n) : Perm (Fin (n + 1)) := (initial h).symm.trans t

/-- The number of entries less than `m` in the first `i` rows of `t`, that is, the sum of the first
`i` parts of the shape of `t` restricted to the entries less than `m`. -/
def count (t : Tableau l n) (i m : ℕ) : ℕ :=
  (univ.filter fun c : (i : Fin k) × Fin (l i) => (c.1 : ℕ) < i ∧ (t c : ℕ) < m).card

/-- `s` dominates `t`: for every `m`, the shape of `s` restricted to the entries less than `m`
dominates the shape of `t` restricted to them. -/
def Dominates (s t : Tableau l n) : Prop := ∀ i m, count t i m ≤ count s i m

/-- The position at which row `i` starts. -/
def rowStart (l : Fin k → ℕ) (i : ℕ) : ℕ := ∑ j : Fin k, if (j : ℕ) < i then l j else 0

theorem rowStart_succ (i : Fin k) : rowStart l (i + 1) = rowStart l i + l i := by
  have h : ∀ j : Fin k, (if (j : ℕ) < i + 1 then l j else 0) =
      (if (j : ℕ) < i then l j else 0) + if j = i then l j else 0 := fun j => by
    rcases lt_trichotomy (j : ℕ) i with hj | hj | hj
    · simp [hj, hj.trans (Nat.lt_succ_self _), Fin.ne_of_lt (show j < i from hj)]
    · simp [Fin.ext hj]
    · simp [show ¬ (j : ℕ) < i + 1 by omega, show ¬ (j : ℕ) < i by omega,
        (Fin.ne_of_lt (show i < j from hj)).symm]
  rw [rowStart, sum_congr rfl fun j _ => h j, sum_add_distrib, sum_ite_eq' univ i l, rowStart]
  simp

theorem rowStart_mono : Monotone (rowStart l) := fun a b hab => sum_le_sum fun j _ => by
  split_ifs <;> omega

theorem rowStart_zero : rowStart l 0 = 0 := by simp [rowStart]

theorem rowStart_top (h : ∑ i, l i = n + 1) : rowStart l k = n + 1 := by simp [rowStart, h]

theorem initial_val (h : ∑ i, l i = n + 1) (c : (i : Fin k) × Fin (l i)) :
    (initial h c : ℕ) = rowStart l c.1 + c.2 := by
  have e : ∑ i : Fin (c.1 : ℕ), l (Fin.castLE c.1.2.le i) = rowStart l c.1 := by
    have hf : (univ.filter fun j : Fin k => (j : ℕ) < c.1) =
        univ.map (Fin.castLEEmb (n := (c.1 : ℕ)) c.1.2.le) := by
      ext j
      simp only [mem_filter, mem_univ, true_and, mem_map, Fin.castLEEmb_apply]
      exact ⟨fun hj => ⟨⟨j, hj⟩, rfl⟩, by rintro ⟨a, rfl⟩; exact a.2⟩
    rw [rowStart, ← sum_filter, hf, sum_map]
    rfl
  simp [initial, finSigmaFinEquiv_apply, e]

/-- A cell lies in the first `i` rows exactly when its number is less than the start of row `i`. -/
theorem row_lt_iff (h : ∑ i, l i = n + 1) (c : (i : Fin k) × Fin (l i)) (i : ℕ) :
    (c.1 : ℕ) < i ↔ (initial h c : ℕ) < rowStart l i := by
  rw [initial_val]
  constructor
  · intro hc
    have := rowStart_mono (l := l) (Nat.succ_le_of_lt hc)
    rw [Nat.succ_eq_add_one, rowStart_succ] at this
    have := c.2.2
    omega
  · intro hc
    by_contra hi
    have := rowStart_mono (l := l) (not_lt.1 hi)
    omega

theorem count_eq_rk (h : ∑ i, l i = n + 1) (t : Tableau l n) (i m : ℕ) :
    count t i m = rk (d h t) (rowStart l i) m := by
  rw [rk_eq_card, count]
  refine card_equiv (initial h) fun c => ?_
  simp [row_lt_iff h, d]

theorem increasingOn_row (h : ∑ i, l i = n + 1) {t : Tableau l n} (ht : IsRowStandard t)
    (i : Fin k) : IncreasingOn (d h t) (rowStart l i) (rowStart l (i + 1)) := by
  have key : ∀ x : Fin (n + 1), rowStart l i ≤ x → (x : ℕ) < rowStart l (i + 1) →
      ∃ j : Fin (l i), initial h ⟨i, j⟩ = x := fun x h1 h2 => by
    rw [rowStart_succ] at h2
    refine ⟨⟨x - rowStart l i, by omega⟩, Fin.ext ?_⟩
    rw [initial_val]
    dsimp only
    omega
  intro x y hx hxy hy
  obtain ⟨a, rfl⟩ := key x hx (lt_trans hxy hy)
  obtain ⟨b, rfl⟩ := key y (hx.trans hxy.le) hy
  have hab : a < b := by
    have : (initial h ⟨i, a⟩ : ℕ) < initial h ⟨i, b⟩ := hxy
    rw [initial_val, initial_val] at this
    exact Fin.lt_def.2 (by dsimp only at this; omega)
  simpa [d] using ht i hab

/-- **Dipper–James** (Mathas, Proposition 3.7), for a composition `l` of `n + 1`: if `s` is row
standard, then `s` dominates `t` if and only if `d(s) ≤ d(t)` in the Bruhat order.
Cited result: hecke-alg#proposition:3.7 -/
theorem dominates_iff_bruhatLe (h : ∑ i, l i = n + 1) {s t : Tableau l n} (hs : IsRowStandard s) :
    Dominates s t ↔ QOU.Machinery.CoxeterBruhat.BruhatLe (permCoxeterSystem n) (d h s) (d h t) := by
  constructor
  · intro hd
    refine bruhatLe_of_rk_le fun i m => ?_
    have cut : ∀ r, rk (d h t) (rowStart l r) m ≤ rk (d h s) (rowStart l r) m := fun r => by
      rw [← count_eq_rk, ← count_eq_rk]
      exact hd r m
    rcases le_or_gt (n + 1) i with hi | hi
    · have := cut k
      rwa [rowStart_top h, ← rk_eq_of_index_ge _ hi, ← rk_eq_of_index_ge _ hi] at this
    · obtain ⟨c, hc⟩ := (initial h).surjective ⟨i, hi⟩
      have hv := congrArg Fin.val hc
      rw [initial_val] at hv
      have hs' := rowStart_succ (l := l) c.1
      have := c.2.2
      dsimp only at hv
      have hle : rowStart l (c.1 + 1) ≤ n + 1 := by
        rw [← rowStart_top h]; exact rowStart_mono c.1.2
      exact rk_le_of_endpoints _ _ (increasingOn_row h hs c.1) hle (by omega) (by omega)
        (cut _) (cut _)
  · intro hb i m
    rw [count_eq_rk h, count_eq_rk h]
    exact rk_le_of_bruhatLe hb _ m

end HeckeTemperleyLieb.CompositionDominance
