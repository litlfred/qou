/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.Gamma

/-!
# Residues along horizontal lines

Archimedean step: T3 `even_taylor`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- an even function analytic at `0` is a power series in `w²` -/
theorem even_taylor {F : ℂ → ℂ} (h : AnalyticAt ℂ F 0) (he : ∀ w, F (-w) = F w) : ∃ a : ℕ → ℂ,
    (∀ᶠ w in 𝓝 (0:ℂ), HasSum (fun l => a l * w ^ (2 * l)) (F w)) ∧
    ∀ N, (fun w => F w - ∑ l ∈ Finset.range N, a l * w ^ (2 * l)) =O[𝓝 0] fun w => ‖w‖ ^ (2 * N) := by
  obtain ⟨q, hq⟩ := h
  rw [hasFPowerSeriesAt_iff] at hq
  simp only [zero_add, smul_eq_mul] at hq
  have hneg : Tendsto (fun w : ℂ => -w) (𝓝 0) (𝓝 0) := by simpa using (continuous_neg (G := ℂ)).tendsto 0
  have h1 : ∀ᶠ w in 𝓝 (0:ℂ), HasSum (fun l => q.coeff (2 * l) * w ^ (2 * l)) (F w) := by
    filter_upwards [hq, hneg.eventually hq] with w h1 h2
    rw [he] at h2
    have h3 := (h1.add h2).div_const 2
    rw [add_self_div_two] at h3
    have hinj : Function.Injective fun l : ℕ => 2 * l := fun a b h => by simpa using h
    rw [← hinj.hasSum_iff] at h3
    · refine h3.congr_fun fun l => ?_
      simp only [Function.comp, Even.neg_pow (even_two_mul l)]; ring
    · intro j hj
      have : Odd j := by
        rw [← Nat.not_even_iff_odd, even_iff_exists_two_mul]
        rintro ⟨l, rfl⟩; exact hj ⟨l, rfl⟩
      rw [this.neg_pow]; ring
  refine ⟨fun l => q.coeff (2 * l), h1, fun N => ?_⟩
  -- the same series in the variable `t = w²`
  have h2 : HasFPowerSeriesAt (fun t : ℂ => ∑' l, q.coeff (2 * l) * t ^ l)
      (FormalMultilinearSeries.ofScalars ℂ fun l => q.coeff (2 * l)) 0 := by
    rw [hasFPowerSeriesAt_iff]
    obtain ⟨r, hr, h3⟩ := Metric.eventually_nhds_iff.1 h1
    refine Metric.eventually_nhds_iff.2 ⟨r ^ 2, by positivity, fun t ht => ?_⟩
    obtain ⟨w, rfl⟩ := IsAlgClosed.exists_pow_nat_eq t two_pos
    rw [dist_zero_right, norm_pow] at ht
    have h4 := h3 (y := w) (by rw [dist_zero_right]; exact lt_of_pow_lt_pow_left₀ 2 hr.le ht)
    simp only [pow_mul] at h4
    simp only [FormalMultilinearSeries.coeff_ofScalars, smul_eq_mul, zero_add, h4.tsum_eq]
    exact h4.congr_fun fun l => by ring
  have h3 := h2.isBigO_sub_partialSum_pow N
  have ht : Tendsto (fun w : ℂ => w ^ 2) (𝓝 0) (𝓝 0) := by simpa using (continuous_pow (M := ℂ) 2).tendsto 0
  refine ((h3.comp_tendsto ht).congr' ?_ (Eventually.of_forall fun w => ?_))
  · filter_upwards [h1] with w hw
    simp only [pow_mul] at hw
    simp only [Function.comp, zero_add, hw.tsum_eq, FormalMultilinearSeries.partialSum,
      FormalMultilinearSeries.apply_eq_pow_smul_coeff, FormalMultilinearSeries.coeff_ofScalars, smul_eq_mul]
    congr 1
    exact Finset.sum_congr rfl fun l _ => by rw [pow_mul]; ring
  · simp only [Function.comp, norm_pow]; rw [pow_mul]

end Complex.LineResidue
