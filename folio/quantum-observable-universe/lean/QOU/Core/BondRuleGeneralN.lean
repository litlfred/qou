import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Tactic
import QOU.Confinement.ChainLocalDP

/-!
# The bond rule for any number of particles

The overview is in `QOU.Transcendental.Confinement.BondRuleGeneralN`, which re-exports this file.

1. *Window correction.* For a class function `χ` with `χ g⁻¹ = χ g`, a 3-cycle `c` and an
   involution `π`, `χ (c π) = χ (c² π)`; a product of pairwise commuting involutions is an
   involution, which covers bond words with no two adjacent odd bonds.
2. *Sign just above `0`.* Over an ordered field, a polynomial positive at `0` is positive on an
   explicit interval `[0, ε)`; one that vanishes at `0` with negative derivative there is negative
   on an explicit `(0, ε)`.
3. *No adjacent-pair rule.* A set of bond words containing `[1,1,1]` and `[2,1,3]` but not
   `[1,1,3]` is not cut out by any site predicate and pair predicate.

No measured number enters any statement.
-/

namespace QOU.Confinement.BondRuleGeneralN

section WindowCorrection

variable {G R : Type*} [Group G]

/-- In a group, `c ^ 3 = 1` gives `c ^ 2 = c⁻¹`. -/
theorem sq_eq_inv_of_pow_three {c : G} (hc : c ^ 3 = 1) : c ^ 2 = c⁻¹ := by
  apply eq_inv_of_mul_eq_one_left
  rw [← pow_succ, hc]

/-- **Window correction is the same for `c` and `c²` when the bond word is an
involution.**  For a class function `χ` (`χ (a b) = χ (b a)`) with
`χ g⁻¹ = χ g`, a 3-cycle `c` and an involution `π`, `χ (c π) = χ (c² π)`.
This is the vanishing of the `k`-dependent first-order term. -/
theorem window_term_eq_of_involution (χ : G → R)
    (hcls : ∀ a b : G, χ (a * b) = χ (b * a)) (hinv : ∀ g : G, χ g⁻¹ = χ g)
    {c π : G} (hc : c ^ 3 = 1) (hπ : π * π = 1) :
    χ (c * π) = χ (c ^ 2 * π) := by
  have hπi : π⁻¹ = π := inv_eq_of_mul_eq_one_right hπ
  rw [sq_eq_inv_of_pow_three hc, ← hinv (c⁻¹ * π), mul_inv_rev, inv_inv, hπi, hcls]

/-- The `k`-dependent first-order term `χ (c π) - χ (c² π)` vanishes. -/
theorem window_term_sub_eq_zero [AddGroup R] (χ : G → R)
    (hcls : ∀ a b : G, χ (a * b) = χ (b * a)) (hinv : ∀ g : G, χ g⁻¹ = χ g)
    {c π : G} (hc : c ^ 3 = 1) (hπ : π * π = 1) :
    χ (c * π) - χ (c ^ 2 * π) = 0 := by
  rw [window_term_eq_of_involution χ hcls hinv hc hπ, sub_self]

/-- Two commuting involutions multiply to an involution. -/
theorem mul_involution {a b : G} (hab : Commute a b) (ha : a * a = 1) (hb : b * b = 1) :
    (a * b) * (a * b) = 1 := by
  calc (a * b) * (a * b) = a * (b * a) * b := by simp only [mul_assoc]
    _ = a * (a * b) * b := by rw [hab.eq]
    _ = (a * a) * (b * b) := by simp only [mul_assoc]
    _ = 1 := by rw [ha, hb, one_mul]

/-- **A product of pairwise commuting involutions is an involution.**  Bonds `i`
and `j` with `|i - j| ≥ 2` act on disjoint strands, so a bond word with no two
adjacent odd bonds reduces at `q = 1` to such a product. -/
theorem list_prod_involution :
    ∀ l : List G, l.Pairwise Commute → (∀ a ∈ l, a * a = 1) → l.prod * l.prod = 1
  | [], _, _ => by simp
  | a :: l, hp, hi => by
      rw [List.pairwise_cons] at hp
      have hl := list_prod_involution l hp.2 (fun b hb => hi b (List.mem_cons_of_mem a hb))
      have hc : Commute a l.prod := Commute.list_prod_right l a (fun b hb => hp.1 b hb)
      rw [List.prod_cons]
      exact mul_involution hc (hi a List.mem_cons_self) hl

end WindowCorrection

section NoPairRule

open QOU.Confinement.ChainLocalDP

/-- A set of bond words is *2-local* when membership is a site predicate on every
bond together with a pair predicate on every adjacent pair. -/
def TwoLocal (F : Set (List ℕ)) : Prop :=
  ∃ (site : ℕ → Prop) (pair : ℕ → ℕ → Prop),
    ∀ l : List ℕ, l ∈ F ↔ Feasible site pair l

/-- The three-particle rule is 2-local (site predicate `True`, pair predicate
`bondPair`). -/
theorem twoLocal_bondPair :
    TwoLocal {l : List ℕ | List.IsChain bondPair l} :=
  ⟨fun _ => True, bondPair, fun l => by simp [Feasible]⟩

/-- **No adjacent-pair rule fits these witnesses.**  A set of bond words that
contains `[1,1,1]` and `[2,1,3]` but not `[1,1,3]` is not 2-local: the first
forces `pair 1 1` and `site 1`, the second `pair 1 3` and `site 3`, and then
`[1,1,3]` would be feasible. -/
theorem not_twoLocal_of_witnesses (F : Set (List ℕ))
    (h111 : [1, 1, 1] ∈ F) (h213 : [2, 1, 3] ∈ F) (h113 : [1, 1, 3] ∉ F) :
    ¬ TwoLocal F := by
  rintro ⟨site, pair, hF⟩
  obtain ⟨hs1, hc1⟩ := (hF _).mp h111
  obtain ⟨hs2, hc2⟩ := (hF _).mp h213
  apply h113
  refine (hF _).mpr ⟨?_, ?_⟩
  · intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl
    · exact hs1 1 (by simp)
    · exact hs1 1 (by simp)
    · exact hs2 3 (by simp)
  · simp only [List.isChain_cons_cons, List.isChain_singleton, and_true] at hc1 hc2 ⊢
    exact ⟨hc1.1, hc2.2⟩

/-- The three-particle rule rejects `[1,1,1]`.  The four-particle feasible set at
`q₀` contains `[1,1,1]` (computed data, see the module header), so feasibility of a
chain is not inherited from the three-particle rule on its sub-windows. -/
theorem bondPair_rejects_witness : ¬ List.IsChain bondPair [1, 1, 1] := by
  simp [List.isChain_cons_cons, bondPair]

end NoPairRule

section Sign

open Polynomial

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- On `[0, 1]` a polynomial is bounded by the sum of the absolute values of its coefficients. -/
theorem abs_eval_le_sum_abs_coeff (p : K[X]) {x : K} (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    |p.eval x| ≤ ∑ i ∈ p.support, |p.coeff i| := by
  rw [eval_eq_sum, Polynomial.sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [abs_mul, abs_of_nonneg (pow_nonneg h0 i)]
  exact mul_le_of_le_one_right (abs_nonneg _) (pow_le_one₀ h0 h1)

/-- **Sign just above `x = 0`, positive case.**  A polynomial with `p 0 > 0` over an ordered
field is positive on some interval `[0, ε)`.  Write `p = p 0 + x r` and let `M ≥ 0` be the sum
of the absolute values of the coefficients of `r`, so `|r| ≤ M` on `[0, 1]`; then
`ε = min 1 (p 0 / (M + 1))` works. -/
theorem exists_pos_of_eval_pos (p : K[X]) (h0 : 0 < p.eval 0) :
    ∃ ε > 0, ∀ x : K, 0 ≤ x → x < ε → 0 < p.eval x := by
  set M := ∑ i ∈ p.divX.support, |p.divX.coeff i|
  have hM : 0 < M + 1 := by
    have : 0 ≤ M := Finset.sum_nonneg fun i _ => abs_nonneg _
    linarith
  refine ⟨min 1 (p.eval 0 / (M + 1)), lt_min one_pos (div_pos h0 hM), fun x hx hxε => ?_⟩
  have hx1 : x ≤ 1 := (hxε.trans_le (min_le_left _ _)).le
  have hxM : x * (M + 1) < p.eval 0 := (lt_div_iff₀ hM).mp (hxε.trans_le (min_le_right _ _))
  have hr := (abs_le.mp (abs_eval_le_sum_abs_coeff p.divX hx hx1)).1
  have hp : p.eval x = p.eval 0 + x * p.divX.eval x := by
    conv_lhs => rw [← divX_mul_X_add p]
    rw [eval_add, eval_mul, eval_X, eval_C, coeff_zero_eq_eval_zero]; ring
  rw [hp]
  nlinarith [mul_le_mul_of_nonneg_left hr hx]

/-- **Sign just above `x = 0`, vanishing case.**  A polynomial over an ordered field with
`p 0 = 0` and `p' 0 < 0` is negative on some interval `(0, ε)`: `p = x r` with
`r 0 = p' 0`, and the positive case applies to `−r`. -/
theorem exists_neg_of_eval_zero_of_deriv_neg (p : K[X]) (h0 : p.eval 0 = 0)
    (h1 : p.derivative.eval 0 < 0) :
    ∃ ε > 0, ∀ x : K, 0 < x → x < ε → p.eval x < 0 := by
  obtain ⟨r, rfl⟩ : X ∣ p := by rw [X_dvd_iff, coeff_zero_eq_eval_zero, h0]
  have hr0 : r.eval 0 < 0 := by simpa [derivative_mul] using h1
  obtain ⟨ε, hε, h⟩ := exists_pos_of_eval_pos (-r) (by simpa using hr0)
  refine ⟨ε, hε, fun x hx hxε => ?_⟩
  have hrx : r.eval x < 0 := by simpa using h x hx.le hxε
  simpa [eval_mul] using mul_neg_of_pos_of_neg hx hrx

end Sign

end QOU.Confinement.BondRuleGeneralN
