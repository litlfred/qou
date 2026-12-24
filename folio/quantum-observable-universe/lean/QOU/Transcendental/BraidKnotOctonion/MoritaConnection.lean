/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import QOU.Transcendental.MathlibExt.QBorel.LaplaceTerm
import QOU.Transcendental.MathlibExt.QBorel.ShearSum

/-!
# Morita's connection formula for the divergent series `₂φ₀(0, 0; -; q, -x/q)`

Source: T. Morita, *The Stokes phenomenon for the Ramanujan's q-difference equation and its higher order
extension*, Theorem 7.1. Here `0 < |q| < 1` and `θ_q(x) = ∑_{n ∈ ℤ} q^{n(n-1)/2} x^n`.

The series `∑ a_n x^n` with `a_n = (-1/q)^n / ((q; q)_n (-1)^n q^{n(n-1)/2})` diverges. Its q-Borel transform
`∑ a_n q^{n(n-1)/2} ξ^n` converges to `φ(ξ) = 1/(ξ/q; q)_∞` for `|ξ| < |q|`, and the product continues `φ` to
a meromorphic function. The resummed series `₂f₀` is the q-Laplace transform
`∑_{n ∈ ℤ} φ(λ q^n) / θ_q(λ q^n / x)`. It depends on the spiral `λ q^ℤ`, which must avoid the poles of
`φ`. If `x` is on the spiral `-λ q^ℤ`, which the source leaves out, the denominators vanish, and with
`1/0 = 0` both sides of the formula are zero.

Archimedean step: T2 morita_theorem_7_1 (the absolutely convergent double sum).
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.MoritaConnection

open MathlibExt.QBorel MathlibExt.QEulerSeries QOU.Core.QGammaTower QOU.Core.QRothe
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable)

/-- The coefficient of `x^n` in `₂φ₀(0, 0; -; q, -x/q)`. -/
noncomputable def coeff (q : ℂ) (n : ℕ) : ℂ :=
  ((-1) ^ n * q ^ tri n)⁻¹ * (-1 / q) ^ n / qPoch q n

/-- **Morita 2014, Theorem 7.1.** Let `0 < |q| < 1`, `x ≠ 0` and `λ ≠ 0` with `λ ∉ q^ℤ`.

1. The q-Borel transform of `₂φ₀(0, 0; -; q, -x/q)` is `1/(ξ/q; q)_∞` for `|ξ| < |q|`.
2. The q-Laplace transform of this function converges, and its product with `θ_q(x)` is
   `(q; q)_∞ θ_q(x) θ_{q²}(-λ²/(qx)) / (θ_q(-λ/q) θ_q(λ/x)) ₁φ₁(0; q; q², q²/x)
     + (q; q)_∞/(1 - q) θ_q(x) θ_{q²}(-λ²/x) / (θ_q(-λ/q) θ_q(λ/x)) (λ/x) ₁φ₁(0; q³; q², q³/x)`.

Cited result: arxiv-1404.2541v1#theorem:7.1 -/
theorem morita_theorem_7_1 {q l x : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (hl : l ≠ 0) (hx : x ≠ 0)
    (h : ∀ n : ℤ, l ≠ q ^ n) :
    (∀ ξ : ℂ, ‖ξ‖ < ‖q‖ → HasSum (fun n => coeff q n * q ^ tri n * ξ ^ n) (pochInf q (ξ / q))⁻¹) ∧
    (Summable fun n : ℤ => (pochInf q (l * q ^ n / q))⁻¹ / theta q (l * q ^ n / x)) ∧
    theta q x * ∑' n : ℤ, (pochInf q (l * q ^ n / q))⁻¹ / theta q (l * q ^ n / x)
      = pochInf q q * (theta q x * theta (q ^ 2) (-l ^ 2 / (q * x))
            / (theta q (-l / q) * theta q (l / x)))
          * ∑' m, phiTerm (q ^ 2) q (q ^ 2 / x) m
        + pochInf q q / (1 - q) * (theta q x * theta (q ^ 2) (-l ^ 2 / x)
            / (theta q (-l / q) * theta q (l / x))) * (l / x)
          * ∑' m, phiTerm (q ^ 2) (q ^ 3) (q ^ 3 / x) m := by
  have hq2 : ‖q ^ 2‖ < 1 := by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg q) hq two_ne_zero
  have hq3 : ‖q ^ 3‖ < 1 := by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg q) hq three_ne_zero
  have hq20 := pow_ne_zero 2 hq0
  constructor
  · intro ξ hξ
    have h1 : ‖ξ / q‖ < 1 := by rwa [norm_div, div_lt_one (norm_pos_iff.mpr hq0)]
    rw [inv_pochInf hq h1]
    refine (summable_recTerm hq h1).of_norm.hasSum.congr_fun fun n => ?_
    have h2 := pow_ne_zero (tri n) hq0
    have h3 : ((-1 : ℂ) ^ n) ≠ 0 := pow_ne_zero n (neg_ne_zero.mpr one_ne_zero)
    rw [recTerm, Ring.inverse_eq_inv', coeff, div_pow, div_pow]
    field_simp
  have hs : ∀ c b z : ℂ, c ≠ 0 → ‖b‖ < 1 → ∀ k : ℂ, _ := fun c b z hc hb k =>
    hasSum_shear (jacobiThetaTerm_summable hc hq20 hq2).norm
      (b := fun m => k * phiTerm (q ^ 2) b z m)
      (by simpa only [norm_mul] using (summable_phiTerm hq2 hb z).mul_left ‖k‖)
  have hc3 : l ^ 2 * (q ^ 3)⁻¹ * x⁻¹ ≠ 0 := mul_ne_zero (mul_ne_zero (pow_ne_zero 2 hl)
    (inv_ne_zero (pow_ne_zero 3 hq0))) (inv_ne_zero hx)
  have hc4 : l ^ 2 * (q ^ 4)⁻¹ * x⁻¹ ≠ 0 := mul_ne_zero (mul_ne_zero (pow_ne_zero 2 hl)
    (inv_ne_zero (pow_ne_zero 4 hq0))) (inv_ne_zero hx)
  obtain ⟨s0, t0⟩ := hs _ q (q ^ 2 / x) hc3 hq 1
  obtain ⟨s1, t1⟩ := hs _ (q ^ 3) (q ^ 3 / x) hc4 hq3 (-1 * q ^ 2 * l⁻¹ * (1 - q)⁻¹)
  simp only [one_mul] at s0 t0
  have key := ((t0.add t1).mul_left (pochInf q q / (theta q (-l / q) * theta q (l / x)))).congr_fun
    fun n => laplaceTerm_eq hq0 hq hl hx h n (s0 n) (s1 n)
  refine ⟨key.summable, ?_⟩
  have e0 : ∑' j, jacobiThetaTerm (l ^ 2 * (q ^ 3)⁻¹ * x⁻¹) (q ^ 2) j
      = theta (q ^ 2) (-l ^ 2 / (q * x)) := by
    change _ = ∑' j, jacobiThetaTerm (-(-l ^ 2 / (q * x)) / q ^ 2) (q ^ 2) j
    congr 2
    field_simp
  have e1 : ∑' j, jacobiThetaTerm (l ^ 2 * (q ^ 4)⁻¹ * x⁻¹) (q ^ 2) j
      = -l ^ 2 / (q ^ 2 * x) * theta (q ^ 2) (-l ^ 2 / x) := by
    have hy : -l ^ 2 / (q ^ 2 * x) ≠ 0 :=
      div_ne_zero (neg_ne_zero.mpr (pow_ne_zero 2 hl)) (mul_ne_zero hq20 hx)
    have h1 := theta_zpow_mul hq20 hq2 hy 1
    rw [zpow_one, sub_self, show QOU.Core.QPochhammerThetaTerm.tri 0 = 0 from rfl, zpow_zero, one_mul,
      zpow_one, eq_div_iff hy, show q ^ 2 * (-l ^ 2 / (q ^ 2 * x)) = -l ^ 2 / x by field_simp] at h1
    rw [mul_comm (-l ^ 2 / (q ^ 2 * x)), h1]
    change _ = ∑' j, jacobiThetaTerm (-(-l ^ 2 / (q ^ 2 * x)) / q ^ 2) (q ^ 2) j
    congr 2
    field_simp
  rw [key.tsum_eq, e0, e1, tsum_mul_left]
  have h1q : 1 - q ≠ 0 := by simpa using one_sub_pow_ne_zero hq 0
  simp only [div_eq_mul_inv, mul_inv]
  field_simp

end QOU.BraidKnotOctonion.MoritaConnection
