import QOU.Transcendental.QCalculus.ModularLawObstruction.Defs

/-!
# The bar involution and the Hermitian star on `τ`

Archimedean step: T3 nome_bar_and_star
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

/-- The bar involution `q ↦ q⁻¹` is `τ ↦ -τ`, and the Hermitian star `q ↦ 1 / conj q` is
`τ ↦ conj τ`. -/
theorem nome_bar_and_star (τ : ℂ) : nome (-τ) = (nome τ)⁻¹ ∧
    nome (starRingEnd ℂ τ) = (starRingEnd ℂ (nome τ))⁻¹ := by
  constructor
  · rw [nome, nome, ← exp_neg]; congr 1; ring
  · rw [nome, nome, ← exp_conj, ← exp_neg]; congr 1
    simp only [map_mul, conj_I, conj_ofReal, map_ofNat]; ring

end QOU.Transcendental.QCalculus.ModularLaw
