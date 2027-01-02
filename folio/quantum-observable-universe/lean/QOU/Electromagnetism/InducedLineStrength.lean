/-
Copyright (c) 2027 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Logic.Equiv.Defs
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Loops of matter around a line

The letters `i` have weights `w i` in a trace and line charges. The matter is every set of letters. `x i` is what one closed letter gives
when it goes around the line, so the loops of all matter give `∏ i, (1 + w i * x i)`.

* `loops_symmetric`: if the charges and the weights balance, the loops do not tell the line from its antiline. So there is no first order.
* `one_generation_first_order`: the even part of two and three letters alone has a first order in the quantum trace.
* `squares_over_matter`: over all sets of letters, the squares of the total charge add up to `2 ^ (n - 2)` times the sum of the squares over
  the letters, if the charges add up to `0`.
* `no_exact_strength`: finitely many loops never give `u ^ (a ^ 2)` for all `a`, if `u > 1`.
* `second_order_condition`: to second order the condition is `t = N t ^ 2`, with the solutions `t = 0` and `N t = 1`.
* `induced_ratio`: two strengths induced with one constant are in the inverse ratio of the sums of squares.
* `no_one_scale_three`: three strands on one line cannot all cross with one scale.

For two strands `V`, `W` of degrees `d`, `e` every scale is a power of `q`. The exponents `v`, `w` have `d * v = -1`, `e * w = -1`. The line has
the exponent `t`, and the charges are `e` on `V` and `-d` on `W`. A pair of one letter of each is exterior when the two crossings multiply to `-1`.

* `connecting_iff`, `one_scale_iff`: a letter of `V` with a dual letter of `W` is exterior with nothing left over exactly when
  `d * e * (d + e) * t = 1`. For `d ≠ e` this is also the condition that `V` and `W` have one scale.
* `no_line_for_all`: no exponent does this for the letters of `V`, the letters of `W` and the pairs of both.
* `connecting_not_matter`: for coprime degrees the charge `d + e` of the connecting pair is not a charge of the exterior object.
* `no_trading`: a crossing of the sum that only swaps unlike letters has two factors only if they add up to `0`.
-/

open Finset

namespace QOU.Electromagnetism.InducedLineStrength

section Symmetric

variable {R ι : Type*} [CommRing R] [Fintype ι]

/-- **The loops do not tell the line from its antiline.** `σ` pairs the letters, for example the first and the last of each strand. Paired
letters have inverse weights and the same charge. The products of all weights and of all turns are `1`. -/
theorem loops_symmetric (σ : Equiv.Perm ι) (w x : ι → Rˣ) (hw : ∀ i, w (σ i) = (w i)⁻¹) (hx : ∀ i, x (σ i) = x i)
    (hW : ∏ i, w i = 1) (hX : ∏ i, x i = 1) :
    ∏ i, (1 + (w i : R) * ((x i)⁻¹ : Rˣ)) = ∏ i, (1 + (w i : R) * x i) := by
  have h1 : ∀ i, (1 + (w i : R) * ((x i)⁻¹ : Rˣ)) = ((w i : R) * ((x i)⁻¹ : Rˣ)) * (1 + (w (σ i) : R) * x (σ i)) := by
    intro i
    have a : (w i : R) * ((w i)⁻¹ : Rˣ) = 1 := by simp
    have b : (x i : R) * ((x i)⁻¹ : Rˣ) = 1 := by simp
    rw [hw, hx]
    linear_combination (-(((x i)⁻¹ : Rˣ) : R) * x i) * a - b
  have h2 : ∏ i, ((w i : R) * ((x i)⁻¹ : Rˣ)) = 1 := by
    have h3 : ∏ i, (w i * (x i)⁻¹) = 1 := by rw [prod_mul_distrib, prod_inv_distrib, hW, hX]; simp
    have h4 := congrArg (Units.val) h3
    simpa using h4
  rw [prod_congr rfl fun i _ => h1 i, prod_mul_distrib, h2, one_mul]
  exact Equiv.prod_comp σ fun i => (1 + (w i : R) * x i)

/-- **One generation alone has a first order in the quantum trace.** Six times the sum of hypercharge times size over the even sets of two
and three letters, with `a = [2]`, `b = [3]`. It is `0` if `a = 2` or `b = 3`. -/
theorem one_generation_first_order (a b : R) :
    6 * 1 + 1 * (a * b) - 4 * b + 2 * b - 3 * a = (a - 2) * (b - 3) := by
  ring

end Symmetric

/-- **Squares over all matter.** -/
theorem squares_over_matter {R ι : Type*} [CommRing R] [DecidableEq ι] (s : Finset ι) (c : ι → R) :
    4 * ∑ t ∈ s.powerset, (∑ i ∈ t, c i) ^ 2 = 2 ^ s.card * (∑ i ∈ s, c i ^ 2 + (∑ i ∈ s, c i) ^ 2) ∧
      2 * ∑ t ∈ s.powerset, ∑ i ∈ t, c i = 2 ^ s.card * ∑ i ∈ s, c i := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    obtain ⟨h1, h2⟩ := ih
    have g : ∀ t ∈ s.powerset, ∑ i ∈ insert a t, c i = c a + ∑ i ∈ t, c i := fun t ht =>
      sum_insert fun h => ha (mem_powerset.1 ht h)
    have e2 : ∑ t ∈ s.powerset, (∑ i ∈ insert a t, c i) ^ 2 = ∑ t ∈ s.powerset, (c a + ∑ i ∈ t, c i) ^ 2 :=
      sum_congr rfl fun t ht => by rw [g t ht]
    have e3 : ∑ t ∈ s.powerset, (c a + ∑ i ∈ t, c i) ^ 2 =
        2 ^ s.card * c a ^ 2 + c a * (2 * ∑ t ∈ s.powerset, ∑ i ∈ t, c i) + ∑ t ∈ s.powerset, (∑ i ∈ t, c i) ^ 2 := by
      simp only [add_sq, sum_add_distrib, sum_const, card_powerset, nsmul_eq_mul, ← mul_sum]
      push_cast
      ring
    have e4 : ∑ t ∈ s.powerset, (c a + ∑ i ∈ t, c i) = 2 ^ s.card * c a + ∑ t ∈ s.powerset, ∑ i ∈ t, c i := by
      simp [sum_add_distrib, card_powerset]
    rw [sum_powerset_insert ha, sum_powerset_insert ha, sum_congr rfl g, e2, e3, e4, h2, sum_insert ha, sum_insert ha,
      card_insert_of_notMem ha, pow_succ]
    constructor
    · linear_combination 2 * h1
    · linear_combination 2 * h2

section Condition

/-- **No exact solution.** Loops with total weight at most `M` and turns at most `u ^ (k a)` stay below `M * u ^ (k * a)`, and `u ^ (a ^ 2)` does not. -/
theorem no_exact_strength {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K] {u : K} (hu : 1 < u)
    (M : K) (k : ℕ) : ∃ a : ℕ, M * u ^ (k * a) < u ^ (a ^ 2) := by
  obtain ⟨b, hb⟩ := pow_unbounded_of_one_lt M hu
  refine ⟨k + b + 1, ?_⟩
  have h0 : (0 : K) < u := zero_lt_one.trans hu
  have e : (k + b + 1) ^ 2 = (b + 1) * (k + b + 1) + k * (k + b + 1) := by ring
  rw [e, pow_add]
  refine mul_lt_mul_of_pos_right (hb.trans_le (pow_le_pow_right₀ hu.le ?_)) (pow_pos h0 _)
  nlinarith

/-- The same for the loops themselves: a finite sum of turns `u ^ (c j * a)` with weights `m j ≥ 0` is not `u ^ (a ^ 2)` for all `a`. -/
theorem loops_not_exact {K ι : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K] {u : K} (hu : 1 < u)
    (s : Finset ι) (m : ι → K) (hm : ∀ j ∈ s, 0 ≤ m j) (c : ι → ℕ) : ∃ a : ℕ, ∑ j ∈ s, m j * u ^ (c j * a) ≠ u ^ (a ^ 2) := by
  obtain ⟨a, ha⟩ := no_exact_strength hu (∑ j ∈ s, m j) (s.sup c)
  refine ⟨a, (lt_of_le_of_lt ?_ ha).ne⟩
  rw [sum_mul]
  exact sum_le_sum fun j hj =>
    mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hu.le (Nat.mul_le_mul_right a (le_sup hj))) (hm j hj)

/-- **To second order.** `t` is the strength of the line and `N` the sum of squares of its loops. -/
theorem second_order_condition {R : Type*} [CommRing R] [IsDomain R] (N t : R) : t = N * t ^ 2 ↔ t = 0 ∨ N * t = 1 := by
  have e : t = N * t ^ 2 ↔ t * (N * t - 1) = 0 := by
    constructor <;> intro h <;> linear_combination -h
  rw [e, mul_eq_zero, sub_eq_zero]

/-- **The ratio.** `k`, `k'` are two strengths with `k * (N * S) = 1`, `k' * (N * S') = 1`. -/
theorem induced_ratio {R : Type*} [CommRing R] (N S S' k k' : R) (h : k * (N * S) = 1) (h' : k' * (N * S') = 1) :
    k' * S' = k * S := by
  linear_combination (-(k' * S')) * h + (k * S) * h'

/-- **Three strands on one line.** One scale needs the same product of charges for each pair of strands. With nonzero products the charges
are then equal, and positive numbers of letters `d i` cannot balance them. -/
theorem no_one_scale_three {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (c₁ c₂ c₃ d₁ d₂ d₃ : K)
    (h₁ : 0 < d₁) (h₂ : 0 < d₂) (h₃ : 0 < d₃) (e₁ : c₁ * c₂ = c₂ * c₃) (e₂ : c₂ * c₃ = c₁ * c₃) (hc : c₁ * c₂ ≠ 0) :
    d₁ * c₁ + d₂ * c₂ + d₃ * c₃ ≠ 0 := by
  have n1 : c₁ ≠ 0 := left_ne_zero_of_mul hc
  have n2 : c₂ ≠ 0 := right_ne_zero_of_mul hc
  have n3 : c₃ ≠ 0 := right_ne_zero_of_mul (e₁ ▸ hc)
  have a : c₁ = c₃ := mul_left_cancel₀ n2 (by linear_combination e₁)
  have b : c₂ = c₁ := mul_right_cancel₀ n3 e₂
  rw [← a, b]
  have : d₁ * c₁ + d₂ * c₁ + d₃ * c₁ = (d₁ + d₂ + d₃) * c₁ := by ring
  rw [this]
  exact mul_ne_zero (by positivity) n1

end Condition

section Duality

theorem connecting_iff {R : Type*} [CommRing R] [IsDomain R] {d e v w : R} (t : R) (hd : d ≠ 0) (he : e ≠ 0) (hs : d + e ≠ 0)
    (hv : d * v = -1) (hw : e * w = -1) : v + w + (d + e) ^ 2 * t = 0 ↔ d * e * (d + e) * t = 1 := by
  have k : d * e * (v + w + (d + e) ^ 2 * t) = (d + e) * (d * e * (d + e) * t - 1) := by
    linear_combination e * hv + d * hw
  rw [← mul_right_inj' (mul_ne_zero hd he), k, mul_zero, mul_eq_zero, sub_eq_zero]
  exact or_iff_right hs

theorem one_scale_iff {R : Type*} [CommRing R] [IsDomain R] {d e v w : R} (t : R) (hd : d ≠ 0) (he : e ≠ 0) (hde : d ≠ e)
    (hv : d * v = -1) (hw : e * w = -1) : v + e ^ 2 * t = w + d ^ 2 * t ↔ d * e * (d + e) * t = 1 := by
  have k : d * e * (v + e ^ 2 * t - (w + d ^ 2 * t)) = (e - d) * (d * e * (d + e) * t - 1) := by
    linear_combination e * hv - d * hw
  rw [← sub_eq_zero, ← mul_right_inj' (mul_ne_zero hd he), k, mul_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  exact or_iff_right hde.symm

/-- **The connecting pair and one scale for all strands are the same condition**, for every `d`, `e`. `v + e² t` and `w + d² t` are the
self-crossing scales of the charged strands and `-(d e) t` is half the full turn of the two, all as exponents of `q`. -/
theorem connecting_iff_all_scales {R : Type*} [CommRing R] [IsDomain R] {d e v w : R} (t : R) (hd : d ≠ 0) (he : e ≠ 0) (hs : d + e ≠ 0)
    (hv : d * v = -1) (hw : e * w = -1) :
    v + w + (d + e) ^ 2 * t = 0 ↔ v + e ^ 2 * t = -(d * e * t) ∧ w + d ^ 2 * t = -(d * e * t) := by
  refine ⟨fun h => ?_, fun ⟨h₁, h₂⟩ => by linear_combination h₁ + h₂⟩
  have k := (connecting_iff t hd he hs hv hw).1 h
  exact ⟨mul_left_cancel₀ hd (by linear_combination hv + k), mul_left_cancel₀ he (by linear_combination hw + k)⟩

/-- The exterior square of `V` has the factor `-q ^ (v - 1)` and that of `W` the factor `-q ^ (w - 1)`, before the line. -/
theorem no_line_for_all {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {d e v w : K} (t : K) (hd : 0 < d) (he : 0 < e)
    (hv : d * v = -1) (hw : e * w = -1) (h₁ : v - 1 + e ^ 2 * t = 0) (h₂ : w - 1 + d ^ 2 * t = 0) :
    d = e ∧ v + w + (e - d) ^ 2 * t ≠ 0 := by
  have a : (d - e) * (d + e + 1) = 0 := by
    linear_combination e ^ 2 * h₂ - d ^ 2 * h₁ + d * hv - e * hw
  have b : d = e := by
    rcases mul_eq_zero.1 a with h | h
    · exact sub_eq_zero.1 h
    · exact absurd h (by positivity)
  subst b
  refine ⟨rfl, fun h => ?_⟩
  have : (2 : K) = 0 := by linear_combination -d * h + hv + hw
  exact two_ne_zero this

/-- `Λ^i W ⊗ Λ^j V` has the charge `e * j - d * i`. -/
theorem connecting_not_matter {d e i j : ℤ} (hc : IsCoprime d e) (hd : 0 < d) (he : 0 < e) (hi : 0 ≤ i) (hi' : i ≤ e) (hj : 0 ≤ j)
    (hj' : j ≤ d) : e * j - d * i ≠ d + e ∧ e * j - d * i ≠ -(d + e) := by
  constructor <;> intro h
  · have k : e * (j - 1) = d * (i + 1) := by linear_combination h
    have p : 0 < j - 1 := pos_of_mul_pos_right (k ▸ mul_pos hd (by omega)) he.le
    have := Int.le_of_dvd p (hc.dvd_of_dvd_mul_left ⟨_, k⟩)
    omega
  · have k : d * (i - 1) = e * (j + 1) := by linear_combination -h
    have p : 0 < i - 1 := pos_of_mul_pos_right (k ▸ mul_pos he (by omega)) hd.le
    have := Int.le_of_dvd p (hc.symm.dvd_of_dvd_mul_left ⟨_, k⟩)
    omega

/-- `e` is the projection to the words `XY` among the words `XY`, `YX`. The crossing `r` swaps the two kinds. -/
theorem no_trading {R E : Type*} [CommRing R] [Ring E] [Algebra R E] (e : E) (r : Eˣ) (he : e * e = e) (hs : e * r = r * (1 - e))
    (a b : R) (h : (r : E) * r = algebraMap R E (a + b) * r - algebraMap R E (a * b)) : algebraMap R E (a + b) = 0 := by
  have c : e * (r * r : E) = (r * r : E) * e := by
    calc e * (r * r : E) = (e * r) * r := by rw [mul_assoc]
      _ = r * ((1 - e) * r) := by rw [hs, mul_assoc]
      _ = r * (r - r * (1 - e)) := by rw [sub_mul, one_mul, hs]
      _ = (r * r : E) * e := by noncomm_ring
  have p1 : algebraMap R E (a + b) * e = e * algebraMap R E (a + b) := Algebra.commutes _ _
  have p2 : algebraMap R E (a * b) * e = e * algebraMap R E (a * b) := Algebra.commutes _ _
  have k : algebraMap R E (a + b) * r * (1 - 2 * e) = 0 := by
    rw [h, mul_sub, ← p2, sub_mul, ← mul_assoc, ← p1, mul_assoc, hs] at c
    have := sub_left_inj.1 c
    calc algebraMap R E (a + b) * r * (1 - 2 * e)
        = algebraMap R E (a + b) * (r * (1 - e)) - algebraMap R E (a + b) * r * e := by noncomm_ring
      _ = 0 := sub_eq_zero.2 this
  have sq : (1 - 2 * e) * (1 - 2 * e) = 1 := by
    calc (1 - 2 * e) * (1 - 2 * e) = 1 - 4 * e + 4 * (e * e) := by noncomm_ring
      _ = 1 := by rw [he]; noncomm_ring
  have k2 : algebraMap R E (a + b) * r = 0 := by
    calc algebraMap R E (a + b) * r = algebraMap R E (a + b) * r * (1 - 2 * e) * (1 - 2 * e) := by rw [mul_assoc _ (1 - 2 * e), sq, mul_one]
      _ = 0 := by rw [k, zero_mul]
  exact (Units.mul_left_eq_zero r).1 k2

end Duality

end QOU.Electromagnetism.InducedLineStrength
