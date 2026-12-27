import Mathlib.Tactic

/-!
# QOU.Observations.ConditionalRowConjectures — hypothesis of a conditional scorecard row

Conjecture carrier for a Conditional row of the accuracy scorecard that had no paper conjecture.
Owner, 2026-12-04: "condtional needs conjecture in a paper and llinked in things like accuracy
dashboard... conditonallity should be clear"; the draft was adopted by the owner's card tap.

The file first held five classes. Four (`RuledTraceBond`, `ColourFidelityBondPremise`,
`UniformSphereFccCharge`, `AlphaPreformationUnity`) duplicated the owner-tapped forms in
`QOU/Nuclear/NuclearBindingConjectures.lean` and were moved to the Recycle Bin
(fsh-guts `retired-lean/observations/`) by the owner's card tap of 2026-12-04, "Keep tapped
forms, bin the others".

* `SeifertIsGramJacobian` — `conj:seifert-gram-jacobian`
-/

namespace QOU.Observations.ConditionalRowConjectures

/-! ## Seifert pairing as the Chern–Simons Gram Jacobian -/

/-- **Conjecture (no instance).** The Jacobian `gramJac` of the Chern–Simons Gram form on `H¹` of
the genus-4 Bring surface (`b₁ = 8`) is the Seifert determinant ratio
`q⁸ / (Δ_{T(2,9)}(q)·Δ_{T(3,5)}(q))` of the `8×8` Seifert pairing. -/
class SeifertIsGramJacobian {K : Type*} [Field K] (q alexT29 alexT35 gramJac : K) : Prop where
  gram_eq : gramJac = q ^ 8 / (alexT29 * alexT35)

theorem gramJac_mul_alexander {K : Type*} [Field K] {q alexT29 alexT35 gramJac : K}
    [h : SeifertIsGramJacobian q alexT29 alexT35 gramJac] (h1 : alexT29 ≠ 0) (h2 : alexT35 ≠ 0) :
    gramJac * alexT29 * alexT35 = q ^ 8 := by
  rw [h.gram_eq]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q^8) * (mul_inv_cancel₀ h1) + (alexT29*q^8*alexT29⁻¹) * (mul_inv_cancel₀ h2)

end QOU.Observations.ConditionalRowConjectures
