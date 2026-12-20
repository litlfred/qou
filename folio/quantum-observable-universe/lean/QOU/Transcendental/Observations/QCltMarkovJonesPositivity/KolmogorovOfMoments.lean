import QOU.Transcendental.Observations.QCltMarkovJonesSymmetric
import QOU.Transcendental.Observations.QCltMarkovBerryEsseen

/-!
# `QCltMarkovJonesPositivity`, step 1 of 6: `kolmogorov_of_moments`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesPositivity` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kolmogorov_of_moments
-/

namespace QOU.Observations.QCltMarkovJonesPositivity

open Polynomial
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric

open MeasureTheory ProbabilityTheory
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound QOU.Observations.QCltMarkovTreeGraph

/-- **Berry–Esseen from the moments alone.** Any probability law on `ℝ` with an everywhere-finite
mgf whose moments are `τ_n(S_n^k)` satisfies the bound of `lawS_kolmogorov`, given only the
cited `FMNCorollary30` (the tree-graph bound is `treeGraphBound`). -/
theorem kolmogorov_of_moments (hFMN : FMNCorollary30) {δ ε : ℝ} (T : MarkovTower δ ε) {n : ℕ}
    (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
    (hmom : ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) (hn : 1 ≤ n) (hv : 0 < δ * ε - ε ^ 2)
    (a : ℝ) :
    |μ.real (Set.Iic (a * √(n * (δ * ε - ε ^ 2)))) - (gaussianReal 0 1).real (Set.Iic a)|
      ≤ (7636 / 100 : ℝ) * AB δ ε ^ 3 / (√((δ * ε - ε ^ 2) / 12)) ^ 3 * √(12 / n) := by
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have hA : 0 < AB δ ε := lt_of_lt_of_le one_pos one_le_AB
  have hmean : ∫ x, x ∂μ = 0 := by
    have := hmom 1
    simp only [pow_one] at this
    rw [this, mom_one]
  have hvar : variance id μ = n * (δ * ε - ε ^ 2) := by
    rw [variance_eq_integral measurable_id.aemeasurable]
    simp only [id]
    rw [hmean]
    simp only [sub_zero]
    rw [hmom 2, mom_two]
  have hcum : UniformCumulantBound μ n 12 (AB δ ε) := by
    intro r hr
    rw [cumulant_eq_kap μ hexp r, show (fun k => ∫ x, x ^ k ∂μ) = mom T n from funext hmom]
    exact abs_kap_mom_le_fmn_of_treeGraphBound T (treeGraphBound T) n r hr
  have key := hFMN μ n 12 (AB δ ε) hN (by norm_num) hA
    ⟨1, one_pos, fun t _ => hexp t⟩ hmean (by rw [hvar]; positivity) hcum a
  rw [hvar] at key
  have hred : (n : ℝ) * (δ * ε - ε ^ 2) / (n * 12) = (δ * ε - ε ^ 2) / 12 := by
    field_simp
  rw [hred] at key
  exact key
end QOU.Observations.QCltMarkovJonesPositivity
