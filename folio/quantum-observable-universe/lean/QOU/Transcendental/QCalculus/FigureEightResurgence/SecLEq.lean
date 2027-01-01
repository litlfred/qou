import QOU.Transcendental.QCalculus.FigureEightResurgence.StateAnalytic
import QOU.Transcendental.QCalculus.FigureEightResurgence.CsqSpec

/-!
# The left function

One step of the chain in `FigureEightResurgence.lean`.

The sign of `τ` is absorbed by the substitution, and conjugation by the symmetry of `J₀`.

Archimedean step: T3 secL_eq
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The left function in terms of a point `σ` of the closed right half plane. -/
theorem secL_eq {G : ℂ → ℂ → ℂ} (hG : IsState G) {σ : ℂ} (h0 : σ ≠ 0) (hr : 0 ≤ σ.re) :
    secL G (-σ) = J0 G (csq σ) * exp (volR / σ) ∧
    secL G (-(starRingEnd ℂ) σ) = (starRingEnd ℂ) (secL G (-σ)) := by
  have e1 : ∀ s : ℂ, secL G (-s) = J0 G (csq s) * exp (volR / s) := fun s => by
    rw [secL, neg_neg, div_neg, neg_neg]
  obtain ⟨-, -, p, -, -, -, -, c, -⟩ := csq_spec h0 hr
  refine ⟨e1 σ, ?_⟩
  rw [e1, e1, c, (state_analytic hG p).2.2, map_mul, ← exp_conj, map_div₀, conj_ofReal]

end QOU.QCalculus.FigureEightResurgence
