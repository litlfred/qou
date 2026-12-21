import QOU.Transcendental.Observations.QCltFreeEnergyDensity
import QOU.Transcendental.Observations.QCltCumulantSeries
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones
import QOU.Observations.QCltMarkovTreeGraph
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# `QCltFreeEnergyDensity`, step 3 of 6: `hasSum_kap_cgf_lawS`

Split from `QOU.Transcendental.Observations.QCltFreeEnergyDensity` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasSum_kap_cgf_lawS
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

/-! ## 1. The cumulant series of `lawS` sums to its log-mgf -/

/-- **`Σ_r κ_r(S_n) t^r / r! = log τ_n(e^{tS_n})` on `|t| < ρ`**, under the spectral
hypotheses at level `n`. -/
theorem hasSum_kap_cgf_lawS {n : ℕ} {Λ : Finset ℝ}
    (hann : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ id) = 0)
    (hpos : ∀ l ∈ Λ, 0 ≤ wS T n Λ l) {t : ℝ} (ht : |t| < rho δ ε) :
    HasSum (fun r : ℕ => kap (mom T n) r * t ^ r / (r ! : ℝ)) (cgf id (lawS T n Λ) t) := by
  haveI := lawS_isProb hann hpos
  have h := hasSum_cc_cgf (μ := lawS T n Λ) (fun t => specMeasure_exp _ t) (by norm_num)
    AB_pos (lawS_uniformCumulantBound hann hpos (treeGraphBound T)) ht
  convert h using 1
  funext r
  rw [cc, lawS_cumulant hann hpos]
  ring
end QOU.Transcendental.Observations.QCltFreeEnergyDensity
