import Mathlib.Data.ENat.Basic
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.WithTop
import Mathlib.Data.ENat.Monoid

/-!
# Polynomial growth, without logarithms

For `f : ℕ → ℕ∞` and a natural number `d` the two conditions say that `limsup log (f n) / log n` is at most `d`, and at least
`d`. They are written with powers of natural numbers: `f n ≤ n ^ (d + 1/m)` is `f n ^ m ≤ n ^ (d m + 1)`.

* `UpperRate`, `LowerAt`, `LowerRate`.
* `UpperRate.of_le`, `LowerAt.of_le`: comparison of two functions, up to constant factors, a power of `n`, and a rescaling of the
  variable.
* `le_of_rates`: a function has at most one rate.
-/

set_option autoImplicit false

namespace MathlibExt.DGBimodule

/-- `limsup log (f n) / log n ≤ d`. -/
def UpperRate (f : ℕ → ℕ∞) (d : ℕ) : Prop := ∀ m : ℕ, ∃ N : ℕ, ∀ n, N ≤ n → f n ^ m ≤ ((n ^ (d * m + 1) : ℕ) : ℕ∞)

/-- `d - 1/m ≤ log (f n) / log n` for arbitrarily large `n`. -/
def LowerAt (f : ℕ → ℕ∞) (d m : ℕ) : Prop := ∀ N : ℕ, ∃ n, N ≤ n ∧ ((n ^ (d * m) : ℕ) : ℕ∞) ≤ n * f n ^ m

/-- `d ≤ limsup log (f n) / log n`. -/
def LowerRate (f : ℕ → ℕ∞) (d : ℕ) : Prop := ∀ m : ℕ, LowerAt f d m

theorem nat_upper {a b n d e m K A : ℕ} (hn : 0 < n) (hc : K ^ (2 * m) * A ^ ((d + e) * (2 * m) + 1) ≤ n)
    (h : n ^ e * a ≤ K * b) (hb : b ^ (2 * m) ≤ (A * n) ^ ((d + e) * (2 * m) + 1)) : a ^ m ≤ n ^ (d * m + 1) := by
  refine (Nat.pow_le_pow_iff_left (n := 2) two_ne_zero).1 ?_
  refine Nat.le_of_mul_le_mul_left ?_ (Nat.pow_pos (n := e * (2 * m)) hn)
  calc n ^ (e * (2 * m)) * (a ^ m) ^ 2 = (n ^ e * a) ^ (2 * m) := by ring
    _ ≤ (K * b) ^ (2 * m) := Nat.pow_le_pow_left h _
    _ = K ^ (2 * m) * b ^ (2 * m) := by ring
    _ ≤ K ^ (2 * m) * (A * n) ^ ((d + e) * (2 * m) + 1) := Nat.mul_le_mul_left _ hb
    _ = (K ^ (2 * m) * A ^ ((d + e) * (2 * m) + 1)) * n ^ ((d + e) * (2 * m) + 1) := by ring
    _ ≤ n * n ^ ((d + e) * (2 * m) + 1) := Nat.mul_le_mul_right _ hc
    _ = n ^ (e * (2 * m)) * (n ^ (d * m + 1)) ^ 2 := by ring

theorem nat_lower {a b n d e m K A : ℕ} (hn : 0 < n) (hc : K ^ (2 * m) * A ^ (d * (2 * m)) ≤ n) (hA : 0 < A)
    (h : b ≤ K * n ^ e * a) (hb : n ^ ((d + e) * (2 * m)) ≤ n * b ^ (2 * m)) : (A * n) ^ (d * m) ≤ A * n * a ^ m := by
  refine (Nat.pow_le_pow_iff_left (n := 2) two_ne_zero).1 ?_
  refine Nat.le_of_mul_le_mul_left ?_ (Nat.pow_pos (n := e * (2 * m)) hn)
  calc n ^ (e * (2 * m)) * ((A * n) ^ (d * m)) ^ 2 = A ^ (d * (2 * m)) * n ^ ((d + e) * (2 * m)) := by ring
    _ ≤ A ^ (d * (2 * m)) * (n * b ^ (2 * m)) := Nat.mul_le_mul_left _ hb
    _ ≤ A ^ (d * (2 * m)) * (n * (K * n ^ e * a) ^ (2 * m)) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left h _))
    _ = (K ^ (2 * m) * A ^ (d * (2 * m))) * (n * (n ^ (e * (2 * m)) * a ^ (2 * m))) := by ring
    _ ≤ n * (n * (n ^ (e * (2 * m)) * a ^ (2 * m))) := Nat.mul_le_mul_right _ hc
    _ ≤ (A * n) * ((A * n) * (n ^ (e * (2 * m)) * a ^ (2 * m))) :=
        Nat.mul_le_mul (Nat.le_mul_of_pos_left _ hA) (Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_left _ hA))
    _ = n ^ (e * (2 * m)) * (A * n * a ^ m) ^ 2 := by ring

/-- **Comparison for the upper bound.** -/
theorem UpperRate.of_le {f g : ℕ → ℕ∞} {d : ℕ} (e K A : ℕ) (hA : 0 < A) (hg : UpperRate g (d + e)) (N₀ : ℕ)
    (h : ∀ n, N₀ ≤ n → ((n ^ e : ℕ) : ℕ∞) * f n ≤ K * g (A * n)) : UpperRate f d := by
  intro m
  obtain rfl | hm := Nat.eq_zero_or_pos m
  · exact ⟨1, fun n hn => by rw [pow_zero]; exact_mod_cast Nat.one_le_pow _ _ hn⟩
  obtain ⟨N, hN⟩ := hg (2 * m)
  refine ⟨N₀ + N + 1 + K ^ (2 * m) * A ^ ((d + e) * (2 * m) + 1), fun n hn => ?_⟩
  have h1 := h n (by omega)
  have h2 := hN (A * n) (le_trans (show N ≤ n by omega) (Nat.le_mul_of_pos_left n hA))
  have hn0 : 0 < n := by omega
  generalize g (A * n) = b at h1 h2
  generalize f n = a at h1 ⊢
  cases b with
  | top => rw [ENat.top_pow (by omega), top_le_iff] at h2; exact absurd h2 (ENat.coe_ne_top _)
  | coe b =>
    cases a with
    | top =>
      rw [ENat.mul_top (by exact_mod_cast (Nat.pow_pos hn0).ne')] at h1
      exact absurd h1 (by rw [top_le_iff]; exact_mod_cast ENat.coe_ne_top (K * b))
    | coe a =>
      exact_mod_cast nat_upper hn0 (show K ^ (2 * m) * A ^ ((d + e) * (2 * m) + 1) ≤ n by omega) (by exact_mod_cast h1) (by exact_mod_cast h2)

/-- **Comparison for the lower bound.** -/
theorem LowerAt.of_le {f g : ℕ → ℕ∞} {d m : ℕ} (e K A : ℕ) (hA : 0 < A) (hg : LowerAt g (d + e) (2 * m)) (N₀ : ℕ)
    (h : ∀ n, N₀ ≤ n → g n ≤ K * ((n ^ e : ℕ) : ℕ∞) * f (A * n)) : LowerAt f d m := by
  intro N
  obtain ⟨n, hn, h2⟩ := hg (N₀ + N + 1 + K ^ (2 * m) * A ^ (d * (2 * m)))
  have h1 := h n (by omega)
  have hn0 : 0 < n := by omega
  refine ⟨A * n, le_trans (show N ≤ n by omega) (Nat.le_mul_of_pos_left n hA), ?_⟩
  generalize f (A * n) = a at h1 ⊢
  generalize g n = b at h1 h2
  cases a with
  | top =>
    obtain rfl | hm := Nat.eq_zero_or_pos m
    · rw [mul_zero, pow_zero, pow_zero, mul_one]
      exact_mod_cast Nat.mul_pos hA hn0
    · rw [ENat.top_pow hm.ne', ENat.mul_top (by exact_mod_cast (Nat.mul_pos hA hn0).ne')]; exact le_top
  | coe a =>
    cases b with
    | top => exact absurd h1 (by rw [top_le_iff]; exact_mod_cast ENat.coe_ne_top (K * n ^ e * a))
    | coe b => exact_mod_cast nat_lower hn0 (show K ^ (2 * m) * A ^ (d * (2 * m)) ≤ n by omega) hA (by exact_mod_cast h1) (by exact_mod_cast h2)

theorem LowerRate.of_le {f g : ℕ → ℕ∞} {d : ℕ} (e K A : ℕ) (hA : 0 < A) (hg : LowerRate g (d + e)) (N₀ : ℕ)
    (h : ∀ n, N₀ ≤ n → g n ≤ K * ((n ^ e : ℕ) : ℕ∞) * f (A * n)) : LowerRate f d := fun m =>
  LowerAt.of_le e K A hA (hg (2 * m)) N₀ h

/-- A function whose rate is at most `d` does not have a rate of at least `d' > d`. -/
theorem le_of_rates {f : ℕ → ℕ∞} {d d' : ℕ} (h : UpperRate f d) (h' : LowerRate f d') : d' ≤ d := by
  by_contra hd
  obtain ⟨N, hN⟩ := h 3
  obtain ⟨n, hn, h1⟩ := h' 3 (N + 2)
  have h2 : ((n ^ (d' * 3) : ℕ) : ℕ∞) ≤ ((n * n ^ (d * 3 + 1) : ℕ) : ℕ∞) := h1.trans (by
    push_cast; exact mul_le_mul_right (by exact_mod_cast hN n (by omega)) _)
  have h3 : n ^ (d' * 3) ≤ n * n ^ (d * 3 + 1) := by exact_mod_cast h2
  rw [← pow_succ'] at h3
  have := (Nat.pow_le_pow_iff_right (show 1 < n by omega)).1 h3
  omega

/-- A lower bound gives nonzero values. -/
theorem LowerRate.exists_ne_zero {f : ℕ → ℕ∞} {d : ℕ} (h : LowerRate f d) (N : ℕ) : ∃ n, N ≤ n ∧ f n ≠ 0 := by
  obtain ⟨n, hn, h1⟩ := h 1 (N + 1)
  refine ⟨n, by omega, fun h0 => ?_⟩
  rw [h0, zero_pow one_ne_zero, mul_zero] at h1
  have : n ^ (d * 1) ≤ 0 := by exact_mod_cast h1
  exact absurd this (Nat.not_le.2 (Nat.pow_pos (by omega)))

end MathlibExt.DGBimodule
