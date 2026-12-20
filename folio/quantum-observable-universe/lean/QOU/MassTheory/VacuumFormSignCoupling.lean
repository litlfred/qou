import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# N24: the chart sign is a theorem; the counted bit is the coupling sign

Audit `docs/audits/2026-12-14-n24-sign-derived-test.md`, issue #14250.

The tower term is `M(W) = Σ_k w_k (f(x_k) − f(1))`. `VacuumFormSignOrder.lean` shows that
`M ≤ 0` once each bracket `f(x_k) − f(1)` is `≤ 0`. This file supplies the missing step and
locates the bit.

1. **`f` is increasing on `[0,1]` for every `q > 0` (chart sign, derived).** The slot functional
   is `f(x) = Σ_{n≥1} (−1)^{n+1} xⁿ/(n [n]_q)` (`prop:mtower-verma-origin`), so
   `f'(x) = Σ_{n≥0} (−x)ⁿ/[n+1]_q`. Ring-first, with `a = q`, `b = q⁻¹` written as two positive
   elements with `a * b = 1` and no division:
   * `qn_succ_ge`: `[n]_q + 1 ≤ [n+1]_q`;
   * `alt_sum_nonneg`, `alt_sum_ge`: the finite Leibniz bounds for an antitone non-negative
     sequence;
   * `deriv_partial_sum_ge_half`: if `c n * [n+1]_q = xⁿ` with `0 ≤ x ≤ 1`, every partial sum
     `S_N = Σ_{n<N} (−1)ⁿ c n` with `N ≥ 1` satisfies `1 ≤ 2 S_N`.
   So every partial sum of `f'` is at least `1/2` on `[0,1]`, at `q` and at `q⁻¹` alike: the chart
   sign does not use the `q > 1` bit.
2. **The coupling sign is not derived (no-go).** Extensivity fixes the slot cost only as
   `λ · ln(slot product)`. `sign_not_determined`: if every premise is closed under `λ ↦ −λ` and
   some `λ ≠ 0` satisfies them, then for any non-zero chart difference `β` there are models with
   binding `λβ` of both signs. The remaining bit is `sgn λ`, named choice N24.

Over a strictly ordered commutative ring or field; no measured value; no `sorry`, no axiom.
-/

namespace QOU.MassTheory.VacuumFormSignCoupling

open Finset

section QInteger

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The quantum integer `[n]_q` with `a = q`, `b = q⁻¹`: `[0] = 0`, `[n+1] = a [n] + bⁿ`. -/
def qn (a b : K) : ℕ → K
  | 0 => 0
  | n + 1 => a * qn a b n + b ^ n

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem qn_zero (a b : K) : qn a b 0 = 0 := rfl

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem qn_succ (a b : K) (n : ℕ) : qn a b (n + 1) = a * qn a b n + b ^ n := rfl

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem qn_one (a b : K) : qn a b 1 = 1 := by simp [qn]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem qn_two (a b : K) : qn a b 2 = a + b := by simp [qn]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `(a − b) [n] = aⁿ − bⁿ`. -/
theorem sub_mul_qn (a b : K) (n : ℕ) : (a - b) * qn a b n = a ^ n - b ^ n := by
  induction n with
  | zero => simp [qn]
  | succ n ih => rw [qn_succ, pow_succ, pow_succ]; linear_combination a * ih

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The recursion read from the other end: `[n+1] = b [n] + aⁿ`. -/
theorem qn_succ' (a b : K) (n : ℕ) : qn a b (n + 1) = b * qn a b n + a ^ n := by
  rw [qn_succ]; linear_combination sub_mul_qn a b n

theorem qn_nonneg (a b : K) (ha : 0 ≤ a) (hb : 0 ≤ b) (n : ℕ) : 0 ≤ qn a b n := by
  induction n with
  | zero => simp [qn]
  | succ n ih => rw [qn_succ]; positivity

/-- For `x, y ≥ 0` with `x y = 1`, `x + y ≥ 2`. -/
theorem two_le_add_of_mul_eq_one (x y : K) (hx : 0 ≤ x) (hy : 0 ≤ y) (h : x * y = 1) :
    2 ≤ x + y := by
  nlinarith [sq_nonneg (x - y)]

/-- `[n]_q + 1 ≤ [n+1]_q` for `q > 0`: the quantum integers grow by at least one. -/
theorem qn_succ_ge (a b : K) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a * b = 1) (n : ℕ) :
    qn a b n + 1 ≤ qn a b (n + 1) := by
  have h2 : 2 * qn a b (n + 1) = (a + b) * qn a b n + (a ^ n + b ^ n) := by
    linear_combination qn_succ a b n + qn_succ' a b n
  have hs : 2 ≤ a + b := two_le_add_of_mul_eq_one a b ha hb hab
  have hp : 2 ≤ a ^ n + b ^ n :=
    two_le_add_of_mul_eq_one _ _ (pow_nonneg ha n) (pow_nonneg hb n) (by rw [← mul_pow, hab, one_pow])
  have hq := qn_nonneg a b ha hb n
  nlinarith

theorem one_le_qn_succ (a b : K) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a * b = 1) (n : ℕ) :
    1 ≤ qn a b (n + 1) := by
  induction n with
  | zero => rw [qn_one]
  | succ n ih => have := qn_succ_ge a b ha hb hab (n + 1); linarith

end QInteger

section Leibniz

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The finite alternating sum `Σ_{n<N} (−1)ⁿ c n`. -/
def altSum (c : ℕ → K) (N : ℕ) : K := ∑ n ∈ range N, (-1) ^ n * c n

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem altSum_add_two (c : ℕ → K) (N : ℕ) :
    altSum c (N + 2) = c 0 - c 1 + altSum (fun n => c (n + 2)) N := by
  unfold altSum
  rw [sum_range_succ', sum_range_succ']
  simp only [pow_succ, pow_zero, one_mul, mul_neg, mul_one, neg_neg, neg_mul]
  ring

/-- Leibniz, finite form: an alternating sum of an antitone non-negative sequence is `≥ 0`. -/
theorem alt_sum_nonneg (N : ℕ) : ∀ c : ℕ → K, (∀ n, 0 ≤ c n) → (∀ n, c (n + 1) ≤ c n) →
    0 ≤ altSum c N ∧ 0 ≤ altSum c (N + 1) := by
  induction N with
  | zero =>
    intro c h0 _
    refine ⟨by simp [altSum], ?_⟩
    simp [altSum, h0 0]
  | succ N ih =>
    intro c h0 hc
    obtain ⟨_, h1⟩ := ih c h0 hc
    refine ⟨h1, ?_⟩
    show 0 ≤ altSum c (N + 2)
    rw [altSum_add_two]
    have hs := (ih (fun n => c (n + 2)) (fun n => h0 _) (fun n => hc _)).1
    have h01 := hc 0
    linarith

/-- Leibniz, finite form: `c 0 − c 1 ≤ Σ_{n<N+2} (−1)ⁿ c n`. -/
theorem alt_sum_ge (c : ℕ → K) (h0 : ∀ n, 0 ≤ c n) (hc : ∀ n, c (n + 1) ≤ c n) (N : ℕ) :
    c 0 - c 1 ≤ altSum c (N + 2) := by
  rw [altSum_add_two]
  have := (alt_sum_nonneg N (fun n => c (n + 2)) (fun n => h0 _) (fun n => hc _)).1
  linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem altSum_one (c : ℕ → K) : altSum c 1 = c 0 := by simp [altSum]

end Leibniz

section Derivative

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Every partial sum of `f'` is at least `1/2` on `[0,1]`, for every `q > 0`.**
`c n` is the coefficient `xⁿ/[n+1]_q` of `f'(x) = Σ (−x)ⁿ/[n+1]_q`, given without division as
`c n * [n+1]_q = xⁿ`. Then `c` is non-negative and antitone, and `1 ≤ 2 Σ_{n<N} (−1)ⁿ c n` for
every `N ≥ 1`. Nothing here uses `q > 1`: `a` and `b` enter symmetrically. -/
theorem deriv_partial_sum_ge_half (a b x : K) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a * b = 1)
    (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (c : ℕ → K) (hc : ∀ n, c n * qn a b (n + 1) = x ^ n)
    (N : ℕ) (hN : 1 ≤ N) : 1 ≤ 2 * altSum c N := by
  have hpos : ∀ n, 0 < qn a b (n + 1) := fun n =>
    lt_of_lt_of_le one_pos (one_le_qn_succ a b ha hb hab n)
  have h0 : ∀ n, 0 ≤ c n := by
    intro n
    by_contra h
    push_neg at h
    have := mul_neg_of_neg_of_pos h (hpos n)
    rw [hc n] at this
    exact absurd (pow_nonneg hx0 n) (not_le.mpr this)
  have hanti : ∀ n, c (n + 1) ≤ c n := by
    intro n
    have hge := qn_succ_ge a b ha hb hab (n + 1)
    have e1 := hc (n + 1)
    have e0 := hc n
    -- `c (n+1) [n+2] = x · c n [n+1] ≤ c n [n+1] ≤ c n [n+2]`
    have key : c (n + 1) * qn a b (n + 2) ≤ c n * qn a b (n + 2) := by
      have hx : c (n + 1) * qn a b (n + 2) = x * (c n * qn a b (n + 1)) := by
        rw [e1, e0, pow_succ]; ring
      have hcn := h0 n
      have hq := (hpos n).le
      rw [hx]
      nlinarith [mul_nonneg hcn hq, mul_nonneg hcn (by linarith : (0 : K) ≤ 1)]
    exact le_of_mul_le_mul_right key (hpos (n + 1))
  have hc0 : c 0 = 1 := by have := hc 0; rwa [qn_one, mul_one, pow_zero] at this
  have hc1 : c 1 * (a + b) = x := by have := hc 1; rwa [qn_two, pow_one] at this
  have hs : 2 ≤ a + b := two_le_add_of_mul_eq_one a b ha hb hab
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  rcases M with _ | M
  · rw [altSum_one, hc0]; norm_num
  · have hge := alt_sum_ge c h0 hanti M
    have h1 := h0 1
    nlinarith

end Derivative

section NoGo

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The coupling sign is not determined by negation-closed premises.** Let `Pr` be the
conjunction of the premises on the coupling `λ` of the slot cost `λ · ln(slot product)`, each
closed under `λ ↦ −λ`, and let `β ≠ 0` be a chart difference (`M(pieces) − M(bound)` at
`λ = 1`). If some `λ ≠ 0` satisfies `Pr`, models with binding `λβ` of both signs exist. -/
theorem sign_not_determined (Pr : K → Prop) (hneg : ∀ l, Pr l → Pr (-l))
    (l : K) (hl : Pr l) (hl0 : l ≠ 0) (β : K) (hβ : β ≠ 0) :
    ∃ l₁ l₂, Pr l₁ ∧ Pr l₂ ∧ 0 < l₁ * β ∧ l₂ * β < 0 := by
  have hp : l * β ≠ 0 := mul_ne_zero hl0 hβ
  rcases lt_or_gt_of_ne hp with h | h
  · exact ⟨-l, l, hneg l hl, hl, by rw [neg_mul]; linarith, h⟩
  · exact ⟨l, -l, hl, hneg l hl, h, by rw [neg_mul]; linarith⟩

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The four names of the one bit agree: flipping `λ` flips the binding `λβ`. -/
theorem binding_flips (l β : K) : (-l) * β = -(l * β) := by ring

end NoGo

end QOU.MassTheory.VacuumFormSignCoupling
