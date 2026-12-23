import QOU.Transcendental.MathlibExt.PerronSum.Kernel
import Mathlib.NumberTheory.LSeries.Convergence

/-!
# Perron's formula of order one

The weighted sum `∑ f(k) max(x - k, 0)` is an absolutely convergent integral of the Dirichlet
series.

Step of `QOU.Transcendental.MathlibExt.PerronSum`; bean qou-pddf.

Archimedean step: T2 hasSum_perron
-/

set_option autoImplicit false

namespace PerronSum

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- **Perron's formula of order one.** -/
theorem hasSum_perron {f : ℕ → ℂ} {c x : ℝ} (hc : 0 < c) (hx : 0 < x)
    (hf : LSeriesSummable f c) :
    HasSum (fun k : ℕ => if k = 0 then 0 else f k * ((max (x - k) 0 : ℝ) : ℂ))
      ((1 / (2 * Real.pi) : ℝ) • ∫ t : ℝ, LSeries f (c + t * I) * ((x : ℂ) ^ ((c : ℂ) + t * I + 1) *
      (((c : ℂ) + t * I) * ((c : ℂ) + t * I + 1))⁻¹)) := by
  have hx0 : (x : ℂ) ≠ 0 := by exact_mod_cast hx.ne'
  set G : ℕ → ℝ → ℂ := fun k t => LSeries.term f (c + t * I) k *
    ((x : ℂ) ^ ((c : ℂ) + t * I + 1) * (((c : ℂ) + t * I) * ((c : ℂ) + t * I + 1))⁻¹)
  have hnorm : ∀ k t, ‖G k t‖ = ‖LSeries.term f c k‖ * x ^ (c + 1) *
      ‖(((c : ℂ) + t * I) * ((c : ℂ) + t * I + 1))⁻¹‖ := fun k t => by
    simp only [G, norm_mul, norm_cpow_eq_rpow_re_of_pos hx, LSeries.norm_term_eq]
    simp [mul_assoc]
  have hcont : ∀ k, Continuous (G k) := fun k => by
    refine Continuous.mul ?_ (Continuous.mul ?_ ?_)
    · rcases eq_or_ne k 0 with rfl | hk
      · simpa using continuous_const
      · have hk' : (k : ℂ) ≠ 0 := by exact_mod_cast hk
        simp only [LSeries.term_of_ne_zero hk]
        refine continuous_const.div ?_ fun t => ?_
        · exact Continuous.const_cpow (by fun_prop) (Or.inl hk')
        · rw [Ne, cpow_eq_zero_iff]; simp [hk]
    · exact Continuous.const_cpow (by fun_prop) (Or.inl hx0)
    · refine Continuous.inv₀ (by fun_prop) fun t => ?_
      have := ne_zero_of_re hc (s := c + t * I) (by simp)
      exact mul_ne_zero this.1 this.2
  have hint : ∀ k, Integrable (G k) := fun k =>
    ((integrable_inv hc).norm.const_mul (‖LSeries.term f c k‖ * x ^ (c + 1))).mono'
      (hcont k).aestronglyMeasurable (Eventually.of_forall fun t => (hnorm k t).le)
  have hsum : Summable fun k => ∫ t, ‖G k t‖ := by
    simp only [hnorm, integral_const_mul]
    exact (hf.norm.mul_right _).mul_right _
  have key := (hasSum_integral_of_summable_integral_norm hint hsum).const_smul
    (1 / (2 * Real.pi) : ℝ)
  convert key using 1
  · ext k
    rcases eq_or_ne k 0 with rfl | hk
    · simp [G]
    have hk0 : (0 : ℝ) < k := by exact_mod_cast Nat.pos_of_ne_zero hk
    have hk' : (k : ℂ) ≠ 0 := by exact_mod_cast hk
    have e : ∀ t : ℝ, G k t = f k * x * (((k / x : ℝ) : ℂ) ^ (-((c : ℂ) + t * I)) *
        (((c : ℂ) + t * I) * ((c : ℂ) + t * I + 1))⁻¹) := fun t => by
      simp only [G, LSeries.term_of_ne_zero hk]
      set s : ℂ := c + t * I
      have h1 : (k : ℂ) ^ s = ((k / x : ℝ) : ℂ) ^ s * (x : ℂ) ^ s := by
        rw [← mul_cpow_ofReal_nonneg (by positivity) hx.le, ← ofReal_mul, div_mul_cancel₀ _ hx.ne',
          ofReal_natCast]
      have h2 : (x : ℂ) ^ s ≠ 0 := by simp [cpow_eq_zero_iff, hx0]
      have h3 : ((k / x : ℝ) : ℂ) ^ s ≠ 0 := by
        rw [Ne, cpow_eq_zero_iff, ofReal_eq_zero]; exact fun h => (div_pos hk0 hx).ne' h.1
      rw [h1, cpow_add s 1 hx0, cpow_one, cpow_neg]
      field_simp
    simp only [hk, if_false, e, integral_const_mul]
    rw [← mul_smul_comm, kernel hc (by positivity), mul_assoc, ← ofReal_mul,
      mul_max_of_nonneg _ _ hx.le]
    congr 3
    · field_simp
    · simp
  · congr 2
    ext t
    simp only [G, tsum_mul_right, LSeries]

end PerronSum
