import QOU.Transcendental.Observations.QCltMarkovJonesLawS.SpecMeasureIndep
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe
import QOU.Core.LagrangeSpectralWeight

/-!
# `QCltMarkovJonesLawS`, step 4 of 9: `lawS_eq_specMeasure_jones`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesLawS` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 lawS_eq_specMeasure_jones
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

/-- `lawS T n Λ` is the spin-chain spectral law with the same `Λ`, for every `Λ`. -/
theorem lawS_eq_specMeasure_jones (n : ℕ) (Λ : Finset ℝ) :
    lawS T n Λ = specMeasure (trM q δ n) (sMat hq hδ n) Λ :=
  specMeasure_algHom (T.τ n) (rep hq hδ n) (trM q δ n) (QOU.Core.SpinChainSymmetric.tau_eq_trS (mul_inv_cancel₀ hq.ne') hδ
      (mul_inv_cancel₀ (delta_ne_zero hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv])))) T) _ Λ
end Jones
end QOU.Observations.QCltMarkovJonesLawS
