import HeckeTemperleyLieb.MonotoneWordTraceFactorizes
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# `QOU.MathlibExt.ForcedLinkNormalisation` — Division-Free `[CommRing R]` Markov Link-Normalisation Core

Stage-`T2` (`[CommRing R]`, zero `[Field]`, zero `field_simp`, zero `ℝ`/`ℂ`, zero `Matrix`)
algebraic core extracted from `QOU.Transcendental.HeckeTemperleyLieb.ForcedLinkNormalisation`
(`qou-dk7p` / `qou-tnz0`).

Proves over any commutative ring `R`:
1. Two-move Markov forcing `μ ν z = 1` and `μ ν⁻¹ z' = 1` (with `ν ν⁻¹ = 1`) forces
   `ν * z = ν⁻¹ * z'` and `ν ^ 2 * z = z'`;
2. Every branch mixture `cp σ + cm σ⁻¹` carries normalised crossing weight `(cp + cm) * (ν * z)`;
3. At convention `D` (`(q² + 1) z = q³`, `h = q - q⁻¹`, `q * q⁻¹ = 1`), the cleared negative
   Markov parameter `(q³ + q) z' = 1`, writhe factor `ν = q⁻²`, strand factor `μ = q + q⁻¹`, and
   common crossing weight `(q² + 1)(ν z) = q` hold identically;
4. On any `MarkovTrace R A`, branch-mixture letters satisfy
   `T.tr (x * (cp • T.g m + cm • T.ginv m)) = (cp * T.z + cm * T.zinv) * T.tr x`.
-/

namespace QOU.MathlibExt.ForcedLinkNormalisation

open QOU.MathlibExt.OcneanuTrace

section CommRingForcing

variable {R : Type*} [CommRing R]

/-- **Sign-independence of normalised crossing weights over any `CommRing R`:**
`μ * ν * z = 1` and `μ * ν_inv * z' = 1` directly force `ν * z = ν_inv * z'` when `ν * ν_inv = 1`. -/
theorem normalised_weights_equal_from_moves (μ ν ν_inv z z' : R)
    (hν : ν * ν_inv = 1) (h₁ : μ * ν * z = 1) (h₂ : μ * ν_inv * z' = 1) :
    ν * z = ν_inv * z' := by
  linear_combination -(ν * z) * h₂ + (ν_inv * z') * h₁

/-- **The two Markov moves force `ν ^ 2 * z = z'` over any `CommRing R`.** -/
theorem nu_sq_forced_ring (μ ν ν_inv z z' : R)
    (hν : ν * ν_inv = 1) (h₁ : μ * ν * z = 1) (h₂ : μ * ν_inv * z' = 1) :
    ν ^ 2 * z = z' := by
  have hw := normalised_weights_equal_from_moves μ ν ν_inv z z' hν h₁ h₂
  linear_combination ν * hw + z' * hν

/-- **Reverse implication:** `ν ^ 2 * z = z'` and `ν * ν_inv = 1` imply `ν * z = ν_inv * z'`. -/
theorem normalised_weights_equal_ring (ν ν_inv z z' : R)
    (hν : ν * ν_inv = 1) (hνsq : ν ^ 2 * z = z') :
    ν * z = ν_inv * z' := by
  linear_combination ν_inv * hνsq - (ν * z) * hν

/-- **Any branch mixture `cp σ + cm σ⁻¹` has normalised weight `(cp + cm) * (ν * z)`.** -/
theorem normalised_mixture_ring (ν ν_inv z z' cp cm : R)
    (hν : ν * ν_inv = 1) (hνsq : ν ^ 2 * z = z') :
    cp * (ν * z) + cm * (ν_inv * z') = (cp + cm) * (ν * z) := by
  rw [← normalised_weights_equal_ring ν ν_inv z z' hν hνsq]
  ring

/-- Branch weights of `c σ + d · 1 = (c + d/h) σ - (d/h) σ⁻¹` sum to `c`. -/
theorem branch_weights_sum_ring (c d_over_h : R) :
    (c + d_over_h) + (-d_over_h) = c := by
  ring

end CommRingForcing

section CommRingConventionD

variable {R : Type*} [CommRing R]

/-- Cleared convention-`D` negative Markov parameter identity:
`q * (q ^ 3 - (q - q_inv) * (q ^ 2 + 1)) = 1` whenever `q * q_inv = 1`. -/
theorem convD_zinv_cleared (q q_inv : R) (hq : q * q_inv = 1) :
    q * (q ^ 3 - (q - q_inv) * (q ^ 2 + 1)) = 1 := by
  linear_combination (q ^ 2 + 1) * hq

/-- Cleared convention-`D` writhe relation `(q_inv ^ 2) ^ 2 * (q ^ 3 * (q ^ 3 + q)) = q ^ 2 + 1`. -/
theorem convD_nu_cleared (q q_inv : R) (hq : q * q_inv = 1) :
    (q_inv ^ 2) ^ 2 * (q ^ 3 * (q ^ 3 + q)) = q ^ 2 + 1 := by
  have h4 : q ^ 4 * q_inv ^ 4 = 1 := by
    calc q ^ 4 * q_inv ^ 4 = (q * q_inv) ^ 4 := by ring
      _ = 1 := by rw [hq]; ring
  linear_combination (q ^ 2 + 1) * h4

/-- Cleared convention-`D` strand normalisation `(q + q_inv) * (q_inv ^ 2) * q ^ 3 = q ^ 2 + 1`. -/
theorem convD_mu_cleared (q q_inv : R) (hq : q * q_inv = 1) :
    (q + q_inv) * (q_inv ^ 2) * q ^ 3 = q ^ 2 + 1 := by
  have h3 : q ^ 3 * q_inv ^ 3 = 1 := by
    calc q ^ 3 * q_inv ^ 3 = (q * q_inv) ^ 3 := by ring
      _ = 1 := by rw [hq]; ring
  linear_combination (q ^ 3 * q_inv + q ^ 2) * hq + h3

/-- Cleared convention-`D` common normalised crossing weight:
`(q_inv ^ 2) * q ^ 3 = q` and `q ^ 2 * (q ^ 2 + 1) = q * (q ^ 3 + q)`. -/
theorem convD_weight_cleared (q q_inv : R) (hq : q * q_inv = 1) :
    (q_inv ^ 2) * q ^ 3 = q ∧ q ^ 2 * (q ^ 2 + 1) = q * (q ^ 3 + q) := by
  refine ⟨?_, by ring⟩
  have h2 : q ^ 2 * q_inv ^ 2 = 1 := by
    calc q ^ 2 * q_inv ^ 2 = (q * q_inv) ^ 2 := by ring
      _ = 1 := by rw [hq]; ring
  linear_combination q * h2

end CommRingConventionD

section OnTheTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- On any `MarkovTrace R A`, a branch-mixture letter `cp • g m + cm • ginv m` stabilises `H m`
with constant `cp * z + cm * zinv`. -/
theorem tr_mul_branchMixture (T : MarkovTrace R A) (m : ℕ) (cp cm : R) (x : A) (hx : x ∈ T.H m) :
    T.tr (x * (cp • T.g m + cm • T.ginv m)) = (cp * T.z + cm * T.zinv) * T.tr x := by
  rw [mul_add, mul_smul_comm, mul_smul_comm, map_add, map_smul, map_smul,
    T.markov m x hx, T.markov_inv m x hx, smul_eq_mul, smul_eq_mul]
  ring

end OnTheTrace

end QOU.MathlibExt.ForcedLinkNormalisation
