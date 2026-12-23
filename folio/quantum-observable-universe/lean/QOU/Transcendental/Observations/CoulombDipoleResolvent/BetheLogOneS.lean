import QOU.Transcendental.Observations.CoulombDipoleResolvent.CutoffChange
import QOU.Transcendental.Observations.BetheLogSeries.OneSSeriesIdentity
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# The Coulomb dipole resolvent: `bethe_log_oneS`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 bethe_log_oneS
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- **The Bethe logarithm of 1s from the radial equation.** With the cutoff `K`, `ln(K/p²) − p ∫₀^K (‖v‖² − k⟨v, (H − E + k)⁻¹v⟩) dk → 2 + 4 ln 2 + Σ_k (2/k − I_k)`. Here `1/(4p³) = ‖v‖²` (`dip_norm`) and `1/p = ⟨v, (H − E)v⟩` (`dip_form`). -/
theorem bethe_log_oneS {p : ℝ} (hp : 0 < p) :
    Tendsto (fun K : ℝ => log (K / p ^ 2)
        - p * ∫ k in (0:ℝ)..K, (1 / (4 * p ^ 3) - k * matS p (√(p ^ 2 + k)))) atTop
      (𝓝 (2 + 4 * log 2
        + ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y))) := by
  set e : ℝ → ℝ := fun K => 1 / √(1 + K / p ^ 2) with he
  have hs : Tendsto (fun K : ℝ => √(1 + K / p ^ 2)) atTop atTop :=
    ((tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1 / 2)).congr
      fun x => (Real.sqrt_eq_rpow x).symm).comp
      (tendsto_atTop_add_const_left _ _ (tendsto_id.atTop_div_const (by positivity)))
  have he0 : Tendsto e atTop (𝓝[>] 0) := by
    simp only [he, one_div]; exact tendsto_inv_atTop_nhdsGT_zero.comp hs
  have h1 := one_s_series_identity.comp he0
  have h2 : Tendsto (fun K => log (1 - e K ^ 2)) atTop (𝓝 0) := by
    have h : Tendsto (fun K => 1 - e K ^ 2) atTop (𝓝 (1 - 0 ^ 2)) :=
      ((he0.mono_right nhdsWithin_le_nhds).pow 2).const_sub 1
    have := h.log (by norm_num)
    simpa using this
  have h3 := h1.add h2
  rw [add_zero] at h3
  refine h3.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with K hK
  have hx : 0 < 1 + K / p ^ 2 := by positivity
  have hsq : e K ^ 2 = 1 / (1 + K / p ^ 2) := by
    simp only [he]; rw [div_pow, one_pow, Real.sq_sqrt hx.le]
  have he1 : 0 < e K := by simp only [he]; positivity
  have he2 : e K < 1 := by
    refine lt_of_pow_lt_pow_left₀ 2 zero_le_one ?_
    rw [hsq, one_pow, div_lt_one hx]
    have : 0 < K / p ^ 2 := by positivity
    linarith
  have hKe : p ^ 2 * (1 / e K ^ 2 - 1) = K := by rw [hsq]; field_simp; ring
  have hc := cutoff_cov hp he1 he2
  rw [hKe, integral_HH hp he1 he2] at hc
  have hlog : log (K / p ^ 2) = log (1 - e K ^ 2) - 2 * log (e K) := by
    have h : K / p ^ 2 = (1 - e K ^ 2) / e K ^ 2 := by rw [hsq]; field_simp; ring
    have hpos : 0 < 1 - e K ^ 2 := by nlinarith
    rw [h, Real.log_div hpos.ne' (by positivity), Real.log_pow]; push_cast; ring
  simp only [Function.comp]
  rw [hc, hlog]; ring

end QOU.Observations.CoulombDipoleResolvent
