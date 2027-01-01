import MathlibExt.ExteriorWeights
import Mathlib.Data.Fintype.BigOperators

/-!
# The exterior states of several charged strands

`Y_i`, for `i` in a finite set `ι`, are strands of degree `k i`, and `L` is a line. This file is about the states of
`Λ(⨁ Y_i ⊗ L^{x i})`: one for each set `s` of pairs `(i, a)` with `a < k i`. Let `j_i` be the number of elements of `s` over `i`.

A weight has two parts. The charge on `L` is an integer. The weight on the torus of `Y_i`, the tuples `t` with `∏ t_a = 1`, is a
monomial `∏ t_a^{m_a}`. It depends only on the differences `m_b - m_c` (`monomial_eq_one`), so these differences are used.

* `charge_wt`: a state has charge `∑ x_i j_i`. `charge_compl`: the complement has charge `∑ k_i x_i` minus that.
* `even_dual_odd_iff`: **the even states are dual to the odd states exactly if `∑ k_i` is odd and `∑ k_i x_i = 0`.** A
  strand of degree one needs a charge that is not zero.
* `even_self_dual_iff`, `odd_self_dual_iff`: for `∑ k_i` even, the even states are dual to themselves exactly if
  `∑ k_i x_i = 0`, and so are the odd states. They are then never dual to each other (`even_not_dual_odd`).
* `charge_formula`, `rest_compl`, `occ_compl`: add to the charge the torus weight `x_i (k_i n_a - j_i)` of one state `a` of `Y_i`.
  Twice the sum is `x_i k_i (2 n_a - 1)` plus a part that depends on the other strands only. If `∑ k_i x_i = 0`, both parts change
  sign under the complement.
* `wt_empty`, `wt_full`: the empty state has weight zero and the full state has charge `∑ k_i x_i` and no torus weight. They have
  the same weight exactly if `∑ k_i x_i = 0` (`full_eq_empty_iff`).

These are statements about weights. Equal weights are necessary for a duality of comodules. They are not claimed to be
sufficient.
-/

set_option autoImplicit false

namespace MathlibExt.StrandWeights

open Finset ExteriorWeights

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (k : ι → ℕ) (x : ι → ℤ)

/-- The states of one particle: a strand `i` and one of its `k i` states. -/
abbrev Single : Type _ := Σ i, Fin (k i)

/-- The weights: differences of exponents on the torus of each strand, and the charge. -/
abbrev Weight : Type _ := (∀ i, Fin (k i) × Fin (k i) → ℤ) × ℤ

/-- The weight of a state of one particle. -/
def single (p : Single k) : Weight k :=
  (Pi.single p.1 fun c => (if p.2 = c.1 then 1 else 0) - (if p.2 = c.2 then 1 else 0), x p.1)

/-- A monomial whose exponents are all equal is one on the tuples of product one. -/
theorem monomial_eq_one {A : Type*} [CommGroup A] {n : ℕ} (m : Fin n → ℤ) (hm : ∀ b c, m b - m c = 0) (t : Fin n → A)
    (ht : ∏ a, t a = 1) : ∏ a, t a ^ m a = 1 := by
  cases n with
  | zero => simp
  | succ n =>
    rw [prod_congr rfl fun a _ => by rw [sub_eq_zero.1 (hm a 0)], prod_zpow, ht, one_zpow]

/-- The number of elements of a state on the strand `i`. -/
def level (s : Finset (Single k)) (i : ι) : ℕ := (s.filter fun p => p.1 = i).card

omit [DecidableEq ι] in
theorem card_single : Fintype.card (Single k) = ∑ i, k i := by
  rw [Fintype.card_sigma]; simp

theorem sum_level (s : Finset (Single k)) : ∑ i, level k s i = s.card :=
  (card_eq_sum_card_fiberwise fun _ _ => mem_univ _).symm

/-- **A state has charge `∑ x_i j_i`.** -/
theorem charge_wt (s : Finset (Single k)) : (wt (single k x) s).2 = ∑ i, x i * level k s i := by
  rw [wt, Prod.snd_sum, ← sum_fiberwise_of_maps_to (g := fun p : Single k => p.1) (t := univ) fun _ _ => mem_univ _]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_congr rfl fun p hp => show (single k x p).2 = x i by rw [← (mem_filter.1 hp).2]; rfl, sum_const, nsmul_eq_mul,
    mul_comm]
  rfl

/-- The full state has no torus weight, and its charge is `∑ k_i x_i`. -/
theorem sum_single : ∑ p, single k x p = (0, ∑ i, k i * x i) := by
  refine Prod.ext ?_ ?_
  · rw [Prod.fst_sum, Fintype.sum_sigma]
    refine sum_eq_zero fun i _ => ?_
    change ∑ a : Fin (k i), Pi.single i _ = _
    funext l c
    rw [Finset.sum_apply, Finset.sum_apply]
    by_cases h : l = i
    · subst h
      simp
    · simp [Pi.single_eq_of_ne h]
  · rw [Prod.snd_sum, Fintype.sum_sigma]
    exact sum_congr rfl fun i _ => by
      change ∑ _a : Fin (k i), x i = _
      simp

omit [Fintype ι] in
theorem wt_empty : wt (single k x) ∅ = 0 := sum_empty

theorem wt_full : wt (single k x) univ = (0, ∑ i, k i * x i) := sum_single k x

/-- **The full state has the weight of the empty state exactly if `∑ k_i x_i = 0`.** -/
theorem full_eq_empty_iff : wt (single k x) univ = wt (single k x) ∅ ↔ ∑ i, (k i : ℤ) * x i = 0 := by
  rw [wt_full, wt_empty, Prod.ext_iff]; simp

/-- The charge of the complement. -/
theorem charge_compl (s : Finset (Single k)) :
    (wt (single k x) sᶜ).2 = ∑ i, k i * x i - (wt (single k x) s).2 := by
  rw [wt_compl, sum_single]; rfl

/-- The level of the complement. -/
theorem level_compl (s : Finset (Single k)) (i : ι) : level k sᶜ i + level k s i = k i := by
  rw [level, level, add_comm, ← card_union_of_disjoint, ← filter_union, union_compl]
  · rw [← Fintype.card_fin (k i), ← card_univ, ← card_map (Function.Embedding.sigmaMk (β := fun l => Fin (k l)) i)]
    congr 1
    ext ⟨l, a⟩
    simp only [mem_filter, mem_univ, true_and, mem_map, Function.Embedding.sigmaMk_apply]
    constructor
    · rintro rfl; exact ⟨a, rfl⟩
    · rintro ⟨b, hb⟩; exact (congrArg Sigma.fst hb).symm
  · exact disjoint_filter_filter disjoint_compl_right

omit [Fintype ι] in
theorem single_ne_zero (h : ∀ i, k i = 1 → x i ≠ 0) (p : Single k) : single k x p ≠ 0 := by
  obtain ⟨i, a⟩ := p
  intro h0
  have h1 : x i = 0 := congrArg Prod.snd h0
  have h2 : ∀ c : Fin (k i) × Fin (k i), ((if a = c.1 then 1 else 0) - (if a = c.2 then 1 else 0) : ℤ) = 0 := fun c => by
    have := congrFun (congrFun (congrArg Prod.fst h0) i) c
    simpa [single] using this
  by_cases hk : k i = 1
  · exact h i hk h1
  · have : 0 < k i := lt_of_le_of_lt (Nat.zero_le _) a.2
    have : Nontrivial (Fin (k i)) := Fin.nontrivial_iff_two_le.2 (by omega)
    obtain ⟨b, hb⟩ := exists_ne a
    have := h2 (a, b)
    simp [hb.symm] at this

/-- **The even states are dual to the odd states exactly if the total degree is odd and `∑ k_i x_i = 0`.** -/
theorem even_dual_odd_iff (h : ∀ i, k i = 1 → x i ≠ 0) :
    (evens (single k x)).map Neg.neg = odds (single k x) ↔ Odd (∑ i, k i) ∧ ∑ i, (k i : ℤ) * x i = 0 := by
  rw [neg_evens_eq_odds_iff _ (single_ne_zero k x h), card_single, sum_single, Prod.ext_iff]; simp

/-- **For an even total degree the even states are dual to themselves exactly if `∑ k_i x_i = 0`.** -/
theorem even_self_dual_iff (hN : Even (∑ i, k i)) :
    (evens (single k x)).map Neg.neg = evens (single k x) ↔ ∑ i, (k i : ℤ) * x i = 0 := by
  rw [neg_evens_eq_evens_iff _ (by rwa [card_single]), sum_single, Prod.ext_iff]; simp

/-- **For an even total degree the odd states are dual to themselves exactly if `∑ k_i x_i = 0`.** -/
theorem odd_self_dual_iff [Nonempty (Single k)] (hN : Even (∑ i, k i)) :
    (odds (single k x)).map Neg.neg = odds (single k x) ↔ ∑ i, (k i : ℤ) * x i = 0 := by
  rw [neg_odds_eq_odds_iff _ (by rwa [card_single]), sum_single, Prod.ext_iff]; simp

/-- For an even total degree the even states are never dual to the odd states. -/
theorem even_not_dual_odd (h : ∀ i, k i = 1 → x i ≠ 0) (hN : Even (∑ i, k i)) :
    (evens (single k x)).map Neg.neg ≠ odds (single k x) := fun e =>
  Nat.not_even_iff_odd.2 ((even_dual_odd_iff k x h).1 e).1 hN

/-! ### The charge as the occupation of one state -/

/-- The number of elements of `s` at one state of one particle: zero or one. -/
def occ (s : Finset (Single k)) (p : Single k) : ℤ := if p ∈ s then 1 else 0

/-- **The charge formula.** Take a state `a` of the strand `i`. Add to the charge the torus weight
`x_i (k_i n_a - j_i)` of `a`, where `n_a` is the occupation of `a`. The sum is `x_i k_i n_a + ∑_{l ≠ i} x_l j_l`. Twice it is
the flavour part `x_i k_i (2 n_a - 1)` plus a part that does not depend on the strand `i`. -/
theorem charge_formula (s : Finset (Single k)) (p : Single k) :
    2 * ((wt (single k x) s).2 + x p.1 * (k p.1 * occ k s p - level k s p.1)) =
      x p.1 * k p.1 * (2 * occ k s p - 1) + (x p.1 * k p.1 + 2 * ∑ l ∈ univ.erase p.1, x l * level k s l) := by
  rw [charge_wt, ← add_sum_erase _ _ (mem_univ p.1)]
  ring

/-- The part of the charge formula that does not depend on the strand `i` changes sign under the complement, if
`∑ k_i x_i = 0`. -/
theorem rest_compl (h0 : ∑ i, (k i : ℤ) * x i = 0) (s : Finset (Single k)) (i : ι) :
    x i * k i + 2 * ∑ l ∈ univ.erase i, x l * level k sᶜ l = -(x i * k i + 2 * ∑ l ∈ univ.erase i, x l * level k s l) := by
  have h1 : ∑ l ∈ univ.erase i, x l * level k sᶜ l + ∑ l ∈ univ.erase i, x l * level k s l =
      ∑ l ∈ univ.erase i, (k l : ℤ) * x l := by
    rw [← sum_add_distrib]
    refine sum_congr rfl fun l _ => ?_
    rw [← mul_add, ← Nat.cast_add, level_compl, mul_comm]
  rw [← add_sum_erase _ _ (mem_univ i)] at h0
  linear_combination 2 * h1 + 2 * h0

/-- The flavour part changes sign under the complement. -/
theorem occ_compl (s : Finset (Single k)) (p : Single k) : 2 * occ k sᶜ p - 1 = -(2 * occ k s p - 1) := by
  unfold occ
  by_cases h : p ∈ s <;> simp [h]

end MathlibExt.StrandWeights
