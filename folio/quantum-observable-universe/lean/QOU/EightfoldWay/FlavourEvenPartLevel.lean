/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import QOU.BringsSurface.KirillovOstrikADE

/-!
# Flavour as the integer-spin part of `SU(2)_k`: rank 3 with no invertible object forces `k = 5`

Follow-on to `QOU.EightfoldWay.FlavourLevelSelection` (#15641). There the level-7 selection
needs one named hypothesis: primitivity, which on rank-3 modular data is the same as "no simple
object other than `𝟙` is invertible". Here that hypothesis is replaced by a structural one on
the braid side.

**Hypothesis (E).** The flavour category is the integer-spin part of the level-`k` category
`C_k` of `U_q(sl₂)` / Temperley–Lieb (labels `j` even, `0 ≤ j ≤ k`, spin `j/2`), with three
simple objects (one per generation, `dim W = 3`).

**Result.** Under (E):
* rank 3 holds exactly at `k = 4` or `k = 5` (`evenLabels_card_eq_three_iff`);
* the only invertible simples of `C_k` are `L₀` and `L_k` (`invertible_iff`, from the truncated
  Clebsch–Gordan rule); `L_k` is integer-spin exactly when `k` is even;
* so "rank 3 and no nontrivial invertible simple" holds exactly at `k = 5`
  (`rank_three_no_invertible_iff`). At `k = 4` the spin-2 simple is invertible: this is the
  pointed `ℤ/3` case (`SU(3)₁` after condensing `L₄`), whose `B₃` representation is reducible.
* At `k = 5` the conformal weights of `L₀, L₂, L₄` are `0, 2/7, 6/7` (`confWeight_level_five`):
  the twists are `1, ζ², ζ⁶` with `ζ = e^{2πi/7}`. Multiplied by `ζ²` they are `ζ², ζ⁴, ζ`, the
  `T` of #15614. So the conductor is `k + 2 = 7`, and the category is `SO(3)₅ = (A₁,5)½`, whose
  `B₃` image is the Klein `PSL(2,7)`.

Ising is excluded by (E) itself: it is all of `C₂` (half-integer spin `L₁`), and the integer-spin
part of `C₂` has rank 2.

So the chain is: integer spin (E) + three generations ⇒ `k ∈ {4, 5}`; no invertible flavour
simple ⇒ `k = 5` ⇒ `q² = e^{2πi/7}` ⇒ conductor 7, `PSL(2,7)`, complex. The invertibility
condition now has a braid-side meaning: `L_k` is the simple current, the level-`k`
Jones–Wenzl idempotent of maximal length, and it is integer-spin only for even `k`.

Tiers: proved (the label arithmetic, the fusion-rule invertibility, the conformal weights).
Cited: that `C_k` has fusion given by the truncated Clebsch–Gordan rule and twists
`e^{2πi h_j}` (Kirillov–Ostrik, used as in `KirillovOstrikADE`), and the identification of the
`k = 5` integer-spin part with `(A₁,5)½` (Rowell–Stong–Wang 2009). Named hypothesis: (E). No
measured input.
-/

namespace QOU.EightfoldWay.FlavourEvenPartLevel

open QOU.BringsSurface.KirillovOstrikADE

/-- Integer-spin labels `j` (even) with `0 ≤ j ≤ k`. -/
def evenLabels (k : ℕ) : Finset ℕ := (Finset.range (k + 1)).filter (fun j => j % 2 = 0)

theorem evenLabels_card (k : ℕ) : (evenLabels k).card = k / 2 + 1 := by
  induction k with
  | zero => decide
  | succ n ih =>
    unfold evenLabels at *
    rw [Finset.range_add_one, Finset.filter_insert]
    split_ifs with h
    · rw [Finset.card_insert_of_notMem (by simp), ih]; omega
    · rw [ih]; omega

/-- **Rank 3.** The integer-spin part of `C_k` has three simples exactly at `k = 4, 5`. -/
theorem evenLabels_card_eq_three_iff (k : ℕ) : (evenLabels k).card = 3 ↔ k = 4 ∨ k = 5 := by
  rw [evenLabels_card]; omega

/-- `L_j` is invertible in `C_k`: `L_j ⊗ L_j` contains only `L₀`. -/
def IsInvertible (k j : ℕ) : Prop := ∀ c, Fuses k j j c → c = 0

/-- **Invertible simples of `C_k`** are `L₀` and `L_k`. -/
theorem invertible_iff (k j : ℕ) (hj : j ≤ k) : IsInvertible k j ↔ j = 0 ∨ j = k := by
  unfold IsInvertible Fuses
  constructor
  · intro h
    by_contra hne
    have := h 2 ⟨⟨by omega, by omega, by omega⟩, by omega, by omega⟩
    omega
  · rintro (rfl | rfl) c ⟨⟨h1, h2, h3⟩, _, h4⟩ <;> omega

/-- **Rank 3 with no nontrivial invertible integer-spin simple forces `k = 5`.** -/
theorem rank_three_no_invertible_iff (k : ℕ) :
    ((evenLabels k).card = 3 ∧ ∀ j ∈ evenLabels k, IsInvertible k j → j = 0) ↔ k = 5 := by
  constructor
  · rintro ⟨h3, hinv⟩
    rcases (evenLabels_card_eq_three_iff k).mp h3 with rfl | rfl
    · have := hinv 4 (by decide) ((invertible_iff 4 4 le_rfl).mpr (Or.inr rfl))
      omega
    · rfl
  · rintro rfl
    refine ⟨by decide, ?_⟩
    intro j hj hinv
    have hj' : j ≤ 5 := by
      simp [evenLabels] at hj; omega
    rcases (invertible_iff 5 j hj').mp hinv with h | h
    · exact h
    · simp [evenLabels] at hj; omega

/-- At `k = 4` the spin-2 simple is invertible (the pointed `ℤ/3` case). -/
theorem level_four_has_invertible : IsInvertible 4 4 :=
  (invertible_iff 4 4 le_rfl).mpr (Or.inr rfl)

/-- **Conductor 7.** At `k = 5` the integer-spin conformal weights are `0, 2/7, 6/7`. -/
theorem confWeight_level_five :
    confWeight 5 0 = 0 ∧ confWeight 5 2 = 2 / 7 ∧ confWeight 5 4 = 6 / 7 := by
  unfold confWeight; norm_num

/-- `k + 2 = 7` is the order of every twist ratio: `7 · h_j ∈ ℤ` and `h_2 ∉ ℤ`. -/
theorem level_five_conductor :
    (∀ j ∈ evenLabels 5, ∃ n : ℤ, 7 * confWeight 5 j = n) ∧ ¬ ∃ n : ℤ, confWeight 5 2 = n := by
  refine ⟨?_, ?_⟩
  · intro j hj
    have : j = 0 ∨ j = 2 ∨ j = 4 := by simp [evenLabels] at hj; omega
    rcases this with rfl | rfl | rfl
    · exact ⟨0, by unfold confWeight; norm_num⟩
    · exact ⟨2, by unfold confWeight; norm_num⟩
    · exact ⟨6, by unfold confWeight; norm_num⟩
  · rintro ⟨n, hn⟩
    rw [(confWeight_level_five).2.1] at hn
    have h7 : (2 : ℚ) = 7 * n := by linarith
    have : (2 : ℤ) = 7 * n := by exact_mod_cast h7
    omega

/-- Ising is outside (E): the integer-spin part of `C₂` has rank 2. -/
theorem level_two_even_rank : (evenLabels 2).card = 2 := by decide

/-! ## The two rank-3 levels: colour at `k = 4`, flavour at `k = 5`

Both levels with a rank-3 integer-spin part are used, for different things.
At `k = 4` the top simple `L₄` is invertible with trivial twist (`h₄ = 1`), so `L₀ ⊕ L₄` passes
the condensation test; its local modules are the `SU(3)₁` data `𝟙, f₊, f₋` that
`FlavourLocalModuleSU3LevelOne` uses for the non-self-dual `W` (the colour fundamental).
At `k = 5` there is no nontrivial invertible simple, so nothing condenses, and the braid
representation is the primitive conductor-7 one. -/

/-- **Rank 3 with a condensable simple current forces `k = 4`.** -/
theorem rank_three_condensable_iff (k : ℕ) :
    ((evenLabels k).card = 3 ∧ IsInvertible k k ∧ TrivialTwist k k) ↔ k = 4 := by
  constructor
  · rintro ⟨h3, -, ht⟩
    rcases (evenLabels_card_eq_three_iff k).mp h3 with rfl | rfl
    · rfl
    · exact absurd ht (by decide)
  · rintro rfl
    exact ⟨by decide, level_four_has_invertible, by decide⟩

/-- At `k = 4` the top simple is a boson: `h₄ = 1`. -/
theorem confWeight_level_four_top : confWeight 4 4 = 1 := by
  rw [confWeight_top]; norm_num

/-- **The rank-3 split.** A rank-3 integer-spin part is either the condensable level `k = 4`
(colour `W`, via `SU(3)₁`) or the level `k = 5` with no nontrivial invertible simple
(flavour, conductor 7); never both. -/
theorem rank_three_split (k : ℕ) (h3 : (evenLabels k).card = 3) :
    (k = 4 ∧ IsInvertible k k ∧ TrivialTwist k k) ∨
      (k = 5 ∧ ∀ j ∈ evenLabels k, IsInvertible k j → j = 0) := by
  rcases (evenLabels_card_eq_three_iff k).mp h3 with rfl | rfl
  · exact Or.inl ⟨rfl, level_four_has_invertible, by decide⟩
  · exact Or.inr ⟨rfl, ((rank_three_no_invertible_iff 5).mpr rfl).2⟩

/-! ## Monodromy of the top simple current: which rank-3 level splits off as a Deligne factor

The monodromy charge of `L_k` against `L_j` is `h_{k-j} − h_k − h_j = −j/2`
(`top_monodromy_charge`), so the double braiding is `(−1)^j`.

* `k = 4`: `L₄` lies in the integer-spin part and has integer charge against every even `j`
  (`level_four_top_transparent`). The integer-spin part is degenerate: it is not modular by
  itself, and becomes modular only after condensing `L₀ ⊕ L₄` (the `SU(3)₁` of colour `W`).
* `k = 5`: `L₅` is not in the integer-spin part (`top_mem_evenLabels_iff`), and it has
  half-integer charge against every odd `j`, so it centralises exactly the integer-spin part.
  This is the Müger splitting `SU(2)₅ ≅ SO(3)₅ ⊠ ⟨L₅⟩` (Müger 2003): flavour is a Deligne factor of
  `SU(2)₅`, with no condensation. The splitting itself is cited, not proved here. -/

/-- The monodromy charge of the top simple current: `h_{k−j} − h_k − h_j = −j/2`. -/
theorem top_monodromy_charge (k j : ℕ) (hj : j ≤ k) :
    confWeight k (k - j) - confWeight k k - confWeight k j = -(j : ℚ) / 2 := by
  unfold confWeight
  rw [Nat.cast_sub hj, ← sub_div, ← sub_div, div_eq_iff (by positivity)]
  ring

/-- `L_k` is in the integer-spin part exactly when `k` is even. -/
theorem top_mem_evenLabels_iff (k : ℕ) : k ∈ evenLabels k ↔ k % 2 = 0 := by
  simp [evenLabels]

/-- At `k = 4`, `L₄` has integer monodromy charge against every integer-spin simple:
it is transparent there, so the integer-spin part of `C₄` is degenerate. -/
theorem level_four_top_transparent :
    4 ∈ evenLabels 4 ∧ ∀ j ∈ evenLabels 4, ∃ n : ℤ,
      confWeight 4 (4 - j) - confWeight 4 4 - confWeight 4 j = n := by
  refine ⟨by decide, fun j hj => ?_⟩
  have : j = 0 ∨ j = 2 ∨ j = 4 := by simp [evenLabels] at hj; omega
  rcases this with rfl | rfl | rfl
  · exact ⟨0, by unfold confWeight; norm_num⟩
  · exact ⟨-1, by unfold confWeight; norm_num⟩
  · exact ⟨-2, by unfold confWeight; norm_num⟩

/-- At `k = 5`, `L₅` is outside the integer-spin part and has half-integer charge against
every odd `j`: it centralises exactly the integer-spin simples. -/
theorem level_five_top_splits :
    5 ∉ evenLabels 5 ∧ ∀ j ≤ 5, j % 2 = 1 → ¬ ∃ n : ℤ,
      confWeight 5 (5 - j) - confWeight 5 5 - confWeight 5 j = n := by
  refine ⟨by decide, fun j hj hodd => ?_⟩
  rintro ⟨n, hn⟩
  rw [top_monodromy_charge 5 j hj] at hn
  have h : (j : ℚ) = -2 * n := by linarith
  have h' : (j : ℤ) = -2 * n := by exact_mod_cast h
  omega

/-- **`prop:integer-spin-rank-three-levels`, bundled.** The integer-spin part of `C_k` has three
simple objects exactly at `k = 4` and `k = 5`; `L_j` is invertible exactly for `j = 0` or `j = k`;
rank three with no nontrivial invertible object happens exactly at `k = 5`; and at `k = 5` the
conformal weights are `0, 2/7, 6/7`, all of order `7` and not all integral. -/
theorem integer_spin_rank_three_levels :
    (∀ k : ℕ, (evenLabels k).card = 3 ↔ k = 4 ∨ k = 5) ∧
    (∀ k j : ℕ, j ≤ k → (IsInvertible k j ↔ j = 0 ∨ j = k)) ∧
    (∀ k : ℕ, ((evenLabels k).card = 3 ∧ ∀ j ∈ evenLabels k, IsInvertible k j → j = 0) ↔ k = 5) ∧
    (confWeight 5 0 = 0 ∧ confWeight 5 2 = 2 / 7 ∧ confWeight 5 4 = 6 / 7) ∧
    ((∀ j ∈ evenLabels 5, ∃ n : ℤ, 7 * confWeight 5 j = n) ∧ ¬ ∃ n : ℤ, confWeight 5 2 = n) :=
  ⟨evenLabels_card_eq_three_iff, invertible_iff, rank_three_no_invertible_iff,
    confWeight_level_five, level_five_conductor⟩

end QOU.EightfoldWay.FlavourEvenPartLevel
