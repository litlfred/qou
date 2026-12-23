import Mathlib.Analysis.PSeries
import Mathlib.MeasureTheory.Integral.Bochner.Basic

/-!
# Sums over injections: the strong law

Archimedean step: T3 `ae_tendsto_zero_of_sq`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology

namespace InjectionStrongLaw

/-- Square means of size `O(n⁻²)` force almost sure convergence to `0`. -/
theorem ae_tendsto_zero_of_sq {Ω : Type*} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω} [IsProbabilityMeasure P]
    {f : ℕ → Ω → ℝ} (hm : ∀ n, Measurable (f n)) (hi : ∀ n, Integrable (fun y => f n y ^ 2) P)
    {C : ℝ} (hC : ∀ n : ℕ, ∫ y, f n y ^ 2 ∂P ≤ C / ((n : ℝ) + 1) ^ 2) :
    ∀ᵐ y ∂P, Tendsto (fun n => f n y) atTop (𝓝 0) := by
  have hs : Summable fun n : ℕ => C / ((n : ℝ) + 1) ^ 2 := by
    have h := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 one_lt_two)
    refine (h.mul_left C).congr fun n => ?_
    push_cast; ring
  have hfin : ∫⁻ y, ∑' n, ENNReal.ofReal (f n y ^ 2) ∂P ≠ ⊤ := by
    rw [lintegral_tsum fun n => ((hm n).pow_const 2).ennreal_ofReal.aemeasurable]
    refine ne_top_of_le_ne_top hs.tsum_ofReal_ne_top (ENNReal.tsum_le_tsum fun n => ?_)
    rw [← ofReal_integral_eq_lintegral_ofReal (hi n) (Eventually.of_forall fun y => sq_nonneg _)]
    exact ENNReal.ofReal_le_ofReal (hC n)
  have hae := ae_lt_top (Measurable.ennreal_tsum fun n => ((hm n).pow_const 2).ennreal_ofReal) hfin
  filter_upwards [hae] with y hy
  have h1 := ENNReal.tendsto_atTop_zero_of_tsum_ne_top hy.ne
  have h2 : Tendsto (fun n => f n y ^ 2) atTop (𝓝 0) := by
    have h3 := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp h1
    refine h3.congr fun n => ?_
    exact ENNReal.toReal_ofReal (sq_nonneg _)
  have h4 := h2.sqrt
  rw [Real.sqrt_zero] at h4
  refine (tendsto_zero_iff_abs_tendsto_zero _).2 (h4.congr fun n => ?_)
  exact Real.sqrt_sq_eq_abs _

end InjectionStrongLaw
