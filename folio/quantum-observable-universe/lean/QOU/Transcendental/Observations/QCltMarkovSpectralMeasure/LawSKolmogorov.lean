import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LawSUniformCumulantBound

/-!
# `QCltMarkovSpectralMeasure`, step 20 of 21: `lawS_kolmogorov`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 lawS_kolmogorov
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders
section Tower
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulants
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound
variable {δ ε : ℝ} (T : MarkovTower δ ε)
variable {T}
variable {n : ℕ} {Λ : Finset ℝ}
  (hann : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ id) = 0)
  (hpos : ∀ l ∈ Λ, 0 ≤ wS T n Λ l)
include hann hpos

/-- **Conditional Berry–Esseen bound for the law of `S_n`.** Assume the cited
Féray–Méliot–Nikeghbali Corollary 30 (`hFMN`), the tree-graph bound (`hT`), a real split
spectrum `Λ` for `S_n` with nonnegative spectral weights (`hann`, `hpos`), `n ≥ 1` and
`v = δε − ε² > 0`. Then for every `a`,
`|ℙ[S_n/√(n v) ≤ a] − Φ(a)| ≤ 76.36 · A³ / (√(v/12))³ · √(12/n)`, `A = AB δ ε`. -/
theorem lawS_kolmogorov (hFMN : FMNCorollary30) (hT : TreeGraphBound T) (hn : 1 ≤ n)
    (hv : 0 < δ * ε - ε ^ 2) (a : ℝ) :
    |(lawS T n Λ).real (Set.Iic (a * √(n * (δ * ε - ε ^ 2))))
        - (gaussianReal 0 1).real (Set.Iic a)|
      ≤ (7636 / 100 : ℝ) * AB δ ε ^ 3 / (√((δ * ε - ε ^ 2) / 12)) ^ 3 * √(12 / n) := by
  haveI := lawS_isProb hann hpos
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have hA : 0 < AB δ ε := lt_of_lt_of_le one_pos one_le_AB
  have hvar := lawS_variance hann hpos
  have key := hFMN (lawS T n Λ) n 12 (AB δ ε) hN (by norm_num) hA lawS_hasMGF
    (lawS_mean hann hpos) (by rw [hvar]; positivity) (lawS_uniformCumulantBound hann hpos hT) a
  rw [hvar] at key
  have hred : (n : ℝ) * (δ * ε - ε ^ 2) / (n * 12) = (δ * ε - ε ^ 2) / 12 := by
    field_simp
  rw [hred] at key
  exact key

end Tower

end QOU.Observations.QCltMarkovSpectralMeasure
