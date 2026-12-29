/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.Ideal.Span
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Order
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The variance of an amplitude with a polynomial action, to third order

Bean `qou-amvo`. **Proposal, not a definition of the paper.** Let `A` be an amplitude with `N` real
components and action `S(A) = ½ T |A|² + ¼ u |A|⁴ + ⅙ v |A|⁶`. Write `α = ⟨|A|²⟩ / N` for the variance of one
component and `μₖ = ⟨|A|²ᵏ⟩ / N`. Integration by parts of the field `A |A|²ᵏ⁻²` gives

`T μ₁ = 1 − u μ₂ − v μ₃`, `T μₖ₊₁ = (N + 2k) μₖ − u μₖ₊₂ − v μₖ₊₃` (`k ≥ 1`).

`IsMomentSystem` states these equations with `x = 1/T`, over any commutative ring. No integral is used.

* `second_order`: `1/α = T + (N+2) u α + (N+2)(N+4) v α²` up to third order in `x`.
* `third_order`: the next term is `−2 (N+2) u² α³`. The first two couplings fix it.
* `moment_isMomentSystem`: formal power series in `x` that satisfy the equations exist, for all `u`, `v`.
* `second_order_unique`: the two coefficients are determined by the series `α`.

No division, no measured value.
-/

set_option autoImplicit false

namespace QOU.Core.AmplitudeVariance

section Expansion

variable {R : Type*} [CommRing R]

/-- The equations of the moments `μ₁, μ₂, …` at `x = 1/T`, with `μₖ` of order `xᵏ`. -/
structure IsMomentSystem (N u v x : R) (μ : ℕ → R) : Prop where
  first : μ 1 = x * (1 - u * μ 2 - v * μ 3)
  next : ∀ k, 1 ≤ k → μ (k + 1) = x * ((N + 2 * k) * μ k - u * μ (k + 2) - v * μ (k + 3))
  order : ∀ k, x ^ k ∣ μ k

variable {N u v x : R} {μ : ℕ → R}

/-- Normal form of the first three moments: `μ₁ = x − x³ s` with `s` known up to `x³`. -/
theorem first_moment (h : IsMomentSystem N u v x μ) : ∃ s p r a₄ : R, μ 1 = x - x ^ 3 * s ∧
    x ^ 3 * s = x ^ 3 * (u * ((N + 2) + x ^ 2 * p) + v * x * ((N + 2) * (N + 4) + x ^ 2 * r)) ∧
    x ^ 3 * p = x ^ 3 * (-(N + 2) * s - u * ((N + 2) * (N + 4) + x ^ 2 * r) - x * v * a₄) := by
  obtain ⟨a₂, h₂⟩ := h.order 2
  obtain ⟨a₃, h₃⟩ := h.order 3
  obtain ⟨a₄, h₄⟩ := h.order 4
  obtain ⟨a₅, h₅⟩ := h.order 5
  have e₁ := h.first
  have e₂ := h.next 1 le_rfl
  have e₃ := h.next 2 (by norm_num)
  norm_num at e₂ e₃
  have m₁ : μ 1 = x - x ^ 3 * (u * a₂ + x * v * a₃) := by
    linear_combination e₁ - x * u * h₂ - x * v * h₃
  have m₂ : μ 2 = (N + 2) * x ^ 2
      + x ^ 4 * (-(N + 2) * (u * a₂ + x * v * a₃) - u * a₃ - x * v * a₄) := by
    linear_combination e₂ + x * (N + 2) * m₁ - x * u * h₃ - x * v * h₄
  have m₃ : μ 3 = (N + 2) * (N + 4) * x ^ 3
      + x ^ 5 * ((N + 4) * (-(N + 2) * (u * a₂ + x * v * a₃) - u * a₃ - x * v * a₄)
        - u * a₄ - x * v * a₅) := by
    linear_combination e₃ + x * (N + 4) * m₂ - x * u * h₄ - x * v * h₅
  refine ⟨u * a₂ + x * v * a₃, -(N + 2) * (u * a₂ + x * v * a₃) - u * a₃ - x * v * a₄,
    (N + 4) * (-(N + 2) * (u * a₂ + x * v * a₃) - u * a₃ - x * v * a₄) - u * a₄ - x * v * a₅,
    a₄, m₁, ?_, ?_⟩
  · linear_combination x * u * (m₂ - h₂) + x * v * (m₃ - h₃)
  · linear_combination -u * (m₃ - h₃)

/-- **Third order.** With `α = μ₁` and `x = 1/T`,
`α = x (1 − (N+2) u α² − (N+2)(N+4) v α³ + 2 (N+2) u² α⁴)` up to `x⁶`. -/
theorem third_order (h : IsMomentSystem N u v x μ) :
    x ^ 6 ∣ x * (1 - (N + 2) * u * μ 1 ^ 2 - (N + 2) * (N + 4) * v * μ 1 ^ 3
      + 2 * (N + 2) * u ^ 2 * μ 1 ^ 4) - μ 1 := by
  obtain ⟨s, p, r, a₄, h₁, hs, hp⟩ := first_moment h
  refine ⟨
      N^3*u*v + N^2*s^3*v*x^4 - 3*N^2*s^2*v*x^2 + 3*N^2*s*v + 8*N^2*u*v + N*p*u^2*x +
      N*r*u*v*x^2 + 2*N*s^4*u^2*x^7 - 8*N*s^3*u^2*x^5 + 6*N*s^3*v*x^4 + 12*N*s^2*u^2*x^3 -
      N*s^2*u*x - 18*N*s^2*v*x^2 - 8*N*s*u^2*x + 18*N*s*v + 20*N*u*v - a₄*u*v + 2*p*u^2*x -
      r*u^2*x + 2*r*u*v*x^2 + r*v + 4*s^4*u^2*x^7 - 16*s^3*u^2*x^5 + 8*s^3*v*x^4 +
      24*s^2*u^2*x^3 - 2*s^2*u*x - 24*s^2*v*x^2 - 16*s*u^2*x + 24*s*v + 16*u*v, ?_⟩
  rw [h₁]
  linear_combination (1 + x ^ 2 * u * (N + 2)) * hs + x ^ 2 * u * hp

/-- **Second order.** `1/α = T + (N+2) u α + (N+2)(N+4) v α²` up to third order. -/
theorem second_order (h : IsMomentSystem N u v x μ) :
    x ^ 5 ∣ x * (1 - (N + 2) * u * μ 1 ^ 2 - (N + 2) * (N + 4) * v * μ 1 ^ 3) - μ 1 := by
  obtain ⟨c, hc⟩ := third_order h
  obtain ⟨b, hb⟩ := h.order 1
  refine ⟨x * c - 2 * (N + 2) * u ^ 2 * b ^ 4, ?_⟩
  rw [pow_one] at hb
  have : μ 1 ^ 4 = x ^ 4 * b ^ 4 := by rw [hb]; ring
  linear_combination hc - 2 * (N + 2) * u ^ 2 * x * this

/-- **The two-loop equation as a second-order expansion.** If the quartic and sextic couplings are
`(N+2) u = H` and `(N+2)(N+4) v = c − k H`, then `1/α = T + H α (1 − k α) + c α²` up to third order. -/
theorem two_loop_shape {H k c : R} (h : IsMomentSystem N u v x μ) (hu : (N + 2) * u = H)
    (hv : (N + 2) * (N + 4) * v = c - k * H) :
    x ^ 5 ∣ x * (1 - H * μ 1 ^ 2 * (1 - k * μ 1) - c * μ 1 ^ 3) - μ 1 := by
  obtain ⟨d, hd⟩ := second_order h
  exact ⟨d, by linear_combination hd + x * μ 1 ^ 2 * hu + x * μ 1 ^ 3 * hv⟩

end Expansion

section Existence

open PowerSeries

variable {R : Type*} [CommRing R]

/-- Coefficient of `xⁿ` in `μₖ`, with `μ₀` replaced by `1`. -/
def momentCoeff (N u v : R) : ℕ → ℕ → R
  | 0, k => if k = 0 then 1 else 0
  | _ + 1, 0 => 0
  | n + 1, k + 1 => (if k = 0 then 1 else N + 2 * k) * momentCoeff N u v n k
      - u * momentCoeff N u v n (k + 2) - v * momentCoeff N u v n (k + 3)

theorem momentCoeff_eq_zero (N u v : R) : ∀ n k : ℕ, n < k → momentCoeff N u v n k = 0
  | 0, k, h => by simp [momentCoeff, (Nat.pos_iff_ne_zero.1 h)]
  | n + 1, 0, h => absurd h (Nat.not_lt_zero _)
  | n + 1, k + 1, h => by
    rw [momentCoeff, momentCoeff_eq_zero N u v n k (by omega),
      momentCoeff_eq_zero N u v n (k + 2) (by omega),
      momentCoeff_eq_zero N u v n (k + 3) (by omega)]
    ring

/-- The moments as formal power series in `x = 1/T`. -/
def moment (N u v : R) (k : ℕ) : R⟦X⟧ := PowerSeries.mk fun n => momentCoeff N u v n k

theorem moment_zero (N u v : R) : moment N u v 0 = 1 := by
  ext n
  rcases n with _ | n <;> simp [moment, momentCoeff, coeff_one]

theorem moment_succ (N u v : R) (k : ℕ) : moment N u v (k + 1) =
    X * (C (if k = 0 then 1 else N + 2 * k) * moment N u v k - C u * moment N u v (k + 2)
      - C v * moment N u v (k + 3)) := by
  ext n
  rcases n with _ | n
  · simp [moment, momentCoeff]
  · rw [coeff_succ_X_mul]
    simp only [moment, map_sub, coeff_C_mul, coeff_mk, momentCoeff]

/-- **Existence.** For all `N`, `u`, `v` the equations have a solution in formal power series. -/
theorem moment_isMomentSystem (N u v : R) :
    IsMomentSystem (C N) (C u) (C v) (X : R⟦X⟧) (moment N u v) where
  first := by
    have h := moment_succ N u v 0
    rw [moment_zero] at h
    simpa using h
  next k hk := by
    have h := moment_succ N u v k
    rw [if_neg (by omega)] at h
    simpa [map_ofNat] using h
  order k := by
    rw [X_pow_dvd_iff]
    intro n hn
    rw [moment, coeff_mk]
    exact momentCoeff_eq_zero N u v n k hn

/-- **Uniqueness of the second order.** The series `α` determines the two coefficients. -/
theorem second_order_unique (N u v a b : R)
    (h : (X : R⟦X⟧) ^ 5 ∣ X * (1 - C a * moment N u v 1 ^ 2 - C b * moment N u v 1 ^ 3)
      - moment N u v 1) :
    a = (N + 2) * u ∧ b = (N + 2) * (N + 4) * v := by
  have hm := moment_isMomentSystem N u v
  obtain ⟨d, hd⟩ := second_order hm
  obtain ⟨e, he⟩ := h
  obtain ⟨s, -, -, -, hs, -, -⟩ := first_moment hm
  set A : R := (N + 2) * u - a with hA
  set B : R := (N + 2) * (N + 4) * v - b with hB
  have key : (X : R⟦X⟧) ^ 3 * (C A * (1 - X ^ 2 * s) ^ 2 + X * (C B * (1 - X ^ 2 * s) ^ 3)) =
      X ^ 3 * (X ^ 2 * (e - d)) := by
    have hCA : (C A : R⟦X⟧) = (C N + 2) * C u - C a := by simp [hA, map_ofNat (C : R →+* R⟦X⟧) 2]
    have hCB : (C B : R⟦X⟧) = (C N + 2) * (C N + 4) * C v - C b := by
      simp [hB, map_ofNat (C : R →+* R⟦X⟧) 2, map_ofNat (C : R →+* R⟦X⟧) 4]
    rw [hCA, hCB]
    rw [hs] at hd he
    linear_combination he - hd
  have key' := X_pow_mul_cancel key
  have hdvd : (X : R⟦X⟧) ^ 2 ∣ C A + X * C B :=
    ⟨(e - d) + C A * s * (2 - X ^ 2 * s) + X * C B * s * (3 - 3 * X ^ 2 * s + X ^ 4 * s ^ 2), by
      linear_combination key'⟩
  rw [X_pow_dvd_iff] at hdvd
  have c₀ : A = 0 := by simpa using hdvd 0 (by norm_num)
  have c₁ : B = 0 := by simpa [coeff_succ_X_mul, coeff_C] using hdvd 1 (by norm_num)
  exact ⟨(sub_eq_zero.1 c₀).symm, (sub_eq_zero.1 c₁).symm⟩

end Existence

end QOU.Core.AmplitudeVariance
