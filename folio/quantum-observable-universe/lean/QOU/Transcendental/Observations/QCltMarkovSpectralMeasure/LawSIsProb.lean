import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.ExistsLawIff

/-!
# `QCltMarkovSpectralMeasure`, step 13 of 21: `lawS_isProb`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T1 lawS_isProb
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders

/-! ## 5. The Temperley–Lieb generator sum -/

section Tower

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulants
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound

variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-- The candidate law of `S_n` under `τ_n`: `Σ_{λ∈Λ} τ_n(P_λ) δ_λ`. -/
noncomputable def lawS (n : ℕ) (Λ : Finset ℝ) : Measure ℝ :=
  specMeasure (T.τ n) (S (δ := δ) ε n) Λ

/-- The spectral weights `τ_n(P_λ)` of `S_n`. -/
noncomputable def wS (n : ℕ) (Λ : Finset ℝ) (l : ℝ) : ℝ :=
  specWeight (T.τ n) (S (δ := δ) ε n) Λ l

variable {T}
variable {n : ℕ} {Λ : Finset ℝ}
  (hann : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ id) = 0)
  (hpos : ∀ l ∈ Λ, 0 ≤ wS T n Λ l)
include hann hpos

theorem lawS_isProb : IsProbabilityMeasure (lawS T n Λ) :=
  specMeasure_isProb (T.τ n) hann (tau_one T n) hpos

end Tower
end QOU.Observations.QCltMarkovSpectralMeasure
