import QOU.Transcendental.Observations.QCltFreeEnergyDensity.TendstoDensitySeries
import QOU.Transcendental.Observations.QCltCumulantSeries
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones
import QOU.Observations.QCltMarkovTreeGraph
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# `QCltFreeEnergyDensity`, step 6 of 6: `tendsto_cgf_div_lawS`

Split from `QOU.Transcendental.Observations.QCltFreeEnergyDensity` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tendsto_cgf_div_lawS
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

/-- **The log of `τ_n(e^{tS_n})` has a density in `n`, equal to the slope series.** If the
spectral hypotheses hold at every level, then for `|t| < ρ`
`(1/n) log ∫ e^{tx} d(lawS_n) → Σ_r c_r t^r / r!`. -/
theorem tendsto_cgf_div_lawS (Λ : ℕ → Finset ℝ)
    (hann : ∀ n, aeval (S (δ := δ) ε n) (Lagrange.nodal (Λ n) id) = 0)
    (hpos : ∀ n, ∀ l ∈ Λ n, 0 ≤ wS T n (Λ n) l) {t : ℝ} (ht : |t| < rho δ ε) :
    Tendsto (fun n : ℕ => cgf id (lawS T n (Λ n)) t / n) atTop
      (𝓝 (∑' r : ℕ, slope T r * t ^ r / (r ! : ℝ))) := by
  refine (tendsto_density_series T ht).congr fun n => ?_
  exact ((hasSum_kap_cgf_lawS T (hann n) (hpos n) ht).div_const (n : ℝ)).tsum_eq

end QOU.Transcendental.Observations.QCltFreeEnergyDensity
