import QOU.Transcendental.Observations.QCltFreeEnergyDensity.HasSumKapCgfLawS
import QOU.Transcendental.Observations.QCltCumulantSeries
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones
import QOU.Observations.QCltMarkovTreeGraph
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# `QCltFreeEnergyDensity`, step 4 of 6: `summable_dom`

Split from `QOU.Transcendental.Observations.QCltFreeEnergyDensity` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 summable_dom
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

theorem summable_dom {t : ℝ} (ht : |t| < rho δ ε) : Summable (dom δ ε t) := by
  set x := 2 * exp 1 * 12 * AB δ ε * |t| with hx
  have hK : 0 < 2 * exp 1 * 12 * AB δ ε := by have := AB_pos (δ := δ) (ε := ε); positivity
  have hx0 : 0 ≤ x := by positivity
  have hx1 : x < 1 := by
    rw [rho, rad, lt_div_iff₀ hK] at ht; rw [hx]; linarith
  refine Summable.of_nonneg_of_le (fun r => ?_) (fun r => ?_)
    ((summable_geometric_of_lt_one hx0 hx1).div_const (2 * 12))
  · unfold dom; split_ifs
    · have := AB_pos (δ := δ) (ε := ε); positivity
    · exact le_refl 0
  · unfold dom; split_ifs with hr
    · exact term_le 12 (AB δ ε) |t| (by norm_num) AB_pos (abs_nonneg t) r hr
    · have : 0 ≤ x ^ r / (2 * 12) := by positivity
      exact this
end QOU.Transcendental.Observations.QCltFreeEnergyDensity
