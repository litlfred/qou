import QOU.Nuclear.StokesDTBPSBridge

/-!
# Backing for `thm:aomega-fourone-dt-count`

Conditional on the Stokes–DT–BPS bridge (`conj:stokes-dt-bps-bridge`, carried as the class
`QOU.QBeta.StokesDTBPSBridge`, whose fields are the two identifications `𝔖 = Ω_DT` and
`Ω_DT = dim H_BPS` and no value).

Step 1 of the proof is the integer computation `A · W₋₁(0) · B · W₋₁(0)ᵀ · C = −2 · S⁺(0)` with
`S⁺(0) = [[1, 3], [0, 1]]` (`ggm_sandwich_qzero`, `decide` on the actual matrix products). The
GGM eq. (59a) extraction, cited, says the Stokes constant of `4₁` is the off-diagonal entry of
`S⁺(0)`, i.e. `−2 · 𝔖(4₁) = (A W B Wᵀ C)₀₁`. From that hypothesis the theorem *computes*
`𝔖(4₁) = 3` and transports it through the bridge to `dim H_BPS(T[4₁]) = 3`.
-/

namespace QOU.MassTheory.Backing.AomegaFouroneDtCount

open QOU.QBeta QOU.QBeta.StokesQZeroDTCount

/-- **`thm:aomega-fourone-dt-count`.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/aomega-fourone-dt-count.md
theorem aomega_fourone_dt_count {Knot : Type*} [B : StokesDTBPSBridge Knot] (fourOne : Knot)
    (hGGM : -2 * B.stokesConstant fourOne = sandwich 0 1) :
    B.stokesConstant fourOne = 3 ∧ B.dtInvariant fourOne = 3 ∧ B.bpsDim fourOne = 3 := by
  have hsw : sandwich 0 1 = -2 * 3 := by
    rw [ggm_sandwich_qzero 0 1]; decide
  have h3 : B.stokesConstant fourOne = 3 := by
    rw [hsw] at hGGM; omega
  refine ⟨h3, ?_, ?_⟩
  · rw [← B.stokes_eq_dt]; exact h3
  · rw [← B.dt_eq_bps, ← B.stokes_eq_dt]; exact h3

end QOU.MassTheory.Backing.AomegaFouroneDtCount
