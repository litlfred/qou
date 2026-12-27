import MathlibExt.PartialTheta
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod

/-!
# Coloured Jones polynomials of torus knots: the exponents

The exponents `exp₁`, `exp₂` of the formula of Rosso-Jones and Morton for the torus knot `T(s,t)`,
and a sum over `N` periods of an even periodic function with a symmetric weight. The two families of
exponents are the values of one quadratic polynomial `expo` on two residue classes, which gives
`Good.sum_exp_eq_zero`: the numerator of the formula vanishes at a root of unity.
-/

set_option autoImplicit false

open Finset MathlibExt.PartialTheta

namespace MathlibExt.TorusJones

variable {R : Type*} [CommRing R]

/-- A sum over `N` periods of `f = ggen M k₁ k₂ c`, for a weight with the symmetry `n ↦ M N - n`. -/
theorem sum_ggen_periods {M k₁ k₂ : ℕ} {c : R} (h0 : 0 < k₁) (h1 : k₁ < k₂) (h2 : 2 * k₂ < M)
    (N : ℕ) (H : ℤ → R) (hH : ∀ n, H (M * N - n) = H n) :
    ∑ k ∈ range (M * N), ggen M k₁ k₂ c k * H k =
      2 * c * ∑ j ∈ range N, (H (M * j + k₁) - H (M * j + k₂)) := by
  have e1 : ∀ L : ℕ, ∑ k ∈ range (M * L), ggen M k₁ k₂ c k * H k =
      ∑ j ∈ range L, c * (H (M * j + k₁) + H (M * j + (M - k₁)) - H (M * j + k₂) -
        H (M * j + (M - k₂))) := fun L => by
    induction L with
    | zero => simp
    | succ L ih =>
      rw [mul_add, mul_one, sum_range_add, ih, sum_range_succ]
      congr 1
      have h3 := sum_ggen (c := c) h0 h1 h2 fun m => H (M * L + m)
      rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)] at h3
      rw [← h3]
      refine sum_congr rfl fun i _ => ?_
      push_cast
      rw [add_comm (M * L : ℤ) i]
      congr 1
      exact (evenPeriodic_ggen h0 h1 h2).per_mul _ _
  have e2 : ∀ k : ℤ, ∑ j ∈ range N, H (M * j + (M - k)) = ∑ j ∈ range N, H (M * j + k) := by
    intro k
    rw [← sum_range_reflect]
    refine sum_congr rfl fun j hj => ?_
    rw [← hH]
    congr 1
    have : ((N - 1 - j : ℕ) : ℤ) = N - 1 - j := by have := mem_range.1 hj; omega
    rw [this]; ring
  rw [e1, ← mul_sum, sum_sub_distrib, sum_sub_distrib, sum_add_distrib, e2, e2, sum_sub_distrib]
  ring

variable (s t : ℕ)

/-- The smaller residue `st - s - t`. -/
def res₁ : ℕ := (s - 1) * t - s

/-- The larger residue `st + s - t`. -/
def res₂ : ℕ := (s - 1) * t + s

/-- The genus `(s-1)(t-1)/2` of the torus knot `T(s,t)`. -/
def genus : ℕ := (s - 1) * (t - 1) / 2

/-- The first exponent of Morton's formula. -/
def exp₁ (N j : ℤ) : ℤ := s * t * (j ^ 2 - N * j) + (s * t - s - t) * j - (genus s t - 1) * N +
  genus s t

/-- The second exponent of Morton's formula. -/
def exp₂ (N j : ℤ) : ℤ := s * t * (j ^ 2 - N * j) + (s * t + s - t) * j -
  (genus s t - 1 + s) * N + genus s t + s - 1

/-- The exponent as a function of an integer `n` in one of the residue classes. -/
def expo (N n : ℤ) : ℤ :=
  (n ^ 2 - 2 * s * t * N * (n - 1) + 4 * s * t * genus s t - (s * t - s - t) ^ 2) / (4 * s * t)

variable {s t}

structure Good (s t : ℕ) : Prop where
  one_lt : 1 < s
  lt : s < t
  cop : s.Coprime t

namespace Good
variable (h : Good s t)
include h

theorem res₁_cast : (res₁ s t : ℤ) = s * t - s - t := by
  have h1 := h.one_lt; have h2 := h.lt
  have h3 : s ≤ (s - 1) * t := by
    calc s ≤ 1 * t := by omega
      _ ≤ (s - 1) * t := Nat.mul_le_mul_right _ (by omega)
  rw [res₁, Nat.cast_sub h3, Nat.cast_mul, Nat.cast_sub h1.le]; push_cast; ring

theorem res₂_cast : (res₂ s t : ℤ) = s * t + s - t := by
  rw [res₂, Nat.cast_add, Nat.cast_mul, Nat.cast_sub h.one_lt.le]; push_cast; ring

theorem res₁_pos : 0 < res₁ s t := by
  have h1 := h.one_lt; have h2 := h.lt
  have : (0 : ℤ) < res₁ s t := by rw [h.res₁_cast]; nlinarith
  exact_mod_cast this

theorem res_lt : res₁ s t < res₂ s t := by
  have h1 := h.one_lt
  have : (res₁ s t : ℤ) < res₂ s t := by rw [h.res₁_cast, h.res₂_cast]; omega
  exact_mod_cast this

theorem res₂_lt : 2 * res₂ s t < 2 * s * t := by
  have h1 := h.lt
  have : (2 * res₂ s t : ℤ) < 2 * s * t := by rw [h.res₂_cast]; nlinarith
  exact_mod_cast this

theorem genus_cast : (2 * genus s t : ℤ) = (s - 1) * (t - 1) := by
  have h1 := h.one_lt; have h2 := h.lt
  have h3 : 2 ∣ (s - 1) * (t - 1) := by
    rcases Nat.even_or_odd s with hs | hs
    · rcases Nat.even_or_odd t with ht | ht
      · have := Nat.dvd_gcd hs.two_dvd ht.two_dvd
        rw [h.cop] at this; omega
      · obtain ⟨k, hk⟩ := ht
        exact Dvd.dvd.mul_left ⟨k, by omega⟩ _
    · obtain ⟨k, hk⟩ := hs
      exact Dvd.dvd.mul_right ⟨k, by omega⟩ _
  have h4 := Nat.mul_div_cancel' h3
  have : ((2 * genus s t : ℕ) : ℤ) = ((s - 1) * (t - 1) : ℕ) := by rw [genus, h4]
  rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_sub h1.le, Nat.cast_sub (by omega)] at this
  exact_mod_cast this

theorem st_pos : (0 : ℤ) < 4 * s * t := by
  have h1 := h.one_lt; have h2 := h.lt
  have : 0 < 4 * s * t := by
    have : 0 < s := by omega
    have : 0 < t := by omega
    positivity
  exact_mod_cast this

/-- The exponents in terms of `n = 2st j + st - s - t`. -/
theorem four_exp₁ (N j : ℤ) : 4 * s * t * exp₁ s t N j =
    (2 * s * t * j + (s * t - s - t)) ^ 2 - 2 * s * t * N * (2 * s * t * j + (s * t - s - t) - 1) +
      4 * s * t * genus s t - (s * t - s - t) ^ 2 := by
  have := h.genus_cast
  rw [exp₁]; linear_combination (-2 * s * t * N : ℤ) * this

theorem four_exp₂ (N j : ℤ) : 4 * s * t * exp₂ s t N j =
    (2 * s * t * j + (s * t + s - t)) ^ 2 - 2 * s * t * N * (2 * s * t * j + (s * t + s - t) - 1) +
      4 * s * t * genus s t - (s * t - s - t) ^ 2 := by
  have := h.genus_cast
  rw [exp₂]; linear_combination (-2 * s * t * N : ℤ) * this

theorem expo₁ (N j : ℤ) : expo s t N (2 * s * t * j + (s * t - s - t)) = exp₁ s t N j := by
  rw [expo, ← h.four_exp₁, Int.mul_ediv_cancel_left _ h.st_pos.ne']

theorem expo₂ (N j : ℤ) : expo s t N (2 * s * t * j + (s * t + s - t)) = exp₂ s t N j := by
  rw [expo, ← h.four_exp₂, Int.mul_ediv_cancel_left _ h.st_pos.ne']

omit h in
theorem expo_symm (N n : ℤ) : expo s t N (2 * s * t * N - n) = expo s t N n := by
  rw [expo, expo]; congr 1; ring

theorem expo_add (N n j : ℤ) :
    expo s t N (n + 2 * s * t * N * j) = expo s t N n + N * (n * j + s * t * N * (j ^ 2 - j)) := by
  rw [expo, expo, ← Int.add_mul_ediv_left _ _ h.st_pos.ne']; congr 1; ring

theorem chi_eq (R : Type*) [CommRing R] (k : ℤ) :
    chi R s t (s - 1) 1 k = ggen (2 * s * t) (res₁ s t) (res₂ s t) (1 : R) k := by
  have e1 : (((s - 1 : ℕ) : ℤ) * t - (1 : ℕ) * s) = res₁ s t := by
    rw [h.res₁_cast, Nat.cast_sub h.one_lt.le]; push_cast; ring
  have e2 : (((s - 1 : ℕ) : ℤ) * t + (1 : ℕ) * s) = res₂ s t := by
    rw [h.res₂_cast, Nat.cast_sub h.one_lt.le]; push_cast; ring
  have e3 : ∀ x : ℤ, k ≡ ((2 * s * t : ℕ) : ℤ) - x [ZMOD (2 * s * t : ℕ)] ↔
      k ≡ -x [ZMOD (2 * s * t : ℕ)] := fun x => by
    rw [← modEq_neg, neg_modEq]
  simp only [chi, ggen, e1, e2, e3]

/-- **The numerator of Morton's formula vanishes at the roots of unity of order dividing `N`.** -/
theorem sum_exp_eq_zero (h2 : ∀ x : R, x = -x → x = 0) {N : ℕ} (hN : 0 < N) {x : Rˣ}
    (hx : x ^ N = 1) :
    ∑ j ∈ range N, (((x ^ exp₁ s t N j : Rˣ) : R) - (x ^ exp₂ s t N j : Rˣ)) = 0 := by
  have hs := h.one_lt
  have ht := h.lt
  have hs0 : 0 < s := by omega
  have ht0 : 0 < t := by omega
  have hz : ∀ a b : ℤ, x ^ (a + N * b) = x ^ a := fun a b => by
    rw [zpow_add, zpow_mul, zpow_natCast, hx, one_zpow, mul_one]
  obtain ⟨e, h3, h4, h5⟩ := exists_flip h.cop N hN.ne'
  set F : ℤ → R := fun k => chi R s t (s - 1) 1 k * (x ^ expo s t N k : Rˣ) with hF
  have hsum : ∑ k ∈ range (2 * s * t * N), F k = 0 := by
    refine sum_eq_zero_of_flip h2 (by positivity) (e := e) (fun k j => ?_) ?_ fun k => ?_
    · simp only [hF]
      rw [show ((2 * s * t * N : ℕ) : ℤ) * j = (2 * s * t : ℕ) * (N * j) by push_cast; ring,
        chi_add_mul, show k + ((2 * s * t : ℕ) : ℤ) * (N * j) = k + 2 * s * t * N * j by
          push_cast; ring, h.expo_add, hz]
    · refine (Dvd.intro (2 : ℤ) ?_).trans h5
      push_cast; ring
    · simp only [hF]
      rw [chi_flip (by omega) (by omega) one_pos (by omega) h3 h4
        ((Dvd.intro (2 * N : ℤ) (by push_cast; ring)).trans h5), neg_mul]
      congr 3
      obtain ⟨y, hy⟩ := h4
      obtain ⟨z, hz'⟩ := h5
      rw [show expo s t N (e * k) = expo s t N k + N * (z * k ^ 2 - y * t * k) from ?_, hz]
      rw [expo, expo, ← Int.add_mul_ediv_left _ _ h.st_pos.ne']
      congr 1
      linear_combination (k ^ 2) * hz' - (2 * s * t * N * k) * hy
  have h6 := sum_ggen_periods (c := (1 : R)) h.res₁_pos h.res_lt h.res₂_lt N
    (fun k => ((x ^ expo s t N k : Rˣ) : R)) fun n => by
      beta_reduce
      rw [show (((2 * s * t : ℕ) : ℤ) * N - n) = 2 * s * t * N - n by push_cast; ring, expo_symm]
  simp only [hF, h.chi_eq] at hsum
  rw [hsum] at h6
  simp only [h.res₁_cast, h.res₂_cast, Nat.cast_mul, Nat.cast_ofNat, h.expo₁, h.expo₂] at h6
  refine h2 _ (eq_neg_of_add_eq_zero_left ?_)
  linear_combination -h6

end Good
end MathlibExt.TorusJones
