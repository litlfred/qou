/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.TensorTowerTrace

/-!
# The sector weights of the decay functional are fixed by the first Markov move

The β-decay functional compares the traces of a neutron element and a proton element on two weight
spaces of three strands. A functional that is cyclic on each weight space is a multiple `c k` of
the trace on the space with `k` strands of the second letter, so the functional is given by its
sector weights `c 1` (letters `uud`) and `c 2` (letters `udd`). This file asks what fixes them.

Let `R` be a commutative ring, `q · qi = 1`, and let `Ř` be the braid generator on the last two of
`n + 2` strands. The condition is `KinkInvariant`: closing the last strand after one crossing `Ř`
gives a functional of the other `n + 1` strands that again depends only on the sector. It is the first
Markov move, up to an arbitrary factor in each sector, which covers a framing factor.

## Results

* `ratio_forced`: the condition forces `c (k + 1) = q² c k` for `1 ≤ k ≤ n`. On three strands this
  is exactly the neutron–proton pair: `nucleon_ratio`, `c 2 = q² c 1`.
* `kinkInvariant_geometric`: the weights `c k = s · q^{2k}` satisfy the condition, for every `s`.
* `equal_weights`: equal weights on the two nucleon sectors are possible only if `(q² − 1) c = 0`. So
  the reading in which each sector trace is divided by its own total weight is excluded for `q² ≠ 1`.
* `exists_normaliser`: if a bar involution `q ↦ q⁻¹` exchanges the two sectors, then `c 1 = q⁻¹ s` and
  `c 2 = q s` with `s` invariant under the involution. One invariant factor `s` stays free.
* `decay_eq`: the functional is `s (q tr M_n − q⁻¹ tr M_p)`.

## What is not claimed

That the physical decay functional satisfies the two conditions; they are hypotheses. The factor `s` is not
fixed here: `s = 1/3` is the value per state and `s = 1/[2]³` is the share in the Markov trace. The functional
enters a mass difference only in a product with an energy scale, so `s` and that scale are one unknown.
-/

namespace QOU.Nuclear.DecayFunctionalKink

open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd)
open QOU.SchurWeyl.QuantumGL (braidEnd_apply_word)

variable {R : Type*} [CommRing R]

/-- The number of strands that carry the second letter. -/
def ones {n : ℕ} (w : Fin n → Fin 2) : ℕ := ∑ i, (w i : ℕ)

/-- The functional with weight `c k` on the sector with `k` strands of the second letter. -/
def sectorTrace (c : ℕ → R) {n : ℕ} (L : Module.End R (Tensor R 2 n)) : R :=
  ∑ w, c (ones w) * L (Pi.single w 1) w

/-- The projection to the word `a` on the first `n` strands, with the last strand free. -/
def wordProj {n : ℕ} (a : Fin n → Fin 2) : Module.End R (Tensor R 2 (n + 1)) where
  toFun v w := if Fin.init w = a then v w else 0
  map_add' v v' := by funext w; by_cases h : Fin.init w = a <;> simp [h]
  map_smul' r v := by funext w; by_cases h : Fin.init w = a <;> simp [h]

/-- Closing the last strand after one crossing gives a functional that depends only on the sector. -/
def KinkInvariant (q qi : R) (n : ℕ) (c : ℕ → R) : Prop :=
  ∃ d : ℕ → R, ∀ a : Fin (n + 1) → Fin 2,
    sectorTrace c (wordProj a * braidEnd q qi (Fin.last n)) = d (ones a)

theorem ones_snoc {n : ℕ} (a : Fin n → Fin 2) (x : Fin 2) :
    ones (Fin.snoc a x : Fin (n + 1) → Fin 2) = ones a + (x : ℕ) := by
  rw [ones, Fin.sum_univ_castSucc]
  simp only [Fin.snoc_castSucc, Fin.snoc_last]
  rfl

/-- The diagonal coefficient of the last crossing at a word. -/
theorem braidEnd_diag (q qi : R) {n : ℕ} (a : Fin (n + 1) → Fin 2) (x : Fin 2) :
    braidEnd q qi (Fin.last n) (Pi.single (Fin.snoc a x : Fin (n + 2) → Fin 2) 1)
        (Fin.snoc a x : Fin (n + 2) → Fin 2)
      = if a (Fin.last n) = x then q else if a (Fin.last n) < x then q - qi else 0 := by
  have h1 : (Fin.snoc a x : Fin (n + 2) → Fin 2) (Fin.last n).castSucc = a (Fin.last n) :=
    Fin.snoc_castSucc (α := fun _ => Fin 2) _ _ _
  have h2 : (Fin.snoc a x : Fin (n + 2) → Fin 2) (Fin.last n).succ = x := by
    rw [Fin.succ_last]; exact Fin.snoc_last (α := fun _ => Fin 2) _ _
  rw [braidEnd_apply_word, h1, h2, Pi.single_eq_same, mul_one, mul_one]
  by_cases h : a (Fin.last n) = x
  · rw [if_pos h, if_pos h]
  · rw [if_neg h, if_neg h, Pi.single_eq_of_ne, add_zero]
    intro e
    have e1 := congrFun e (Fin.last n).succ
    rw [Function.comp_apply, Equiv.swap_apply_right, h1, h2] at e1
    exact h e1

/-- The two terms of the closure: the last strand carries the first or the second letter. -/
theorem sectorTrace_kink (q qi : R) (c : ℕ → R) {n : ℕ} (a : Fin (n + 1) → Fin 2) :
    sectorTrace c (wordProj a * braidEnd q qi (Fin.last n))
      = if a (Fin.last n) = 0 then c (ones a) * q + c (ones a + 1) * (q - qi)
        else c (ones a + 1) * q := by
  have hw : ∀ (b : Fin (n + 1) → Fin 2) (x : Fin 2),
      c (ones (Fin.snoc b x : Fin (n + 2) → Fin 2))
          * (wordProj a * braidEnd q qi (Fin.last n) : Module.End R (Tensor R 2 (n + 2)))
            (Pi.single (Fin.snoc b x : Fin (n + 2) → Fin 2) 1) (Fin.snoc b x : Fin (n + 2) → Fin 2)
        = if b = a then c (ones a + (x : ℕ))
            * (if a (Fin.last n) = x then q else if a (Fin.last n) < x then q - qi else 0) else 0 := by
    intro b x
    rw [Module.End.mul_apply]
    show _ * (if Fin.init (Fin.snoc b x : Fin (n + 2) → Fin 2) = a then _ else 0) = _
    rw [Fin.init_snoc (α := fun _ => Fin 2)]
    by_cases h : b = a
    · subst h
      rw [if_pos rfl, if_pos rfl, braidEnd_diag, ones_snoc]
    · rw [if_neg h, if_neg h, mul_zero]
  rw [sectorTrace, QOU.SchurWeyl.TwoRow.sum_snoc]
  simp only [hw]
  rw [Finset.sum_eq_single a (fun b _ hb => by rw [if_neg hb, if_neg hb, add_zero])
    (fun h => absurd (Finset.mem_univ _) h), if_pos rfl, if_pos rfl]
  generalize a (Fin.last n) = t
  fin_cases t <;> simp

/-- A word with `k` second letters whose last letter is `x`, when there is room for one. -/
theorem exists_word {n k : ℕ} (x : Fin 2) (hx : (x : ℕ) ≤ k) (hk : k ≤ n + x) :
    ∃ a : Fin (n + 1) → Fin 2, ones a = k ∧ a (Fin.last n) = x := by
  refine ⟨Fin.snoc (fun i : Fin n => if (i : ℕ) < k - x then 1 else 0) x, ?_,
    Fin.snoc_last (α := fun _ => Fin 2) _ _⟩
  have h : ones (fun i : Fin n => if (i : ℕ) < k - x then (1 : Fin 2) else 0) = k - x := by
    have e : ∀ i : Fin n, (((if (i : ℕ) < k - x then (1 : Fin 2) else 0) : Fin 2) : ℕ)
        = if (i : ℕ) < k - x then 1 else 0 := fun i => by split_ifs <;> rfl
    rw [ones, Finset.sum_congr rfl fun i _ => e i,
      Fin.sum_univ_eq_sum_range (fun i => if i < k - x then 1 else 0), Finset.sum_boole,
      show (Finset.range n).filter (fun i => i < k - x) = Finset.range (k - x) by
        ext i; simp only [Finset.mem_filter, Finset.mem_range]; omega]
    simp
  rw [ones_snoc, h]
  omega

/-- **The first Markov move fixes the ratio of neighbouring sector weights.** -/
theorem ratio_forced {q qi : R} (hq : q * qi = 1) {n : ℕ} {c : ℕ → R}
    (h : KinkInvariant q qi n c) {k : ℕ} (h1 : 1 ≤ k) (hk : k ≤ n) : c (k + 1) = q ^ 2 * c k := by
  obtain ⟨d, hd⟩ := h
  obtain ⟨a, ha, ha0⟩ := exists_word (n := n) (k := k) 0 (Nat.zero_le _) (by simpa using hk)
  obtain ⟨b, hb, hb1⟩ := exists_word (n := n) (k := k) 1 (by simpa using h1) (by simp; omega)
  have e0 := hd a
  have e1 := hd b
  rw [sectorTrace_kink, ha0, if_pos rfl, ha] at e0
  rw [sectorTrace_kink, hb1, if_neg one_ne_zero, hb] at e1
  linear_combination (-q) * (e0 - e1) - c (k + 1) * hq

/-- **On three strands the condition concerns exactly the two nucleon sectors.** -/
theorem nucleon_ratio {q qi : R} (hq : q * qi = 1) {c : ℕ → R} (h : KinkInvariant q qi 1 c) :
    c 2 = q ^ 2 * c 1 := ratio_forced hq h le_rfl le_rfl

/-- The weights `s · q^{2k}` satisfy the condition for every `s`. -/
theorem kinkInvariant_geometric {q qi : R} (hq : q * qi = 1) (n : ℕ) (s : R) :
    KinkInvariant q qi n fun k => s * q ^ (2 * k) := by
  refine ⟨fun k => s * q ^ (2 * k + 3), fun a => ?_⟩
  rw [sectorTrace_kink]
  split_ifs
  · linear_combination (-s * q ^ (2 * ones a + 1)) * hq
  · ring

/-- **Equal weights on the two nucleon sectors** leave only `(q² − 1) c = 0`. -/
theorem equal_weights {q qi : R} (hq : q * qi = 1) {c : ℕ → R} (h : KinkInvariant q qi 1 c)
    (he : c 2 = c 1) : (q ^ 2 - 1) * c 1 = 0 := by
  linear_combination he - nucleon_ratio hq h

/-- **One invariant factor stays free** when an involution `q ↦ q⁻¹` exchanges the two sectors. -/
theorem exists_normaliser {q qi : R} (hq : q * qi = 1) (bar : R →+* R) (hbar : bar q = qi)
    {c : ℕ → R} (h : KinkInvariant q qi 1 c) (hc : bar (c 2) = c 1) :
    ∃ s, bar s = s ∧ c 1 = qi * s ∧ c 2 = q * s := by
  have hr := nucleon_ratio hq h
  have hs : bar (q * c 1) = q * c 1 := by
    have h1 : c 2 * qi = q * c 1 := by linear_combination qi * hr + q * c 1 * hq
    have h2 : qi * bar (c 1) = q * c 1 := by
      have h3 := congrArg bar hr
      rw [hc, map_mul, map_pow, hbar] at h3
      linear_combination (-q) * h3 - qi * bar (c 1) * hq
    rw [map_mul, hbar, h2]
  exact ⟨q * c 1, hs, by linear_combination (-c 1) * hq, by rw [hr]; ring⟩

/-- The converse: weights `q⁻¹ s` and `q s` with an invariant `s` are exchanged by the involution. -/
theorem bar_of_normaliser {q qi : R} (bar : R →+* R) (hbar : bar q = qi) {s : R} (hs : bar s = s) :
    bar (q * s) = qi * s := by rw [map_mul, hbar, hs]

/-- **The decay functional** of elements with sector traces `tp` and `tn`. -/
theorem decay_eq {q qi : R} (hq : q * qi = 1) (bar : R →+* R) (hbar : bar q = qi) {c : ℕ → R}
    (h : KinkInvariant q qi 1 c) (hc : bar (c 2) = c 1) :
    ∃ s, bar s = s ∧ ∀ tp tn : R, c 2 * tn - c 1 * tp = s * (q * tn - qi * tp) := by
  obtain ⟨s, hs, h1, h2⟩ := exists_normaliser hq bar hbar h hc
  exact ⟨s, hs, fun tp tn => by rw [h1, h2]; ring⟩

end QOU.Nuclear.DecayFunctionalKink
