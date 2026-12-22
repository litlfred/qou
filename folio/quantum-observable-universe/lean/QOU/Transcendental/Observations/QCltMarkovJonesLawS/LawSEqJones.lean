import QOU.Transcendental.Observations.QCltMarkovJonesLawS
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe
import QOU.Core.LagrangeSpectralWeight

/-!
# `QCltMarkovJonesLawS`, step 9 of 9: `lawS_eq_jones`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesLawS` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 lawS_eq_jones
-/

namespace QOU.Observations.QCltMarkovJonesLawS
open Polynomial Finset MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesPositivity
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound
open QOU.Core.LagrangeSpectralWeight (specWeight_eq_zero_of_not_mem specWeight_indep)
section Jones
variable {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹)
variable {n : ℕ} {Λ : Finset ℝ}

/-- **`lawS` is the Jones law.** Under `hann` for `Λ` in `TL_{n+1}(δ)`, `lawS T n Λ` equals the
spin-chain law `specMeasure (trM q δ n) (sMat …) Λ'` for every `Λ'` annihilating `sMat`, in
particular the law built in `exists_law_jones`. -/
theorem lawS_eq_jones (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0)
    {Λ' : Finset ℝ} (hann' : aeval (sMat hq hδ n) (Lagrange.nodal Λ' id) = 0) :
    lawS T n Λ = specMeasure (trM q δ n) (sMat hq hδ n) Λ' := by
  rw [lawS_eq_specMeasure_jones hq hδ T]
  exact specMeasure_indep _ (ann_sMat_of_ann hq hδ hann) hann'
end Jones
end QOU.Observations.QCltMarkovJonesLawS
