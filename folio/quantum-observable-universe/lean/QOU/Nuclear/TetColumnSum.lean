import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.QBeta.TetColumnSum: sums along a column of the tetrahedron index, in closed form

Bean `qou-s5qs`. Fix `e` and let `m` run over `ℤ`. Modulo `x^K` the function `m ↦ F(m, e)` is `0` for
`m ≥ K` and `1/(x)_e` for `m ≤ -K`, so it is a step with a finite transition. `Col` records the
properties used, over any commutative ring in which `x^K = 0`; `TetColumnSeries.col_Fp` checks
them for the tetrahedron index in `ℤ⟦q⟧/(q^K)`.

* `W_closed`: the sum over the window `|m| < K` is `1/(x)_e · (K - 2 h_K + h_e)` with
  `h_e = Σ_{1 ≤ l ≤ e} x^l/(1 - x^l)`. The dependence on `e` comes from the recursion
  `F(m, e) = x^e F(m - 1, e) + F(m, e - 1)`; the constant comes from `e = K`, where the window
  sum is `Σ_{c < K} 1/(x)_c`.
* `sum_κ`: `Σ_{c < K} 1/(x)_c = 1/(x)_K · (K - h_K)`, a truncated form of
  `Σ_l l x^l/(x)_l = 1/(x)_∞ · Σ_l x^l/(1 - x^l)`.
* `conv_closed`: the sum of `F(m₁, e) F(m₂, e)` over `m₁ + m₂ = -N` is
  `1/(x)_e² · (N + 1 - 4 h_K + 2 h_e)`.
-/

namespace QOU.QBeta.TetColumnSum
open Finset

variable {A : Type*} [CommRing A]

/-- A family of columns modulo `x ^ K`: the two recursions, the limits `0` and `κ e = 1/(x)_e` at the
two ends in `m`, and vanishing for `m ≥ 1` at `e = K`. Here `l n = 1/(1 - x^{n+1})`. -/
structure Col (K : ℕ) (x : A) (κ l : ℕ → A) (f : ℤ → ℕ → A) : Prop where
  K_pos : 1 ≤ K
  nil : x ^ K = 0
  κ_zero : κ 0 = 1
  κ_succ : ∀ n, κ (n + 1) * (1 - x ^ (n + 1)) = κ n
  l_mul : ∀ n, l n * (1 - x ^ (n + 1)) = 1
  rec2 : ∀ m e, f m (e + 1) = x ^ (e + 1) * f (m - 1) (e + 1) + f m e
  rec1 : ∀ (c : ℕ) e, f (-c - 1) e = f (-c) e + x ^ (c + 1) * f (-c - 1) (e + 1)
  top : ∀ (m : ℤ) e, (K : ℤ) ≤ m → f m e = 0
  top' : ∀ e, x ^ (e + 1) * f (K - 1) (e + 1) = 0
  bot : ∀ (m : ℤ) e, m ≤ -K → f m e = κ e
  far : ∀ m : ℤ, 1 ≤ m → f m K = 0

/-- `h_e = Σ_{1 ≤ l ≤ e} x^l/(1 - x^l)`. -/
def hsum (x : A) (l : ℕ → A) (e : ℕ) : A := ∑ n ∈ range e, x ^ (n + 1) * l n

/-- `(x)_n`. -/
def poch (x : A) (n : ℕ) : A := ∏ i ∈ range n, (1 - x ^ (i + 1))

/-- The window sum. -/
def W (f : ℤ → ℕ → A) (K e : ℕ) : A := ∑ s ∈ range (2 * K - 1), f ((s : ℤ) - K + 1) e

variable {K : ℕ} {x : A} {κ l : ℕ → A} {f : ℤ → ℕ → A}

theorem poch_mul (h : Col K x κ l f) (n : ℕ) : poch x n * κ n = 1 := by
  induction n with
  | zero => simp [poch, h.κ_zero]
  | succ n ih =>
    rw [poch, prod_range_succ, ← poch]
    linear_combination poch x n * h.κ_succ n + ih

theorem poch_succ (n : ℕ) : poch x (n + 1) = poch x n * (1 - x ^ (n + 1)) := by
  rw [poch, prod_range_succ, ← poch]

theorem W_rec (h : Col K x κ l f) (e : ℕ) :
    W f K (e + 1) * (1 - x ^ (e + 1)) = W f K e + x ^ (e + 1) * κ (e + 1) := by
  have tel : ∑ s ∈ range (2 * K - 1), f ((s : ℤ) - K + 1 - 1) (e + 1) + f (K - 1) (e + 1)
      = W f K (e + 1) + f (-K) (e + 1) := by
    have a := sum_range_succ (fun s : ℕ => f ((s : ℤ) - K) (e + 1)) (2 * K - 1)
    have b := sum_range_succ' (fun s : ℕ => f ((s : ℤ) - K) (e + 1)) (2 * K - 1)
    have hK := h.K_pos
    have c1 : (((2 * K - 1 : ℕ) : ℤ) - K) = K - 1 := by omega
    have c2 : (((0 : ℕ) : ℤ) - K) = -K := by omega
    rw [c1] at a
    rw [c2] at b
    have w : W f K (e + 1) = ∑ s ∈ range (2 * K - 1), f (((s + 1 : ℕ) : ℤ) - K) (e + 1) :=
      sum_congr rfl fun s _ => by congr 1; push_cast; ring
    rw [w, ← b, a]
    congr 1
    exact sum_congr rfl fun s _ => by congr 1; ring
  have r : W f K (e + 1) = x ^ (e + 1) *
      ∑ s ∈ range (2 * K - 1), f ((s : ℤ) - K + 1 - 1) (e + 1) + W f K e := by
    unfold W
    rw [mul_sum, ← sum_add_distrib]
    exact sum_congr rfl fun s _ => h.rec2 _ e
  rw [h.bot _ (e + 1) le_rfl] at tel
  linear_combination r + x ^ (e + 1) * tel - h.top' e

theorem W_eq (h : Col K x κ l f) (e : ℕ) : poch x e * W f K e = W f K 0 + hsum x l e := by
  induction e with
  | zero => simp [poch, hsum]
  | succ e ih =>
    rw [poch_succ, hsum, sum_range_succ, ← hsum]
    have hp := poch_mul h e
    have hl : poch x e * κ (e + 1) = l e := by
      linear_combination (-poch x e * κ (e + 1)) * h.l_mul e + l e * poch x e * h.κ_succ e + l e * hp
    linear_combination poch x e * W_rec h e + ih + x ^ (e + 1) * hl

/-- Far in `e`, `f (-c)` is `1/(x)_c`. -/
theorem far_neg (h : Col K x κ l f) (c : ℕ) : f (-c) K = κ c := by
  have hs : ∀ m, f m (K + 1) = f m K := fun m => by
    rw [h.rec2, pow_succ, h.nil]; ring
  have key : ∀ c : ℕ, poch x c * f (-c) K = f 0 K := by
    intro c
    induction c with
    | zero => simp [poch]
    | succ c ih =>
      have r := h.rec1 c K
      rw [hs] at r
      rw [poch_succ, show (-((c + 1 : ℕ) : ℤ)) = -c - 1 by push_cast; ring]
      linear_combination poch x c * r + ih
  have h0 : f 0 K = 1 := by rw [← key K, h.bot _ K le_rfl, poch_mul h]
  have := key c
  rw [h0] at this
  linear_combination κ c * this - f (-c) K * poch_mul h c

theorem W_far (h : Col K x κ l f) : W f K K = ∑ c ∈ range K, κ c := by
  have hK := h.K_pos
  unfold W
  rw [show 2 * K - 1 = K + (K - 1) by omega, sum_range_add]
  have z : ∑ s ∈ range (K - 1), f (((K + s : ℕ) : ℤ) - K + 1) K = 0 :=
    sum_eq_zero fun s _ => h.far _ (by push_cast; omega)
  rw [z, add_zero, ← sum_range_reflect]
  refine sum_congr rfl fun s hs => ?_
  have hs := mem_range.1 hs
  rw [show (((K - 1 - s : ℕ) : ℤ) - K + 1) = -s by omega, far_neg h]

/-! ### The sum of `1/(x)_c` -/

/-- `Σ_{l ≤ K} x^{ml}/(x)_l`. -/
def Z (x : A) (κ : ℕ → A) (K m : ℕ) : A := ∑ n ∈ range (K + 1), x ^ (m * n) * κ n

/-- `Σ_{l ≤ K} l x^{ml}/(x)_l`. -/
def Y (x : A) (κ : ℕ → A) (K m : ℕ) : A := ∑ n ∈ range (K + 1), n * (x ^ (m * n) * κ n)

theorem Z_rec (h : Col K x κ l f) (m : ℕ) (hm : 1 ≤ m) :
    Z x κ K m * (1 - x ^ m) = Z x κ K (m + 1) := by
  have e : Z x κ K m - Z x κ K (m + 1) = x ^ m * ∑ n ∈ range K, x ^ (m * n) * κ n := by
    unfold Z
    rw [← sum_sub_distrib, sum_range_succ', mul_sum]
    simp only [mul_zero, pow_zero, sub_self, add_zero]
    exact sum_congr rfl fun n _ => by linear_combination x ^ (m * (n + 1)) * h.κ_succ n
  have z : Z x κ K m = ∑ n ∈ range K, x ^ (m * n) * κ n := by
    rw [Z, sum_range_succ, show m * K = K + (m - 1) * K by
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hm; simp; ring, pow_add, h.nil]; ring
  rw [← z] at e
  linear_combination e

theorem Y_rec (h : Col K x κ l f) (m : ℕ) (hm : 1 ≤ m) :
    Y x κ K m * (1 - x ^ m) = Y x κ K (m + 1) + x ^ m * Z x κ K m := by
  have hx : x ^ (m * K) = 0 := by
    rw [show m * K = K + (m - 1) * K by
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hm; simp; ring, pow_add, h.nil, zero_mul]
  have e : Y x κ K m - Y x κ K (m + 1)
      = x ^ m * ∑ n ∈ range K, ((n : A) + 1) * (x ^ (m * n) * κ n) := by
    unfold Y
    rw [← sum_sub_distrib, sum_range_succ', mul_sum]
    simp only [Nat.cast_zero, zero_mul, sub_self, add_zero]
    refine sum_congr rfl fun n _ => ?_
    push_cast
    linear_combination ((n : A) + 1) * x ^ (m * (n + 1)) * h.κ_succ n
  have z : Y x κ K m + Z x κ K m = ∑ n ∈ range K, ((n : A) + 1) * (x ^ (m * n) * κ n) := by
    rw [Z, Y, ← sum_add_distrib, sum_range_succ, hx]
    simp only [zero_mul, mul_zero, add_zero]
    exact sum_congr rfl fun n _ => by ring
  rw [← z] at e
  linear_combination e

theorem sum_κ (h : Col K x κ l f) : ∑ c ∈ range K, κ c = κ K * (K - hsum x l K) := by
  have hK := h.K_pos
  have hZK : Z x κ K K = 1 := by
    rw [Z, sum_range_succ', mul_zero, pow_zero, h.κ_zero, one_mul, sum_eq_zero, zero_add]
    intro n _; rw [mul_add, mul_one, pow_add, h.nil]; ring
  have hYK : Y x κ K K = 0 := by
    rw [Y, sum_range_succ', Nat.cast_zero, zero_mul, add_zero]
    refine sum_eq_zero fun n _ => ?_
    rw [mul_add, mul_one, pow_add, h.nil]; ring
  have hYZ : ∀ d m, m + 1 + d = K →
      Y x κ K (m + 1) = Z x κ K (m + 1) * (hsum x l K - hsum x l m) := by
    intro d
    induction d with
    | zero =>
      intro m hm
      obtain rfl : K = m + 1 := by omega
      rw [hYK, hZK, hsum, hsum, sum_range_succ, h.nil]; ring
    | succ d ih =>
      intro m hm
      have a := ih (m + 1) (by omega)
      have r := Y_rec h (m + 1) (by omega)
      have s := Z_rec h (m + 1) (by omega)
      have u := h.l_mul m
      rw [show hsum x l (m + 1) = hsum x l m + x ^ (m + 1) * l m from sum_range_succ _ _] at a
      have key : (Y x κ K (m + 1) - Z x κ K (m + 1) * (hsum x l K - hsum x l m)) *
          (1 - x ^ (m + 1)) = 0 := by
        linear_combination r + a - (hsum x l K - (hsum x l m + x ^ (m + 1) * l m)) * s
          - x ^ (m + 1) * Z x κ K (m + 1) * u
      linear_combination l m * key - (Y x κ K (m + 1) - Z x κ K (m + 1) *
        (hsum x l K - hsum x l m)) * u
  have hZ1 : ∀ n, n + 1 ≤ K → poch x n * Z x κ K 1 = Z x κ K (n + 1) := by
    intro n
    induction n with
    | zero => intro _; simp [poch]
    | succ n ih =>
      intro hn
      rw [poch_succ]
      linear_combination (1 - x ^ (n + 1)) * ih (by omega) + Z_rec h (n + 1) (by omega)
  have hZ : Z x κ K 1 = κ K := by
    have a := hZ1 (K - 1) (by omega)
    rw [show K - 1 + 1 = K by omega, hZK] at a
    have p := poch_mul h K
    have q : poch x K = poch x (K - 1) := by
      conv_lhs => rw [show K = K - 1 + 1 by omega]
      rw [poch_succ, show K - 1 + 1 = K by omega, h.nil]; ring
    rw [q] at p
    linear_combination κ K * a - Z x κ K 1 * p
  have hY1 : Y x κ K 1 = K * κ K - ∑ c ∈ range K, κ c := by
    have : ∀ N : ℕ, ∑ n ∈ range (N + 1), (n : A) * (x ^ (1 * n) * κ n) =
        N * κ N - ∑ c ∈ range N, κ c := by
      intro N
      induction N with
      | zero => simp
      | succ N ih =>
        rw [sum_range_succ, ih, sum_range_succ _ N, one_mul]
        push_cast
        linear_combination (-(N : A) - 1) * h.κ_succ N
    exact this K
  have := hYZ (K - 1) 0 (by omega)
  simp only [zero_add, hY1, hZ, hsum, range_zero, sum_empty, sub_zero] at this
  simp only [hsum]
  linear_combination -this

/-- **The window sum in closed form.** -/
theorem W_closed (h : Col K x κ l f) (e : ℕ) :
    W f K e = κ e * (K - 2 * hsum x l K + hsum x l e) := by
  have a := W_eq h K
  rw [W_far h, sum_κ h] at a
  have b := W_eq h e
  have p := poch_mul h K
  have p' := poch_mul h e
  linear_combination κ e * b - W f K e * p' - κ e * a + κ e * (K - hsum x l K) * p

/-- **The convolution of two columns.** For `N ≥ 2K`, the sum of `f m₁ e · f m₂ e` over
`m₁ + m₂ = -N`, both `< K`, is `κ_e² (N + 1 - 4 h_K + 2 h_e)`. -/
theorem conv_closed (h : Col K x κ l f) (e N : ℕ) (hN : 2 * K ≤ N) :
    ∑ t ∈ range (N + 2 * K - 1), f ((t : ℤ) - (N + K - 1)) e * f (K - 1 - t) e
      = κ e ^ 2 * (N + 1 - 4 * hsum x l K + 2 * hsum x l e) := by
  have hK := h.K_pos
  rw [show N + 2 * K - 1 = (2 * K - 1) + (N + 1 - 2 * K) + (2 * K - 1) by omega,
    sum_range_add, sum_range_add]
  have s1 : ∑ t ∈ range (2 * K - 1), f ((t : ℤ) - (N + K - 1)) e * f (K - 1 - t) e
      = κ e * W f K e := by
    rw [W, ← sum_range_reflect, mul_sum]
    refine sum_congr rfl fun t ht => ?_
    have ht := mem_range.1 ht
    rw [h.bot _ e (by omega)]
    congr 2; omega
  have s2 : ∑ t ∈ range (N + 1 - 2 * K), f (((2 * K - 1 + t : ℕ) : ℤ) - (N + K - 1)) e *
      f (K - 1 - ((2 * K - 1 + t : ℕ) : ℤ)) e = (N + 1 - 2 * K) * κ e ^ 2 := by
    rw [sum_congr rfl fun t ht => by
      have ht := mem_range.1 ht
      rw [h.bot _ e (by omega), h.bot _ e (by omega)]]
    rw [sum_const, card_range, nsmul_eq_mul, Nat.cast_sub (by omega)]
    push_cast; ring
  have s3 : ∑ t ∈ range (2 * K - 1),
      f (((2 * K - 1 + (N + 1 - 2 * K) + t : ℕ) : ℤ) - (N + K - 1)) e *
        f (K - 1 - ((2 * K - 1 + (N + 1 - 2 * K) + t : ℕ) : ℤ)) e = κ e * W f K e := by
    rw [W, mul_sum]
    refine sum_congr rfl fun t _ => ?_
    rw [h.bot (K - 1 - _) e (by omega), mul_comm]
    congr 2; omega
  rw [s1, s2, s3, W_closed h]
  ring

end QOU.QBeta.TetColumnSum
