/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.Core.ComplexRatioTestLocatedCut
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSeries.StateLineEqSeries
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticTsum

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhSeries_convergesTo`

Convergence of the `q`-hypergeometric series.

Archimedean step: T3 `qhSeries_convergesTo`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

/-- the `q`-hypergeometric series -/
noncomputable def qhSeries (w : SeriesParam ι) : ℂ := ∑' k : ℕ, ∏ l ∈ Finset.range k, termFactor w l

/-- parameters at which the terms of the series are defined -/
def SeriesOK (w : SeriesParam ι) : Prop := w.2.2.2 ≠ 0 ∧ ‖w.2.2.2‖ < 1 ∧ ∀ i l, w.2.2.1 i * w.2.2.2 ^ l ≠ 1

/-- **The series is a pair of located cuts**: the ratio of consecutive terms is eventually at most `(1 + ‖t‖)/2`. -/
theorem qhSeries_convergesTo {w : SeriesParam ι} (h : SeriesOK w) (ht : ‖w.1‖ < 1) :
    QOU.Core.CutLimit.ConvergesTo (fun n => (∑ k ∈ Finset.range n, ∏ l ∈ Finset.range k, termFactor w l).re) (qhSeries w).re ∧
    QOU.Core.CutLimit.ConvergesTo (fun n => (∑ k ∈ Finset.range n, ∏ l ∈ Finset.range k, termFactor w l).im) (qhSeries w).im := by
  have h1 : Tendsto (termFactor w) atTop (𝓝 w.1) := by
    have hp : ∀ c : ℂ, Tendsto (fun l : ℕ => 1 - c * w.2.2.2 ^ l) atTop (𝓝 1) := fun c => by
      simpa using ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one h.2.1).const_mul c).const_sub 1
    have h2 : Tendsto (termFactor w) atTop (𝓝 (w.1 * ∏ _i : ι, (1 / 1 : ℂ))) :=
      tendsto_const_nhds.mul (tendsto_finset_prod _ fun i _ => (hp _).div (hp _) one_ne_zero)
    simpa using h2
  obtain ⟨K, hK⟩ := eventually_atTop.1 (h1.norm.eventually (gt_mem_nhds (show ‖w.1‖ < (1 + ‖w.1‖) / 2 by linarith)))
  obtain ⟨h2, h3, -⟩ := QOU.Transcendental.ComplexRatioTestLocatedCut.convergesTo_re_im_tsum_of_ratio (f := fun k => ∏ l ∈ Finset.range k, termFactor w l) (K₀ := K)
    (by positivity) (show (1 + ‖w.1‖) / 2 < 1 by linarith) fun k hk => by
      beta_reduce; rw [Finset.prod_range_succ, norm_mul, mul_comm]; exact mul_le_mul_of_nonneg_right (hK k hk).le (norm_nonneg _)
  exact ⟨h2, h3⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
