import QOU.Transcendental.MathlibExt.GrossKoblitz.NormPowLeFactorial

/-!
# Gross–Koblitz formula: `norm_dworkSeries_le`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_dworkSeries_le
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E]

/-- The coefficients of Dwork's series `exp(π X - π X^p)`. -/
noncomputable def dworkSeries (p : ℕ) [Fact p.Prime] {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E]
    (ϖ : E) (n : ℕ) : E :=
  ϖ ^ n * algebraMap ℚ_[p] E ((dworkCoeff p n : ℚ) : ℚ_[p])

theorem norm_dworkSeries_le (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) (n : ℕ) :
    ‖dworkSeries p ϖ n‖ ≤ ‖ϖ‖ ^ (n % p) * coeffBound (p := p) hp2 n := by
  set k := n / p with hk
  set a := n % p with ha
  have hn : a + p * k = n := Nat.mod_add_div n p
  have h1 := gammaDiff_eq hp2 (Nat.mod_lt n hp.out.pos) k
  rw [← ha, hn] at h1
  have hf : (k.factorial : ℚ_[p]) ≠ 0 := Nat.cast_ne_zero.mpr k.factorial_ne_zero
  have h2 : ϖ ^ p = ϖ * (-(p : E)) := by
    rw [← hϖ, ← pow_succ', Nat.sub_add_cancel hp.out.one_lt.le]
  have h3 : dworkSeries p ϖ n * algebraMap ℚ_[p] E k.factorial
      = ϖ ^ a * ϖ ^ k * algebraMap ℚ_[p] E (gammaDiff hp2 a k) := by
    rw [h1, dworkSeries]
    conv_lhs => rw [← hn, pow_add, pow_mul, h2, mul_pow, hn]
    simp only [map_mul, map_pow, map_neg, map_natCast]; ring
  have h4 := congrArg norm h3
  rw [norm_mul, norm_mul, norm_mul, norm_algebraMap', norm_algebraMap', norm_pow, norm_pow,
    padic_norm_e_of_padicInt] at h4
  refine le_of_mul_le_mul_right ?_ (norm_pos_iff.mpr hf)
  rw [h4, coeffBound, mul_assoc, mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  rw [mul_comm]
  exact mul_le_mul_of_nonneg_left (norm_pow_le_factorial hϖ k) (norm_nonneg _)

end MoritaGamma
