import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 4 of 111: `eq_zero_of_fourier`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 eq_zero_of_fourier
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- A 1-periodic entire function whose Fourier coefficients on `[0, 1]` all vanish is zero. -/
theorem eq_zero_of_fourier {g : ℂ → ℂ} (hg : Differentiable ℂ g) (hp : ∀ u, g (u + 1) = g u)
    (h : ∀ n : ℤ, ∫ x in (0:ℝ)..1, e (-n * x) * g x = 0) : ∀ u, g u = 0 := by
  have hper : Function.Periodic (fun x : ℝ => g x) 1 := fun x => by simpa using hp x
  haveI : Fact ((0:ℝ) < 1) := ⟨one_pos⟩
  let f : C(AddCircle (1:ℝ), ℂ) :=
    ⟨hper.lift, continuous_coinduced_dom.2 (hg.continuous.comp Complex.continuous_ofReal)⟩
  have hf : ∀ x : ℝ, f x = g x := fun x => rfl
  have hco : fourierCoeff f = 0 := by
    funext n
    rw [fourierCoeff_eq_intervalIntegral _ _ 0]
    simp only [zero_add, hf, Pi.zero_apply]
    rw [show (∫ x in (0:ℝ)..1, fourier (-n) (x : AddCircle (1:ℝ)) • g x) = 0 from ?_, smul_zero]
    rw [← h n]
    refine intervalIntegral.integral_congr fun x _ => ?_
    simp only [fourier_coe_apply, smul_eq_mul, e]
    congr 2; push_cast; ring
  have hz : ∀ x : ℝ, g x = 0 := by
    intro x
    have := has_pointwise_sum_fourier_series_of_summable (f := f) (by rw [hco]; exact summable_zero) x
    rw [hco] at this
    simpa [hf] using this.unique (by simpa using hasSum_zero)
  have hA : AnalyticOnNhd ℂ g Set.univ := fun u _ => hg.analyticAt u
  have := hA.eqOn_zero_of_preconnected_of_frequently_eq_zero isPreconnected_univ (Set.mem_univ 0) ?_
  · exact fun u => this (Set.mem_univ u)
  · rw [frequently_iff_seq_forall]
    refine ⟨fun n : ℕ => ((1 / ((n:ℝ) + 1) : ℝ) : ℂ), ?_, fun n => hz _⟩
    refine tendsto_nhdsWithin_iff.2 ⟨?_, Eventually.of_forall fun n => ?_⟩
    · exact (Complex.continuous_ofReal.tendsto' (0:ℝ) (0:ℂ) (by simp)).comp tendsto_one_div_add_atTop_nhds_zero_nat
    · simp only [Set.mem_compl_iff, Set.mem_singleton_iff, Complex.ofReal_eq_zero]; positivity

end QOU.QCalculus.GaroufalidisWheelerConnection
