import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorov
import QOU.Transcendental.Observations.QCltMarkovJonesSymmetric
import QOU.Transcendental.Observations.QCltMarkovBerryEsseen

/-!
# `QCltMarkovJonesPositivity`, step 5 of 6: `lawS_kolmogorov_jones`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesPositivity` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 lawS_kolmogorov_jones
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

/-- `lawS_kolmogorov_of_spectral` with `hpos` discharged: at `δ = q + q⁻¹`, `q > 0`, `ε = δ⁻¹`,
only the annihilation hypothesis `hann` and the cited `FMNCorollary30` remain. -/
theorem lawS_kolmogorov_jones (hFMN : FMNCorollary30) {q : ℝ} (hq : 0 < q) {δ : ℝ}
    (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹) {n : ℕ} {Λ : Finset ℝ}
    (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) (hn : 1 ≤ n) (a : ℝ) :
    |(lawS T n Λ).real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
        - (gaussianReal 0 1).real (Set.Iic a)|
      ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) :=
  QOU.Observations.QCltMarkovBerryEsseen.lawS_kolmogorov_of_spectral hFMN hann
    (wS_nonneg_jones hq hδ T hann) hn ((by
        have h2δ := two_le_delta hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))
        exact jones_variance_pos h2δ
          (mul_inv_cancel₀ (ne_of_gt (by linarith))))) a
end QOU.Observations.QCltMarkovJonesPositivity
