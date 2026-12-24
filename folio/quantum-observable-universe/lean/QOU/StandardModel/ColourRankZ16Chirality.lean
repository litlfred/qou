import Mathlib.Tactic

/-!
# The strand count from chirality and the `ℤ/16` anomaly of the centre `ℤ/4`

Named choices N34 (rank of the colour fundamental `W`) and N35 (the starting module
`5 = W ⊕ V`), milestone `qou-nt00`. Audit: `docs/audits/2026-12-07-n-table-colour-flavour.md`.

## Setting

Take `n` strands, a state being the subset `S ⊆ {0, …, n-1}` it carries, and matter the even part
(`|S|` even), as in `prop:odd-strands-force-chirality` (`QOU.StandardModel`), where chirality is
proved equivalent to `n` odd. On the even part the degree grading shifted by `n/2` is the charge
`X = n - 2|S|` (for `n = 5` this is `X = 5(B - L) - 4Y`; García-Etxebarria–Montero 2018). It is
the `U(1)` of the spin representation of `U(n) ⊂ Spin(2n)`, and for `n` odd `exp(iπX/2)` generates
the centre `ℤ/4` of `Spin(2n)`, whose square is `(-1)^F`.

A Weyl fermion of `ℤ/4` charge `1` generates the anomaly group `Ω₅^{Spin ×_{ℤ/2} ℤ/4} ≅ ℤ/16`,
and charge `3` contributes `-1` (García-Etxebarria–Montero, JHEP 08 (2019) 003; Hsieh,
arXiv:1808.02881). This file proves the arithmetic that the literature statement turns into a
condition on `n`:

* `xCharge_mod_four`: on the even part every state has `X ≡ n (mod 4)`, so every state contributes
  the same unit `±1` to the `ℤ/16` anomaly;
* `two_mul_card_evenSubsets`: the even part has `2^(n-1)` states (`n ≥ 1`);
* `sixteen_dvd_iff`: `16 ∣ 2^(n-1)` iff `n ≥ 5` (`n ≥ 1`);
* `isLeast_five`: `5` is the least odd `n ≥ 1` whose even part is free of that anomaly;
* `colour_rank_of_strands`: with the weak block of rank two (derived, `prop:transcription-fibre-rank-two`),
  the colour block has rank `n - 2`, which is `3` at `n = 5` and at least `3` for every admissible `n`.

## What this does and does not settle

It does **not** derive `n = 5`: every odd `n ≥ 5` passes both tests. It replaces the input
"`n = 5`" by "the least chiral strand count whose one-generation module is free of the anomaly of
its centre `ℤ/4`", a minimality premise, beside the existing Bring `S₅` route
(`prop:strand-count-from-bring`). Whether the centre `ℤ/4` is a symmetry the framework gauges is an
input. Finite combinatorics and integer arithmetic only; no measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ColourRankZ16Chirality

open Finset

/-- The even (matter) part: subsets of `Fin n` of even cardinality. -/
def evenSubsets (n : ℕ) : Finset (Finset (Fin n)) :=
  (univ : Finset (Fin n)).powerset.filter (fun S => Even S.card)

/-- The charge `X = n - 2|S|` of a state with `k = |S|` strands. -/
def xCharge (n k : ℕ) : ℤ := (n : ℤ) - 2 * (k : ℤ)

/-- On the even part all states have the same `X` modulo `4`, namely `n`. -/
theorem xCharge_mod_four (n k : ℕ) (hk : Even k) : xCharge n k ≡ (n : ℤ) [ZMOD 4] := by
  obtain ⟨j, rfl⟩ := hk
  unfold xCharge
  apply Int.ModEq.symm
  apply Int.modEq_iff_dvd.mpr
  exact ⟨-j, by push_cast; ring⟩

/-- For `n` odd, the common value of `X` modulo `4` is a unit (`1` or `3`), so every matter state
carries `ℤ/4` charge `±1`. -/
theorem xCharge_odd (n k : ℕ) (hn : Odd n) (hk : Even k) : Odd (xCharge n k) := by
  obtain ⟨j, rfl⟩ := hk
  obtain ⟨m, rfl⟩ := hn
  exact ⟨(m : ℤ) - 2 * j, by unfold xCharge; push_cast; ring⟩

private theorem sum_one_add_neg_one_pow (n : ℕ) (hn : 1 ≤ n) :
    ∑ S ∈ (univ : Finset (Fin n)).powerset, ((1 : ℤ) + (-1) ^ S.card) = 2 ^ n := by
  rw [sum_add_distrib, Finset.sum_powerset_neg_one_pow_card]
  have hne : (univ : Finset (Fin n)) ≠ ∅ := by
    intro h
    have : (⟨0, hn⟩ : Fin n) ∈ (univ : Finset (Fin n)) := mem_univ _
    rw [h] at this; simp at this
  simp [hne]

/-- **The even part has `2^(n-1)` states**: `2 · #even = 2^n` for `n ≥ 1`. -/
theorem two_mul_card_evenSubsets (n : ℕ) (hn : 1 ≤ n) :
    2 * (evenSubsets n).card = 2 ^ n := by
  have h := sum_one_add_neg_one_pow n hn
  have hterm : ∀ S : Finset (Fin n),
      ((1 : ℤ) + (-1) ^ S.card) = if Even S.card then 2 else 0 := by
    intro S
    rcases Nat.even_or_odd S.card with he | ho
    · rw [if_pos he, he.neg_one_pow]; norm_num
    · rw [if_neg (Nat.not_even_iff_odd.mpr ho), ho.neg_one_pow]; norm_num
  rw [Finset.sum_congr rfl (fun S _ => hterm S), ← Finset.sum_filter] at h
  simp only [sum_const, nsmul_eq_mul] at h
  have : ((2 * (evenSubsets n).card : ℕ) : ℤ) = ((2 ^ n : ℕ) : ℤ) := by
    push_cast; unfold evenSubsets; linarith
  exact_mod_cast this

/-- **`16 ∣ 2^(n-1)` iff `n ≥ 5`** (for `n ≥ 1`). -/
theorem sixteen_dvd_iff (n : ℕ) (hn : 1 ≤ n) : 16 ∣ 2 ^ (n - 1) ↔ 5 ≤ n := by
  rw [show (16 : ℕ) = 2 ^ 4 by norm_num, Nat.pow_dvd_pow_iff_le_right (by norm_num)]
  omega

/-- The anomaly-free chiral strand counts. -/
def Admissible (n : ℕ) : Prop := Odd n ∧ 1 ≤ n ∧ 16 ∣ 2 ^ (n - 1)

/-- **`5` is the least chiral strand count free of the `ℤ/16` anomaly.** Every admissible `n` is
odd and at least `5`; `5` is admissible. -/
theorem isLeast_five : IsLeast {n : ℕ | Admissible n} 5 := by
  refine ⟨⟨⟨2, rfl⟩, by norm_num, by norm_num⟩, ?_⟩
  rintro n ⟨_, h1, h16⟩
  exact (sixteen_dvd_iff n h1).mp h16

/-- Odd counts `≥ 5` are all admissible: the anomaly does not single out `5` without minimality. -/
theorem admissible_of (n : ℕ) (hodd : Odd n) (h5 : 5 ≤ n) : Admissible n :=
  ⟨hodd, by omega, (sixteen_dvd_iff n (by omega)).mpr h5⟩

/-- `7` is admissible, so `isLeast_five` needs its minimality. -/
theorem seven_admissible : Admissible 7 := admissible_of 7 ⟨3, rfl⟩ (by norm_num)

/-- **Colour rank.** With a weak block of rank `2`, an admissible count leaves a colour block of
rank `n - 2 ≥ 3`, odd; it is exactly `3` at the least admissible count. -/
theorem colour_rank_of_strands (n : ℕ) (hn : Admissible n) :
    3 ≤ n - 2 ∧ Odd (n - 2) ∧ (n = 5 → n - 2 = 3) := by
  obtain ⟨hodd, h1, h16⟩ := hn
  have h5 := (sixteen_dvd_iff n h1).mp h16
  refine ⟨by omega, ?_, fun h => by omega⟩
  obtain ⟨m, rfl⟩ := hodd
  exact ⟨m - 1, by omega⟩

/-- At `n = 3` (colour rank `1`) the even part has `4` states, so the anomaly is `±4 ≠ 0` in `ℤ/16`. -/
theorem three_anomalous : ¬ 16 ∣ 2 ^ (3 - 1) := by norm_num

end QOU.StandardModel.ColourRankZ16Chirality
