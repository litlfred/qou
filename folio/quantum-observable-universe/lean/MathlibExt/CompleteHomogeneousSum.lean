import Mathlib.Data.Finset.Sym
import Mathlib.Algebra.BigOperators.Option
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Complete homogeneous functions as sums of residues

`hfun S X n` is the complete homogeneous function of degree `n` in the values `X a`, `a ∈ S`.
`sum_pow_div`: in a commutative ring where the differences `X a - X b` are units,

`∑_{a ∈ S} X_a^m / ∏_{b ≠ a} (X_a - X_b) = h_{m + 1 - |S|}(X)`,

which is `0` for `m + 1 < |S|`. Both sides have the same divided differences.
-/

set_option autoImplicit false

namespace MathlibExt

variable {σ R : Type*} [DecidableEq σ] [CommRing R]

/-- The complete homogeneous function of degree `n` in the values `X a`, `a ∈ S`. -/
def hfun (S : Finset σ) (X : σ → R) (n : ℕ) : R := ∑ s ∈ S.sym n, ((s : Multiset σ).map X).prod

theorem hfun_zero (S : Finset σ) (X : σ → R) : hfun S X 0 = 1 := by
  rw [hfun, Finset.sym_zero, Finset.sum_singleton]
  exact Multiset.prod_zero

/-- Splitting off the monomials with the variable `a`. -/
theorem hfun_succ {S : Finset σ} {a : σ} (ha : a ∈ S) (X : σ → R) (n : ℕ) :
    hfun S X (n + 1) = hfun (S.erase a) X (n + 1) + X a * hfun S X n := by
  rw [hfun, ← Finset.sum_filter_add_sum_filter_not (S.sym (n + 1)) (fun s => a ∉ s)]
  congr 1
  · refine Finset.sum_congr (Finset.ext fun s => ?_) fun _ _ => rfl
    simp only [Finset.mem_filter, Finset.mem_sym_iff, Finset.mem_erase]
    exact ⟨fun h b hb => ⟨fun e => h.2 (e ▸ hb), h.1 b hb⟩,
      fun h => ⟨fun b hb => (h b hb).2, fun h' => (h a h').1 rfl⟩⟩
  · rw [hfun, Finset.mul_sum]
    symm
    refine Finset.sum_bij (fun s _ => a ::ₛ s) (fun s hs => ?_) (fun s _ t _ h => Sym.cons_inj_right a s t |>.1 h)
      (fun s hs => ?_) fun s _ => by
        rw [Sym.coe_cons, Multiset.map_cons, Multiset.prod_cons]
    · simp only [Finset.mem_filter, Finset.mem_sym_iff, not_not, Sym.mem_cons] at hs ⊢
      exact ⟨fun b hb => hb.elim (fun e => e ▸ ha) (hs b), Or.inl trivial⟩
    · simp only [Finset.mem_filter, Finset.mem_sym_iff, not_not] at hs
      refine ⟨s.erase a hs.2, Finset.mem_sym_iff.2 fun b hb => hs.1 b ?_, Sym.cons_erase hs.2⟩
      rw [← Sym.cons_erase hs.2]
      exact Sym.mem_cons_of_mem hb

/-- **The sum of the residues.** -/
theorem sum_pow_div (X : σ → R) (m : ℕ) (S : Finset σ) (hS : S.Nonempty)
    (hX : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → IsUnit (X a - X b)) :
    ∑ a ∈ S, X a ^ m * ∏ b ∈ S.erase a, Ring.inverse (X a - X b) =
      if S.card ≤ m + 1 then hfun S X (m + 1 - S.card) else 0 := by
  obtain ⟨N, hN⟩ : ∃ N, S.card = N + 1 := ⟨S.card - 1, by have := hS.card_pos; omega⟩
  induction N generalizing S with
  | zero =>
    obtain ⟨a, rfl⟩ := Finset.card_eq_one.1 hN
    clear hX hN hS
    simp only [Finset.sum_singleton, Finset.card_singleton, Finset.erase_singleton, Finset.prod_empty,
      mul_one, Nat.add_sub_cancel, le_add_iff_nonneg_left, zero_le, if_true]
    induction m with
    | zero => rw [hfun_zero, pow_zero]
    | succ m ih =>
      rw [hfun_succ (Finset.mem_singleton_self a), ← ih, Finset.erase_singleton, pow_succ']
      simp [hfun]
  | succ N ih =>
    obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.1 (show 1 < S.card by omega)
    have hu := hX x hx y hy hxy
    refine hu.mul_left_cancel ?_
    have e1 := ih (S.erase y) ⟨x, Finset.mem_erase.2 ⟨hxy, hx⟩⟩
      (fun a ha b hb => hX a (Finset.mem_of_mem_erase ha) b (Finset.mem_of_mem_erase hb))
      (by rw [Finset.card_erase_of_mem hy]; omega)
    have e2 := ih (S.erase x) ⟨y, Finset.mem_erase.2 ⟨hxy.symm, hy⟩⟩
      (fun a ha b hb => hX a (Finset.mem_of_mem_erase ha) b (Finset.mem_of_mem_erase hb))
      (by rw [Finset.card_erase_of_mem hx]; omega)
    rw [Finset.card_erase_of_mem hy] at e1
    rw [Finset.card_erase_of_mem hx] at e2
    -- the divided difference of the left side
    have hL : (X x - X y) * ∑ a ∈ S, X a ^ m * ∏ b ∈ S.erase a, Ring.inverse (X a - X b) =
        (∑ a ∈ S.erase y, X a ^ m * ∏ b ∈ (S.erase y).erase a, Ring.inverse (X a - X b)) -
          ∑ a ∈ S.erase x, X a ^ m * ∏ b ∈ (S.erase x).erase a, Ring.inverse (X a - X b) := by
      have hyx : y ∈ S.erase x := Finset.mem_erase.2 ⟨hxy.symm, hy⟩
      have hxy' : x ∈ S.erase y := Finset.mem_erase.2 ⟨hxy, hx⟩
      have hT : (S.erase x).erase y = (S.erase y).erase x := Finset.erase_right_comm
      rw [← Finset.add_sum_erase S _ hx, ← Finset.add_sum_erase _ _ hyx,
        ← Finset.add_sum_erase (S.erase y) _ hxy', ← Finset.add_sum_erase (S.erase x) _ hyx,
        ← hT, ← Finset.mul_prod_erase (S.erase x) _ hyx, ← Finset.mul_prod_erase (S.erase y) _ hxy',
        ← hT]
      have hu1 := Ring.mul_inverse_cancel _ hu
      have hu2 : (X x - X y) * Ring.inverse (X y - X x) = -1 := by
        have := Ring.mul_inverse_cancel _ (hX y hy x hx hxy.symm)
        linear_combination -this
      have hsum : (X x - X y) * ∑ a ∈ (S.erase x).erase y, X a ^ m *
          ∏ b ∈ S.erase a, Ring.inverse (X a - X b) =
          (∑ a ∈ (S.erase x).erase y, X a ^ m * ∏ b ∈ (S.erase y).erase a, Ring.inverse (X a - X b)) -
          ∑ a ∈ (S.erase x).erase y, X a ^ m * ∏ b ∈ (S.erase x).erase a, Ring.inverse (X a - X b) := by
        rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun a ha => ?_
        obtain ⟨hay, ha⟩ := Finset.mem_erase.1 ha
        obtain ⟨hax, ha⟩ := Finset.mem_erase.1 ha
        have h1 : x ∈ S.erase a := Finset.mem_erase.2 ⟨hax.symm, hx⟩
        have h2 : y ∈ S.erase a := Finset.mem_erase.2 ⟨hay.symm, hy⟩
        have h3 : y ∈ (S.erase a).erase x := Finset.mem_erase.2 ⟨hxy.symm, h2⟩
        have h4 : x ∈ (S.erase a).erase y := Finset.mem_erase.2 ⟨hxy, h1⟩
        rw [Finset.erase_right_comm (a := y) (b := a), Finset.erase_right_comm (a := x) (b := a),
          ← Finset.mul_prod_erase _ _ h1, ← Finset.mul_prod_erase _ _ h3,
          ← Finset.mul_prod_erase _ _ h4, Finset.erase_right_comm (a := y) (b := x)]
        have k1 := Ring.mul_inverse_cancel _ (hX a ha x hx hax)
        have k2 := Ring.mul_inverse_cancel _ (hX a ha y hy hay)
        linear_combination (X a ^ m * ∏ b ∈ ((S.erase a).erase x).erase y, Ring.inverse (X a - X b)) *
          (Ring.inverse (X a - X x) * k2 - Ring.inverse (X a - X y) * k1)
      linear_combination hsum + (X x ^ m * ∏ b ∈ (S.erase x).erase y, Ring.inverse (X x - X b)) * hu1 +
        (X y ^ m * ∏ b ∈ (S.erase x).erase y, Ring.inverse (X y - X b)) * hu2
    rw [hL, e1, e2, hN]
    rcases Nat.lt_or_ge (m + 1) (N + 1) with h | h
    · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), sub_zero, mul_zero]
    rcases Nat.lt_or_ge (m + 1) (N + 2) with h' | h'
    · rw [if_pos (by omega), if_pos (by omega), if_neg (by omega), show m + 1 - (N + 1 + 1 - 1) = 0 by omega, hfun_zero,
        hfun_zero, sub_self, mul_zero]
    · obtain ⟨j, rfl⟩ : ∃ j, m = j + N + 1 := ⟨m - N - 1, by omega⟩
      rw [if_pos (by omega), if_pos (by omega), if_pos (by omega), show j + N + 1 + 1 - (N + 1 + 1 - 1) = j + 1 by omega,
        show j + N + 1 + 1 - (N + 1 + 1) = j by omega]
      linear_combination hfun_succ hx X j - hfun_succ hy X j

/-- **The sum of the residues with a numerator** `∏ (Y d - X a)`, expanded over the subsets of the zeros. -/
theorem sum_prod_sub_div {τ : Type*} [DecidableEq τ] (X : σ → R) (Y : τ → R) (D : Finset τ) (m : ℕ)
    (S : Finset σ) (hS : S.Nonempty) (hX : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → IsUnit (X a - X b)) :
    ∑ a ∈ S, X a ^ m * (∏ d ∈ D, (Y d - X a)) * ∏ b ∈ S.erase a, Ring.inverse (X a - X b) =
      ∑ T ∈ D.powerset, (∏ d ∈ T, Y d) * (-1) ^ (D \ T).card *
        if S.card ≤ m + (D \ T).card + 1 then hfun S X (m + (D \ T).card + 1 - S.card) else 0 := by
  simp_rw [← sum_pow_div X _ S hS hX, sub_eq_add_neg (Y _), Finset.prod_add, Finset.prod_const,
    Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun T _ => Finset.sum_congr rfl fun a _ => ?_
  rw [neg_pow (X a), pow_add]
  ring

/-- The inverse of `y - x`, if `x - y` is a unit. -/
theorem inverse_sub_comm {x y : R} (h : IsUnit (x - y)) : Ring.inverse (y - x) = -Ring.inverse (x - y) := by
  refine h.mul_left_cancel ?_
  have h1 := Ring.mul_inverse_cancel _ h
  have h2 := Ring.mul_inverse_cancel _ (show IsUnit (y - x) by rw [← neg_sub]; exact h.neg)
  linear_combination h1 - h2

/-- **Partial fractions**: `N(z) / ∏ (X s - z)` for a numerator `N(z) = ∏ (Y d - z)` of smaller degree. -/
theorem sum_partial_fractions {τ : Type*} [DecidableEq τ] (X : σ → R) (Y : τ → R) (D : Finset τ)
    (S : Finset σ) (h : D.card < S.card) (hX : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → IsUnit (X a - X b)) {z : R}
    (hz : ∀ a ∈ S, IsUnit (X a - z)) :
    ∑ a ∈ S, Ring.inverse (X a - z) * ((∏ d ∈ D, (Y d - X a)) *
        ∏ b ∈ S.erase a, Ring.inverse (X b - X a)) =
      (∏ d ∈ D, (Y d - z)) * ∏ a ∈ S, Ring.inverse (X a - z) := by
  -- the values of `X` and `z` together
  let X' : Option σ → R := fun o => o.elim z X
  have key := sum_prod_sub_div X' Y D 0 (Finset.insertNone S) ⟨none, by simp⟩ (by
    intro a ha b hb hab
    rw [Finset.mem_insertNone] at ha hb
    cases a with
    | none =>
      cases b with
      | none => exact absurd rfl hab
      | some b => rw [← neg_sub]; exact (hz b (hb b rfl)).neg
    | some a =>
      cases b with
      | none => exact hz a (ha a rfl)
      | some b => exact hX a (ha a rfl) b (hb b rfl) fun e => hab (e ▸ rfl))
  have h0 : ∀ T ∈ D.powerset, (∏ d ∈ T, Y d) * (-1) ^ (D \ T).card *
      (if (Finset.insertNone S).card ≤ 0 + (D \ T).card + 1 then
        hfun (Finset.insertNone S) X' (0 + (D \ T).card + 1 - (Finset.insertNone S).card) else 0) = 0 := by
    intro T _
    have := Finset.card_le_card (Finset.sdiff_subset (s := D) (t := T))
    rw [if_neg (by rw [Finset.card_insertNone]; omega), mul_zero]
  rw [Finset.sum_eq_zero h0, Finset.sum_insertNone] at key
  have e1 : (Finset.insertNone S).erase none = S.map Function.Embedding.some := by
    ext o; cases o <;> simp
  have e2 : ∀ a ∈ S, ∏ b ∈ (Finset.insertNone S).erase (some a), Ring.inverse (X' (some a) - X' b) =
      Ring.inverse (X a - z) * ∏ b ∈ S.erase a, Ring.inverse (X a - X b) := by
    intro a _
    have : (Finset.insertNone S).erase (some a) = Finset.insertNone (S.erase a) := by
      ext o; cases o <;> simp
    rw [this, Finset.prod_insertNone]
    rfl
  rw [e1, Finset.prod_map] at key
  simp only [pow_zero, one_mul] at key
  rw [Finset.sum_congr rfl fun a ha => by rw [e2 a ha]] at key
  have e3 : ∏ a ∈ S, Ring.inverse (X' none - X' (Function.Embedding.some a)) =
      (-1) ^ S.card * ∏ a ∈ S, Ring.inverse (X a - z) := by
    rw [← Finset.prod_const, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun a ha => by rw [neg_one_mul]; exact inverse_sub_comm (hz a ha)
  have e4 : ∀ a ∈ S, ∏ b ∈ S.erase a, Ring.inverse (X b - X a) =
      (-1) ^ (S.card - 1) * ∏ b ∈ S.erase a, Ring.inverse (X a - X b) := by
    intro a ha
    rw [← Finset.card_erase_of_mem ha, ← Finset.prod_const, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun b hb => ?_
    rw [neg_one_mul]
    exact inverse_sub_comm (hX a ha b (Finset.mem_of_mem_erase hb) (Finset.ne_of_mem_erase hb).symm)
  rw [e3] at key
  rw [Finset.sum_congr rfl fun a ha => by rw [e4 a ha]]
  obtain ⟨N, hN⟩ : ∃ N, S.card = N + 1 := ⟨S.card - 1, by omega⟩
  rw [hN, Nat.add_sub_cancel]
  rw [hN, pow_succ] at key
  have hs : ((-1 : R) ^ N) * (-1) ^ N = 1 := by rw [← mul_pow]; simp
  have e5 : ∑ a ∈ S, Ring.inverse (X a - z) * ((∏ d ∈ D, (Y d - X a)) *
      ((-1) ^ N * ∏ b ∈ S.erase a, Ring.inverse (X a - X b))) = (-1) ^ N *
      ∑ a ∈ S, (∏ d ∈ D, (Y d - X' (some a))) *
        (Ring.inverse (X a - z) * ∏ b ∈ S.erase a, Ring.inverse (X a - X b)) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun a _ => by change _ = _ * ((∏ d ∈ D, (Y d - X a)) * _); ring
  rw [e5]
  change (∏ d ∈ D, (Y d - z)) * _ + _ = 0 at key
  linear_combination (-1) ^ N * key +
    ((∏ d ∈ D, (Y d - z)) * ∏ a ∈ S, Ring.inverse (X a - z)) * hs

end MathlibExt
