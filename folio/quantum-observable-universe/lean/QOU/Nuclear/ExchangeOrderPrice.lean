import QOU.Nuclear.ExchangeQILP
import Mathlib.Data.ZMod.Basic

/-!
# What a crossing must cost for the q-ILP order (bean qou-6ldx)

The q-ILP compares crossings first and an action afterwards. Here the rank-two trace is taken as the action and weighed against the crossings,
one factor `t` for each crossing, on states that exchange strands.

* `colourings σ`: the two-valued functions constant on the loops of `σ`. This is the trace at `q = 1` on strands with two
  states, when the strands close up by `σ`.
* `halves_at_most`: one more crossing lowers it by a factor of at most `2`.
* `apart_least`: so at a price `t ≥ 2` no exchange is cheaper than none.
* `two_swaps_cheaper_iff`: below `2` two swaps between two nucleons are cheaper than none. The least price is exactly `2`.
* `apart_weighs_most`: read as a weight, the same number is largest when nothing is exchanged, at every price `t ≥ 1`.
* `join_price`: for every `q`, joining a fresh strand breaks even at the price `q + q⁻¹`, for both signs of the crossing,
  once the framing factor is removed.
* `price_q_below`, `inverse_join_at_price_q`, `positive_join_at_price_q`: the price `q` is below `q + q⁻¹`. With the
  framing kept it is too low for an inverse join at every `q > 0`, and for a positive one when `q⁴ < q² + 1`.
-/

namespace QOU.Nuclear.ExchangeOrderPrice

open Equiv

section AtOne

variable {S : Type*} [Fintype S] [DecidableEq S]

/-- Two-valued functions that are constant on the loops of `σ`. -/
def fixedBy (σ : Perm S) : Finset (S → ZMod 2) := Finset.univ.filter fun f => ∀ s, f (σ s) = f s

/-- The trace at `q = 1` of strands with two states that close up by `σ`. -/
def colourings (σ : Perm S) : ℕ := (fixedBy σ).card

/-- **One more crossing divides the value by at most two.** -/
theorem halves_at_most (σ : Perm S) (a b : S) : colourings σ ≤ 2 * colourings (swap a b * σ) := by
  set E := (fixedBy σ).filter fun f => f a = f b with hE
  set D := (fixedBy σ).filter fun f => ¬ f a = f b with hD
  have hsum : E.card + D.card = colourings σ := Finset.card_filter_add_card_filter_not _
  have hEsub : E ⊆ fixedBy (swap a b * σ) := by
    intro f hf
    simp only [hE, fixedBy, Finset.mem_filter, Finset.mem_univ, true_and] at hf ⊢
    intro s
    rw [Perm.mul_apply]
    have hsw : ∀ x, f (swap a b x) = f x := fun x => by
      rcases eq_or_ne x a with rfl | ha
      · rw [swap_apply_left, hf.2]
      · rcases eq_or_ne x b with rfl | hb
        · rw [swap_apply_right, hf.2]
        · rw [swap_apply_of_ne_of_ne ha hb]
    rw [hsw, hf.1]
  have hDE : D.card ≤ E.card := by
    rcases D.eq_empty_or_nonempty with h | ⟨g, hg⟩
    · simp [h]
    · refine Finset.card_le_card_of_injOn (fun f => f + g) ?_ fun f _ f' _ h => add_right_cancel h
      intro f hf
      simp only [hD, hE, fixedBy, Finset.coe_filter, Finset.mem_filter, Finset.mem_univ, true_and,
        Set.mem_ofPred_eq, Pi.add_apply] at hf hg ⊢
      refine ⟨fun s => by rw [hf.1, hg.1], ?_⟩
      have key : ∀ x y u v : ZMod 2, x ≠ y → u ≠ v → x + u = y + v := by decide
      exact key _ _ _ _ hf.2 hg.2
  have := Finset.card_le_card hEsub
  unfold colourings at hsum ⊢; omega

/-- `l.length` crossings divide it by at most `2 ^ l.length`. -/
theorem halves_at_most_each (l : List (S × S)) :
    colourings (1 : Perm S) ≤ 2 ^ l.length * colourings (l.map fun x => swap x.1 x.2).prod := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have h := halves_at_most (l.map fun x => swap x.1 x.2).prod x.1 x.2
    simp only [List.map_cons, List.prod_cons, List.length_cons, pow_succ]
    calc _ ≤ _ := ih
      _ ≤ 2 ^ l.length * _ := Nat.mul_le_mul_left _ h
      _ = _ := by ring

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **At a price of two or more no exchange is cheaper than none**, for any number of nucleons. -/
theorem apart_least {t : R} (ht : 2 ≤ t) (l : List (S × S)) :
    (colourings (1 : Perm S) : R) ≤ t ^ l.length * colourings (l.map fun x => swap x.1 x.2).prod := by
  have h : (colourings (1 : Perm S) : R) ≤ 2 ^ l.length * colourings (l.map fun x => swap x.1 x.2).prod := by
    exact_mod_cast halves_at_most_each l
  exact h.trans (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) ht _) (Nat.cast_nonneg _))

/-- Two swaps between the strands `0, 1, 2` and the strands `3, 4, 5`. -/
def twoSwaps : Perm (Fin 6) := swap 0 3 * swap 1 4

theorem colourings_apart : colourings (1 : Perm (Fin 6)) = 64 := by decide +kernel

theorem colourings_twoSwaps : colourings twoSwaps = 16 := by decide +kernel

/-- **Below two, two swaps are cheaper than none**, at two further crossings. -/
theorem two_swaps_cheaper_iff {t : R} (ht : 0 ≤ t) :
    t ^ 2 * colourings twoSwaps < colourings (1 : Perm (Fin 6)) ↔ t < 2 := by
  rw [colourings_apart, colourings_twoSwaps]
  push_cast
  constructor
  · intro h; nlinarith
  · intro h; nlinarith

/-- **Read as a weight, the value is largest when nothing is exchanged.** -/
theorem apart_weighs_most (σ : Perm S) : colourings σ ≤ colourings (1 : Perm S) :=
  Finset.card_le_card fun f _ => by simp [fixedBy]

/-- So with a cost `t ≥ 1` for each crossing, a weight never prefers an exchange. -/
theorem weight_apart {t : R} (ht : 1 ≤ t) (σ : Perm S) (n : ℕ) :
    (colourings σ : R) ≤ t ^ n * colourings (1 : Perm S) := by
  have h : (colourings σ : R) ≤ colourings (1 : Perm S) := by exact_mod_cast apart_weighs_most σ
  exact h.trans (le_mul_of_one_le_left (Nat.cast_nonneg _) (one_le_pow₀ ht))

end AtOne

section EveryQ

variable {R : Type*} [CommRing R] {q p z : R}

/-- **The price at which joining a fresh strand breaks even is `q + q⁻¹`.** The factor of the trace is `z` for a crossing
and `z - (q - q⁻¹)` for its inverse; `p ^ 2` and `q ^ 2` remove the framing. -/
theorem join_price (hp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (t : R) :
    (t * (p ^ 2 * z) = 1 ↔ t = q + p) ∧ (t * (q ^ 2 * (z - (q - p))) = 1 ↔ t = q + p) := by
  have h1 : (q + p) * (p ^ 2 * z) = 1 := by
    linear_combination p ^ 3 * hz + (1 + q * p + (q * p) ^ 2 - q * p ^ 2 * z) * hp
  have h3 : q * (z - (q - p)) * (q ^ 2 + 1) = 1 := by linear_combination q * hz + (q ^ 2 + 1) * hp
  have h2 : (q + p) * (q ^ 2 * (z - (q - p))) = 1 := by
    linear_combination h3 + q * (z - (q - p)) * hp
  refine ⟨⟨fun h => ?_, fun h => h ▸ h1⟩, ⟨fun h => ?_, fun h => h ▸ h2⟩⟩
  · linear_combination (q + p) * h - t * h1
  · linear_combination (q + p) * h - t * h2

end EveryQ

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q p z : R}

/-- The price `q` is below the price at which a join breaks even. -/
theorem price_q_below (h : 0 < p) : q < q + p := lt_add_of_pos_right q h

/-- At the price `q` a join by an inverse crossing lowers the value, for every `q > 0`. -/
theorem inverse_join_at_price_q (hq : 0 < q) (hp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q * (z - (q - p)) < 1 := by
  have h : q * (z - (q - p)) * (q ^ 2 + 1) = 1 := by linear_combination q * hz + (q ^ 2 + 1) * hp
  have hs : 1 < q ^ 2 + 1 := by nlinarith [pow_pos hq 2]
  by_contra hn
  nlinarith [not_lt.mp hn]

/-- At the price `q` a join by a positive crossing lowers the value exactly when `q⁴ < q² + 1`. -/
theorem positive_join_at_price_q (hz : z * (q ^ 2 + 1) = q ^ 3) : q * z < 1 ↔ q ^ 4 < q ^ 2 + 1 := by
  have hs : 0 < q ^ 2 + 1 := by positivity
  have h : q * z * (q ^ 2 + 1) = q ^ 4 := by linear_combination q * hz
  rw [← h]
  constructor
  · intro h1; nlinarith
  · intro h1; by_contra hn; nlinarith [not_lt.mp hn]

end Order

end QOU.Nuclear.ExchangeOrderPrice
