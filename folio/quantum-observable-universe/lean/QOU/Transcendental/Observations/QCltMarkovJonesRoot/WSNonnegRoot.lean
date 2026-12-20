import QOU.Transcendental.Observations.QCltMarkovJonesRoot.JonesKolmogorovRoot
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 15 of 15: `wS_nonneg_root`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 wS_nonneg_root
-/


namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

section Root

open Real


/-- **`hpos` at `δ = 2cos(π/k)`**: whenever `S_n ∈ TL_{n+1}(δ)` is annihilated by
`Π_{λ∈Λ}(X − λ)`, every spectral weight `τ_n(P_λ)` is `≥ 0`. -/
theorem wS_nonneg_root {k : ℕ} (hk : 3 ≤ k) {δ : ℝ} (hδ : δ = 2 * Real.cos (π / k))
    (T : MarkovTower δ δ⁻¹) {n : ℕ} {Λ : Finset ℝ}
    (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) :
    ∀ l ∈ Λ, 0 ≤ wS T n Λ l := by
  obtain ⟨μ, -, -, hint, hmom⟩ := exists_law_root hk hδ T n
  intro l hl
  exact specWeight_nonneg_of_law (T.τ n) hann μ hint hmom hl


end Root
end QOU.Observations.QCltMarkovJonesRoot
