import QOU.Observations.QCltMarkovTreeGraph
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones

/-!
# Berry–Esseen for the Temperley–Lieb generator sum, with the tree-graph bound discharged

`lawS_kolmogorov` (in `QCltMarkovSpectralMeasure`) takes `TreeGraphBound T` as a hypothesis;
`treeGraphBound` (in `QCltMarkovTreeGraph`) proves it for every Markov tower. This file composes
the two. The remaining hypotheses are explicit binders:

* `hFMN : FMNCorollary30` — Féray–Méliot–Nikeghbali Corollary 30, a cited result, not proved here.
* `hann`, `hpos` — the spectrum of `S_n` is real and split in `Λ`, and the spectral weights are
  nonnegative (at `ε = 1/δ`: Jones positivity). Not proved here for `n ≥ 2`; for `δ ≥ 2`,
  `ε = 1/δ` see `QCltMarkovJonesPositivity` (`hpos` proved, and `jones_kolmogorov` needs neither).

-- Ref: [feray-meliot-nikeghbali2019] Corollary 30
-- Ref: [jones1983] https://doi.org/10.1007/BF01389127

Archimedean step: T3 lawS_kolmogorov_of_spectral
-/

namespace QOU.Observations.QCltMarkovBerryEsseen

open MeasureTheory ProbabilityTheory Polynomial
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulants
open QOU.Observations.QCltMarkovCumulantBound QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovTreeGraph

variable {δ ε : ℝ} {T : MarkovTower δ ε} {n : ℕ} {Λ : Finset ℝ}

/-- **Kolmogorov distance of the law of `S_n` to the Gaussian is `O(1/√n)`**, conditional only on
FMN Corollary 30 (cited) and the spectral hypotheses at level `n`. -/
theorem lawS_kolmogorov_of_spectral (hFMN : FMNCorollary30)
    (hann : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ id) = 0)
    (hpos : ∀ l ∈ Λ, 0 ≤ wS T n Λ l) (hn : 1 ≤ n) (hv : 0 < δ * ε - ε ^ 2) (a : ℝ) :
    |(lawS T n Λ).real (Set.Iic (a * √(n * (δ * ε - ε ^ 2))))
        - (gaussianReal 0 1).real (Set.Iic a)|
      ≤ (7636 / 100 : ℝ) * AB δ ε ^ 3 / (√((δ * ε - ε ^ 2) / 12)) ^ 3 * √(12 / n) :=
  lawS_kolmogorov hann hpos hFMN (treeGraphBound T) hn hv a

end QOU.Observations.QCltMarkovBerryEsseen
