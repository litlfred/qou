import QOU.Transcendental.Observations.QCltFreeEnergyDensity.SummableDom
import QOU.Transcendental.Observations.QCltCumulantSeries
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones
import QOU.Observations.QCltMarkovTreeGraph
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# `QCltFreeEnergyDensity`, step 5 of 6: `tendsto_density_series`

Split from `QOU.Transcendental.Observations.QCltFreeEnergyDensity` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tendsto_density_series
-/

namespace QOU.Transcendental.Observations.QCltFreeEnergyDensity
open MeasureTheory ProbabilityTheory Real Filter Topology Polynomial
open scoped Nat
open QOU.Transcendental.Observations.QCltCumulantSeries QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltBerryEsseenCited
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeGraph
variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-- **Density of the cumulant series.** For `|t| < ρ`,
`(1/n) Σ_r κ_r(S_n) t^r / r! → Σ_r c_r t^r / r!`. -/
theorem tendsto_density_series {t : ℝ} (ht : |t| < rho δ ε) :
    Tendsto (fun n : ℕ => ∑' r : ℕ, kap (mom T n) r * t ^ r / (r ! : ℝ) / n) atTop
      (𝓝 (∑' r : ℕ, slope T r * t ^ r / (r ! : ℝ))) := by
  refine tendsto_tsum_of_dominated_convergence (summable_dom ht) (fun r => ?_) ?_
  · -- eventually `κ_r(S_n)/n = c_r + d_r / n`
    have hlim : Tendsto (fun n : ℕ => (slope T r + offset T r / n) * t ^ r / (r ! : ℝ))
        atTop (𝓝 (slope T r * t ^ r / (r ! : ℝ))) := by
      have h0 : Tendsto (fun n : ℕ => offset T r / (n : ℝ)) atTop (𝓝 0) :=
        tendsto_const_div_atTop_nhds_zero_nat _
      have := ((tendsto_const_nhds (x := slope T r)).add h0).mul_const (t ^ r)
      simpa using this.div_const (r ! : ℝ)
    refine hlim.congr' ?_
    filter_upwards [eventually_ge_atTop (r + 1)] with n hn
    have hn0 : (n : ℝ) ≠ 0 := by
      have : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
      linarith
    rw [kap_eq_slope T r n (by omega)]
    field_simp
  · filter_upwards [eventually_ge_atTop 1] with n hn r
    rw [Real.norm_eq_abs]
    exact abs_term_le T n hn t r
end QOU.Transcendental.Observations.QCltFreeEnergyDensity
