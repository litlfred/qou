import HeckeTemperleyLieb.TLFrobeniusPerronDimension
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# Rigidity of the loop value at every level: the separability constant is `dim 𝒞`

The level-`k` Temperley–Lieb quotient exists exactly when the loop value `δ` is a root of the
boundary polynomial `U_{k+2}` (Chebyshev: `U₀ = 0`, `U₁ = 1`, `U_{n+2} = X U_{n+1} − U_n`, so
`U_n(δ) = [n]`, and `f_{k+1}` is negligible iff `[k+2] = 0`). This file proves, at every level:

* `boundary_derivative_eq_globalDim`: at `δ = ζ + ζ⁻¹`, `ζ` a primitive `2(k+2)`-th root of unity
  in a field, the derivative `U'_{k+2}(δ)` **equals the global dimension**
  `dim 𝒞 = Σ_{j=0}^{k} [j+1]²`.
* `loopValue_rigid`: if `2(k+2) ≠ 0` (for instance in characteristic zero), every power series
  `δ(ħ)` with `U_{k+2}(δ(ħ)) = 0` and `δ(0) = ζ + ζ⁻¹` is constant. The loop value at a fusion
  level admits no formal deformation.

So the nondegeneracy that makes the level-`k` point isolated is literally `dim 𝒞 ≠ 0`, which is
the hypothesis of Blanchard–Wassermann's rigidity proof that Etingof–Nikshych–Ostrik remove in
characteristic zero (ENO §2.7, remark after Theorem `ocnrig`, using Theorem `posi`). This is the
dimension-level shadow of Ocneanu rigidity at every level `k`; the F-symbol-level statement is
proved for `k = 1, 3` in `QOU.BringsSurface.FibonacciOcneanuRigidity`.

Ingredients, all algebraic: the polynomial identity `(X² − 4) U'_n = n V_n − X U_n`
(`derivative_identity`, `V` the Lucas companion, `V_n(ζ + ζ⁻¹) = ζⁿ + ζ⁻ⁿ`), `U_n(ζ + ζ⁻¹) =
[n]` (`eval_U`), and the global dimension identity `globalDimSq_eq` already on main.
Checks: `k = 1`: `U₃ = X² − 1`, `U₃'(1) = 2 = 1 + 1`; `k = 3`: `U₅' = 4X³ − 6X` at the golden
ratio is `2φ + 4 = 2(1 + φ²)`.
-/

namespace QOU.HeckeTemperleyLieb.TLLoopValueRigidity

open Polynomial Finset QOU.HeckeTemperleyLieb.TLRootOfUnity QOU.HeckeTemperleyLieb.TLFrobeniusPerron

section Poly

variable {K : Type*} [CommRing K]

/-- Chebyshev polynomials of the second kind in the `[n]` normalisation. -/
noncomputable def U : ℕ → K[X]
  | 0 => 0
  | 1 => 1
  | (n + 2) => X * U (n + 1) - U n

/-- The Lucas companion: `V₀ = 2`, `V₁ = X`, `V_{n+2} = X V_{n+1} − V_n`. -/
noncomputable def V : ℕ → K[X]
  | 0 => 2
  | 1 => X
  | (n + 2) => X * V (n + 1) - V n

theorem U_add_two (n : ℕ) : (U (n + 2) : K[X]) = X * U (n + 1) - U n := rfl
theorem V_add_two (n : ℕ) : (V (n + 2) : K[X]) = X * V (n + 1) - V n := rfl

/-- `(X² − 4) U_{n+1} = X V_{n+1} − 2 V_n`. -/
theorem aux_identity : ∀ n : ℕ, (X ^ 2 - 4) * (U (n + 1) : K[X]) = X * V (n + 1) - 2 * V n
  | 0 => by simp [U, V]; ring
  | 1 => by simp [U, V]; ring
  | (n + 2) => by
    have h1 := aux_identity n
    have h2 := aux_identity (n + 1)
    rw [U_add_two, V_add_two (n + 1)]
    linear_combination X * h2 - h1 + 2 * V_add_two (K := K) n

/-- **`(X² − 4) U'_n = n V_n − X U_n`.** -/
theorem derivative_identity : ∀ n : ℕ,
    (X ^ 2 - 4) * derivative (U n : K[X]) = (n : K[X]) * V n - X * U n
  | 0 => by simp [U, V]
  | 1 => by simp [U, V]
  | (n + 2) => by
    have h0 := derivative_identity n
    have h1 := derivative_identity (n + 1)
    have ha := aux_identity (K := K) n
    rw [U_add_two, V_add_two, derivative_sub, derivative_mul, derivative_X, one_mul]
    push_cast at h1 ⊢
    linear_combination X * h1 - h0 + ha

end Poly

section Domain

variable {K : Type*} [CommRing K]

/-- `U_n(ζ + ζ⁻¹) = [n]`. -/
theorem eval_U (ζ : Kˣ) : ∀ n : ℕ, (U n : K[X]).eval ((ζ : K) + ((ζ⁻¹ : Kˣ) : K)) = qIntBal ζ n
  | 0 => by simp [U]
  | 1 => by simp [U, qIntBal_one]
  | (n + 2) => by
    rw [U_add_two, eval_sub, eval_mul, eval_X, eval_U ζ (n + 1), eval_U ζ n, ← qIntBal_two]
    linear_combination -(qIntBal_fusion ζ n)

/-- `V_n(ζ + ζ⁻¹) = ζⁿ + ζ⁻ⁿ`. -/
theorem eval_V (ζ : Kˣ) : ∀ n : ℕ, (V n : K[X]).eval ((ζ : K) + ((ζ⁻¹ : Kˣ) : K)) =
    (ζ : K) ^ n + ((ζ⁻¹ : Kˣ) : K) ^ n
  | 0 => by simp [V]; norm_num
  | 1 => by simp [V]
  | (n + 2) => by
    have huv : (ζ : K) * ((ζ⁻¹ : Kˣ) : K) = 1 := Units.mul_inv ζ
    rw [V_add_two, eval_sub, eval_mul, eval_X, eval_V ζ (n + 1), eval_V ζ n]
    linear_combination ((ζ : K) ^ n + ((ζ⁻¹ : Kˣ) : K) ^ n) * huv

/-- **The derivative of the boundary polynomial at the loop value is the global dimension.** -/
theorem boundary_derivative_eq_globalDim {ζ : Kˣ} (k : ℕ)
    (hζ : MathlibExt.RegularRoot ζ (2 * (k + 2))) :
    (derivative (U (k + 2) : K[X])).eval ((ζ : K) + ((ζ⁻¹ : Kˣ) : K)) =
      ∑ j ∈ range (k + 1), qIntBal ζ (j + 1) ^ 2 := by
  set d : K := (ζ : K) + ((ζ⁻¹ : Kˣ) : K) with hd
  have huv : (ζ : K) * ((ζ⁻¹ : Kˣ) : K) = 1 := Units.mul_inv ζ
  have hid := congrArg (eval d) (derivative_identity (K := K) (k + 2))
  simp only [eval_mul, eval_sub, eval_pow, eval_X, eval_ofNat, eval_natCast] at hid
  rw [eval_U ζ (k + 2), qIntBal_boundary k hζ, eval_V ζ (k + 2)] at hid
  have hh := pow_half_eq_neg_one (by omega : 0 < k + 2) hζ
  have hp : (ζ : K) ^ (k + 2) = -1 := by rw [← Units.val_pow_eq_pow_val, hh]; simp
  have hpi : ((ζ⁻¹ : Kˣ) : K) ^ (k + 2) = -1 := by
    rw [← Units.val_pow_eq_pow_val, inv_pow, hh]; simp
  rw [hp, hpi] at hid
  have hg := globalDimSq_eq k hζ
  have hq : qDelta ζ ^ 2 = d ^ 2 - 4 := by
    unfold qDelta; rw [hd]; linear_combination (-4 : K) * huv
  rw [hq] at hg
  have hne : d ^ 2 - 4 ∈ nonZeroDivisors K := by rw [← hq]; exact pow_mem (qDelta_regular k hζ) 2
  apply cancel_regular hne
  rw [hg]
  push_cast at hid
  linear_combination hid

/-- **A simple root has no formal deformation.** If `P(A) = 0` for a power series `A` and `P'(A(0))`
is not a zero divisor, then `A` is the constant `A(0)`. -/
theorem simple_root_rigid {K : Type*} [CommRing K] (P : K[X]) (A : PowerSeries K)
    (hA : (P.map PowerSeries.C).eval A = 0)
    (hs : (derivative P).eval (PowerSeries.constantCoeff A) ∈ nonZeroDivisors K) :
    A = PowerSeries.C (PowerSeries.constantCoeff A) := by
  set a := PowerSeries.constantCoeff A with ha
  set D := A - PowerSeries.C a with hD
  have hD0 : PowerSeries.constantCoeff D = 0 := by simp [hD, ha]
  have hPa : P.eval a = 0 := by
    have := congrArg PowerSeries.constantCoeff hA
    rw [eval_map, hom_eval₂, map_zero] at this
    simpa [eval₂_eq_eval_map, ← ha] using this
  obtain ⟨c, hc⟩ := binomExpansion (P.map PowerSeries.C) (PowerSeries.C a) D
  rw [show PowerSeries.C a + D = A by rw [hD]; ring, hA, eval_map, eval₂_at_apply, hPa,
    map_zero, zero_add, derivative_map, eval_map, eval₂_at_apply] at hc
  have hfac : D * (PowerSeries.C ((derivative P).eval a) + c * D) = 0 := by
    linear_combination -hc
  have hne : PowerSeries.C ((derivative P).eval a) + c * D ∈ nonZeroDivisors (PowerSeries K) := by
    refine MvPowerSeries.mem_nonZeroDivisors_of_constantCoeff ?_
    show PowerSeries.constantCoeff _ ∈ _
    rwa [map_add, map_mul, hD0, mul_zero, add_zero, PowerSeries.constantCoeff_C]
  have : D = 0 := mem_nonZeroDivisors_iff_right.1 hne _ hfac
  exact sub_eq_zero.mp this

/-- **The loop value is rigid at every fusion level.** Every power
series `δ(ħ)` with `[k+2]_{δ(ħ)} = 0` (as `U_{k+2}(δ(ħ)) = 0`) whose value at `ħ = 0` is
`ζ + ζ⁻¹` is constant. The nondegeneracy used is that `dim 𝒞` is not a zero
divisor, which holds because `2(k+2)` is not one. -/
theorem loopValue_rigid {ζ : Kˣ} (k : ℕ) (hζ : MathlibExt.RegularRoot ζ (2 * (k + 2)))
    (δ : PowerSeries K)
    (hδ : ((U (k + 2) : K[X]).map PowerSeries.C).eval δ = 0)
    (h0 : PowerSeries.constantCoeff δ = (ζ : K) + ((ζ⁻¹ : Kˣ) : K)) :
    δ = PowerSeries.C ((ζ : K) + ((ζ⁻¹ : Kˣ) : K)) := by
  have hdim : (∑ j ∈ range (k + 1), qIntBal ζ (j + 1) ^ 2) ∈ nonZeroDivisors K := by
    have h := natCast_two_ell_regular k hζ
    rw [← (globalDim_mul_eq k hζ).2.2] at h
    exact (mul_mem_nonZeroDivisors.1 h).2
  have hs : (derivative (U (k + 2) : K[X])).eval (PowerSeries.constantCoeff δ) ∈
      nonZeroDivisors K := by
    rw [h0, boundary_derivative_eq_globalDim k hζ]; exact hdim
  rw [simple_root_rigid _ δ hδ hs, h0]

end Domain

end QOU.HeckeTemperleyLieb.TLLoopValueRigidity
