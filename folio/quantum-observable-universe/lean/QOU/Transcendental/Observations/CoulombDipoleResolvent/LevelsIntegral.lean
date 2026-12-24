import QOU.Transcendental.Observations.BetheLogSeries
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The Coulomb dipole resolvent: `levels_integral`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 levels_integral
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- A series of levels bounded on `(0, 1)` by `C (1 − q) qⁿ` is integrable there and integrates term by term. -/
theorem levels_integral {G : ℕ → ℝ → ℝ} {C : ℝ} (hG : ∀ n, Measurable (G n))
    (hb : ∀ z, 0 < z → z < 1 → ∀ n, |G n z| ≤ C * ((1 - qq z) * qq z ^ n)) :
    IntegrableOn (fun z => ∑' n, G n z) (Ioc 0 1) ∧
      HasSum (fun n => ∫ z in (0:ℝ)..1, G n z) (∫ z in (0:ℝ)..1, ∑' n, G n z) := by
  have hae : ∀ᵐ z ∂(volume.restrict (Ioc (0:ℝ) 1)), 0 < z ∧ z < 1 := by
    rw [← restrict_Ioo_eq_restrict_Ioc, ae_restrict_iff' measurableSet_Ioo]
    exact Eventually.of_forall fun z hz => hz
  have hm : ∀ n, AEStronglyMeasurable (G n) (volume.restrict (Ioc (0:ℝ) 1)) :=
    fun n => (hG n).aestronglyMeasurable
  have hc : IntegrableOn (fun _ : ℝ => C) (Ioc 0 1) := integrableOn_const (by simp) (by simp)
  have hgeo : ∀ z : ℝ, 0 < z → z < 1 → HasSum (fun n : ℕ => C * ((1 - qq z) * qq z ^ n)) C := by
    intro z h0 h1
    have hy : 0 < 1 - z := by linarith
    have hq0 : 0 ≤ qq z := by unfold qq; positivity
    have hq1 : qq z < 1 := by unfold qq; rw [div_pow, div_lt_one (by positivity)]; nlinarith
    have h := ((hasSum_geometric_of_lt_one hq0 hq1).mul_left (1 - qq z)).mul_left C
    rwa [mul_inv_cancel₀ (by linarith), mul_one] at h
  have hsum : ∀ z : ℝ, 0 < z → z < 1 → HasSum (fun n => G n z) (∑' n, G n z) :=
    fun z h0 h1 => (Summable.of_norm_bounded (hgeo z h0 h1).summable (hb z h0 h1)).hasSum
  constructor
  · refine Integrable.mono' hc ?_ ?_
    · refine aestronglyMeasurable_of_tendsto_ae atTop
        (f := fun (N : ℕ) z => ∑ n ∈ Finset.range N, G n z)
        (fun N => Finset.aestronglyMeasurable_fun_sum _ fun n _ => hm n) ?_
      filter_upwards [hae] with z hz using (hsum z hz.1 hz.2).tendsto_sum_nat
    · filter_upwards [hae] with z hz
      exact tsum_of_norm_bounded (hgeo z hz.1 hz.2) (hb z hz.1 hz.2)
  · simp only [intervalIntegral.integral_of_le (zero_le_one' ℝ)]
    refine MeasureTheory.hasSum_integral_of_dominated_convergence (F := G)
      (f := fun z => ∑' n, G n z) (fun n z => C * ((1 - qq z) * qq z ^ n)) hm (fun n => ?_) ?_ ?_ ?_
    · filter_upwards [hae] with z hz using hb z hz.1 hz.2 n
    · filter_upwards [hae] with z hz using (hgeo z hz.1 hz.2).summable
    · refine Integrable.congr hc ?_
      filter_upwards [hae] with z hz using (hgeo z hz.1 hz.2).tsum_eq.symm
    · filter_upwards [hae] with z hz using hsum z hz.1 hz.2

end QOU.Observations.CoulombDipoleResolvent
