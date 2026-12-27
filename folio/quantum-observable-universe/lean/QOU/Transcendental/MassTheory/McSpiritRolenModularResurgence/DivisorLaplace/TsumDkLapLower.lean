import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace.SummableSigmaDkLap

/-!
# Divisor sums of a Laplace integral: `tsum_dkLap_lower`

A step of `DivisorLaplace`.

Archimedean step: T2 tsum_dkLap_lower
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

/-- **The lateral sum on the lower ray.** -/
theorem tsum_dkLap_lower {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0) {a : ℂ} (ha : 0 < (a * e).re)
    (hc : a ∈ cutImag) :
    ∑' n : ℕ, (ArithmeticFunction.sigma 0 n : ℂ) * dkLap e (2 * Real.pi * n * a) = -dbl a := by
  obtain ⟨f, hf⟩ : ∃ f : ℕ → ℂ, ∀ n, f n = dkLap e (2 * Real.pi * n * a) := ⟨_, fun _ => rfl⟩
  have h1 : HasSum (fun q : ℕ × ℕ => f ((q.1 + 1) * (q.2 + 1)))
      (∑' n : ℕ, (ArithmeticFunction.sigma 0 n : ℂ) * f n) := hasSum_divisor (by
    simpa only [hf] using summable_sigma_dkLap hn he.ne ha)
  simp only [← hf]
  have hre : ∀ i : ℕ, 0 < (a * (i + 1) * e).re := fun i => by
    rw [show a * (i + 1) * e = ((i + 1 : ℝ) : ℂ) * (a * e) by push_cast; ring, re_ofReal_mul]
    positivity
  have h2 : ∀ i : ℕ, HasSum (fun j : ℕ => f ((i + 1) * (j + 1))) (cotLap e (a * (i + 1))) :=
    fun i => (hasSum_cotLap hn he (hre i)).congr_fun fun j => by
      rw [hf, ← dkLap_eq hn he.ne]; congr 1; push_cast; ring
  have hcm : ∀ i : ℕ, a * (i + 1) ∈ cutImag := fun i => by
    have e1 : a * (i + 1) = ((i + 1 : ℝ) : ℂ) * a := by push_cast; ring
    have : (0 : ℝ) < i + 1 := by positivity
    rcases hc with h | h
    · left; rw [e1, re_ofReal_mul]; exact mul_ne_zero this.ne' h
    · right; rw [e1, im_ofReal_mul]; positivity
  have h3 : HasSum (fun i : ℕ => cotLap e (a * (i + 1)))
      (∑' n : ℕ, (ArithmeticFunction.sigma 0 n : ℂ) * f n) :=
    HasSum.prod_fiberwise (f := fun q : ℕ × ℕ => f ((q.1 + 1) * (q.2 + 1))) h1 h2
  have h6 : ∀ i : ℕ, HasSum (fun j : ℕ => tau (a * (i + 1) + I * j)) (-cotLap e (a * (i + 1))) :=
    fun i => hasSum_tau_ray hn he (hcm i) (hre i)
  have h7 : HasSum (fun q : ℕ × ℕ => tau (a * (q.1 + 1) + I * q.2)) (dbl a) :=
    (summable_term hc).hasSum
  have h4 : HasSum (fun i : ℕ => -cotLap e (a * (i + 1))) (dbl a) :=
    HasSum.prod_fiberwise (f := fun q : ℕ × ℕ => tau (a * (q.1 + 1) + I * q.2))
      h7 h6
  have h5 := h4.neg
  simp only [neg_neg] at h5
  exact h3.unique h5

end QOU.MassTheory.McSpiritRolenModularResurgence
