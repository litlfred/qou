import QOU.Observations.QCltMarkovCumulantSlopeSharp

/-!
# The top-window cumulant sum of the centred generator sum

Setting as in `QCltMarkovCumulantsAllOrders`: `T : MarkovTower δ ε`, `X_i = e_i − ε`, `M` the
joint moment of a word and `cum` its joint cumulant. For a window of `k` indices (level `k`,
indices `Fin k`) write `W_{2k}(k)` (`topWindow`) for the sum of the joint cumulants of the
words of length `2k` whose index set is the whole window. It is the top coefficient of the
slope of `κ_{2k}(S_n)` (`QCltMarkovCumulantSlopeSharp`).

## Main results

* `topWindow_eq_pairWindow`: **`W_{2k}(k)` is the sum of the joint cumulants of the pair
  words**, the words in which each index of the window occurs exactly twice. A word that
  covers the window and has an index occurring once has cumulant `0`
  (`cum_eq_zero_of_count_one`); otherwise every index occurs at least twice, and the length
  `2k` leaves no room for a third occurrence.
* `zigzag`, `zigzag_values`: the Euler zigzag numbers by the Seidel–Entringer triangle, so
  `zigzag (2k − 1)` is the tangent number `T_{2k−1}` (OEIS A000182).
* `crossChain`, `crossChain_one`, `crossChain_two`, `crossChain_three`: the number `N_k` of
  pair words on `k` indices in which the chords of `i` and `i + 1` interleave for every `i`;
  `N_1, N_2, N_3 = 1, 2, 12 = k T_{2k−1}/2^{k−1}` (`topCoeff_values`).

## Proved downstream

At `ε = 1/δ`, with `β = 1 − δ⁻²` and `χ_i(w) = 1` when the chords of `i − 1` and `i` cross:
`τ(X_w) = β ∏_{i ≥ 1} (β − χ_i(w))` for a pair word `w` (`M_pair`,
`QCltMarkovTopWindowMoment`), hence `cum(w) = (−1)^{k−1} β ∏ χ_i(w)` (`cum_pair`, Mayer
expansion on the path) and `W_{2k}(k) = (−1)^{k−1} β N_k` (`topWindow_eq_crossChain`,
`QCltMarkovTopWindowCumulant`). Then `2^{k−1} N_k = k T_{2k−1}` for every `k ≥ 1`
(`crossChain_tangent`, `CrossingChainTangentNumbers`), so `W_{2k}(k)` is
`(−1)^{k−1} β k T_{2k−1}/2^{k−1}` (`topWindow_tangent`,
`QCltMarkovTopWindowCumulant`).
The probe `computations/qclt/tl_top_window_crossing_probe.py` checks the count for `k ≤ 11`,
exactly.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltMarkovTopWindow

open Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantSlopeSharp

/-! ## The top window is a sum over pair words -/

section Tower

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

/-- `W_{2k}(k)`: the sum of the joint cumulants of the words of length `2k` on the window
`Fin k` that use every index of the window. -/
noncomputable def topWindow (k : ℕ) : K :=
  wsum (2 * k) (fun l : List (Fin k) => if ∀ i : Fin k, i ∈ l then cum (M T k) l else 0)

/-- The sum of the joint cumulants of the pair words on `Fin k`: each index exactly twice. -/
noncomputable def pairWindow (k : ℕ) : K :=
  wsum (2 * k) (fun l : List (Fin k) =>
    if ∀ i : Fin k, l.count i = 2 then cum (M T k) l else 0)

/-- The letter counts of a word over `Fin k` add up to its length. -/
theorem sum_count_eq_length {k : ℕ} (l : List (Fin k)) : ∑ i, l.count i = l.length := by
  rw [← List.sum_toFinset_count_eq_length]
  exact (Finset.sum_subset (Finset.subset_univ _) (fun i _ hi => by
    rw [List.mem_toFinset] at hi; exact List.count_eq_zero.mpr hi)).symm

/-- **The top window is the pair-word sum**: `W_{2k}(k) = Σ_{w pair word} cum(w)`. -/
theorem topWindow_eq_pairWindow (k : ℕ) : topWindow T k = pairWindow T k := by
  refine wsum_congr _ (fun l hl => ?_)
  by_cases h2 : ∀ i : Fin k, l.count i = 2
  · have hm : ∀ i : Fin k, i ∈ l := fun i => List.count_pos_iff.mp (by rw [h2 i]; omega)
    rw [if_pos hm, if_pos h2]
  · rw [if_neg h2]
    split_ifs with hm
    · push_neg at h2
      obtain ⟨j, hj⟩ := h2
      by_cases h1 : ∃ c : Fin k, l.count c = 1
      · obtain ⟨c, hc⟩ := h1
        exact cum_eq_zero_of_count_one T k (l.length + 1) l (Nat.lt_succ_self _) c hc
      · push_neg at h1
        exfalso
        have hge : ∀ i : Fin k, 2 ≤ l.count i := fun i => by
          have := List.count_pos_iff.mpr (hm i); have := h1 i; omega
        have hj3 : 3 ≤ l.count j := by have := hge j; omega
        have hsum := sum_count_eq_length l
        have hlow : ∑ i : Fin k, (2 + if i = j then 1 else 0) ≤ ∑ i, l.count i :=
          Finset.sum_le_sum (fun i _ => by
            split_ifs with h
            · subst h; omega
            · simpa using hge i)
        rw [Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ j] at hlow
        simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul,
          Finset.mem_univ, if_true] at hlow
        omega
    · rfl

end Tower

/-! ## Tangent numbers and the crossing-chain count -/

/-- Row `n` of the Seidel–Entringer (boustrophedon) triangle:
row `n + 1` is the running sums of row `n` reversed, starting from `0`. -/
def entringerRow : ℕ → List ℕ
  | 0 => [1]
  | n + 1 => (entringerRow n).reverse.scanl (· + ·) 0

/-- **The Euler zigzag numbers** `E_n` (the number of alternating permutations of `n`), the
last entry of row `n`. For odd `n = 2k − 1` they are the tangent numbers `T_{2k−1}`. -/
def zigzag (n : ℕ) : ℕ := (entringerRow n).getLastD 0

theorem zigzag_values :
    (List.range 12).map zigzag = [1, 1, 1, 2, 5, 16, 61, 272, 1385, 7936, 50521, 353792] := by
  decide

/-- The top-window coefficient `a_k = k T_{2k−1} / 2^{k−1}` (OEIS A002105 times
`k`). -/
def topCoeff (k : ℕ) : ℕ := k * zigzag (2 * k - 1) / 2 ^ (k - 1)

theorem topCoeff_values :
    (List.range 9).map topCoeff = [0, 1, 2, 12, 136, 2480, 66336, 2446528, 118984832] := by
  decide

/-- The chords of `a` and `b` interleave in `l`: the letters `a, b` of `l` read `abab` or
`baba`. -/
def crosses {k : ℕ} (l : List (Fin k)) (a b : Fin k) : Bool :=
  let s := l.filter (fun x => x = a || x = b)
  s == [a, b, a, b] || s == [b, a, b, a]

/-- The word `l` is a crossing chain: the chords of `i` and `i + 1` interleave for all `i`. -/
def IsCrossChain {k : ℕ} (l : List (Fin k)) : Prop :=
  (∀ i : Fin k, l.count i = 2) ∧
    ∀ i j : Fin k, j.val = i.val + 1 → crosses l i j = true

instance {k : ℕ} (l : List (Fin k)) : Decidable (IsCrossChain l) := by
  unfold IsCrossChain; infer_instance

/-- **`N_k`**: the number of crossing chains of length `2k` on `Fin k`. -/
def crossChain (k : ℕ) : ℤ :=
  wsum (2 * k) (fun l : List (Fin k) => if IsCrossChain l then 1 else 0)

theorem crossChain_one : crossChain 1 = 1 := by decide

theorem crossChain_two : crossChain 2 = 2 := by decide

theorem crossChain_three : crossChain 3 = 12 := by decide

end QOU.Observations.QCltMarkovTopWindow
