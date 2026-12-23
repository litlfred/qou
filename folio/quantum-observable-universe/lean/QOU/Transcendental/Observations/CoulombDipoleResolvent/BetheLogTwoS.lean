import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSIntegrand
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSInterchange
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSIntegrable
import QOU.Transcendental.Observations.CoulombDipoleResolvent.RatTwoIntegral
import QOU.Transcendental.Observations.CoulombDipoleResolvent.EnergyChange
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CutoffLimit

/-!
# The Coulomb dipole resolvent: `bethe_log_twoS`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 bethe_log_twoS
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **The Bethe logarithm of 2s from the radial equation.** With the cutoff `K` and the energy unit `4p²` (`Z²` rydbergs), `ln(K/4p²) − (p/2) ∫₀^K (‖v‖² − k⟨v, (H − E + k)⁻¹v⟩) dk → 10/3 + Σ_n ∫₀¹ gTwo n`. Here `1/(4p³) = ‖v‖²` (`dipTwo_norm`), `2/p = ⟨v, (H − E)v⟩` (`dipTwo_form`), and `matTwo` is the matrix element of the unique decaying solution (`resTwo_ode`, `resTwo_unique`). -/
theorem bethe_log_twoS {p : ℝ} (hp : 0 < p) :
    Tendsto (fun K : ℝ => log (K / (4 * p ^ 2))
        - p / 2 * ∫ k in (0:ℝ)..K, (1 / (4 * p ^ 3) - k * matTwo p (√(p ^ 2 + k)))) atTop
      (𝓝 (10 / 3 + ∑' n : ℕ, ∫ z in (0:ℝ)..1, gTwo n z)) := by
  have hI := gTwo_tsum_integrable
  rw [integral_gTwo.tsum_eq]
  set A : ℝ → ℝ := fun ε => -2 * log 2 - 2 / 3 - (2 * log ε - 2 * log (1 + ε) + 2 / (1 + ε)
      - 18 / (1 + ε) ^ 2 + 80 / 3 / (1 + ε) ^ 3 - 8 / (1 + ε) ^ 4) with hA
  have hII : IntervalIntegrable (fun z => ∑' n, gTwo n z) volume 0 1 :=
    (intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).2 hI
  have key := cutoff_limit (L := 2 * log 2 + (10 / 3 + ∫ z in (0:ℝ)..1, ∑' n, gTwo n z))
    (Φ := fun K => p / 2 * ∫ k in (0:ℝ)..K, (1 / (4 * p ^ 3) - k * matTwo p (√(p ^ 2 + k))))
    (G := fun ε => A ε - ∫ z in ε..1, ∑' n, gTwo n z) hp (fun ε h0 h1 => ?_) ?_
  · refine ((key.sub_const (2 * log 2)).congr' ?_).trans (le_of_eq (by congr 1; ring))
    filter_upwards [eventually_gt_atTop 0] with K hK
    have : log (K / (4 * p ^ 2)) = log (K / p ^ 2) - 2 * log 2 := by
      rw [show K / (4 * p ^ 2) = K / p ^ 2 / 2 ^ 2 by field_simp; norm_num,
        Real.log_div (by positivity) (by positivity), Real.log_pow]
      push_cast; ring
    rw [this]; ring
  · have hsub : uIcc ε 1 ⊆ uIcc 0 1 := by
      rw [uIcc_of_le h1.le, uIcc_of_le zero_le_one]; exact Icc_subset_Icc_left h0.le
    have hr : IntervalIntegrable ratTwo volume ε 1 := by
      refine ContinuousOn.intervalIntegrable ?_
      unfold ratTwo
      refine ContinuousOn.div (by fun_prop) (by fun_prop) fun z hz => ?_
      rw [uIcc_of_le h1.le] at hz
      have := h0.trans_le hz.1
      positivity
    have hAe : A ε = ∫ z in ε..1, ratTwo z := (integral_ratTwo h0 h1).symm
    show p / 2 * _ = A ε - _
    rw [show p / 2 = 1 / 2 * p by ring, mul_assoc, energy_cov _ (matTwo p) hp h0 h1,
      hAe, ← intervalIntegral.integral_sub hr (hII.mono_set hsub),
      ← intervalIntegral.integral_const_mul, intervalIntegral.integral_of_le h1.le,
      intervalIntegral.integral_of_le h1.le, integral_Ioc_eq_integral_Ioo,
      integral_Ioc_eq_integral_Ioo]
    refine setIntegral_congr_fun measurableSet_Ioo fun z hz => ?_
    simp only [(integrand_two hp (h0.trans hz.1) hz.2).tsum_eq]
    ring
  · have t0 : Tendsto (fun ε : ℝ => 2 * log 2 + 2 / 3 + (-2 * log (1 + ε) + 2 / (1 + ε)
        - 18 / (1 + ε) ^ 2 + 80 / 3 / (1 + ε) ^ 3 - 8 / (1 + ε) ^ 4)) (𝓝[>] 0)
        (𝓝 (2 * log 2 + 10 / 3)) := by
      have : ContinuousAt (fun ε : ℝ => 2 * log 2 + 2 / 3 + (-2 * log (1 + ε) + 2 / (1 + ε)
        - 18 / (1 + ε) ^ 2 + 80 / 3 / (1 + ε) ^ 3 - 8 / (1 + ε) ^ 4)) 0 := by
        fun_prop (disch := norm_num)
      refine (this.tendsto.mono_left nhdsWithin_le_nhds).trans (le_of_eq ?_)
      congr 1
      norm_num
      ring
    have t1 : Tendsto (fun ε => ∫ z in ε..1, ∑' n, gTwo n z) (𝓝[>] 0)
        (𝓝 (∫ z in (0:ℝ)..1, ∑' n, gTwo n z)) := by
      have hc := intervalIntegral.continuousOn_primitive_interval_left
        (((intervalIntegrable_iff' ).1 hII))
      have := (hc 0 left_mem_uIcc).tendsto
      refine this.mono_left (nhdsWithin_le_of_mem ?_)
      rw [uIcc_of_le zero_le_one]
      exact Icc_mem_nhdsGT zero_lt_one
    refine ((t0.add t1).congr fun ε => ?_).trans (le_of_eq (by congr 1; ring))
    simp only [hA]; ring

end QOU.Observations.CoulombDipoleResolvent
