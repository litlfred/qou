import MathlibExt.CrossingMomentAlgebra
import Mathlib.Probability.Distributions.Gaussian.Real

/-!
# Gaussian integrals of the rescaled `q`-Hermite polynomials

With `q = e^(4v)`, the integral of `P k (2 sinh ξ) e^(m ξ)` over the Gaussian of
mean `v` and variance `v` is the moment-generating function at `m + k` times
`∏_{i<k} (1 - z q^i)`, where `z = e^(-2(m+k)v)`.

Archimedean step: T2 integral_sinhHermite
-/

namespace BraidKnotOctonion.QGaussian

open MathlibExt.CrossingMoments MeasureTheory ProbabilityTheory Real Finset

/-- The integrals against exponentials, with `q = e^(4v)`. -/
theorem integral_sinhHermite (v : NNReal) : ∀ (k : ℕ) (m : ℝ),
    Integrable (fun ξ => scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) k * exp (m * ξ))
      (gaussianReal v v) ∧
    ∫ ξ, scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) k * exp (m * ξ)
        ∂(gaussianReal v v) =
      exp ((m + k) * v + (m + k) ^ 2 * v / 2) *
        ∏ i ∈ range k, (1 - exp (-(2 * (m + k) * v)) * exp (4 * v) ^ i)
  | 0, m => by
    refine ⟨by simpa [scaledHermite] using integrable_exp_mul_gaussianReal m, ?_⟩
    have h := mgf_gaussianReal (μ := (v : ℝ)) (v := v) (p := gaussianReal v v)
      (X := id) (by simp) m
    simp only [mgf, id] at h
    simp only [scaledHermite, one_mul, h, Nat.cast_zero, add_zero, range_zero, prod_empty, mul_one]
    ring_nf
  | 1, m => by
    obtain ⟨i1, e1⟩ := integral_sinhHermite v 0 (m + 1)
    obtain ⟨i2, e2⟩ := integral_sinhHermite v 0 (m - 1)
    have hf : (fun ξ => scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) 1 * exp (m * ξ)) = fun ξ =>
        scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) 0 * exp ((m + 1) * ξ) -
          scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) 0 * exp ((m - 1) * ξ) := by
      funext ξ
      simp only [scaledHermite, one_mul, sub_mul, ← exp_add]
      ring_nf
    rw [hf]
    refine ⟨i1.sub i2, ?_⟩
    rw [integral_sub i1 i2, e1, e2]
    simp only [Nat.cast_zero, add_zero, range_zero, prod_empty, mul_one, Nat.cast_one,
      range_one, prod_singleton, pow_zero, mul_sub, ← exp_add]
    ring_nf
  | k + 2, m => by
    obtain ⟨i1, e1⟩ := integral_sinhHermite v (k + 1) (m + 1)
    obtain ⟨i2, e2⟩ := integral_sinhHermite v (k + 1) (m - 1)
    obtain ⟨i3, e3⟩ := integral_sinhHermite v k m
    have hf : (fun ξ => scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) (k + 2) * exp (m * ξ)) = fun ξ =>
        scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) (k + 1) * exp ((m + 1) * ξ) -
          scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) (k + 1) * exp ((m - 1) * ξ) -
          (exp (4 * v) ^ (k + 1) - 1) * (scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) k * exp (m * ξ)) := by
      funext ξ
      have h1 : exp ((m + 1) * ξ) = exp ξ * exp (m * ξ) := by rw [← exp_add]; ring_nf
      have h2 : exp ((m - 1) * ξ) = exp (-ξ) * exp (m * ξ) := by rw [← exp_add]; ring_nf
      rw [scaledHermite, h1, h2]
      ring
    rw [hf]
    refine ⟨(i1.sub i2).sub (i3.const_mul _), ?_⟩
    have h12 := integral_sub (i1.sub i2) (i3.const_mul (exp (4 * v) ^ (k + 1) - 1))
    simp only [Pi.sub_apply] at h12
    rw [h12, integral_sub i1 i2, integral_const_mul, e1, e2, e3]
    -- the three products in terms of `z = q^(-(m+k+2)/2)`
    set z := exp (-(2 * (m + (k + 2 : ℕ)) * v)) with hz
    have z1 : exp (-(2 * (m + 1 + (k + 1 : ℕ)) * v)) = z := by
      rw [hz]; push_cast; ring_nf
    have z2 : exp (-(2 * (m - 1 + (k + 1 : ℕ)) * v)) = z * exp (4 * v) := by
      rw [hz, ← exp_add]; push_cast; ring_nf
    have z3 : exp (-(2 * (m + k) * v)) = z * exp (4 * v) := by
      rw [hz, ← exp_add]; push_cast; ring_nf
    set g := exp ((m + (k + 2 : ℕ)) * v + (m + (k + 2 : ℕ)) ^ 2 * v / 2) with hg
    have g1 : exp ((m + 1 + (k + 1 : ℕ)) * v + (m + 1 + (k + 1 : ℕ)) ^ 2 * v / 2) = g := by
      rw [hg]; push_cast; ring_nf
    have g2 : exp ((m - 1 + (k + 1 : ℕ)) * v + (m - 1 + (k + 1 : ℕ)) ^ 2 * v / 2) = g * z := by
      rw [hg, hz, ← exp_add]; push_cast; ring_nf
    have g3 : exp ((m + k) * v + (m + k) ^ 2 * v / 2) = g * z := by
      rw [hg, hz, ← exp_add]; push_cast; ring_nf
    rw [z1, z2, z3, g1, g2, g3, prod_recurrence]
    ring

end BraidKnotOctonion.QGaussian
